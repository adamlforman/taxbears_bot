echo "$(date)	Launching TaxBears bot" >> /home/pi/network_log.txt
until node ../taxbears_bot
do
	echo "$(date)	TaxBears bot crashed with exit code $?. Respawning.." >> /home/pi/network_log.txt
	echo "$(date)	TaxBears bot crashed with exit code $?. Respawning.." >&2
	sleep 1
done
