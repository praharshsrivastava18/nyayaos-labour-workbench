FROM python:3.11-slim
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY . .
CMD voila NyayaOS_Labour_Workbench.ipynb --port=${PORT:-7860} --Voila.ip=0.0.0.0 --no-browser
