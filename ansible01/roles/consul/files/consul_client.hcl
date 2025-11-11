server = false
data_dir = "/opt/consul/data"
bind_addr = "0.0.0.0"
advertise_addr = "192.168.56.11" 
# advertise_addr = "192.168.56.12"  # для node02 
client_addr = "0.0.0.0"
retry_join = ["192.168.56.10"]
log_level = "INFO"