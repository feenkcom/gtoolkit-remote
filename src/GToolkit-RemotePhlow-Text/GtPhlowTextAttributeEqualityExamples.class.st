"
I show that remote Phlow text attributes are equal to the ones that come back from a remote side, where the Symbol names have become Strings (MessagePack).
"
Class {
	#name : #GtPhlowTextAttributeEqualityExamples,
	#superclass : #Object,
	#traits : 'TAssertable',
	#classTraits : 'TAssertable classTrait',
	#category : #'GToolkit-RemotePhlow-Text-Examples'
}

{ #category : #examples }
GtPhlowTextAttributeEqualityExamples >> decorationWithAStringStyleName [
	<gtExample>
	<return: #GtPhlowTextDecoration>
	| local remote |
	local := GtPhlowTextDecoration new wavy.
	remote := GtPhlowTextDecoration new styleName: local styleName asString.
	self assert: local styleName isSymbol.
	self assert: local equals: remote.
	self assert: local hash equals: remote hash.
	^ remote
]

{ #category : #examples }
GtPhlowTextAttributeEqualityExamples >> fontWeightWithAStringWeight [
	<gtExample>
	<return: #GtPhlowFontWeightAttribute>
	| local remote |
	local := GtPhlowFontWeightAttribute bold.
	remote := GtPhlowFontWeightAttribute new weight: local weight asString.
	self assert: (local equals: remote).
	^ remote
]
