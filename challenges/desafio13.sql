SELECT 'Até 30 anos' AS faixa_etaria, 
    COUNT(u.user_id) AS total_pessoas_usuarias,
    COUNT (song_id)
        FROM SpotifyClone.users AS u1
    WHERE age <= 30
    LEFT JOIN SpotifyClone.favorite_songs AS fav ON fav.user_id = u1.user_id
    UNION ALL
    SELECT 'Entre 31 e 60 anos' AS faixa_etaria, 
    COUNT (u.user_id) AS total_pessoas_usuarias,
    COUNT (song_id)
    FROM SpotifyClone.users AS u2
    WHERE age > 30 AND age <= 60
    LEFT JOIN SpotifyClone.favorite_songs AS fav ON fav.user_id = u2.user_id
    UNION ALL
    SELECT 'Maior de 60 anos' AS faixa_etaria, 
    COUNT(u.user_id) AS total_pessoas_usuarias,
    COUNT (song_id)
    FROM SpotifyClone.users AS u3
    WHERE age > 60
    LEFT JOIN SpotifyClone.favorite_songs AS fav ON fav.user_id = u3.user_id
    GROUP BY faixa_etaria;

