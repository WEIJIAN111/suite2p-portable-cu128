@echo off
chcp 65001 >nul
cd /d "%~dp0"
nvidia-smi
"env\python.exe" -c "import torch, suite2p; print('Torch:', torch.__version__); print('CUDA available:', torch.cuda.is_available()); print('Device:', torch.cuda.get_device_name(0) if torch.cuda.is_available() else 'CPU')"
pause
