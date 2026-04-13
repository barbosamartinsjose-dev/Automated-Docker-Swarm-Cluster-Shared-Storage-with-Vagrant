Vagrant.configure("2") do |config|
  config.vm.box = "bento/ubuntu-22.04"
  config.vm.boot_timeout = 600

  # Configuração de VM
  config.vm.provider "virtualbox" do |vb|
    vb.memory = "1024"
    vb.cpus = "1"
  end

  # --- MÁQUINA 01: MASTER 
  config.vm.define "master" do |master|
    master.vm.hostname = "master"
    master.vm.network "public_network", ip: "192.168.100.200"
    master.vm.provision "shell", path: "instalar-docker.sh"
    master.vm.provision "shell", path: "master.sh", privileged: true
  end

  # --- MÁQUINA 02: SAMBA 
  config.vm.define "samba-server" do |samba|
    samba.vm.hostname = "samba-server"
    samba.vm.network "public_network", ip: "192.168.100.201"
    samba.vm.provision "shell", path: "instalar-docker.sh"
    samba.vm.provision "shell", inline: <<-SHELL
      sudo mkdir -p /publico
      sudo chmod 777 /publico
      echo "Aguardando Docker..."
      sleep 10
      sudo docker run -d --name samba-share -p 445:445 \
        -v /publico:/mount dperson/samba \
        -s "publico;/mount;yes;no;yes;all;all;all"
    SHELL
  end
end