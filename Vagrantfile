Vagrant.configure("2") do |config|
  config.vm.box = "rockylinux/8"
  config.vm.box_version = "8.8-20230518.0"
  config.vm.box_check_update = false
  config.vm.synced_folder ".", "/vagrant", disabled: true

  if Vagrant.has_plugin?("vagrant-vbguest")
    config.vbguest.auto_update = false
  end

  config.vm.provision "shell", path: "scripts/configure-hosts.sh"

  nodes = [
    { name: "web01", ip: "192.168.60.11", cpu: 2, ram: 2048 },
    { name: "was01", ip: "192.168.60.12", cpu: 2, ram: 3072 },
    { name: "db01",  ip: "192.168.60.13", cpu: 2, ram: 3072 },
    { name: "ops01", ip: "192.168.60.14", cpu: 2, ram: 4096 }
  ]

  nodes.each do |node|
    config.vm.define node[:name] do |vm|
      vm.vm.hostname = node[:name]
      vm.vm.network "private_network", ip: node[:ip], netmask: "255.255.255.0"
      vm.vm.provider "virtualbox" do |vb|
        vb.name = "enterprise-#{node[:name]}"
        vb.cpus = node[:cpu]
        vb.memory = node[:ram]
        vb.gui = false
        vb.customize ["modifyvm", :id, "--firmware", "efi"]
      end
    end
  end
end
