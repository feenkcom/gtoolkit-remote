"
I show that remote Phlow text attributes are equal to the ones that come back from a remote side, where the Symbol names have become Strings (MessagePack).
"
Class {
	#name : #GtPhlowTextAttributeEqualityExamples,
	#superclass : #Object,
	#category : #'GToolkit-RemotePhlow-Examples'
}

{ #category : #examples }
GtPhlowTextAttributeEqualityExamples >> colorWithAStringName [
	<gtExample>
	<return: #GtPhlowColor>
	| local remote |
	local := GtPhlowColor named: #yellow.
	remote := GtPhlowColor named: local name asString.
	self assert: local name isSymbol.
	self assert: local equals: remote.
	self assert: local hash equals: remote hash.
	^ remote
]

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
GtPhlowTextAttributeEqualityExamples >> decorationWithStringTypeNames [
	<gtExample>
	<return: #GtPhlowTextDecoration>
	| local remote |
	local := GtPhlowTextDecoration new withUnderline; yourself.
	remote := GtPhlowTextDecoration new typeNames: (local typeNames collect: [ :each | each asString ]).
	self assert: local typeNames anyOne isSymbol.
	self assert: local equals: remote.
	self assert: local hash equals: remote hash.
	^ remote
]

{ #category : #examples }
GtPhlowTextAttributeEqualityExamples >> fontEmphasisWithAStringEmphasis [
	<gtExample>
	<return: #GtPhlowFontEmphasisAttribute>
	| local remote |
	local := GtPhlowFontEmphasisAttribute italic.
	remote := GtPhlowFontEmphasisAttribute new emphasis: local emphasis asString.
	self assert: (local equals: remote).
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

{ #category : #examples }
GtPhlowTextAttributeEqualityExamples >> iconStencilWithAStringIconName [
	<gtExample>
	<return: #GtPhlowBasicGlamorousIconNameStencil>
	| local remote |
	local := GtPhlowBasicGlamorousIconNameStencil close.
	remote := GtPhlowBasicGlamorousIconNameStencil forIconName: local iconName asString.
	self assert: local equals: remote.
	self assert: local hash equals: remote hash.
	^ remote
]
