#include <stdio.h>

#define TILE_SIZE 16

__global__ void matAdd(int dim, const float *A, const float *B, float* C) {

    /********************************************************************
     *
     * Compute C = A + B
     *   where A is a (dim x dim) matrix
     *   where B is a (dim x dim) matrix
     *   where C is a (dim x dim) matrix
     *
     ********************************************************************/

    /*************************************************************************/
    // INSERT KERNEL CODE HERE

    // allows us to calculate which block we are in, and which tread we are doing the work in
    // block id = what block we are in
    // block dim, the size of each block
    // thread id specific thread inside each block we are doing the work in
    int x = blockIdx.x * blockDim.x + threadIdx.x;
    int y = blockIdx.y * blockDim.y + threadIdx.y;

    // bounds check - not all blocks used, 1008 vs 1000
    if(x < dim && y < dim){
        // turning the 2D coordinates to 1D coordinates for calculation
        int i = y * dim + x;
        // calculation
        C[i] = A[i] + B[i];
    }
    /*************************************************************************/

}

void basicMatAdd(int dim, const float *A, const float *B, float *C)
{
    // Initialize thread block and kernel grid dimensions ---------------------

    const unsigned int BLOCK_SIZE = TILE_SIZE;
	
    /*************************************************************************/
    //INSERT CODE HERE
    // 16 x 16, during lecture a multiple of 256 was recommended
    dim3 threads(TILE_SIZE, TILE_SIZE); // defines number of threads in a block, each block has 16x16 group of threads
    dim3 blocks(
        ((dim + 16 - 1) / 16), ((dim + 16 - 1) / 16)
    ); // defines how many blocks we need in the grid to cover the entire matrix
    /*************************************************************************/
	
	// Invoke CUDA kernel -----------------------------------------------------

    /*************************************************************************/
    //INSERT CODE HERE
    // invoke kernel here (kernel call)
 
    matAdd<<<blocks, threads>>>(dim, A, B, C); // tells kernel how many blocks and threads to use in parallel
    /*************************************************************************/

}

