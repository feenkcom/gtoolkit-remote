"
I represent a simplified success value in {{gtClass:GtExampleResult}}.
Such value may be represented as a string, using {{gtMethod:Object>>#printString}}.

"
Class {
	#name : #GtExampleResultSimplifiedSuccessValue,
	#superclass : #Object,
	#traits : 'TGtExampleResultValue',
	#classTraits : 'TGtExampleResultValue classTrait',
	#instVars : [
		'description'
	],
	#category : #'Gt4PharoLink-Example Runtime'
}

{ #category : #accessing }
GtExampleResultSimplifiedSuccessValue class >> leJsonV4Name [

	^ #gtExampleResultSimplifiedSuccessValue
]

{ #category : #'api - converting' }
GtExampleResultSimplifiedSuccessValue >> asGtExampleResultPreviewElementFor: anExample [

	^ GtPharoLinkExampleUtility
		  resultPreviewElementWithTitle: 'Result value converted to string'
		  description: self description asString
		  background: BrGlamorousColors successBackgroundColor
		  example: anExample
]

{ #category : #'api - converting' }
GtExampleResultSimplifiedSuccessValue >> asGtSimplifiedExampleResultValue [

	"Return an example result value with a simplified value, e.g., string, number."

	^ self
]

{ #category : #accessing }
GtExampleResultSimplifiedSuccessValue >> color [

	"Return a color that represents a result value, e.g., green, yellow, or red color"

	^ BlTheme default status successBackgroundColor
]

{ #category : #accessing }
GtExampleResultSimplifiedSuccessValue >> description [

	^ description
]

{ #category : #accessing }
GtExampleResultSimplifiedSuccessValue >> description: aString [

	self
		assert: [ description isNil ]
		description: [ 'Failure value can be initialized only once' ].

	description := aString
]

{ #category : #'api - testing' }
GtExampleResultSimplifiedSuccessValue >> isSuccess [

	^ true
]

{ #category : #'as yet unclassified' }
GtExampleResultSimplifiedSuccessValue >> statusIconColor [
	^ BlTheme default status successBorderColor
]

{ #category : #'api - accessing' }
GtExampleResultSimplifiedSuccessValue >> value [

	^ self description
]
