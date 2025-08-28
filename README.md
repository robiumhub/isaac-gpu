# Isaac Sim (GPU) — Headless Wrapper

Prereqs:

- Linux host with NVIDIA GPU, recent drivers + `nvidia-docker2` (or runtimes)
- NGC account + `docker login nvcr.io`

Run:

```bash
docker compose -f compose.gpu.yaml up --build
```

Tip: Replace the `command:` to launch a specific demo/script, e.g.

```yaml
command: ['/isaac-sim/python.sh', 'standalone_examples/api/omni.isaac.franka/franka_example.py']
```
