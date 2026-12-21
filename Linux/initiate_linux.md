corporealsoul@corporealsoul:~$ cp ~/.bashrc ~/.bashrc.bak

corporealsoul@corporealsoul:~$ nano ~/.bashrc

PS1="\[\e[0;32m\]┌─\[\e[0;34m\][\[\e[0;36m\]\t\[\e[0;34m\]]\[\e[0;32m\]─\[\e[0;34m\][\$?]\[\e[0;32m\]─\[\e[0;34m\][\h]\[\e[0;32m\]─\[\e[0;34m\][\w]\n\[\e[0;32m\]└─▪ \[\e[0;32m\]"
trap 'echo -ne "\e[0m"' DEBUG

corporealsoul@corporealsoul:~$ source ~/.bashrc


┌─[05:41:20]─[0]─[corporealsoul]─[~]
└─▪ cd /mnt/d/PracticePapers/BASH