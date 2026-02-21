log_file = "logs/system_health.log"

cpu_list = []
mem_list = []
disk_list = []

with open(log_file) as f:
    for line in f:
        parts = line.strip().split()

        for item in parts:
            if item.startswith("CPU:"):
                cpu_list.append(float(item.split(":")[1]))
            elif item.startswith("MEM:"):
                mem_list.append(float(item.split(":")[1]))
            elif item.startswith("DISK:"):
                disk_list.append(float(item.split(":")[1]))

if cpu_list:
    avg_cpu = sum(cpu_list) / len(cpu_list)
    avg_mem = sum(mem_list) / len(mem_list)
    avg_disk = sum(disk_list) / len(disk_list)

    print("Average CPU:", avg_cpu)
    print("Average Memory:", avg_mem)
    print("Average Disk:", avg_disk)

    # smarter anomaly check
    if cpu_list[-1] > avg_cpu * 1.5:
        print("⚠️ CPU anomaly detected!")
