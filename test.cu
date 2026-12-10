#include <stdio.h> 
#include <cuda_runtime.h> 

using namespace std; 

__global__ void helloGpu(){
	printf("Hello World of GPU\nBlockID: %d\t ThreadID: %d\n" , blockIdx.x, threadIdx.x) ; 

} 

int main(){
	printf("Hello From CPU!!\n"); 

	helloGpu<<<4, 64>>>(); 

	cudaError_t err = cudaDeviceSynchronize(); 

	if(err != cudaSuccess ) {
		printf("CUDA Error: %s\n" , cudaGetErrorString(err) );
		return 1;
	}
	
	return 0; 

} 
