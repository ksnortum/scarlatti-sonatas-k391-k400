%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.26"
\include "globals.ily"

\header { 
  title  = "Sonata in D major"
  opus   = "K.400"
  source = "https://s9.imslp.org/files/imglnks/usimg/2/25/IMSLP914628-PMLP539409-E4484_28-30-Scarlatti_-_Keyboard_Sonatas,_L.206-220.pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'((0 . 1) (0 . 0) (0 . -1) (0 . 0)) \etc
slurShapeB = \shape #'((0 . -2) (0 . 1) (0 . 0) (0 . 0)) \etc
slurShapeC = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeD = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeE = \shape #'((0 . -1.25) (0 . 0.5) (0 . 0) (0 . 0)) \etc

moveNoteA = \once \override Staff.NoteHead.extra-spacing-width = #'(-1 . 0)
moveNoteB = \once \override Staff.NoteHead.extra-spacing-width = #'(-1 . 0)

moveClefA = \once \override Staff.Clef.extra-offset = #'(0.5 . 0)

%
% Music
%

global = {
  \time 3/8
  \key d \major
}

rightHandUpper = \relative { 
  \repeat volta 2 {
    r8 a''16( g fs e |
    d8-.) cs-. d-. |
    a8-\slurShapeA ( a'16 g fs e |
    d8-.) cs-. d-. |
    a8-. r r |
    R4. |
    a16( b cs d e fs |
    <e g>8-.) <d fs>-. <cs e>-. |
    
    \barNumberCheck 9
    d8-.\noBeam d,16( fs a d |
    fs16 a d fs, e cs' |
    \moveNoteA d8-.)\noBeam d,,16( fs a d |
    fs16 a d fs, e cs' |
    d4.) |
    r8. d16( e, cs' |
    d4.) |
    r8. d16( e, cs' |
    
    \barNumberCheck 17
    \moveNoteB d16 a fs d b' gs |
    a16 e cs a d b |
    e16 cs a e b' gs |
    a16 e cs a d b |
    cs8-.) a'-. a-. |
    a8( b) b-. |
    b8-. <gs b>-. q-. |
    <a cs>8( b) d-. |
    
    \barNumberCheck 25
    <a cs>8( b) d-. |
    s4 \voiceOne gs8-. |
    a4-> gs8-. |
    a4-> gs8-. |
    a4-> gs8-. |
    a4-> gs8-. |
    a4-> gs8-. |
    \oneVoice <a, a'>16->( e' cs a cs e |
    
    \barNumberCheck 33
    b16 d cs e a, gs |
    a4.) |
    r8 r <b b'>( |
    <a a'>4.) |
    r8 r <b b'>( |
    <a a'>4.) |
    r8 r <b b'>-. |
    cs'16( a gs b a cs, |
    
    \barNumberCheck 41
    b16 d cs a gs b |
    a4.) |
    r8 r <b b'>( |
    <a a'>4.) |
    r8 r <b b'>-. |
    \osp #'(0 . -1) cs'16( a gs b a cs, |
    b16 d cs a gs b |
    cs16 a gs b a e |
    
    \barNumberCheck 49
    fs16 d cs a gs b |
    a4.->) |
  }
  \repeat volta 2 {
    a'8-. cs-. cs( |
    d8) cs-. cs( |
    d8) cs-. cs( |
    d8) ds-. ds( |
    e8) ds-. ds( |
    e8) es-. es( |
    
    \barNumberCheck 57
    fs8) es-. es( |
    fs16 gs a gs fs e! |
    \stemDown d16 cs b a gs fs) |
    \stemNeutral fs8(\prall ^\trillSharp es) d'^( |
    \voiceOne cs8 b d |
    cs8 b d |
    cs8 b d |
    \oneVoice \stemDown <a c>8 <gs b>) d'-. |
    
    \barNumberCheck 65
    <a c>8( <gs b>) d'-. |
    <a c>8( <gs b>) e'-. |
    <b d>8( <as cs!>) e'-. |
    <b d>8( <as cs>) e'-. |
    <b d>8( <as cs>) e'-. |
    <b d>8( <as cs>) fs'-. |
    g8( cs,) as-. |
    b8( d) fs-. |
    
    \barNumberCheck 73
    e8( cs) fs,-. |
    g8( b) d-. |
    \stemNeutral cs8( g) e-. |
    fs8( a) a-. |
    a8( b) b-. |
    b8( cs) <cs e>-. |
    <d fs>-. <cs e>( g' |
    <d fs>-.) <cs e>( g' |
    
    \barNumberCheck 81
    <d fs>8-.) a'16( g fs e |
    \hideNoteHead d8) s \voiceOne cs'-. |
    d4-> cs8-. |
    d4-> cs8-. |
    d4-> cs8-. |
    d4-> cs8-. |
    d4-> cs8-. |
    \oneVoice <d, d'>16->( a' fs a d, fs |
    
    \barNumberCheck 89
    e16 g fs d cs e |
    d4.) |
    r8 r <e e'>( |
    <d d'>4.) |
    r8 r <e e'>( |
    <d d'>4.) |
    r8 r <e e'>-. |
    <d d'>16( a' fs a d, fs |
    
    \barNumberCheck 97
    e16 g fs d cs e |
    d4.) |
    r8 r <e e'>( |
    <d d'>4.) |
    r8 r <e e'>-. |
    <d d'>16( a' fs a d, fs |
    e16 g fs a e g |
    fs16 a cs, e d fs |
    
    \barNumberCheck 105
    e16 g fs a e g |
    fs16 a cs, e d a |
    \stemDown b16 d fs, d' e, cs' |
    \override Parentheses.font-size = #-3
    \stemNeutral <d, \parenthesize d'>4.)-> |
  }
}

