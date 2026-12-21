# APT Instalaltion,

┌─[06:04:50]─[0]─[corporealsoul]─[/mnt/d/GITRepos/Practice-Papers/WSL]
└─▪ sudo apt update && sudo apt upgrade -y

┌─[06:06:20]─[127]─[corporealsoul]─[/mnt/d/GITRepos/Practice-Papers/WSL]
└─▪ sudo apt install ansible -y

┌─[06:08:20]─[0]─[corporealsoul]─[/mnt/d/GITRepos/Practice-Papers/WSL]
└─▪ ansible --version

┌─[06:08:30]─[0]─[corporealsoul]─[/mnt/d/GITRepos/Practice-Papers/WSL]
└─▪ ansible-galaxy collection list





# Instalaltion Validations,

corporealsoul@corporealsoul:~$ cd
corporealsoul@corporealsoul:~$ cp -r /mnt/d/GITRepos/Practice-Papers/Ansible/ansible-lab/ .

corporealsoul@corporealsoul:~$ cd ansible-lab/

corporealsoul@corporealsoul:~/ansible-lab$ ansible-playbook --syntax-check hello.yml
corporealsoul@corporealsoul:~/ansible-lab$ ansible-playbook hello.yml

corporealsoul@corporealsoul:~/ansible-lab$ ansible-playbook --syntax-check render_lab.yml
corporealsoul@corporealsoul:~/ansible-lab$ ansible-playbook render_lab.yml





# Run a Playbook

┌─[11:26:27]─[0]─[corporealsoul]─[~/ansible-lab]
└─▪ cd /home/corporealsoul/ansible-lab

┌─[11:26:27]─[0]─[corporealsoul]─[~/ansible-lab]
└─▪ ansible-playbook -i ~/ansible-lab/inventory.ini /mnt/d/GITRepos/Practice-Papers/Ansible/playbooks/01_ping.yml --syntax-check

┌─[11:27:04]─[0]─[corporealsoul]─[~/ansible-lab]
└─▪ ansible-playbook -i ~/ansible-lab/inventory.ini /mnt/d/GITRepos/Practice-Papers/Ansible/playbooks/01_ping.yml

┌─[11:28:09]─[0]─[corporealsoul]─[~/ansible-lab]
└─▪ ansible-playbook -i ~/ansible-lab/inventory.ini --check --diff /mnt/d/GITRepos/Practice-Papers/Ansible/playbooks/01_ping.yml