#!/bin/bash

FEATURE_NAME=$1

# Create the necessary directories
mkdir -p lib/data/models

# Create the ApiResponse model file
touch lib/data/models/api_response.dart

# Add the ApiResponse class content to the file
echo "import 'package:dio/dio.dart';

class ApiResponse {
  final Response? response;
  final dynamic error;

  ApiResponse(this.response, this.error);

  ApiResponse.withError(dynamic errorValue)
      : response = null,
        error = errorValue;

  ApiResponse.withSuccess(Response responseValue)
      : response = responseValue,
        error = null;
}
" > lib/data/models/api_response.dart

# Output success message
echo "ApiResponse model created successfully! 🚀"
