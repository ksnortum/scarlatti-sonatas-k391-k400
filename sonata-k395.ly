%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.26"
\include "globals.ily"
\include "initial-clef-engraver.ily"

\header { 
  title  = "Sonata in E major"
  opus   = "K.395"
  source = "https://s9.imslp.org/files/imglnks/usimg/e/e2/IMSLP914419-PMLP538074-E4445_3-6-Scarlatti_-_Keyboard_Sonatas,_L.064-084.pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . -1) (0 . 1))
                      ) \etc
slurShapeB = \shape #'(
                        ((0 . 0) (0 . 0) (3 . 0) (3 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeC = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeD = \shape #'((0 . 0.3) (0 . 0.3) (0 . 0) (0 . 0)) \etc
slurShapeE = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeF = \shape #'((0 . 0.3) (0 . 0.3) (0 . 0) (0 . 0)) \etc
slurShapeG = \shape #'((0 . -0.3) (0 . -0.3) (0 . 0) (0 . 0)) \etc

%
% Music
%

global = {
  \time 3/8
  \key e \major
}

rightHand = \relative {
  \global
  \repeat volta 2 {
    b''4. |
    b4. |
    cs4. |
    cs4. |
    cs4. |
    cs4. |
    a4. |
    a4.(~ |
    
    \barNumberCheck 9
    a16 gs fs e ds cs |
    b16 a gs fs e ds |
    e16 fs gs a b cs |
    ds16 e b a gs fs |
    e4.)-\tag layout \prallprall -\tag midi \prall |
    gs'4.-\tag layout \prallprall -\tag midi \prall |
    gs4.(-\tag layout \prallprall -\tag midi \prall |
    as8-.) b-. cs-. |
    
    \barNumberCheck 17
    \grace { cs16( } b4.)-\tag layout \prallprall -\tag midi \prall |
    fs4.-\tag layout \prallprall -\tag midi \prall |
    fs4.(-\tag layout \prallprall -\tag midi \prall |
    gs8-.) a-. b-. |
    \grace { b16( } a4.)-\tag layout \prallprall -\tag midi \prall |
    e4.-\tag layout \prallprall -\tag midi \prall |
    e4.(-\tag layout \prallprall -\tag midi \prall |
    fs8-.) gs-. a-. |
    
    \barNumberCheck 25
    gs8-. b4->( |
    fs8-.) b4->( |
    e,8-.) b'4->( |
    ds,8-.) b'4->(~ |
    b8 gs-.) e(~ |
    e8 cs-.) b-. |
    \graceSpacing \grace { b16( } as4.)-\tag layout \prallprall
      -\tag midi \prall |
    as16(^\aTempo cs b ds cs e |
    
    \barNumberCheck 33
    ds16 fs e gs fs gs) |
    as,16( cs b ds cs e |
    ds16 fs e gs fs gs) |
    as,16-\slurShapeB ( cs b ds cs e |
    ds16 fs e gs fs gs |
    fs16 e ds cs b as |
    b16 cs ds e fs gs) |
    fs4.-\tag layout \prallprall -\tag midi \prall |
    
    \barNumberCheck 41
    fs4.-\tag layout \prallprall -\tag midi \prall |
    fs4.-\tag layout \prallprall -\tag midi \prall |
    fs4.-\tag layout \prallprall -\tag midi \prall |
    fs4.-\tag layout \prallprall -\tag midi \prall |
    fs4.-\tag layout \prallprall -\tag midi \prall |
    gs16( e ds cs b as |
    b8-.) b'-. <d, f>(~ |
    q8 <c e> <b ds> |
    
    \barNumberCheck 49
    <c e>8-.) b'-. <d, f>-\slurShapeC (~ |
    q8 <c e> <b ds> |
    <c e>8-.) c'-. <ds,! fs!>(~ |
    q8 <e g> <fs a> |
    <g b>-.) <e g>-. <as, cs>(~ |
    q8 <b d> <cs e> |
    <d fs>8-.) <b d>-. <es, gs>_(~ |
    q8 <fs as>-.) <gs b>-. |
    
    \barNumberCheck 57
    <as cs>8-. <b ds>-. <cs e!>-. |
    << { ds16( fs e gs fs8-.) } \\ { b,4. } >> |
    <cs e>8-. <b ds>-. <as cs>-. |
    b16( ds cs e ds8-.) |
    <cs e>8-. <b ds>-. <as cs>-. |
    << { ds16( fs e gs fs8-.) } \\ { b,4. } >> |
    <cs e>8-. <b ds>-. <as cs>-. |
    b4.-> |
  }
  \repeat volta 2 {
    \barNumberCheck 65
    b16( cs ds e fs gs |
    fs16 e ds cs b a! |
    gs16 a b cs ds e |
    \stemDown ds cs b a gs fs |
    \stemNeutral e8) r r |
    e'4.-\tag layout \prallprall -\tag midi \prall |
    cs4.-\tag layout \prallprall -\tag midi \prall 
    cs4.(~-\insideSlur -\tag layout \prallprall -\tag midi \prall |
    
    \barNumberCheck 73
    cs16 b a gs fs e |
    ds16 cs b a gs a) |
    a8( gs4)-\tag layout \prallprall -\tag midi \prall |
    b'4.~ |
    b8 b-. d--~ |
    d8 b-. d--~ |
    d8 d-. f--~ |
    f8 d-. f--~ |
    
    \barNumberCheck 81
    f8 d-. f--~ |
    f8 d-. f--~ |
    f8 d-. f--~ |
    f8 d-. f--~ |
    f8 af-. g-. |
    f8-. e-. d-. |
    e8( f) g-. |
    g4.(~ |
    
    \barNumberCheck 89
    g8 bf-.) a-. |
    \addStaccato {
      g8 f e |
      f8 a gs! |
    }
    a4.-\slurShapeD (~ |
    a8 c-.) b-. |
    a8-. gs-. a-. |
    gs8( a) b(~ |
    b8 cs!) e,-. |
    
    \barNumberCheck 97
    ds8( fs) a(~ |
    a8 b) b,-. |
    a8( ds) fs(~ |
    fs8 gs) b,(~ |
    b8 cs) e, |
    \grace { e16( } ds4.)-\tag layout \prallprall -\tag midi \prall |
    ds'16( fs e gs fs a |
    gs16 b a cs b cs) |
    
    \barNumberCheck 105
    ds,16( fs e gs fs a |
    gs16 b a cs b cs) |
    ds,16-\slurShapeE ( fs e gs fs a |
    gs16 b a cs b gs |
    cs16 a gs fs e ds |
    e16 fs gs a b cs) |
    b4.-\tag layout \prallprall -\tag midi \prall |
    b4.-\tag layout \prallprall -\tag midi \prall |
    
    \barNumberCheck 113
    b4.-\tag layout \prallprall -\tag midi \prall |
    b4.-\tag layout \prallprall -\tag midi \prall |
    b4.-\tag layout \prallprall -\tag midi \prall |
    b16( a gs fs e gs |
    fs16 a gs fs e ds |
    e8) e-. <e g>(~ |
    q8 <d f>-.) <cs e>-. |
    a'8-. d,-. <e g>(~ |
    
    \barNumberCheck 121
    q8 <d f>-.) <cs e>-. |
    a'8-. d,-.  <gs,! f'>-\slurShapeF (~ |
    q8 <a e'>-.) <b ds!>-. |
    <c e>8-. a-. <ds, c'>(~ |
    q8 <e b'>-.) <fs as>-. |
    <g e>-. e-. <as,! g'>-\slurShapeG (~ |
    q8 <b fs'>-.) <cs e>-. |
    <ds fs>8-. <e gs!>-. <fs a>-. |
    
    \barNumberCheck 129
    <e gs>8( a) b-. |
    cs8-. ds-. e-. |
    fs,4 gs8-. |
    <fs a>8-. <e gs>-. <ds fs>-. |
    << { gs16( b a cs b8-.) } \\ { e,4. } >> |
    <fs a>8-. <e gs>-. <ds fs>-. |
    e'16( gs fs a <e gs>8-.) |
    <fs a>8-. <e gs>-. <ds fs>-. |
    
    \barNumberCheck 137
    << { gs16( b a cs b8-.) } \\ { e,8 r gs } >> |
    <fs a>8-. <e gs>-. <ds fs>-. |
    e4.-> |
  }
}

