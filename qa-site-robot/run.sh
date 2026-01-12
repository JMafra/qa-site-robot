
TEST_URL=${1:-homologacao}
TAGS=${2:-smoke_site}
HEADLESS=${3:-True}

RESULT_DIR="${TEST_URL}-$(date +'%Y-%m-%d_%H-%M')"

echo "Ambiente: ${TEST_URL}"
# echo "Headless: ${HEADLESS}"
echo "Tag: ${TAGS}"

robot --variable AMBIENTE:$TEST_URL --variable HEADLESS:$HEADLESS -d ./SITE-Reports/${RESULT_DIR} --listener RetryFailed:2 -i $TAGS tests/
