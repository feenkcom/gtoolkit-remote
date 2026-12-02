Class {
	#name : #GtRemotePhlowDefaultFontExamples,
	#superclass : #Object,
	#category : #'GToolkit-RemoteGt-Examples'
}

{ #category : #examples }
GtRemotePhlowDefaultFontExamples >> defaultFontKeepsExplicitOverrides [
	<gtExample>
	<return: #GtPhlowRunBasedText>
	| aFont aText anExport aRestoredText |
	aFont := BlFont new
			familyName: 'Source Code Pro';
			fontSize: 24;
			yourself.
	aText := 'Font size' asRopedText.
	aText defaultFont: (BlThemeableFont font: aFont).
	aText attribute: (BlFontSizeDefaultScaleAttribute scale: 0.5).
	(aText from: 6 to: 9)
		fontName: 'Source Sans Pro';
		fontSize: 17.
	anExport := aText asGtPlowText.
	self assert: anExport asDictionaryForExport notEmpty.
	aRestoredText := anExport asRopedText.
	{{1.
			'Source Code Pro'.
			12}.
		{6.
			'Source Sans Pro'.
			17}}
		do: [ :anExpectation | 
			| aBuilder |
			aBuilder := BlTextFontAndStyleBuilder new.
			(aRestoredText attributesAt: anExpectation first)
				do: [ :anAttribute | anAttribute applyOnFontAndStyleBuilder: aBuilder ].
			self assert: aBuilder resolvedFontFamilyName equals: anExpectation second.
			self assert: aBuilder resolvedFontSize value equals: anExpectation third ].
	^ anExport
]
