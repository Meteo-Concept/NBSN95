library(data.table)


devices = fread('./devices.csv')
nodes = fread('./nodes.csv')

devices[nodes,,on=c("IMEI")][is.na(IMSI)]
nodes[devices,,on=c("IMEI")][is.na(DraginoSN)]

matched = devices[nodes,,on=c("IMEI")]

fwrite(file="ecomatik.csv",matched[order(EcomatikSN),.(EcomatikSN,DraginoSN,IMEI,IMSI,password)])

