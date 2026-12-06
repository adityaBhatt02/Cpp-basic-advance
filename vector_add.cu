#include <iostream>
#include <vector>
#include <cstdlib>
#include <cuda_runtime.h>


// check CUDA API errors
#define CUDA_CHECK(call)                                      \
    do {                                                      \
        cudaError_t error = call;                             \
        if (error != cudaSuccess) {                           \
            std::cerr << "CUDA error: "                       \
                      << cudaGetErrorString(error) << '\n';   \
            return EXIT_FAILURE;                              \
        }                                                     \
    } while (0)


// GPU kernel: one thread per element
__global__ void vectorAdd(
    const float* A,
    const float* B,
    float* C,
    int N
) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;

    if (i < N) {
        C[i] = A[i] + B[i];
    }
}

int main() {

    // check available CUDA GPUs
    int deviceCount = 0;

    CUDA_CHECK(cudaGetDeviceCount(&deviceCount));

    if (deviceCount == 0) {
        std::cerr << "No CUDA GPU detected\n";
        return EXIT_FAILURE;
    }

    cudaDeviceProp prop{};

    CUDA_CHECK(cudaGetDeviceProperties(&prop, 0));

    std::cout << "GPU: " << prop.name << '\n';


    // array size
    const int N = 1024;

    std::vector<float> h_A(N, 10.0f);
    std::vector<float> h_B(N, 20.0f);
    std::vector<float> h_C(N);


    // GPU memory pointers
    float* d_A, * d_B, * d_C;


    // allocate GPU memory
    CUDA_CHECK(cudaMalloc(&d_A, N * sizeof(float)));
    CUDA_CHECK(cudaMalloc(&d_B, N * sizeof(float)));
    CUDA_CHECK(cudaMalloc(&d_C, N * sizeof(float)));


    // copy input: CPU RAM -> GPU VRAM
    CUDA_CHECK(cudaMemcpy(d_A, h_A.data(), N * sizeof(float), cudaMemcpyHostToDevice));
    CUDA_CHECK(cudaMemcpy(d_B, h_B.data(), N * sizeof(float), cudaMemcpyHostToDevice));


    // configure kernel execution
    int threadsPerBlock = 256;
    int blocksPerGrid = (N + threadsPerBlock - 1) / threadsPerBlock;


    // launch GPU kernel
    vectorAdd <<<blocksPerGrid, threadsPerBlock >>> (d_A, d_B, d_C, N);

    CUDA_CHECK(cudaGetLastError());
    CUDA_CHECK(cudaDeviceSynchronize());


    // copy result: GPU VRAM -> CPU RAM
    CUDA_CHECK(cudaMemcpy(h_C.data(), d_C, N * sizeof(float), cudaMemcpyDeviceToHost));

    // verify results
    bool correct = true;

    for (int i = 0; i < N; i++) {
        if (h_C[i] != 30.0f) {
            correct = false;
            break;
        }
    }

    std::cout << "First five results:\n";

    for (int i = 0; i < 5; i++) {
        std::cout << h_C[i] << '\n';
    }

    std::cout << "Result: "
        << (correct ? "SUCCESS" : "FAILED")
        << '\n';

    // Free GPU memory
    CUDA_CHECK(cudaFree(d_A));
    CUDA_CHECK(cudaFree(d_B));
    CUDA_CHECK(cudaFree(d_C));

    return correct ? EXIT_SUCCESS : EXIT_FAILURE;
}
