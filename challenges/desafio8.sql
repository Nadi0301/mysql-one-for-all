select art.name as "artista", alb.name as "album" from SpotifyClone.artists art
INNER JOIN SpotifyClone.albums alb
ON art.artist_id = alb.artist_id
where art.name = 'Elis Regina'
ORDER BY alb.name;