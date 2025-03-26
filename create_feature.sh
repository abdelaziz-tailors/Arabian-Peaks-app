#!/bin/bash

FEATURE_NAME=$1

# Create the feature folder structure
mkdir -p lib/features/$FEATURE_NAME/{screens,widgets,domain/{models,domain,services},controller}

# Create necessary files
touch lib/features/$FEATURE_NAME/screens/${FEATURE_NAME}_screen.dart
touch lib/features/$FEATURE_NAME/widgets/.gitkeep
touch lib/features/$FEATURE_NAME/domain/models/model.dart
touch lib/features/$FEATURE_NAME/domain/domain/${FEATURE_NAME}_repo.dart
touch lib/features/$FEATURE_NAME/domain/domain/${FEATURE_NAME}_repo_interface.dart
touch lib/features/$FEATURE_NAME/domain/services/${FEATURE_NAME}_service.dart
touch lib/features/$FEATURE_NAME/domain/services/${FEATURE_NAME}_service_interface.dart
touch lib/features/$FEATURE_NAME/controller/${FEATURE_NAME}_controller.dart

# Add imports to each of the files

# Add import to _screen.dart
echo "import 'package:flutter/material.dart';" > lib/features/$FEATURE_NAME/screens/${FEATURE_NAME}_screen.dart

# Add import to _controller.dart
echo "import 'package:flutter/material.dart';" > lib/features/$FEATURE_NAME/controller/${FEATURE_NAME}_controller.dart
echo "import 'package:provider/provider.dart';" >> lib/features/$FEATURE_NAME/controller/${FEATURE_NAME}_controller.dart
echo "import 'package:your_project_name/features/$FEATURE_NAME/domain/services/${FEATURE_NAME}_service.dart';" >> lib/features/$FEATURE_NAME/controller/${FEATURE_NAME}_controller.dart

# Add imports to _repo_interface.dart
echo "import '../../../../data/models/api_response.dart';" > lib/features/$FEATURE_NAME/domain/domain/${FEATURE_NAME}_repo_interface.dart
echo "import '../../../../interfaces/repo_interface.dart';" >> lib/features/$FEATURE_NAME/domain/domain/${FEATURE_NAME}_repo_interface.dart

# Add imports to _repo.dart
echo "import 'package:your_project_name/features/$FEATURE_NAME/domain/domain/${FEATURE_NAME}_repo_interface.dart';" > lib/features/$FEATURE_NAME/domain/domain/${FEATURE_NAME}_repo.dart

# Add imports to _service.dart
echo "import 'package:your_project_name/features/$FEATURE_NAME/domain/domain/${FEATURE_NAME}_repo_interface.dart';" > lib/features/$FEATURE_NAME/domain/services/${FEATURE_NAME}_service.dart
echo "import 'package:your_project_name/features/$FEATURE_NAME/domain/services/${FEATURE_NAME}_service_interface.dart';" >> lib/features/$FEATURE_NAME/domain/services/${FEATURE_NAME}_service.dart

# Add imports to _service_interface.dart
echo "import '../../../../data/models/api_response.dart';" > lib/features/$FEATURE_NAME/domain/services/${FEATURE_NAME}_service_interface.dart

# Add a success message
echo "Feature '$FEATURE_NAME' created successfully! 🚀"
