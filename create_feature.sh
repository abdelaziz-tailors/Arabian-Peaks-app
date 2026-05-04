#!/bin/bash

FEATURE_NAME=$1
CAP_FEATURE_NAME=$(echo "$FEATURE_NAME" | awk '{print toupper(substr($0,1,1)) substr($0,2)}')
FEATURE_PATH="lib/features/$FEATURE_NAME"

# Create the feature folder structure
mkdir -p $FEATURE_PATH/{screens,widgets,domain/{models,domain,services},controller}

# Create necessary files
touch $FEATURE_PATH/screens/${FEATURE_NAME}_screen.dart
touch $FEATURE_PATH/widgets/.gitkeep
touch $FEATURE_PATH/domain/models/model.dart
touch $FEATURE_PATH/domain/domain/${FEATURE_NAME}_repo.dart
touch $FEATURE_PATH/domain/domain/${FEATURE_NAME}_repo_interface.dart
touch $FEATURE_PATH/domain/services/${FEATURE_NAME}_service.dart
touch $FEATURE_PATH/domain/services/${FEATURE_NAME}_service_interface.dart
touch $FEATURE_PATH/controller/${FEATURE_NAME}_controller.dart

# Add default content to each file

# Screen file
cat <<EOF > $FEATURE_PATH/screens/${FEATURE_NAME}_screen.dart
import 'package:flutter/material.dart';

class ${CAP_FEATURE_NAME}Screen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('${CAP_FEATURE_NAME} Screen')),
      body: Center(child: Text('Welcome to ${CAP_FEATURE_NAME} Screen!')),
    );
  }
}
EOF

# Controller file
cat <<EOF > $FEATURE_PATH/controller/${FEATURE_NAME}_controller.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../domain/domain/${FEATURE_NAME}_repo_interface.dart';

import '../domain/services/${FEATURE_NAME}_repo_interface_service.dart';

class ${CAP_FEATURE_NAME}Controller with ChangeNotifier {
  final ${CAP_FEATURE_NAME}RepositoryInterface repositoryInterface;

  ${CAP_FEATURE_NAME}Controller({required this.repositoryInterface});
}
EOF

# Repository Interface file
cat <<EOF > $FEATURE_PATH/domain/domain/${FEATURE_NAME}_repo_interface.dart
import '../../../../core/data/models/api_response.dart';

abstract class ${CAP_FEATURE_NAME}RepositoryInterface {
  Future<ApiResponse> fetchData();
}
EOF

# Repository Implementation file
cat <<EOF > $FEATURE_PATH/domain/domain/${FEATURE_NAME}_repo.dart
import 'package:dio/dio.dart';
import '../../../../core/data/datasource/remote/dio/dio_client.dart';
import '../../../../core/data/datasource/remote/exception/api_error_handler.dart';
import '../../../../core/data/models/api_response.dart';
import '${CAP_FEATURE_NAME}_repo_interface.dart';

class ${CAP_FEATURE_NAME}Repository implements ${CAP_FEATURE_NAME}RepositoryInterface {
  final DioClient? dioClient;
  ${CAP_FEATURE_NAME}Repository({required this.dioClient});

  @override
    Future<ApiResponse> fetchData() async {
      try {
        Response response = await dioClient!.get('');
        return ApiResponse.withSuccess(response);
      } catch (e) {
        return ApiResponse.withError(ApiErrorHandler.getMessage(e));
      }
    }
}
EOF

# Service Interface file
cat <<EOF > $FEATURE_PATH/domain/services/${FEATURE_NAME}_service_interface.dart
import '../../../../core/data/models/api_response.dart';

abstract class ${CAP_FEATURE_NAME}ServiceInterface {
  Future<ApiResponse> fetchData();
}
EOF

# Service Implementation file
cat <<EOF > $FEATURE_PATH/domain/services/${FEATURE_NAME}_service.dart
import '${FEATURE_NAME}_service_interface.dart';
import '../domain/${FEATURE_NAME}_repo_interface.dart';
import '../../../../core/data/models/api_response.dart';

class ${CAP_FEATURE_NAME}Service implements ${CAP_FEATURE_NAME}ServiceInterface {
  final ${CAP_FEATURE_NAME}RepositoryInterface repository;

  ${CAP_FEATURE_NAME}Service({required this.repository});

  @override
  Future<ApiResponse> fetchData() async {
    return repository.fetchData();
  }
}
EOF

# Model file
cat <<EOF > $FEATURE_PATH/domain/models/model.dart
class ${CAP_FEATURE_NAME}Model {
  final int id;
  final String name;

  ${CAP_FEATURE_NAME}Model({required this.id, required this.name});
}
EOF

# Confirmation message
echo "Feature '$FEATURE_NAME' created successfully with default content! 🚀"
