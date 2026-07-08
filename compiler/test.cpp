#include <stdint.h>

// آدرس شروع data memory
#define DATA_MEMORY_BASE 0x00100000

// تعریف اندازه آرایه‌ها
#define ARRAY_SIZE 10

// توابع برای کار با memory - همه چیز 32 بیتی
void write_word_to_memory(uint32_t offset, uint32_t value) {
    *(volatile uint32_t*)(DATA_MEMORY_BASE + offset) = value;
}

uint32_t read_word_from_memory(uint32_t offset) {
    return *(volatile uint32_t*)(DATA_MEMORY_BASE + offset);
}

void write_array_to_memory(uint32_t start_offset, uint32_t* array, int size) {
    for (int i = 0; i < size; i++) {
        write_word_to_memory(start_offset + (i * 4), array[i]);  // هر word 4 بایت
    }
}

void read_array_from_memory(uint32_t start_offset, uint32_t* array, int size) {
    for (int i = 0; i < size; i++) {
        array[i] = read_word_from_memory(start_offset + (i * 4));  // هر word 4 بایت
    }
}

int main() {
    // تعریف دو آرایه 32 بیتی
    uint32_t array1[ARRAY_SIZE] = {1, 2, 3, 4, 5, 6, 7, 8, 9, 10};
    uint32_t array2[ARRAY_SIZE] = {100, 200, 300, 400, 500, 600, 700, 800, 900, 1000};
    uint32_t result_array[ARRAY_SIZE];
    
    // آرایه‌های موقت برای خواندن از memory
    uint32_t read_array1[ARRAY_SIZE];
    uint32_t read_array2[ARRAY_SIZE];
    
    // ذخیره آرایه‌ها در memory
    // آرایه اول در offset 0x0000
    write_array_to_memory(0x0000, array1, ARRAY_SIZE);        
    
    // آرایه دوم در offset 0x0028 (10 words * 4 bytes = 40 = 0x28)
    write_array_to_memory(0x0028, array2, ARRAY_SIZE);        
    
    // خواندن آرایه‌ها از memory
    read_array_from_memory(0x0000, read_array1, ARRAY_SIZE);
    read_array_from_memory(0x0028, read_array2, ARRAY_SIZE);
    
    // بررسی صحت داده‌ها
    uint32_t data_ok = 1;
    for (int i = 0; i < ARRAY_SIZE; i++) {
        if (read_array1[i] != array1[i] || read_array2[i] != array2[i]) {
            data_ok = 0;
            break;
        }
    }
    
    // جمع کردن آرایه‌ها
    for (int i = 0; i < ARRAY_SIZE; i++) {
        result_array[i] = read_array1[i] + read_array2[i];
    }
    
    // ذخیره نتیجه در memory در offset 0x0050 (80 bytes)
    write_array_to_memory(0x0050, result_array, ARRAY_SIZE);
    
    // تست دسترسی مستقیم به memory
    // خواندن چند عدد اول از memory برای اطمینان
    uint32_t test_value1 = *(volatile uint32_t*)(DATA_MEMORY_BASE + 0x0000);  // اولین عدد آرایه 1
    uint32_t test_value2 = *(volatile uint32_t*)(DATA_MEMORY_BASE + 0x0028);  // اولین عدد آرایه 2  
    uint32_t test_result = *(volatile uint32_t*)(DATA_MEMORY_BASE + 0x0050);  // اولین عدد نتیجه
    
    // برای دیباگ - مقادیر رو در متغیرهای مختلف نگه می‌داریم
    uint32_t debug_array1_sum = 0;
    uint32_t debug_array2_sum = 0;
    uint32_t debug_result_sum = 0;
    
    // محاسبه مجموع آرایه‌ها برای تست
    for (int i = 0; i < ARRAY_SIZE; i++) {
        debug_array1_sum += read_array1[i];
        debug_array2_sum += read_array2[i];
        debug_result_sum += result_array[i];
    }
    
    // یک حلقه ساده برای نگه داشتن برنامه (در شبیه‌ساز ممکنه لازم باشه)
    volatile uint32_t counter = 0;
    while (counter < 1000) {
        counter++;
    }
    
    return 0;
}