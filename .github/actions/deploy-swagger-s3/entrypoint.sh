#!/bin/sh
set -e

SPEC_FILE="$1"
BUCKET_NAME="$2"
AWS_REGION="$3"

export AWS_DEFAULT_REGION="$AWS_REGION"

echo "Uploading OpenAPI spec to s3://$BUCKET_NAME/openapi.json ..."
aws s3 cp "$SPEC_FILE" "s3://$BUCKET_NAME/openapi.json" --region "$AWS_REGION" --acl public-read --content-type application/json

echo "Generating Swagger UI index.html ..."
cat <<EOF > index.html
<!DOCTYPE html>
<html>
<head>
  <title>API Docs</title>
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/swagger-ui-dist@5/swagger-ui.css" />
</head>
<body>
  <div id="swagger-ui"></div>
  <script src="https://cdn.jsdelivr.net/npm/swagger-ui-dist@5/swagger-ui-bundle.js"></script>
  <script>
    window.onload = () => {
      window.ui = SwaggerUIBundle({
        url: "openapi.json",
        dom_id: "#swagger-ui"
      });
    };
  </script>
</body>
</html>
EOF

echo "Uploading Swagger UI page to s3://$BUCKET_NAME/index.html ..."
aws s3 cp index.html "s3://$BUCKET_NAME/index.html" --region "$AWS_REGION" --acl public-read --content-type text/html

SWAGGER_URL="https://$BUCKET_NAME.s3.$AWS_REGION.amazonaws.com/index.html"

echo "swagger_url=$SWAGGER_URL" >> "$GITHUB_OUTPUT"
echo "✅ Swagger UI deployed at: $SWAGGER_URL"