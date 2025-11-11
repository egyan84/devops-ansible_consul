Vagrant.configure("2") do |config|
  config.vm.box = "ubuntu/jammy64"

  config.vm.define "consul-server" do |c|
    c.vm.hostname = "consul-server"
    c.vm.network "private_network", ip: "192.168.56.10"
    c.vm.network "forwarded_port", guest: 8500, host: 8500
  end

  config.vm.define "api" do |a|
    a.vm.hostname = "api"
    a.vm.network "private_network", ip: "192.168.56.11"
    a.vm.network "forwarded_port", guest: 8082, host: 8082
  end

  config.vm.define "manager" do |m|
    m.vm.hostname = "manager"
    m.vm.network "private_network", ip: "192.168.56.12"
  end

  config.vm.define "db" do |d|
    d.vm.hostname = "db"
    d.vm.network "private_network", ip: "192.168.56.13"
  end

  config.vm.provider "virtualbox" do |vb|
    vb.memory = "2048"
    vb.cpus = 1
  end
end