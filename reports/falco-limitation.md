# Falco Runtime Detection - Environment Limitation

- Falco chart installed: 4.6.0
- Falco version: 0.38.1
- Driver configured: modern_ebpf
- Host BTF: present
- Custom rules: loaded successfully
- Falco DaemonSet: 3 pods, all CrashLoopBackOff
- Failure: syscall event source initialization (scap_init)
- Conclusion: Runtime detection could not be verified in this VM.
- Action: Documented as an environment limitation; remaining security audit continued.