leftHand = \relative {
  \global
  \clef treble % initial bass clef, see initial-clef-engraver.ily
  \repeat volta 2 {
    e'16-\slurShapeA _( fs gs a b cs |
    b16 a gs fs e ds |
    cs16 ds e fs gs a |
    gs16 fs e ds cs b |
    a16 b cs ds e fs |
    e16 ds cs b a gs |
    \clef bass fs16 gs a b cs b |
    a16 gs fs e ds cs |
    
    \barNumberCheck 9
    b4.) |
    b4. |
    \addStaccato {
      e8 fs gs |
      a8 b b, |
    }
    e,4. |
    \addStaccato {
      \clef treble <e'' gs b>8 q q |
      <ds gs b>8 q q |
      <ds fss as>8 q q |
    }
    
    \barNumberCheck 17
    <gs b>4. |
    \addStaccato {
      <d fs b>8 q q |
      <cs fs a>8 q q |
      <cs es gs>8 q q |
    }
    <fs a>4. |
    \addStaccato {
      <cs e a>8 q q |
      <b e gs>8 q q |
      <b ds fs>8 q q |
      
      \barNumberCheck 25
      <e gs b>8 q q |
      <ds fs b>8 q q |
      <cs e b'>8 q q |
      <b fs'>8 q q |
    }
    \clef bass e,4.( |
    e'4. |
    fs,4.) |
    \clef treble fs'8( gs-.) as-. |
    
    \barNumberCheck 33
    b8-. cs-. ds-. |
    fs,8( gs-.) as-. |
    b8-. cs-. ds-. |
    fs,8( gs-.) as-. |
    b8-. cs-. ds-. |
    \clef bass e,8( fs-.) fs,-. |
    b,4.-> |
    fs'16( as gs b as cs |
    
    \barNumberCheck 41
    b16 ds cs e ds e) |
    fs,16( as gs b as cs |
    b16 ds cs e ds e) |
    fs,16( as gs b as cs |
    b16 ds cs e ds e |
    e8 fs-.) fs,-. |
    b4.-> |
    \after 8 \tag midi { s4\f } <b d e gs>4._\sf |
    
    \barNumberCheck 49
    <a e' a>4. |
    \after 8 \tag midi { s4\f } <b d e gs>4._\sf |
    <a e' a>4. |
    \after 8 \tag midi { s4\f } <a b ds!>4._\sf |
    <g b e>4. |
    \after 8 \tag midi { s4\f } <e as cs>4._\sf |
    <d fs b>4. |
    \after 8 \tag midi { s4\f } <b es gs>4._\sf |
    
    \barNumberCheck 57
    <as fs'>4. |
    <<
      { 
        b'4.~ |
        b4.~ |
        b4. |
      }
      \\
      {
        b,8( cs ds) |
        e8-. fs-. e-. |
        ds8( cs b) |
      }
    >> 
    <<
      { 
        b'4.~ |
        b4. |
      }
      \\
      {  
        e,8-. fs-. e-. |
        ds8( cs b) |
      }
    >> 
    e8-. fs-. fs,-. |
    b,4.-> |
  }
  \repeat volta 2 {
    \barNumberCheck 65
    b4. |
    R4.*3 |
    cs''16( ds e fs gs a |
    gs16 fs e ds cs b |
    a16 b cs ds e ds |
    cs16 b a gs fs e |
    
    \barNumberCheck 73
    ds4.) |
    ds4.|
    e,4. |
    \override Parentheses.font-size = #-4
    \parenLeft <e' b' \parenthesize d>8 <e b' d> \parenRight 
      <e b' \parenthesize d> |
    \moveLeftParen #-1.25 \parenLeft <f \parenthesize b d>8 <f b d>
      \parenRight <f \parenthesize b d> |
    \moveLeftParen #-1.25 \parenLeft <f \parenthesize b d>8 <f b d>
      \parenRight <f \parenthesize b d> |
    <g d' f>8 q q |
    q8 q q |
    
    \barNumberCheck 81
    <af d f>8 q q |
    q8 q q |
    \clef treble <bf f' af>8 q q |
    q8 q q |
    <b! f' g>8 q q |
    q8 q q |
    <c g'>8 q q |
    q8 q <c a'> |
    
    \barNumberCheck 89
    <cs! g' bf>8 q q |
    <cs g' a>8 q q |
    <d a'>8 q q |
    q8 q <d b'> |
    <ds! a' c>8 q q |
    <ds a' b>8 q q |
    <e gs b>8( fs) gs( |
    a8) a-. gs-. |
    
    \barNumberCheck 97
    \clef bass <a, fs'>8 q q |
    <gs e'>8 q q |
    <fs ds'>8 q q |
    <e b'>8 q q |
    a,4. |
    b,4. |
    \clef treble b'''8( cs) ds-. |
    e8-. fs-. gs-. |
    
    \barNumberCheck 105
    b,8( cs) ds-. |
    e8-. fs-. gs-. |
    b,8( cs) ds-. |
    e8-. fs-. gs-. |
    a,8( b-.) b,-. |
    e,4.-> |
    b'16( ds cs e ds fs |
    e16 gs fs a gs a) |
    
    \barNumberCheck 113
    b,16( ds cs e ds fs |
    e16 gs fs a gs a) |
    b,16( ds cs e ds fs |
    e8-.) fs-. gs-. |
    a8( b-.) b,-. |
    \clef bass e,4.-> |
    \after 8 \tag midi { s4\f } <e g a cs>4._\sf |
    <f a d>4. |
    
    \barNumberCheck 121
    \after 8 \tag midi { s4\f } <e g a cs>4._\sf |
    <f a d>4. |
    \after 8 \tag midi { s4\f } <d gs! b>4._\sf |
    <c a' c>4. |
    \after 8 \tag midi { s4\f } <a fs' a>4._\sf |
    <g e' g>4. |
    \after 8 \tag midi { s4\f } <e' g>4._\sf |
    << { fs4. } \\ { ds8-. cs-. b-. } >> |
    
    \barNumberCheck 129
    e8( fs) gs-. |
    a8-. b-. cs-. |
    ds8( b) e-. |
    a,8-. b-. a-. |
    gs8( fs e) |
    a8-. b-. a-. |
    <<
      { 
        e'4.~ |
        e4.~ |
        
        \barNumberCheck 137
        e4. |
      }
      \\
      {
        gs,8( fs e) |
        a8-. b-. a-. |
        
        \barNumberCheck 137
        gs8( fs e) |
      }
    >> 
    a8-. b-. b,-. |
    e,4.-> |
  }
}

dynamics = {
  \override TextScript.Y-offset = #-0.5
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    \override DynamicLineSpanner.Y-offset = #0.5
    s4.\p |
    s4.\cresc |
    s4.*6 |
    
    \barNumberCheck 9
    \override DynamicLineSpanner.Y-offset = #-0.5
    s4.\f |
    s4.*4 |
    \override DynamicLineSpanner.Y-offset = #0.5
    s4.\mf |
    s4.*2 |
    
    \barNumberCheck 17
    s4.*8 |
    
    \barNumberCheck 25
    s4.\cresc |
    s4.*5 |
    \grace { s16^\pocoRit } s4. |
    \override DynamicLineSpanner.Y-offset = #-0.75
    s4\f\> s16 s\p |
    
    \barNumberCheck 33
    s4.\cresc |
    s4.*2 |
    s4.\f |
    s4.*4 |
    
    \barNumberCheck 41
    s4.*24 |
  }
  \repeat volta 2 {
    \barNumberCheck 65
    s4.\f |
    s4\> s16 s\! |
    s4.\p |
    s4.*2 |
    s4.-\tweak Y-offset #3 \cresc |
    s4.*2 |
    
    \barNumberCheck 73
    s4.\f |
    s4.*2 |
    s4\f\> s8\! |
    s8 s4\p |
    s4.\cresc |
    s4. |
    s4 s8\mf |
    
    \barNumberCheck 81
    s8 s4\p |
    s4.*2 |
    s4 s8\mf\> |
    s8 s4\p |
    s4. |
    \override DynamicLineSpanner.Y-offset = #0.75
    s4.\< |
    s4 s8\! |
    
    \barNumberCheck 89
    s8\f s4\p |
    s4. |
    s4.\< |
    s4 s8\! |
    s8\f s4\p |
    s4. |
    s4\f s8\sf |
    s4.-\tag midi \f |
    
    \barNumberCheck 97
    s4 s8-\tweak Y-offset #0.5 \sf |
    s4.-\tag midi \f |
    s4 s8-\tweak Y-offset #0 \sf |
    s4-\tag midi \f s8\sf |
    s4.-\tag midi \f |
    s4. |
    s4\f\> s8\p |
    s4.\cresc |
    
    \barNumberCheck 105
    s4.*2 |
    s4.\f |
    s4.*5 |
    
    \barNumberCheck 113
    s4.*24 |
    
    \barNumberCheck 137
    s4.*3 |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Allegro" 4. = 96
    s4.*24 |
    
    \barNumberCheck 25
    s4.*6 |
    \set Score.tempoHideNote = ##t
    \tempo 4. = 72 s4. |
    \tempo 4. = 96
    s4. |
    
    \barNumberCheck 33
    s4.*24 |
    
    \barNumberCheck 57
    s4.*6 |
    \tempo 4. = 88 s8 \tempo 4. = 80 s \tempo 4. = 72 s |
    \tempo 4. = 66 s4. |
  }
  \repeat volta 2 {
    \barNumberCheck 65
    \tempo 4. = 96
    s4.*72 |
    
    \barNumberCheck 137
    s4. |
    \tag layout { s4.*2 | }
    \tag midi {
      \alternative {
        {
          \tempo 4. = 88 s8 \tempo 4. = 80 s \tempo 4. = 72 s |
          \tempo 4. = 66 s4. |
        }
        {
          \tempo 4. = 84 s8 \tempo 4. = 72 s \tempo 4. = 58 s |
          \tempo 4. = 40 s4. |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s4.*5 \break
  s4.*6 \break
  s4.*7 \break
  s4.*7 \break
  s4.*6 \pageBreak
  
  % page 2
  s4.*6 \break
  s4.*6 \break
  s4.*7 \break
  s4.*7 \break
  s4.*7 \pageBreak
  
  % page 3
  s4.*7 \break
  s4.*8 \break
  s4.*7 \break
  s4.*8 \break
  s4.*8 \pageBreak
  
  % page 4
  s4.*7 \break
  s4.*7 \break
  s4.*7 \break
  s4.*8 \break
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
    \new Staff = "lower" \with { \clef bass } \leftHand
    \new Dynamics \tempi
    \new Devnull \forceBreaks
  >>
  \layout {
    \context {
      \Staff
      \consists #initial-clef-change-engraver
    }  
  }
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
