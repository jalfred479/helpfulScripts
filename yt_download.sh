api_key=$(<api_key)

channel=$(<channel.json)
# channel=$(curl -G \
#     -H "X-goog-api-key: $api_key" \
#     -d "part=contentDetails" \
#     -d "forHandle=@questionmark90909" \
#     --http1.1 \
#     "https://www.googleapis.com/youtube/v3/channels")

playlistId=$(echo $channel | jq -r ".items[0].contentDetails.relatedPlaylists.uploads")

echo $playlistId

videos=$(<playlist.json)
# videos=$(curl -G \
#     -H "X-goog-api-key: $api_key" \
#     -d "part=contentDetails" \
#     -d "playlistId=$playlistId" \
#     "https://www.googleapis.com/youtube/v3/playlistItems")

echo $videos | jq -r ".items[].contentDetails.videoId"

# yt-dlp