rightHandLower = \relative {
  \repeat volta 2 {
    s4.*24 |
    
    \barNumberCheck 25
    s4. |
    \voiceFour cs''8^. e16( d cs b |
    a8-.) e'16( d cs b |
    a8-.) e'16( d cs b |
    a16 fs' e d cs b |
    a16 fs' e d cs b |
    a16 fs' e d cs b |
    \hideNoteHead a16) s s4 |
    
    \barNumberCheck 33
    s4.*16 |
    
    \barNumberCheck 49
    s4.*2 |
  }
  \repeat volta 2 {
    s4.*6 |
    
    \barNumberCheck 57
    s4.*4 |
    fs4. |
    es4. |
    fs4. |
    s4. |
    
    \barNumberCheck 65
    s4.*16 |
    
    \barNumberCheck 81
    s4. |
    d'8-. a'16( g fs e |
    d8-.) a'16( g fs e |
    d8-.) a'16-\slurShapeD ( g fs e |
    d16 b' a g fs e |
    d16 b' a g fs e |
    d16 b' a g fs e |
    \hideNoteHead d16) s s4 |
    
    \barNumberCheck 89
    s4.*16 |
    
    \barNumberCheck 105
    s4.*4 |
  }
}

rightHand = {
  \global
  <<
    \new Voice \rightHandUpper
    \new Voice \rightHandLower
  >>
}

leftHand = \relative {
  \global
  \clef bass
  \repeat volta 2 {
    \override Parentheses.font-size = #-3
    \parenthesize d,8 r r |
    R4.*3 |
    r8 a''16( b cs d |
    e16 fs g e a g |
    \addStaccato {
      fs8) e d |
      g, a a, |
    }
    
    \barNumberCheck 9
    d,4.-> |
    r8 d'-. a-. |
    d,4.-> |
    r8 d'-. a-. |
    d,8-.\noBeam d'16( fs a d |
    \clef treble fs16 a d8-.) \moveClefA \clef bass a,,-.\noBeam |
    d,8-.\noBeam d'16( fs a d |
    \clef treble fs16 a d8-.) \moveClefA \clef bass a,,-.\noBeam |
    
    \barNumberCheck 17
    d,4 d''8-. |
    cs4 b8-. |
    a4 d,8-. |
    cs4 b8-. |
    a8-.\noBeam a'16( gs fs e |
    d8-.) b'16( a gs fs |
    e8-.) e'16( d cs b |
    a8-.) e'16( d cs b |
    
    \barNumberCheck 25
    a8-.) e'16( d cs b |
    \addStaccato {
      a8) a' e |
      cs8 a e |
      cs8 a e |
      a,8-.\noBeam a''' e |
      cs8 a e |
      cs8 a e |
      a,8-.\noBeam a'' cs, |
      
      \barNumberCheck 33
      d8 e e, |
    }
    a16-\slurShapeB ( cs e a cs,[ a'] |
    d,16 b' e, b' gs b) |
    a,16-\slurShapeC ( cs e a cs,[ a'] |
    d,16 b' e, b' gs b) |
    a,16-\slurShapeB ( cs e a cs,[ a'] |
    d,16 b' e, b' gs b) |
    \addStaccato {
      a,8 b cs |
      
      \barNumberCheck 41
      d8 e e, |
    }
    a16-\slurShapeB ( cs e a cs,[ a'] |
    d,16 b' e, b' gs b) |
    a,16-\slurShapeB ( cs e a cs,[ a'] |
    d,16 b' e, b' gs b) |
    \addStaccato {
      a,8 b cs |
      d8 e e, |
      a8 b cs |
      
      \barNumberCheck 49
      d8 e e, |
    }
    a4.-> |
  }
  \repeat volta 2 {
    a8\noBeam \clef treble a''16( g! fs e |
    fs8) a16( g fs e |
    fs8) a16( g fs e |
    fs8) b16( a g fs |
    g8) b16( a g fs |
    g8) cs16( b a gs |
    
    \barNumberCheck 57
    a8) cs16( b a gs |
    a8) fs-. a-. |
    \addStaccato {
      b8 b, d |
      cs8 cs cs |
      d8 d d |
      cs8 cs cs |
      d8 d d |
      e8 e e |
      
      \barNumberCheck 65
      f8 f f |
      e8 e e |
      g!8 g g |
      fs!8 fs fs |
      g8 g g |
      fs8 fs fs
      <e g>8 q q |
      <d fs>8 q q |
      
      \barNumberCheck 73
      <cs e>8 q q |
      <b d>8 q q |
      \clef bass <a e'>8 q q |
    }
    d,8-. d'16( cs b a |
    g8-.) g'16( fs e d |
    a8-.) a'16( g fs e |
    d8-.) a'16( g fs e |
    d8-.) a'16( g fs e |
    \addStaccato {
      d8) cs a |
      d,8 \clef treble d'' a |
      fs8 d a |
      \clef bass fs8 d a |
      d,8\noBeam \clef treble d''' a |
      fs8 d a |
      \clef bass fs8 d a |
      d,8 d' fs |
      
      \barNumberCheck 89
      g8 a a, |
    }
    d16-\slurShapeE ( fs a d fs, d' |
    g,16 e' a, e' cs e) |
    d,16-\slurShapeE ( fs a d fs, d' |
    g,16 e' a, e' cs e) |
    d,16( fs a d fs, d' |
    g,16 e' a, e' cs e) |
    \addStaccato {
      d,8 e fs |
      
      \barNumberCheck 97
      g8 a a, |
    }
    d16-\slurShapeE ( fs a d fs, d' |
    g,16 e' a, e' cs e) |
    d,16-\slurShapeE ( fs a d fs, d' |
    g,16 e' a, e' cs e) |
    \addStaccato {
      d,8 e fs |
      g8 a a, |
      d8 e fs |
      
      \barNumberCheck 105
      g8 a a, |
      d,8 e fs |
      g8 a a, |
    }
    d4.-> |
  }
}

