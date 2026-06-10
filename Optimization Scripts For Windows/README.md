# Windows Low-Resource Performance Optimizer

This repository contains Batch (.bat) automation tools optimized for Windows 10, Windows 11, and stripped-down versions like Tiny10 and Tiny11.

The goal is simple: Regain total control of your hardware. This is ideal for low-spec PCs where background Microsoft processes not only consume CPU cycles but also drain the RAM needed for actual tasks.

## Reference Hardware

These scripts were developed and thoroughly tested on a Dell Latitude e6430s with the following configuration:

* **Processor:** Intel Core i5-3340M
* **RAM:** 4GB
* **Storage:** 128GB LiteOn SSD

This setup represents a modest machine that, by freeing up resources locked by unnecessary Windows services, experiences a notable improvement in system responsiveness and stability.

## Included Tools

* **Performance.bat:** Focused on networking and updates. Stops and disables `wuauserv` (Windows Update), `bits`, and `dosvc` (Delivery Optimization). It applies group policies to persistently block automatic updates.
* **fix.bat:** Focused on security and kernel resources. Disables Windows Defender by renaming its main executables and modifying the registry (`WinDefend` to value 4). It eliminates real-time scanning processes that cause latency.
* **OptimizeServices.bat:** Focused on memory management and telemetry. Disables `SysMain` (Superfetch) to prevent excessive disk/RAM usage, and disables diagnostic telemetry (`DiagTrack`), error reporting (`WerSvc`), and search indexing (`WSearch`).

## Why use this Optimizer?

* **Designed for efficiency:** It removes unnecessary services that Windows runs by default, even when the user does not need them.
* **Perfect for Tiny10/Tiny11:** It complements the stripped-down nature of these OS versions. If you use Tiny10 or 11, these scripts act as the finishing touch to keep the system clean.
* **Boot Safety:** All scripts include `bcdedit /deletevalue {current} safeboot` commands to manage Safe Mode state, ensuring the system always boots correctly after modifications.

## About detections (Community Notice)

Due to interacting with the Registry, Kernel services, and protected system files, VirusTotal and other antivirus programs will flag these scripts as "Trojan.WUDisable" or similar.

This is the expected behavior for a script that takes administrator privileges to perform deep changes in the OS. As they are .bat files (plain text), I invite you to open them with Notepad and verify every command before running them. Your security and transparency are the priority here.

## Quick Start Guide

1. Boot into Safe Mode (or normal, depending on your configuration).
2. Run the files as Administrator.
3. The system will apply the cleanup, clear the boot state, and restart automatically.

## Disclaimer

These tools perform changes that may invalidate certain Windows security functions. Use them on systems where your priority is raw performance over Microsoft's default configuration.