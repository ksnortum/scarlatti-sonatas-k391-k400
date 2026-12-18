%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.26"
\include "globals.ily"

\header { 
  title  = "Minuet in B♭ major"
  opus   = "K.393"
  source = "https://ks15.imslp.org/files/imglnks/usimg/d/d5/IMSLP914417-PMLP537756-E4445_32-33-Scarlatti_-_Keyboard_Sonatas,_L.064-084.pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 4))
                      ) \etc
slurShapeB = \shape #'((0.4 . 0) (0.4 . 0) (0 . 0) (0 . 0)) \etc
slurShapeC = \shape #'(
                        ((0 . -1.5) (0 . 0.5) (0 . 0.5) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeD = \shape #'((0.4 . 0) (0.4 . 0) (0 . 0) (0 . 0)) \etc
slurShapeE = \shape #'((0.4 . 0) (0.4 . 0) (0 . 0) (0 . 0)) \etc
slurShapeF = \shape #'((0 . 0) (0 . 0) (0 . 0.5) (0 . -1.5)) \etc
slurShapeG = \shape #'((0 . -0.75) (0 . -0.5) (0 . 0.5) (0 . -1)) \etc
slurShapeH = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . -2) (0 . -1) (0 . 0))
                      ) \etc
slurShapeI = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 2.5) (0 . 2.5) (0 . 2.5) (0 . 2.5))
                      ) \etc
slurShapeJ = \shape #'((0 . -2) (-1 . 2.5) (0 . 1) (0 . -1.5)) \etc
slurShapeK = \shape #'((0.5 . 0) (0 . -1) (0 . 0) (0 . 0)) \etc

%
% Music
%

global = {
  \time 3/4
  \key bf \major
}

