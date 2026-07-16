#include <stdint.h>

#define DATA_MEMORY_BASE 0x1000   // dataram
#define ARRAY_SIZE 10

void write_word_to_memory(uint32_t offset, uint32_t value) {
    *(volatile uint32_t*)(DATA_MEMORY_BASE + offset) = value;
}

uint32_t read_word_from_memory(uint32_t offset) {
    return *(volatile uint32_t*)(DATA_MEMORY_BASE + offset);
}

void write_array_to_memory(uint32_t start_offset, uint32_t* array, int size) {
    for (int i = 0; i < size; i++) {
        write_word_to_memory(start_offset + (i * 4), array[i]);  
    }
}

void read_array_from_memory(uint32_t start_offset, uint32_t* array, int size) {
    for (int i = 0; i < size; i++) {
        array[i] = read_word_from_memory(start_offset + (i * 4));  
    }
}

int main() {
    uint32_t array1[ARRAY_SIZE] = {1, 2, 3, 4, 5, 6, 7, 8, 9, 10};
    uint32_t array2[ARRAY_SIZE] = {100, 200, 300, 400, 500, 600, 700, 800, 900, 1000};
    uint32_t result_array[ARRAY_SIZE];
    
    uint32_t read_array1[ARRAY_SIZE];
    uint32_t read_array2[ARRAY_SIZE];
    
    write_array_to_memory(0x0000, array1, ARRAY_SIZE);        
    write_array_to_memory(0x0028, array2, ARRAY_SIZE);        
    
    read_array_from_memory(0x0000, read_array1, ARRAY_SIZE);
    read_array_from_memory(0x0028, read_array2, ARRAY_SIZE);
    
    uint32_t data_ok = 1;
    for (int i = 0; i < ARRAY_SIZE; i++) {
        if (read_array1[i] != array1[i] || read_array2[i] != array2[i]) {
            data_ok = 0;
            break;
        }
    }

    for (int i = 0; i < ARRAY_SIZE; i++) {
        result_array[i] = read_array1[i] + read_array2[i];
    }
    
    write_array_to_memory(0x0050, result_array, ARRAY_SIZE);
    
    // Halt
    while (1) {}
    
    return 0;
}