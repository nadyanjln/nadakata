class Song {
  String songTitle;
  String songLyric;
  Song({required this.songTitle, required this.songLyric});
}

class Albums {
  String albumTitle;
  String artist;
  String albumCover;
  String releaseDate;
  List<Song> songs;

  Albums({
    required this.albumTitle,
    required this.artist,
    required this.albumCover,
    required this.releaseDate,
    required this.songs,
  });
}

class Artist {
  String artistName;
  String artistPicture;
  List<Albums> albums;

  Artist({
    required this.artistName,
    required this.artistPicture,
    required this.albums,
  });
}

// Data album
var albumsList = [
  Albums(
    albumTitle: 'Forget Your Plan',
    artist: 'Adhitia Sofyan',
    albumCover: 'images/album_cover/forget_your_plans.jpeg',
    releaseDate: 'Jan 12, 2010',
    songs: [
      Song(
        songTitle: 'Gaze',
        songLyric: """
Stay a while
I’m gazing the way you move from far
Never look back since then
I wont have to wander the woods again

Stay a while
I’m watching the story goes so far
Only a little while It seems
Fits right in to my head but then

Lights go down curtain falls
That’s how this story ends
As the day passes by
I knew that this gaze was long overdue

Stay a while still gazing the way you move from far
I’m taking it harder now I know
Shows coming to an end it seems

Stay a while I’m taking my final gaze you see
Gonna look back this time I will
wander the woods again my dear

Lights go down curtain falls
That’s how this story ends
As the day passes by
I knew that this gaze was long overdue

Night will fall you see the city glows again
You see the morning comes to soon
That’s how the circle goes around
Here and there always a story from somewhere
Always another line to say
No I won’t stay along this line
Of broken pieces lying somewhere

Stay a while
I’m gazing the way you move from far
Never look back since then yeah
Won't have to wander the woods again

Stay a while
I’m watching the story goes so far
Only a little while It seems
Fits right in to my head but then

Lights go down curtain falls
That’s how this story ends
As the day passes by
I knew that this gaze was long overdue
I'll do it all again
        """,
      ),
      Song(
        songTitle: 'Forget Jakarta',
        songLyric: """
I'm waiting in line to get to where you are
Hope floats up high along the way
I forget Jakarta
All the friendly faces in disguise
This time, I'm closing down this fairytale

And I put all my heart to get to where you are
And maybe, it's time to move away
I forget Jakarta
And all the empty promises will fall
This time, I'm gone to where this journey ends

But if you'll stay, I will stay
Even though the town's not what it used to be
And pieces of your life you try to recognize
All went down

I travel the world to get to where you are
Strangers I met along the way
You forget Jakarta
Leaving all the lunacy behind
This time, you give me back my sanity

Yeah, I'm still on my way to get to where you are
Try to let go the things I knew
We'll forget Jakarta
And promise that we'll never look behind
Tonight, we're gone to where this journey ends

And all the pictures that you try to loose
Will follow you behind like ghosts do
And all the lies you try to keep
Have fall behind to catch you even more

If you'll stay, then I'll will stay
Even though the town's not what it used to be
And pieces of your life you try to recognize
All went down

The line, you should stay, I will stay
Even though the town's not what it used to be
And pieces of your life you try to recognize
They all went-

Stay, then I will stay-ay-ay, hey
Even though the town's not what it used to be
And pieces of your life you try to recognize
All went down

I forget Jakarta, whoa-oh-oh
        """,
      ),
    ],
  ),
  Albums(
    albumTitle: 'Friends',
    artist: 'Mocca',
    albumCover: 'images/album_cover/Mocca_Friends.jpg',
    releaseDate: 'Sept 5, 2004',
    songs: [
      Song(
        songTitle: 'My Only One',
        songLyric: """
If anyone can fill my world with joy and happiness
And cast away all of my loneliness
Always there beside me when I am down
And never left my face with a frown

It’s you! Yes, it is you my friend who can make it all come true
It’s you! Yes, it is true a friend in need is a friend indeed

If anyone can fill my world with joy and happiness
And cast away all of my loneliness
Always there beside me when I am down
And never left my face with a frown

It’s you! Yes, it is you my friend who can make it all come true
It’s you! Yes, it is true a friend in need is a friend indeed

When you’re around I wrap my self in a pearly smile
When you’re around you light the bulb inside my head
When you’re around I wrap my self in a pearly smile
When you’re around I dance and sway and kiss the ground

If anyone can fill my world with joy and happiness
And cast away all of my loneliness
Always there beside me when I am down
And never left my face with a frown

It’s you! Yes, it is you my friend who can make it all come true
It’s you! Yes, it is true a friend in need is a friend indeed

When you’re around I wrap my self in a pearly smile
When you’re around you light the bulb inside my head
When you’re around I wrap my self in a pearly smile
When you’re around I laugh and sing out strong and loud
        """,
      ),
    ],
  ),
  Albums(
    albumTitle: '0.1 flaws and all',
    artist: 'wave to earth',
    albumCover: 'images/album_cover/wte_surf.jpeg',
    releaseDate: 'Apr 20, 2023',
    songs: [
      Song(
        songTitle: 'Sunny Days',
        songLyric: """
Yeah, I've been waitin' for this day, and, yeah
The way I'm walkin' hand in hand with you, yeah
Just like all the sunlight is watch over me, baby
Yes, my heart it's full of your smile, yeah
I'll give it to you
When I collect even the love in the air, yeah

The beautiful scenery of the streets
The chirpin' of birds is nothin' without you
I'm nothin' without you, ooh
Yeah, I'm nothin' without you, oh

We melt this love and recreate it
As we imagine it
That's how we make sunny days, yeah
'Cause you're always mysterious to me

You are my golden age
Everything shines so bright
That my eyes go blind
Our youth never ages here

We melt this love and recreate it
As we imagine it
That's how we make sunny days, yeah
'Cause you're always mysterious to me

We melt this love and recreate it
As we imagine it
That's how we make sunny days, yeah
'Cause you're always mysterious to me
        """,
      ),
    ],
  ),
  Albums(
    albumTitle: 'The Book of Us: Entropy',
    artist: 'Day6',
    albumCover: 'images/album_cover/day6_entropy.png',
    releaseDate: 'Oct 22, 2019',
    songs: [
      Song(
        songTitle: 'Sweet Chaos',
        songLyric: """
Na-na-na, na-na-na-na, na-na-na, na-na-na-na
Na-na-na, na-na-na-na, na-na-na, na-na-na-na

내가 살아왔던
세상이 너로 인해
뒤집어져 뒤바뀌어
Right is left, left is right
나만의 모래성
너란 파도를 맞고
무너지기 시작해
나 어떡해? Help me

너 때문에 I'm losing control

It's a sweet chaos
니가 등장하면서부터
내 삶과 꿈, 미래, 그 모든 게 바뀌어
근데 기다려져 내일이
변해가는 매일이 좋아
미칠 정도야

It's a sweet chaos
너를 알아가면 갈수록
내 취향과 패턴, 그 모든 게 바뀌어
그런 나를 보면 maybe
바보 같아 보일지 몰라
그래도 좋아
It's a sweet chaos

모든 게 불안해
But I like

바쁜 거리 속의 사람들 발걸음처럼 계속
정신없이 얽히고설킨 채 복잡한 머리
자꾸 틀어지는 과거의 내가 쌓아온 계획
망가지는 그 공간을 네가 메우고 있어
무질서, 그 안에서 꽃이 피어나

It's a sweet chaos
니가 등장하면서부터
내 삶과 꿈, 미래, 그 모든 게 바뀌어
근데 기다려져 내일이
변해가는 매일이 좋아
미칠 정도야 sweet chaos

내 안의 나침반은 지금
정신없이 돌아가지만
너의 미소 잠깐이면 난
다 괜찮아져

It's a sweet chaos
니가 등장하면서부터
내 삶과 꿈, 미래, 그 모든 게 바뀌어
근데 기다려져 내일이
변해가는 매일이 좋아
미칠 정도야

It's a sweet chaos
너를 알아가면 갈수록
내 취향과 패턴, 그 모든 게 바뀌어
그런 나를 보면 maybe
바보 같아 보일지 몰라
그래도 좋아
It's a sweet chaos

모든 게 불안해
But I like
        """,
      ),
    ],
  ),
  Albums(
    albumTitle: 'Reality Club Presents…',
    artist: 'Reality Club',
    albumCover: 'images/album_cover/wte_1.png',
    releaseDate: 'May 26, 2023',
    songs: [
      Song(
        songTitle: 'I Wish I Was Your Joke',
        songLyric: """
Exercisin' in the midnight zone
Under the twilight we will find a home
A roof and walls upon a starry sky where we'll reside
And sparks will fly

Start to talk and then your diction slips
Miss the punchline, you could use a script
You're laughing at yourself and so is everybody else
Left in this place

Well the faster that you come
The sooner that you leave
I must be going down
'Cause I can hardly breathe

I wish I was your joke
Passed around in sordid bars
When you can't drive your car anymore
You'll keep me in your back pocket
Use me then you'll ignore it
I don't mind

Use me once in May and then in June
Once a month, well I don't mind that tune
Explore your expectations, baby, more is what you seek
And what you'll find

Well the faster that you come
The sooner that you leave
I must be going down
'Cause I can hardly breathe

I wish I was your joke
Passed around in sordid bars
When you can't drive your car anymore
You'll keep me in your back pocket
Use me then you'll ignore it

I don't mind at all, I'll be your late night call
Wait for your heart to fall, I'm your lover boy, baby doll
Well this striking inclination, my desire for your affection's got me
Sprung

Well the faster that you come
The sooner that you leave
I must be going down
'Cause I can hardly breathe
You'll keep me in your back pocket
Use me then you'll ignore it
I don't mind
        """,
      ),
    ],
  ),
];

// Data artist yang memuat album dari albumsList
var artistsList = [
  Artist(
    artistName: 'Day6',
    artistPicture: 'images/artist/day6.jpg',
    albums: albumsList.where((a) => a.artist == 'Day6').toList(),
  ),
  Artist(
    artistName: 'Reality Club',
    artistPicture: 'images/artist/realityclub.jpg',
    albums: albumsList.where((a) => a.artist == 'Reality Club').toList(),
  ),
  Artist(
    artistName: 'wave to earth',
    artistPicture: 'images/artist/wavetoearth.jpg',
    albums: albumsList.where((a) => a.artist == 'wave to earth').toList(),
  ),
  Artist(
    artistName: 'Adhitia Sofyan',
    artistPicture: 'images/artist/adhitya_sofyan.jpeg',
    albums: albumsList.where((a) => a.artist == 'Adhitia Sofyan').toList(),
  ),
  Artist(
    artistName: 'Mocca',
    artistPicture: 'images/artist/mocca.jpg',
    albums: albumsList.where((a) => a.artist == 'Mocca').toList(),
  ),
];
