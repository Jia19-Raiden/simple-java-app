
#!/bin/bash

# Set the base directory (the location of the script)
BASE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Names of the Java project directories to be copied
PROJECT1="simple-java-app"
PROJECT2="basic-java-web-app"

# Check if the project directories exist
if [[ ! -d "$BASE_DIR/$PROJECT1" || ! -d "$BASE_DIR/$PROJECT2" ]]; then
  echo "Error: One or both project directories ($PROJECT1, $PROJECT2) are missing in $BASE_DIR"
  exit 1
fi

# Create user directories and subdirectories, then copy projects
for i in {1..15}; do
  USER_DIR="$BASE_DIR/user$i"
  mkdir -p "$USER_DIR/bitbucketprojects"
  mkdir -p "$USER_DIR/githubprojects"

  cp -r "$BASE_DIR/$PROJECT1" "$USER_DIR/bitbucketprojects/"
  cp -r "$BASE_DIR/$PROJECT2" "$USER_DIR/bitbucketprojects/"

  cp -r "$BASE_DIR/$PROJECT1" "$USER_DIR/githubprojects/"
  cp -r "$BASE_DIR/$PROJECT2" "$USER_DIR/githubprojects/"
done

echo "Directories created and projects copied successfully."

