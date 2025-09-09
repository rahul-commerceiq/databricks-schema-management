echo "***************** START **********************"
echo "Validating branch : $BITBUCKET_BRANCH"

BITBUCKET_TRIGGERER_USERNAME=$(curl -X GET -g "https://api.bitbucket.org/2.0/users/${BITBUCKET_STEP_TRIGGERER_UUID}" | jq --raw-output '.display_name')
echo "Triggered by : $BITBUCKET_TRIGGERER_USERNAME"

base_url="http://databricks-schema-management-api.beta-dbx.commerceiq.ai/schemaManagement/v1/validate"
#final_url="$base_url?branchName=$BITBUCKET_BRANCH&userName=$BITBUCKET_TRIGGERER_USERNAME"


echo "Base URL: $base_url"

response_jq=$(curl --get "$base_url" --data-urlencode "branchName=$BITBUCKET_BRANCH" --data-urlencode "userName=$BITBUCKET_TRIGGERER_USERNAME")
echo "API response:"
echo "$response_jq" | jq .
parsed_json_status=$(echo "$response_jq" | jq '.status')

echo "API response status : $parsed_json_status"

if [[ "$parsed_json_status" == *"Success"* ]]; then
  echo "Validation passed."
else
  echo "Validation failed."
  exit 1 # Exit with a non-zero status code to mark the build as failed
fi

echo "***************** END **********************"


# curl -s "http://beta.databricks-schema-management-api.commerceiq.ai/schemaManagement/v1/validate" --data-urlencode "branchName=test/audit_data" --data-urlencode "userName=Udaykiran Reddy"