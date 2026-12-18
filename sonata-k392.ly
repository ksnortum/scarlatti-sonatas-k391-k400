%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.26"
\include "globals.ily"

\header { 
  title  = "Sonata in B♭ major"
  opus   = "K.392"
  source = "https://s9.imslp.org/files/imglnks/usimg/9/9a/IMSLP914416-PMLP537608-E4487_1-5-Scarlatti_-_Keyboard_Sonatas,_L.246-258.pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 1.5) (0 . 2))
                      ) \etc
slurShapeB = \shape #'((0 . 0) (0 . 1) (1 . 1) (0 . -1)) \etc
slurShapeC = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . -2) (0 . -2.5))
                      ) \etc
slurShapeD = \shape #'((0 . -0.5) (0 . 0) (0 . 0) (0 . -0.5)) \etc
slurShapeE = \shape #'(
                        ((0 . -1.5) (0 . 1) (0 . 1) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeF = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeG = \shape #'((0 . 0) (0 . 0) (0 . 0) (0 . -1)) \etc
slurShapeH = \shape #'((0 . -1.5) (0 . 0) (0 . 0) (0 . -0.5)) \etc
slurShapeI = \shape #'((0.5 . 0) (0 . 0.5) (0 . 1) (0 . -1)) \etc
slurShapeJ = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 3) (0.3 . 2) (0 . 1) (0 . 0))
                      ) \etc
