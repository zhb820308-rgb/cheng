@echo off
cd /d d:\Xcheng\vae_am
python3 -u test_forward.py > test_out.txt 2> test_err.txt
echo Exit code: %ERRORLEVEL% >> test_out.txt