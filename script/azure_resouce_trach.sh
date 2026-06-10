#!/bin/bash

# above line is the shebang which runs this file as a interpreter

###########################
# Author : cpandu
# date : 10-06-2026
# version : v1
###########################


#===================================
echo "Azure resource usage report"
echo "==========================="

RG_COUNT=$(az group list | jq length)
VM_count=$(az vm list | jq length)
SA=$(az storage account list | jq length)
VNET=$(az network vnet list | jq length)
PUBLICIP=$(az network public-ip list | jq length)



TODAY=$(date +%F)

REPORT_FILE="../report/report_$TODAY.csv"

echo "Resource Type,Count" > "$REPORT_FILE"
echo "Resource Groups,$RG_COUNT" >> "$REPORT_FILE"
echo "Virtual machine,$VM_count" >> "$REPORT_FILE"
echo "Storage accounts,$SA" >> "$REPORT_FILE"
echo "virtual network,$VNET" >> "$REPORT_FILE"
echo "public ip,$PUBLICIP" >> "$REPORT_FILE"

echo "resource group count : $RG_COUNT"
echo "Report generated : $REPORT_FILE"
echo "Virtual machine,$VM_count"
echo "Storage accounts,$SA"
echo "virtual network,$VNET"
echo "public ip,$PUBLICIP"