slurShapeK = \shape #'((0 . -0.5) (0 . 0.25) (0 . 0.25) (0 . -0.5)) \etc
slurShapeL = \shape #'((0 . -0.5) (0 . 0.25) (0 . 0.25) (0 . -0.5)) \etc
slurShapeM = \shape #'(
                        ((0 . -1) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeN = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeO = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeP = \shape #'(
                        ((0 . 0) (0 . 0.5) (1 . 1) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeQ = \shape #'((0 . 0) (0 . 0.5) (1 . 1) (0 . 0)) \etc
slurShapeR = \shape #'((0 . 0) (0 . 0.5) (1 . 1) (0 . 0)) \etc
slurShapeS = \shape #'(
                        ((0 . 0) (0 . 0.5) (1 . 1) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeT = \shape #'((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0)) \etc
slurShapeU = \shape #'(
                        ((0 . -0.25) (0 . 0.5) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeV = \shape #'((0 . 1.5) (0 . -0.5) (0 . -0.5) (0 . 0.5)) \etc
slurShapeW = \shape #'(
                        ((0 . 0) (0 . 1) (0 . 1) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeX = \shape #'((0 . -0.5) (0 . 0.25) (0 . 0.25) (0 . -0.5)) \etc
slurShapeY = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeZ = \shape #'((0 . -0.5) (0 . 0.5) (0 . 0.5) (0 . -0.5)) \etc
slurShapeAA = \shape #'((0 . -0.5) (0 . 0.5) (0 . 0.5) (0 . -0.5)) \etc
slurShapeAB = \shape #'((0 . -0.5) (0 . 0.5) (0 . 0.5) (0 . -0.5)) \etc
slurShapeAC = \shape #'((0 . -1) (0 . 1) (0 . 0) (0 . -0.5)) \etc
slurShapeAD = \shape #'((0 . 0) (-0.5 . 1) (0 . 0) (0 . 0)) \etc
slurShapeAE = \shape #'((0 . 0) (0 . -0.5) (0 . -0.5) (0 . 0)) \etc

%
% Music
%

global = {
  \time 2/2
  \key bf \major
}

rightHand = \relative {
  \global
  \repeat volta 2 {
    bf''2\prall f\prall |
    d2\prall bf\prall |
    f4 b-. c2~ |
    c4 cs-. d2(~ |
    d8 ef f g  f ef d c! |
    bf4-.) b-. c2~ |
    c4 cs-. d2-\slurShapeB (~ |
    d8 ef f g  f ef d c! |
    
    \barNumberCheck 9
    d8 bf' bf,) bf-.  \osp #'(0 . -1.5) bf( a g f |
    g8 g' f ef  d c bf a) |
    d8( bf' bf,) bf-.  bf( a g f |
    g8 g' f ef  d c bf a |
    bf8-.) r r4 r2 |
    r4 g'2( f8 ef |
    d4) r r2 |
    r4 g2-\slurShapeF ( f8 ef |
    
    \barNumberCheck 17
    d4) f-. \appoggiatura { ef8 } d4( c8 bf |
    a2) bf4.-\slurShapeG (\trill a16 bf |
    c4-.) \grace { d16( ef } f4-.) d( c8 bf) |
    \appoggiatura { bf8 } a2 bf4.(\trill a16 bf) |
    \appoggiatura { bf4 } c2 r4 f-. |
    \acciaccatura { g8 } f( e f4) \acciaccatura { g8 } f( e f4) |
    \acciaccatura { g8 } f( e f4) \acciaccatura { g8 } f( e f4) |
    \acciaccatura { g8 } f( e f4) r f-. |
    
    \barNumberCheck 25
    \acciaccatura { g8 } f( e f4) \acciaccatura { g8 } f( e f4) |
    \acciaccatura { g8 } f( e f4) \acciaccatura { g8 } f( e f4) |
    \acciaccatura { g8 } f( e f4) r f-. |
    \acciaccatura { g8 } f( e f4) \acciaccatura { g8 } f( e f4) |
    \acciaccatura { g8 } f( e f4) \acciaccatura { g8 } f( e f4) |
    f8( g a4  g8 f e d) |
    \appoggiatura { d8 } cs2 d4.-\slurShapeI (\trill ^\trillNatural cs16 d |
    e8 a a,) a-.  a-\slurShapeJ ( g f e |
    
    \barNumberCheck 33
    f8 a') a,-. a-.  a( g f e |
    f4-.) a'-. d,2-> |
    r4 d'-. d,2-> |
    r4 d2-> g4->(~ |
    g8 e f g  a d, g e |
    f8 a d f,  e a d, cs |
    \addStaccato {
      d4) d d d |
      d4 d d d |
      
      \barNumberCheck 41
      d4 d d d |
      d4 d d d |
      d4 d d d |
      d4 d d d |
      d4 d d d |
      d4 d d d |
      d4 d' d, d' |
    }
    cs8( bf a g)  g( f e d |
    
    \barNumberCheck 49
    e8 g f e  f a d, cs |
    d4-.) d-. d-. d-. |
    d4-. f-. \acciaccatura { e8 } d4-. f-. |
    d4-. d-. d-. d-. |
    d4-. f-. \acciaccatura { e8 } d4-. f-. |
    d4-. d-. d-. d-. |
    d4-. f-. \acciaccatura { ef!8 } d4-. f-. |
    d4-. d-. d-. d-. |
    
    \barNumberCheck 57
    d4-. f-. \acciaccatura { e8 } d4-. f-. |
    d4-. d'-. d,-. d'-. |
    cs8( bf a g)  g-\slurShapeN ( f e d |
    e8 g f e  f a d, cs |
    \osp #'(-0.5 . -0.5) d8)( a' d, a  bf g' bf, g |
    a8 f' e g,  \stemDown f d' e, cs') |
    \osp #'(-1 . -1) d8( a' d, a  bf g' bf, g |
    a8 f' e g,  f d' e, cs' |
    
    \barNumberCheck 65
    d1) |
  }
  \repeat volta 2 {
    \stemNeutral d8-. fs,( g a  bf c d ef |
    d8) fs,( g a  bf c d ef |
    d8) fs,( g a  bf c d c |
    bf4) a8(\prall g) a2 |
    r8 b-\slurShapeP ( c d  ef f g af |
    g8) b,-\slurShapeQ ( c d  ef f g af |
    g8) b,( c d  ef f g f |
    
    \barNumberCheck 73
    ef4) d8(\prall c) d2 |
    r8 bf!-\slurShapeR ( c d  ef f g af |
    g8) bf,-\slurShapeS ( c d  ef f g af |
    g8) bf,-\slurShapeR ( c d  ef f g af |
    g4) f8(\prall ef) f2~ |
    f4 c'( af f |
    e4) bf'( bf,) df( |
    c4) g'( g,) bf( |
    
    \barNumberCheck 81
    af8 c b2 c4) |
    << 
      { 
        \voiceOne g'1~ |
        g8 bf( 
      } 
      \new Voice {
        \voiceFour \osp #'(-2 . -2) g,4( af bf! c |
        df4)
      } 
    >>
    \oneVoice e2) \grace { f16( } f8)(\trill e16 f) |
    \appoggiatura { f8 } g2 r4 g-. |
    \acciaccatura { a8 } g( fs g4) r g-. |
    \acciaccatura { a8 } g( fs g4) \acciaccatura { c!8 } bf( a g4) |
    \acciaccatura { g8 } fs( ef d4) \acciaccatura { d8 } c( bf a4) |
    fs4( g2) g4 |
    
    \barNumberCheck 89
    g'4( e2 bf4) |
    \grace { c16( } bf4)-\slurShapeT (\trill a4) c'2-\slurShapeU (~ |
    c8 bf a g  f ef d c |
    d8 ef f ef  d c bf a |
    g8 f ef d  c bf a g |
    f2)-\tag layout \prallprall -\tag midi \prall r4 f'-.( |
    f4-. f-. f-. f-. |
    f4-.) a-\slurShapeV _\( bf c |
    
    \barNumberCheck 97
    << 
      { \voiceFour \grace { df16( } df2)\trill df8 c df4\) | } 
      \new Voice { \grace { s16 } \voiceOne bf'1 | } 
    >>
    \oneVoice <c, a'>4( f) f,-.( f-. |
    f4-. f-. f-. f-. |
    f4-.) a-\slurShapeV _\( bf c |
    << 
      { \voiceFour \grace { df16( } df2)\trill df8 c df4\) | } 
      \new Voice { \grace { s16 } \voiceOne bf'1 | } 
    >>
    << 
      { \voiceOne c8-\slurShapeW ( bf a g } 
      \new Voice { \voiceFour c,2 } 
    >>
    \oneVoice f8 ef d! c |
    d'8 c bf a  g f ef d |
    c8 g' f ef  d c bf a) |
    
    \barNumberCheck 105
    bf8-\slurShapeX ( bf' bf,) bf-. \osp #'(0 . -1.5) bf( a g f |
    g8 g' f ef  d c bf a) |
    bf8-\slurShapeX ( bf' bf,) bf-.  bf-\slurShapeY ( a g f |
    g8 g' f ef  d c bf a |
    bf4-.) bf-. bf-. bf-. |
    bf4( bf') bf,-. bf-. |
    bf4( bf') bf,-. bf-. |
    << 
      { 
        \voiceOne ef1( |
        
        \barNumberCheck 113
        \oneVoice <bf d>8)
      } 
      \new Voice {
        \voiceFour g2( a |
        
        \barNumberCheck 113
        \hideNoteHead bf8)
      } 
    >>
    g'8( f ef  d c bf a |
    g8 g' f ef  d c bf a |
    bf8) f'_( ef g,  f d' c ef, |
    d8 a' bf c  f, ef d c |
    bf8) \osp #'(1 . 0) f''( ef g,  f d' c ef, |
    d8 a' bf c  f, ef d c |
    bf1)-\tag layout \prallprall -\tag midi \prall |
  }
}

leftHand = \relative {
  \global
  \clef bass
  \repeat volta 2 {
    R1*2 |
    f'2(~ f8 ef d c |
    bf!2~ bf8 a g f |
    ef2 f |
    bf4-.) f'4-\slurShapeA (~  f8 ef d c |
    bf!2~ bf8 a g f |
    ef2 f |
    
    \barNumberCheck 9
    bf,2)-\slurShapeC _( d |
    ef2 f |
    bf,2 d |
    ef2 f) |
    bf8-\slurShapeD ( bf' bf,) bf-.  bf( a' g fs) |
    \osp #'(-1 . -0.5) g,8( g' f! ef  d c bf a |
    bf8 bf' bf,) bf-.  bf( a' g fs) |
    g,8-\slurShapeE ( g' f! ef  d c bf a |
    
    \barNumberCheck 17
    bf2) r4 bf( |
    c4 ef d bf |
    f2)  r4 bf( |
    c4 ef d bf |
    f2 f,) |
    r4 \clef treble f''( af g |
    f4 ef df c |
    bf2) r |
    
    \barNumberCheck 25
    r4 f'( af g |
    f4 ef d! c |
    b2) r |
    r4 \osp #'(0 . -2.5) f'-\slurShapeAE _( a! g |
    f4 e d cs |
    d2 \clef bass g, |
    << 
      { \voiceTwo a2 bf | } 
      \new Voice { \voiceThree a4-\slurShapeH ( a'2 g4) | } 
    >>
    \oneVoice a,2) r4 cs( |
    
    \barNumberCheck 33
    d4-.) a-. r a-. |
    d,8-\slurShapeK ( d' d,) d-.  d( c' bf a) |
    bf,8-\slurShapeL ( bf' bf,) bf-.  \osp #'(-1 . -1) bf( a' g fs |
    g8 a bf a  g f! e d |
    cs8 b a g  f4-.) g-. |
    a2 a |
    r4 d'( f ef! |
    d4 c b af |
    
    \barNumberCheck 41
    g4) d'( f ef |
    d4 c b af |
    g4) d'( f ef |
    d4 c bf! a |
    bf4) \osp #'(-0.5 . 0) d( f e |
    d4 c b a |
    <gs d' e>4-.) q-. q-. q-. |
    << 
      { \voiceTwo a4( cs } 
      \new Voice { \voiceThree e2  } 
    >>
    \oneVoice d4 f, |
    
    \barNumberCheck 49
    g4) g( a-.) a,-. |
    r4 d'( f ef! |
    d4 c b af |
    g4) d'( f ef! |
    d4 c b af |
    g4) d'-\slurShapeM ( f ef! |
    d4 c bf! a |
    bf4) \osp #'(-0.5 . 0) d( f e |
    
    \barNumberCheck 57
    d4 c b a |
    <gs d' e>4-.) q-. q-. q-. |
    << 
      { \voiceTwo a4( cs } 
      \new Voice { \voiceThree e2  } 
    >>
    \oneVoice d4 f, |
    g4) g-\slurShapeO ( a a, |
    d4) f( g e |
    f4 g a a, |
    d4) f( g e |
    f4 g a) a,-. |
    
    \barNumberCheck 65
    d,1-> |
  }
  \repeat volta 2 {
    d'8-. ef'( d c  bf a g fs |
    g8) ef'( d c  bf a g fs |
    g8) ef'( d c  bf a g fs |
    g4-.) d,4-. d2 |
    r8 af'''( g f  ef d c b |
    c8) af'( g f  ef d c b |
    c8) af'( g f  ef d c b |
    
    \barNumberCheck 73
    c4-.) g,-. g2 |
    r8 af''( g f  ef d c bf! |
    ef) af( g f  ef d c bf |
    ef) af( g f  ef d c bf |
    ef4) <bf f'>-.( q-. q-.) |
    \addStaccato {
      <af f'>4( q q q) |
      <g e'>4( q) <f df'>( q) |
      <e c'>4( q q q) |
      
      \barNumberCheck 81
      <f c'>4( q q q) |
      <ef! c'>4( q q q) |
      <df bf'>4( q q q) |
      <c bf'>4( q q q) |
      <cs bf'>4( q q q) |
      <cs g' bf>4( q q q) |
      <d a'>4( q q q) |
      <ef c'>4( q q q) |
      
      \barNumberCheck 89
      <e c'>4( q q q) |
      <f c'>4( q q q) |
      <a, f'>4( q q q) |
      <bf f'>4( q q q) |
    }
    ef,2_( ef' |
    f,2) r |
    f'4-. <f bf>( <f a>) <f df'>( |
    <f c'>4) <f ef'>( <f df'> <f c'> |
    
    \barNumberCheck 97
    <e bf'>4-. q-. q-. q-. |
    <f c'>2) r |
    f4-. <f bf>( <f a>) <f df'>( |
    <f c'>4) <f ef'>( <f df'> <f c'> |
    \addStaccato {
      <e bf'>4 q q q) |
      <ef! c'>4( q q q) |
      <d bf'>4( q q q) |
    }
    << 
      { \voiceTwo ef4 ef( } 
      \new Voice { \voiceThree bf'2 } 
    >>
    \oneVoice f4) f,-. |
    
    \barNumberCheck 105
    bf2. d4( |
    ef4) ef( f) f,-. |
    bf2. d4( |
    ef4) ef( f) f,-. |
    bf'8-\slurShapeZ ( bf' bf,) bf-.  bf( a' g fs) |
    g,8-\slurShapeAA ( g' g,) g-.  g-\slurShapeAD ( f'! ef d) |
    ef,-\slurShapeAB ( ef' ef,) ef-.  ef-\slurShapeAC ( d' c b |
    c8 bf! a g  f ef d c |
    
    \barNumberCheck 113
    bf2.) d4( |
    ef4) \osp #'(-1 . 0) ef( f-.) f,-. |
    \osp #'(0.5 . 0) bf2._( c4 |
    d4 ef f-.) f,-. |
    \osp #'(0.5 . 0) bf2._( c4 |
    d4 ef f-.) f,-. |
    bf1-> |
  }
}

dynamics = {
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    s1-\tweak Y-offset #-2 \f |
    s1 |
    s4 s2.\p |
    s1\cresc |
    s1\f |
    s4 s2.\p |
    s1-\tweak Y-offset #0.5 \cresc |
    s1 |
    
    \barNumberCheck 9
    s1\f |
    s1 |
    s1\p |
    s1-\tweak extra-offset #'(0 . -1.5) \cresc |
    s1-\tweak extra-offset #'(0 . 0.5) \f |
    s1*3 |
    
    \barNumberCheck 17
    s4 s2.\p |
    s2 s\< |
    s1\! |
    s2 s\< |
    s2\> s4\! s\mf |
    s1*2 |
    s2. s4\p |
    
    \barNumberCheck 25
    s1*2 |
    s2. s4\mf |
    \override DynamicLineSpanner.Y-offset = #-5
    s4 s2.\cresc |
    s1 |
    s1\f |
    s1*2 |
    
    \barNumberCheck 33
    s1*6 |
    s4 s2.\tweak extra-offset #'(0 . 0.5) \p |
    s1 |
    
    \barNumberCheck 41
    s1*2 |
    s4 s2.-\tweak Y-offset #1 \cresc |
    s1*3 |
    s1\tweak extra-offset #'(0 . 0.5) \mf |
    s1 |
    
    \barNumberCheck 49
    s1 |
    s4 s2.\tweak extra-offset #'(0 . 1) \p |
    s1*3 |
    s4 s2.-\tweak Y-offset #1 \cresc |
    s1*2 |
    
    \barNumberCheck 57
    s1 |
    s1\tweak extra-offset #'(0 . 0.5) \f |
    s1*6 |
    
    \barNumberCheck 65
    s1 |
  }
  \repeat volta 2 {
    s8\f s2..\p |
    s1\cresc |
    s1 |
    s1\f |
    s8 s2..-\tweak Y-offset #0.5 \p |
    s1\cresc |
    s1 |
    
    \barNumberCheck 73
    s1\f |
    s8 s2..\p |
    s1\cresc |
    s1 |
    \override DynamicLineSpanner.Y-offset = #0.5
    s4\f s2.\mf |
    s1*3 |
    
    \barNumberCheck 81
    s1*3 |
    s2. s4\p |
    s2. s4\mf |
    s1*3 |
    
    \barNumberCheck 89
    s1*5 |
    s2. s4\p |
    s1\cresc |
    s1 |
    
    \barNumberCheck 97
    s1\f |
    s2\> s\p |
    s1\cresc |
    s1 |
    s1\f |
    s1*3 |
    
    \barNumberCheck 105
    s1*2 |
    \override DynamicLineSpanner.Y-offset = #-0.5
    s1\p |
    s1\cresc |
    s1\f |
    s1*3 |
    
    \barNumberCheck 113
    s1*7 |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Allegro" 2 = 104
    s1*56 |
    
    \barNumberCheck 57
    s1*7 |
    \set Score.tempoHideNote = ##t
    s4 \tempo 2 = 96 s \tempo 2 = 88 s \tempo 2 = 80 s |
    
    \barNumberCheck 65
    \tempo 2 = 72 s1 |
  }
  \repeat volta 2 {
    \tempo 2 = 104
    s1*7 |
    
    \barNumberCheck 73
    s1*40 |
    
    \barNumberCheck 113
    s1*5 |
    \tag layout { s1*2 | }
    \tag midi {
      \alternative {
        {
          s4 \tempo 2 = 96 s \tempo 2 = 88 s \tempo 2 = 80 s |
          \tempo 2 = 72 s1 |
        }
        {
          s4 \tempo 2 = 92 s \tempo 2 = 80 s \tempo 2 = 69 s |
          \tempo 2 = 60 s1 |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s1*6 \break
  s1*5 \break
  s1*5 \break
  s1*6 \break
  \grace { s8 } s1*5 \pageBreak
  
  % page 2
  \grace { s8 } s1*5 \break
  s1*5 \break
  s1*6 \break
  s1*6 \break
  s1*6 \break
  s1*5 \pageBreak
  
  % page 3
  s1*5 \break
  s1*5 \break
  s1*5 \break
  s1*6 \break
  s1*5 \break
  \grace { s8 } s1*5 \pageBreak
  
  % page 4
  s1*6 \break
  s1*6 \break
  s1*5 \break
  s1*5 \break
}

\score {
  \keepWithTag layout  
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = 
      #'((basic-distance . 9)
         (padding . 1))
  } <<
    \new Staff = "upper" \rightHand
    \new Dynamics \dynamics
    \new Staff = "lower" \leftHand
    \new Dynamics \tempi
    \new Devnull \forceBreaks
  >>
  \layout {}
}

\include "articulate.ly"

\score {
  \keepWithTag midi
  \articulate <<
    \new Staff = "upper" << \rightHand \dynamics \tempi >>
    \new Staff = "lower" << \leftHand \dynamics \tempi >>
  >>
  \midi {}
}