rightHand = \relative {
  \global
  \repeat volta 2 {
    f''8( ef) ef4( d)
    f8( ef) ef4( d)
    d8( c) c( bf) bf( a) |
    bf4.(-\tag layout \prallprall -\tag midi \prall a8 bf4) |
    bf'8( g) g4( f) |
    bf8( g) g4( f) |
    f8( ef) ef( d) d( c) |
    bf4.(-\tag layout \prallprall -\tag midi \prall a8 bf4) |
    
    \barNumberCheck 9
    f'8( ef) ef4( d)
    f8( ef) ef4( d)
    g8( af c,4 b) |
    \appoggiatura { b8 } c2. |
    R2. |
    r8 g'-. \grace { bf,16( } \afterGrace 15/16 bf4)-\slurShapeB (\trill
      { a16 bf } a4) |
    R2. |
    r8 g'-. \grace { bf,16( } \afterGrace 15/16 bf4)-\slurShapeB (\trill
      { a16 bf } a4) |
    
    \barNumberCheck 17
    R2. |
    r8 g'-. \grace { bf,16( } \afterGrace 15/16 bf4)-\slurShapeB (\trill
      { a16 bf } a4) |
    a'8( g) g( f) f( e) |
    \appoggiatura { e8 } f2. |
    R2. |
    r8 g-. \grace { bf,16( } \afterGrace 15/16 bf4)-\slurShapeB (\trill
      { a16 bf } a4) |
    R2. |
    r8 g'-. \grace { bf,16( } \afterGrace 15/16 bf4)-\slurShapeB (\trill
      { a16 bf } a4) |
    
    \barNumberCheck 25
    R2. |
    r8 g'-. \grace { bf,16( } \afterGrace 15/16 bf4)-\slurShapeB (\trill
      { a16 bf } a4) |
    a'8( g) g( f) f( e |
    f8.[ gs16 a8. e16 f8. cs16] |
    d8.[ a16 bf8. b16 c8. d16] |
    c,4-.) \grace { g'16( } \afterGrace 15/16 g2)-\slurShapeD _(\trill
      { f16 g } |
    \osp #'(0 . -0.5) f'8.)([ gs16 a8. e16 f8. cs16] |
    d8.[ a16 bf8. b16 c8. d16] |
    
    \barNumberCheck 33
    c,4-.) \grace { g'16( } \afterGrace 15/16 g2)-\slurShapeE (\trill
      { f16 g } |
    f2.) |
  }
  \repeat volta 2 {
    c''8( bf) bf4( a) |
    c8( bf) bf4( a) |
    \osp #'(-1 . 0) a8( d g,4-. fs-.) |
    \appoggiatura { fs4 } g2. |
    ef8( d) d2 |
    c8( bf) bf2 |
    
    \barNumberCheck 41
    a8( ef') g,4( fs)\prall |
    \appoggiatura { fs4 } g2. |
    c8( bf) bf2 |
    a8( bf) bf2 |
    ef8( d) d2 |
    e8( f f,4 ef') |
    d8( c) c4( bf) |
    \grace { bf16( } a4.)(\prall g8 f4) |
    
    \barNumberCheck 49
    R2. |
    % Second beat, source is missing the triplets on the 32nd notes
    \omit TupletBracket
    r4 g'8.(-\tag layout \prallprall -\tag midi \prall \tuplet 3/2 { f32 g a }
      bf4-.) |
    R2. |
    \tupletOff 
    r4 g8.(-\tag layout \prallprall -\tag midi \prall \tuplet 3/2 { f32 g a }
      bf4-.) |
    R2. |
    r4 g8.(-\tag layout \prallprall -\tag midi \prall \tuplet 3/2 { f32 g a }
      bf4-.) |
    d,8( c) c( bf) bf( a) |
    \appoggiatura { a4 } bf2. |
    
    \barNumberCheck 57
    R2. |
    r4 g'8.(-\tag layout \prallprall -\tag midi \prall \tuplet 3/2 { f32 g a }
      bf4-.) |
    R2. | 
    r4 g8.(-\tag layout \prallprall -\tag midi \prall \tuplet 3/2 { f32 g a }
      bf4-.) |
    R2. |
    r4 g8.(-\tag layout \prallprall -\tag midi \prall \tuplet 3/2 { f32 g a }
      bf4-.) |
    d,8( c) c( bf) bf( a) |
    bf8.[-\slurShapeJ ( cs'16 d8. a16 bf8. fs16] |
    
    \barNumberCheck 65
    g8.[ d16 ef8. e16 f8. g16] |
    f,4-.) \grace { c'16( } \afterGrace 15/16 c2)_(\trill { bf16 c } |
    bf8.[)-\slurShapeJ ( cs'16 d8. a16 bf8. fs16] |
    g8.[ d16 ef8. e16 f8. g16] |
    f,4-.) \grace { c'16( } \afterGrace 15/16 c2)-\slurShapeK (\trill
      { bf16 c } |
    bf2.) |
  }
}

leftHand = \relative {
  \global
  \clef bass
  \repeat volta 2 {
    bf2. |
    bf2. |
    \osp #'(0 . -1) ef,4( f f, |
    bf bf,2) |
    bf''2. |
    bf2. |
    ef,4-\slurShapeA ( f f, |
    bf bf,2) |
    
    \barNumberCheck 9
    <bf'' f'>2 q4 |
    <af f'>2 q4 |
    <g f'>4( <g ef'> <g d'>) |
    \osp #'(0 . -1) c4-.( c,-. c,-.) |
    c'8( e g c e g |
    c,4) e( f) |
    c,8( e g c e g |
    c,4) e( f) |
    
    \barNumberCheck 17
    c,,8( e g c e g) |
    c,,2( f4) |
    bf4( c c, |
    f4-. f'-. f'-.) |
    c,8-\slurShapeC ( e g c e g |
    c,4) e( f) |
    c,8( e g c e g |
    c,4) e( f) |
    
    \barNumberCheck 25
    c,,8( e g c e g) |
    c,,2( f4) |
    bf4( c c, |
    f2) a4( |
    bf2) bf!4( |
    c2 c,4 |
    f2) a4( |
    bf2) bf!4( |
    
    \barNumberCheck 33
    c2 c,4 |
    f2.) |
  }
  \repeat volta 2 {
    \clefAfterBarAtBreak \clef treble <f'' c'>2. |
    \revertBreakAlignment q2. |
    <d c'>4( <d bf'>-. <d a'>-.) |
    g2( g,4) |
    \clef bass g2( <f! d'>4 |
    <ef c'>2 <d bf'>4) |
    
    \barNumberCheck 41
    <c c'>4( <d bf'>-. <d a'>-.) |
    \osp #'(0 . 2.5) g2( g,4) |
    r4 g''( f |
    ef2 d4 |
    c2 bf4) |
    bf2( a4) |
    bf4-\slurShapeF ( ef ef,) |
    \osp #'(0 . 2.5) f4( f,2) |
    
    \barNumberCheck 49
    bf8-\slurShapeG \( d f bf d f |
    \grace { ef16( } \afterGrace 31/32 ef2)\trill { f16 ef } d4-.\) |
    bf,8-\slurShapeG \( d f bf d f |
    \grace { ef16( } \afterGrace 31/32 ef2)\trill { f16 ef } d4-.\) |
    bf,8( d f bf d f) |
    \grace { ef,,16( } \afterGrace 31/32 ef2)(\trill { f16 ef } d4-.) |
    ef'4( f f, |
    bf,2.) |
    
    \barNumberCheck 57
    bf'8-\slurShapeH \( d f bf d f |
    \grace { ef16( } \afterGrace 31/32 ef2)\trill { f16 ef } d4-.\) |
    bf,8-\slurShapeG \( d f bf d f |
    \grace { ef16( } \afterGrace 31/32 ef2)\trill { f16 ef } d4-.\) |
    bf,8( d f bf d f) |
    \grace { ef,,16( } \afterGrace 31/32 ef2)(\trill { f16 ef } d4-.) |
    ef'4-\slurShapeI ( f f, |
    bf2) d4( |
    
    \barNumberCheck 65
    ef2) \osp #'(0 . 2.5) ef!4( |
    f2 f,4 |
    bf2) d4( |
    ef2) ef!4( |
    f2 f,4 |
    bf,2.) \clef treble |
  }
}

