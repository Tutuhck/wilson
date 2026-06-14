#!/usr/bin/env python3
# Dashboard con actualización cada 3 segundos
import os
import time
import psutil

def get_sysinfo():
    cpu = psutil.cpu_percent(interval=0.5)
    mem = psutil.virtual_memory()
    disk = psutil.disk_usage('/')
    return cpu, mem.percent, mem.used // (1024**2), mem.total // (1024**2), disk.percent, disk.free // (1024**3)

def draw_bar(percent, width=30, char_on='█', char_off='░'):
    filled = int(width * percent / 100)
    return char_on * filled + char_off * (width - filled)

def main():
    try:
        while True:
            cpu, ram_p, ram_u, ram_t, disk_p, disk_free = get_sysinfo()
            os.system('clear')
            print("\033[0;36m╔══════════════════════════════════════════════════════════════╗")
            print("║   \033[0;35mWILSON DASHBOARD\033[0;36m  ·  {}\033[0;36m                              ║".format(time.strftime("%H:%M:%S")))
            print("╠══════════════════════════════════════════════════════════════╣")
            # CPU
            color = "\033[0;31m" if cpu > 80 else ("\033[1;33m" if cpu > 50 else "\033[0;32m")
            print("║ \033[0;35mCPU\033[0m {}%  {} {} \033[0m   ║".format(int(cpu), draw_bar(cpu), color))
            # RAM
            color_r = "\033[0;31m" if ram_p > 80 else ("\033[1;33m" if ram_p > 60 else "\033[0;32m")
            print("║ \033[0;35mRAM\033[0m {}%  {} {} \033[0m   ║".format(int(ram_p), draw_bar(ram_p), color_r))
            print("║     {}MB / {}MB                                          ║".format(ram_u, ram_t))
            # DISCO
            color_d = "\033[0;31m" if disk_p > 85 else ("\033[1;33m" if disk_p > 70 else "\033[0;32m")
            print("║ \033[0;35mSSD\033[0m {}%  {} {} \033[0m   ║".format(int(disk_p), draw_bar(disk_p), color_d))
            print("║     {}GB libres                                                 ║".format(disk_free))
            print("║                                                              ║")
            print("║  \033[0;34mActualizando cada 3s...  (Ctrl+C para salir)\033[0;36m                       ║")
            print("╚══════════════════════════════════════════════════════════════╝")
            time.sleep(3)
    except KeyboardInterrupt:
        print("\n\033[0;32mDashboard cerrado.\033[0m")

if __name__ == "__main__":
    main()
