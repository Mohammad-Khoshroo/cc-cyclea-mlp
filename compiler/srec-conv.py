import sys
import csv

def convert_srecord(srecord_data):
    """Parse SRECORD and return dict: address -> byte"""
    lines = srecord_data.split('\n')
    memory_data = {}
    
    for line in lines:
        line = line.strip()
        if line.startswith(('S1', 'S2', 'S3')):
            if line.startswith('S1'):
                addr_len = 4; addr_start = 4
            elif line.startswith('S2'):
                addr_len = 6; addr_start = 4
            else:  # S3
                addr_len = 8; addr_start = 4
            
            byte_count = int(line[2:4], 16)
            address = int(line[addr_start:addr_start+addr_len], 16)
            data_start = addr_start + addr_len
            data_end = data_start + (byte_count - (addr_len//2) - 1) * 2
            data_hex = line[data_start:data_end]
            
            for i in range(0, len(data_hex), 2):
                byte_value = data_hex[i:i+2]
                if len(byte_value) == 2:
                    memory_data[address] = byte_value
                    address += 1
        elif line.startswith(('S7','S8','S9')):
            break
    
    return memory_data

def format_output(memory_data, data_width="byte", with_address=False, out_format="mem"):
    """Format memory_data into chosen output format"""
    sorted_addresses = sorted(memory_data.keys())
    output = []

    def collect(addr, size):
        return [memory_data.get(addr + i, "00") for i in range(size)]

    if data_width == "word":
        step, size = 4, 4
    elif data_width == "halfword":
        step, size = 2, 2
    else:
        step, size = 1, 1

    i = 0
    while i < len(sorted_addresses):
        addr = sorted_addresses[i]
        bytes_collected = collect(addr, size)

        if size == 4:
            value = bytes_collected[3] + bytes_collected[2] + bytes_collected[1] + bytes_collected[0]
        elif size == 2:
            value = bytes_collected[1] + bytes_collected[0]
        else:
            value = bytes_collected[0]

        if out_format == "mem":
            if with_address:
                output.append(f"@{addr:08X} {value}")
            else:
                output.append(value)

        elif out_format == "txt":
            if with_address:
                output.append(f"{addr:08X}: {value}")
            else:
                output.append(value)

        elif out_format == "csv":
            if with_address:
                output.append((f"0x{addr:08X}", value))
            else:
                output.append((value,))

        i += step

    # special handling for CSV
    if out_format == "csv":
        import io
        buf = io.StringIO()
        writer = csv.writer(buf)
        writer.writerow(["address","data"] if with_address else ["data"])
        writer.writerows(output)
        return buf.getvalue().strip()

    return '\n'.join(output)

def main():
    if len(sys.argv) < 2:
        print("Usage: python srecord_to_mem.py <filename> [options]")
        print("Options:")
        print("  --with-address      : Include address in output")
        print("  --byte-format       : 8-bit bytes (default)")
        print("  --halfword-format   : 16-bit halfwords")
        print("  --word-format       : 32-bit words")
        print("  --mem               : Output .mem format (default)")
        print("  --csv               : Output .csv format")
        print("  --txt               : Output .txt format")
        print("")
        print("Examples:")
        print("  python srecord_to_mem.py file.srec --word-format --with-address --csv")
        return

    filename = sys.argv[1]
    with_address = "--with-address" in sys.argv

    if "--word-format" in sys.argv:
        data_width = "word"
    elif "--halfword-format" in sys.argv:
        data_width = "halfword"
    else:
        data_width = "byte"

    if "--csv" in sys.argv:
        out_format = "csv"
        ext = ".csv"
    elif "--txt" in sys.argv:
        out_format = "txt"
        ext = ".txt"
    else:
        out_format = "mem"
        ext = ".mem"

    try:
        with open(filename, 'r') as file:
            srecord_data = file.read()
    except FileNotFoundError:
        print(f"Error: File '{filename}' not found.")
        return

    memory_data = convert_srecord(srecord_data)
    formatted = format_output(memory_data, data_width, with_address, out_format)

    base_name = filename.rsplit('.', 1)[0]
    output_filename = base_name + ext
    with open(output_filename, 'w') as f:
        f.write(formatted)

    print(f"Conversion complete. Output: {output_filename}")
    print(f"Format: {data_width}, {out_format}, {'with address' if with_address else 'no address'}")
    print(f"Total entries: {len(formatted.splitlines())}")

if __name__ == "__main__":
    main()