dynamics = {
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    s2.\p |
    s2.*7 |
    
    \barNumberCheck 9
    s2. |
    s2.-\tweak Y-offset #-1 \cresc |
    s4\mf s2\p |
    s2. |
    s2.-\tweak Y-offset #-2 \mf |
    s2. |
    s2.\p |
    s2. |
    
    \barNumberCheck 17
    s2.\f |
    s2. |
    s2.\p |
    s2. |
    s2.\mf |
    s2. |
    s2.\p |
    s2. |
    
    \barNumberCheck 25
    s2.\f |
    s2. |
    s2.\p |
    s2 s4\mf |
    s2.*2 |
    s2.\p |
    s2. |
    
    \barNumberCheck 33
    s2.*2 |
  }
  \repeat volta 2 {
    s2.\p |
    s2. |
    s4\mf s2\p |
    s2. |
    s2.\mf |
    s2. |
    
    \barNumberCheck 41
    s4 s2\p |
    s2.*2 |
    s2.\tweak extra-offset #'(0 . -1) \cresc |
    s2. |
    s2.-\tweak Y-offset #-2.5 \mf |
    s2.*2 |
    
    \barNumberCheck 49
    s2.*2 |
    \override DynamicLineSpanner.Y-offset = #-4.5
    s2.\p |
    s2. |
    s2.\f |
    s2. |
    s2.\p |
    s2. |
    
    \barNumberCheck 57
    s2.\mf |
    s2. |
    s2.\p |
    s2. |
    s2.\f |
    s2. |
    s2.\p |
    \override DynamicLineSpanner.Y-offset = #0
    s8. s16\mf s2 |
    
    \barNumberCheck 65
    s2.*2 |
    s8.s16\p s2 |
    s2.*3 |
  }
}

pedal = {
  \repeat volta 2 {
    s2.*8 |
    
    \barNumberCheck 9
    s2.*4 |
    s2.-\tweak Y-offset #-0.5 \sd |
    s2.\su |
    s2.\sd |
    s2.-\tweak Y-offset #1 \su |
    
    \barNumberCheck 17
    s4. s-\tweak Y-offset #-1 \sd |
    s2.-\tweak Y-offset #-1 \su |
    s2. |
    s4 s2\sd |
    s2.-\tag layout \sd -\tag midi \sud |
    s2.-\tweak Y-offset #1 \su |
    s2.\sd |
    s2.-\tweak Y-offset #1 \su |
    
    \barNumberCheck 25
    s4. s-\tweak Y-offset #-1 \sd |
    s2.-\tweak Y-offset #-1 \su |
    s2.*6 |
    
    \barNumberCheck 33
    s2.*2 |
  }
  \repeat volta 2 {
    s2.*6 |
    
    \barNumberCheck 41
    s2.*8 |
    
    \barNumberCheck 49
    s2.-\tweak Y-offset #-1 \sd |
    s2.\su |
    s2.\sd |
    s2.-\tweak Y-offset #2 \su |
    s2.\sd |
    s2.\su |
    s2.*2 |
    
    \barNumberCheck 57
    s2.\sd |
    s2.-\tweak Y-offset #2 \su |
    s2.\sd |
    s2.-\tweak Y-offset #2 \su |
    s2.\sd |
    s2.\su |
    s2.*2 |
    
    \barNumberCheck 65
    s2.*6 |
  }
}

tempi = {
  % Source has Minuetto as the tempo
  \repeat volta 2 {
    \tempo "Allegretto" 4 = 126
    s2.*32 |
    
    \barNumberCheck 33
    \set Score.tempoHideNote = ##t
    \tempo 4 = 112 s4 \tempo 4 = 104 s \tempo 4 = 96 s |
    \tempo 4 = 88 s2. |
  }
  \repeat volta 2 {
    \tempo 4 = 126
    s2.*6 |
    
    \barNumberCheck 41
    s2.*24 |
    
    \barNumberCheck 65
    s2.*4 |
    \tag layout { s2.*2 | }
    \tag midi {
      \alternative {
        {
          \tempo 4 = 112 s4 \tempo 4 = 104 s \tempo 4 = 96 s |
          \tempo 4 = 88 s2. |
        }
        {
          \tempo 4 = 108 s4 \tempo 4 = 96 s \tempo 4 = 84 s |
          \tempo 4 = 72 s2. |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s2.*7 \break
  s2.*7 \break
  s2.*7 \break
  s2.*6 \break
  s2.*7 \pageBreak
  
  % page 2
  s2.*8 \break
  s2.*8 \break
  s2.*7 \break
  \grace { s16 } s2.*6 \break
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
    \new Dynamics \pedal
    \new Dynamics \tempi
    \new Devnull \forceBreaks
  >>
  \layout {}
}

\include "articulate.ly"

\score {
  \keepWithTag midi
  \articulate <<
    \new Staff = "upper" << \rightHand \dynamics \pedal \tempi >>
    \new Staff = "lower" << \leftHand \dynamics \pedal \tempi >>
  >>
  \midi {}
}
