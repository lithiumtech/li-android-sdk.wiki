if [ $# -eq 0 ]
  then
    echo "ERROR: No branch specified"
    exit 1
fi

(gollum --ref $1 --css --base-path android-sdk-wiki &) > /dev/null 2>&1
