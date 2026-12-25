@echo off
py -m venv .venv
call .venv\Scripts\activate
py -m pip install -r requirements.txt
py -m uvicorn app.main:app --host 0.0.0.0 --port 8000
