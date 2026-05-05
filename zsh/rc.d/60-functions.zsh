# Recursively copy a directory (rsync version)
# Example: syncdir /path/to/source /path/to/target
function syncdir {
	if [[ $# -ne 2 ]]; then
		echo "Usage: syncdir <source_dir> <target_dir>"
		return 1
	fi

	local src="$1"
	local dst="$2"

	if [[ ! -d "$src" ]]; then
		echo "Error: Source directory '$src' does not exist."
		return 1
	fi

	if [[ ! -d "$dst" ]]; then
		echo "Error: Target directory '$dst' does not exist."
		return 1
	fi

	echo "Source: $src"
	echo "Target: $dst"
	echo -n "Sync all files from source to target? [y/N]: "
	read -r confirm
	if [[ "$confirm" =~ ^[Yy]$ ]]; then
		rsync -av "$src/" "$dst/"
		echo "Sync completed."
	else
		echo "Cancelled."
	fi
}

# Recursively copy a directory (cp version)
# Example: cpmerge /path/to/source /path/to/target
function cpmerge {
	if [[ $# -ne 2 ]]; then
		echo "Usage: cpmerge <source_dir> <target_dir>"
		return 1
	fi

	local src="$1"
	local dst="$2"

	if [[ ! -d "$src" ]]; then
		echo "Error: Source directory '$src' does not exist."
		return 1
	fi

	if [[ ! -d "$dst" ]]; then
		echo "Error: Target directory '$dst' does not exist."
		return 1
	fi

	echo "Source: $src"
	echo "Target: $dst"
	echo -n "Copy all files from source to target? [y/N]: "
	read -r confirm
	if [[ "$confirm" =~ ^[Yy]$ ]]; then
		cp -R "$src/". "$dst/"
		echo "Copy completed."
	else
		echo "Cancelled."
	fi
}
