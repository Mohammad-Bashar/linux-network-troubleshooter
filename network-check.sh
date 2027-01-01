# Report Directory 
REPORT_DIR="$HOME/cloud-projects/network-troubleshooter/reports"

#Current date and time for filename 
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")

#Report file path
REPORT_FILE="$REPORT_DIR/network-report-$TIMESTAMP.txt"

#Create reports folder if it does not exist
mkdir -p "$REPORT_DIR"

#Show output on terminal and save it to report
exec > >(tee "$REPORT_FILE") 2>&1

PASS_COUNT=0
FAIL_COUNT=0

echo "========================================"
echo "    LINUX NETWORK TROUBLESHOOTER        "
echo "========================================"


echo ""
echo "Current Date and Time: "
date

echo ""
echo "System Hostname:"
hostname 

echo ""
echo "------------ NETWORK INTERFACES---------"
ip -br addr

echo ""
echo "------------DEFAULT ROUTE ---------------"
ip route

echo ""
echo "----------------DNS CHECK----------------"

if getent hosts google.com > /dev/null 2>&1; then 
echo "PASS: DNS resolution is working "
PASS_COUNT=$((PASS_COUNT + 1))
else
echo "FAIL: DNS resolution failed."
FAIL_COUNT=$((FAIL_COUNT +1))
fi 

echo ""
echo "-------------WEBSITE CONNECTION CHECK------"

if curl -Is --connect-timeout 5 https://google.com > /dev/null 2>&1; then
echo "PASS: Website connection is working "
PASS_COUNT=$((PASS_COUNT + 1))
else 
echo "FAIL: Website connection failed."
FAIL_COUNT=$(()FAIL_COUNT + 1)
fi

echo ""
echo "============================================"
echo "                    FINAL SUMMARY"
echo "============================================"

echo "Checks Passed : $PASS_COUNT"
echo "Checks Failed : $FAIL_COUNT"

if [ "$FAIL_COUNT" -eq 0 ]; then 
echo "FINAL STATUS : HEALTHY"
EXIT_CODE=0
else 
echo "FINAL STATUS : ISSUES DETECTED"
EXIT_CODE=1
fi

echo "Network Check Completed !"
echo "Report Saved to : $REPORT_FILE"
echo "==========================================="

exit "$EXIT_CODE"
