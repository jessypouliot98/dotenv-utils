function compact_video() {
  # Check if the input file is provided
  if [ -z "$1" ]; then
    echo "Usage: compact_video <input_file> [output_file]"
    return 1
  fi

  # Set input and output file names
  input_file="$1"
  output_file="${2:-${input_file%.*}_compact.mp4}"

  # Use ffmpeg to compress the video
  ffmpeg -i "$input_file" -vcodec libx264 -crf 28 -preset slow -movflags +faststart "$output_file"

  # Check if the command was successful
  if [ $? -eq 0 ]; then
    echo "Video compressed successfully: $output_file"
  else
    echo "Error compressing video."
    return 1
  fi
}
