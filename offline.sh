#EXECUTE IN COMMAND PROMPT

rm -rf /tmp/*
df -h /tmp
du -sh /tmp/*
vi /etc/fstab
#Add this line
tmpfs   /tmp    tmpfs   defaults,size=2G   0 0
#Save:ESC -> :wq! -> Enter
mount -o remount /tmp
#Verify
df -h /tmp
#Restart Jenkins
systemctl restart jenkins
