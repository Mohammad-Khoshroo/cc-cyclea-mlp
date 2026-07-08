#!/usr/bin/env python3
import csv
import sys
import argparse

def convert_csv(input_file, output_file):
    """
    تبدیل CSV با آدرس‌های منفرد به گروه‌های 4 بایتی
    """
    try:
        # خواندن فایل ورودی
        with open(input_file, 'r', newline='', encoding='utf-8') as infile:
            reader = csv.DictReader(infile)
            data = []
            
            for row in reader:
                address = row['address']
                data_byte = row['data']
                
                # تبدیل آدرس hex به int
                addr_int = int(address, 16)
                data.append((addr_int, data_byte))
        
        # مرتب‌سازی براساس آدرس
        data.sort(key=lambda x: x[0])
        
        # گروه‌بندی 4 تایی
        grouped_data = []
        for i in range(0, len(data), 4):
            group = data[i:i+4]
            
            if len(group) == 4:  # فقط گروه‌های کامل 4 تایی
                # آدرس اول گروه
                base_address = group[0][0]
                
                # ترکیب 4 بایت داده (little-endian format)
                word_data = ""
                decimal_value = 0
                
                for j, (addr, byte_data) in enumerate(group):
                    word_data += byte_data
                    # تبدیل به decimal (little-endian)
                    byte_val = int(byte_data, 16)
                    decimal_value += byte_val << (j * 8)
                
                grouped_data.append({
                    'address': f'0x{base_address:08X}',
                    'word-data': word_data,
                    'decimal': decimal_value
                })
        
        # نوشتن فایل خروجی
        with open(output_file, 'w', newline='', encoding='utf-8') as outfile:
            fieldnames = ['address', 'word-data', 'decimal']
            writer = csv.DictWriter(outfile, fieldnames=fieldnames)
            
            writer.writeheader()
            for row in grouped_data:
                writer.writerow(row)
        
        print(f"Success! Created {len(grouped_data)} 4-byte groups.")
        print(f"Output file: {output_file}")
        
    except FileNotFoundError:
        print(f"Error: File {input_file} not found!")
        sys.exit(1)
    except Exception as e:
        print(f"Error during processing: {e}")
        sys.exit(1)

def main():
    parser = argparse.ArgumentParser(description='Convert CSV with individual addresses to 4-byte groups')
    parser.add_argument('input_file', help='Input CSV file')
    parser.add_argument('-o', '--output', help='Output CSV file (default: output.csv)', default='output.csv')
    
    args = parser.parse_args()
    
    print(f"Processing file: {args.input_file}")
    convert_csv(args.input_file, args.output)

if __name__ == "__main__":
    main()