dynamics = {
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    \override DynamicLineSpanner.Y-offset = #-4.5
    s8\f s4\p |
    s4.*3 |
    s8 s4-\tweak Y-offset #0.5 \cresc |
    s4.*2 |
    s8-\tag layout \sf -\tag midi \ff s4\p |
    
    \barNumberCheck 9
    s8 s4\< |
    s4. |
    s8\f s4\p\< |
    s4. |
    s8\f s4-\tweak Y-offset #0.5 \p-\tweak Y-offset #1 \< |
    s4. |
    s8\f s4\p\< |
    s4. |
    
    \barNumberCheck 17
    s4.\f | 
    s4.*3 |
    s8 s4\p\cresc |
    s4.*3 |
    
    \barNumberCheck 25
    s4. |
    s4.\f |
    s4.*6 |
    
    \barNumberCheck 33
    s4. |
    s4\> s8\p |
    s4.*4 |
    s4 s8\f |
    s4. |
    
    \barNumberCheck 41
    s4. |
    s4\> s8\p |
    s4.*2 |
    s4 s8\f |
    s4.*3 |
    
    \barNumberCheck 49
    s4.*2 |
  }
  \repeat volta 2 {
    \override DynamicLineSpanner.Y-offset = #0.5
    s8-\tag layout \sf -\tag midi \ff s4\p\cresc |
    s4.*5 |
    
    \barNumberCheck 57
    s4. |
    s4.\f |
    s4. |
    s4-\tweak Y-offset #-1 \> s8-\tweak Y-offset #-1.5 \p |
    s4.*4 |
    
    \barNumberCheck 65
    s4.*8 |
    
    \barNumberCheck 73
    s4.*3 |
    \override DynamicLineSpanner.Y-offset = #-4
    s8 s4\cresc |
    s4.*4 |
    
    \barNumberCheck 81
    s4.\f |
    s4.*7 |
    
    \barNumberCheck 89
    s4. |
    s4\> s8\p |
    s4.*4 |
    s4 s8\f |
    s4. |
    
    \barNumberCheck 97
    s4. |
    s4\> s8\p |
    s4.*2 |
    s4 s8\f |
    s4.*3 |
    
    \barNumberCheck 105
    s4.*4 |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Allegro" 4. = 84
    s4.*48 |
    
    \barNumberCheck 49
    \set Score.tempoHideNote = ##t
    \tempo 4. = 76 s8 \tempo 4. = 69 s \tempo 4. = 63 s |
    \tempo 4. = 58 s4. |
  }
  \repeat volta 2 {
    \tempo 4. = 84
    s4.*6 |
    
    \barNumberCheck 57
    s4.*48 |
    
    \barNumberCheck 105
    s4.*2 |
    \tag layout { s4.*2 | }
    \tag midi {
      \alternative {
        {
          \tempo 4. = 76 s8 \tempo 4. = 69 s \tempo 4. = 63 s |
          \tempo 4. = 58 s4. |
        }
        {
          \tempo 4. = 72 s8 \tempo 4. = 63 s \tempo 4. = 56 s |
          \tempo 4. = 30 s4. |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s4.*7 \break
  s4.*7 \break
  s4.*7 \break
  s4.*8 \break
  s4.*7 \pageBreak
  
  % page 2
  s4.*7 \break
  s4.*7 \break
  s4.*7 \break
  s4.*8 \break
  s4.*8 \pageBreak
  
  % page 3
  s4.*7 \break
  s4.*7 \break
  s4.*7 \break
  s4.*7 \break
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
