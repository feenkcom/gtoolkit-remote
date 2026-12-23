"
I represent a simplified error value in {{gtClass:GtExampleResult}}.
Such error may be represented as a string, using {{gtMethod:Object>>#printString}}.

"
Class {
	#name : #GtExampleResultSimplifiedErrorValue,
	#superclass : #Object,
	#traits : 'TGtExampleResultValue',
	#classTraits : 'TGtExampleResultValue classTrait',
	#instVars : [
		'description'
	],
	#category : #'Gt4PharoLink-Example Runtime'
}

{ #category : #accessing }
GtExampleResultSimplifiedErrorValue class >> leJsonV4Name [ 

	^ #gtExampleResultSimplifiedErrorValue
]

{ #category : #'api - converting' }
GtExampleResultSimplifiedErrorValue >> asGtExampleResultPreviewElementFor: anExample [

	^ GtPharoLinkExampleUtility
		  resultPreviewElementWithTitle: 'Error converted to string'
		  description: self description asString
		  background: BrGlamorousColors errorBackgroundColor
		  example: anExample
]

{ #category : #'api - converting' }
GtExampleResultSimplifiedErrorValue >> asGtSimplifiedExampleResultValue [

	"Return an example result value with a simplified value, e.g., string, number."

	^ self
]

{ #category : #accessing }
GtExampleResultSimplifiedErrorValue >> color [

	"Return a color that represents a result value, e.g., green, yellow, or red color"

	^ BlTheme default status errorBackgroundColor
]

{ #category : #accessing }
GtExampleResultSimplifiedErrorValue >> description [

	^ description
]

{ #category : #accessing }
GtExampleResultSimplifiedErrorValue >> description: aString [

	self
		assert: [ description isNil ]
		description: [ 'Failure value can be initialized only once' ].

	description := aString
]

{ #category : #'api - testing' }
GtExampleResultSimplifiedErrorValue >> isError [

	^ true
]

{ #category : #'as yet unclassified' }
GtExampleResultSimplifiedErrorValue >> statusIconColor [
	^ BlTheme default status errorBorderColor
]

{ #category : #'api - accessing' }
GtExampleResultSimplifiedErrorValue >> value [

	^ self description
]
