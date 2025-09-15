FROM pytorch/pytorch:2.8.0-cuda12.9-cudnn9-runtime

WORKDIR /project

# Installer ffmpeg et make
RUN apt-get update && apt-get install -y --no-install-recommends \
      make \
      ffmpeg \
    && rm -rf /var/lib/apt/lists/*

COPY requirements.in .
RUN pip install --no-cache-dir -r requirements.in

COPY . .

# Exposer le port par défaut de Jupyter
EXPOSE 8888

# Commande pour lancer le notebook
CMD ["jupyter", "notebook", "--ip=0.0.0.0", "--port=8888", "--allow-root", "--no-browser"]