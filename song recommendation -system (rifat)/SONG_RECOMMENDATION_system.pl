/*******************************************************************************
✨ MODERN SONG RECOMMENDATION System ✨

Name: Tanvir Rahan Rifat

█▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀█
█                                                                           █
█  A sophisticated music recommendation system with semantic understanding  █
█  Features:                                                               █
█  - Mood-based discovery engine                                           █
█  - Emotional state mapping                                              █
█  - Artist/song relationship graph                                       █
█  - Clean, type-safe interfaces                                          █
█                                                                           █
█▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄█
*******************************************************************************/

/*=============================== CORE DATABASE ===============================*/

/* ---------------------------------------------------------------------
   1. SONG DATABASE
   Fact format: song(Name, Mood)
   --------------------------------------------------------------------- */
song(shape_of_you, happy).
song(sugar, happy).
song(perfect, romantic).
song(girls_like_you, romantic).
song(faded, sad).
song(happier, emotional).
song(friends, fun).
song(cheap_thrills, party).
song(on_my_way, energetic).
song(power, energetic).
song(hall_of_fame, motivational).
song(unstoppable, motivational).

/* ---------------------------------------------------------------------
   3. FEELING TO MOOD MAPPING
   Fact format: feel(Feeling, Mood)
   --------------------------------------------------------------------- */

feel(sad, sad).
feel(happy, happy).
feel(love, romantic).
feel(cry, emotional).
feel(fun, fun).
feel(hype, party).
feel(power, energetic).
feel(strong, motivational).

/* ---------------------------------------------------------------------
   4. ARTIST DATABASE
   Fact format: artist(Song, Artist)
   --------------------------------------------------------------------- */
artist(shape_of_you, ed_sheeran).
artist(sugar, maroon_5).
artist(perfect, ed_sheeran).
artist(girls_like_you, maroon_5).
artist(faded, alan_walker).
artist(happier, marshmello).
artist(friends, marshmello).
artist(cheap_thrills, sia).
artist(on_my_way, alan_walker).
artist(power, kanye_west).
artist(hall_of_fame, the_script).
artist(unstoppable, sia).

/*=========================== QUERY INTERFACE ================================*/

% Rule 1: Get one song by mood
find_songs(Mood, Song) :-
    song(Song, Mood).

% Rule 2: List all moods available
all_moods(MoodList) :-
    findall(Mood, song(_, Mood), RawMoods),
    sort(RawMoods, MoodList).

% Rule 3: Get all songs list of a mood
all_songs(Mood, TrackList) :-
    findall(Track, song(Track, Mood), TrackList).

% Rule 4: Get songs by feeling
find_feel_songs(Feeling, TrackList) :-
    feel(Feeling, Mood),
    all_songs(Mood, TrackList).

/*=========================== ARTIST SERVICES ================================*/

% Rule 5: Get all songs by an artist
find_artist_songs(Artist, Discography) :-
    findall(Track, artist(Track, Artist), Discography).

% Rule 6: Get the artist of a song
find_artist(Track, Creator) :-
    artist(Track, Creator).

