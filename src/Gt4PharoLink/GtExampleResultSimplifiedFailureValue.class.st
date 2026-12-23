"
I represent a simplified failure value in {{gtClass:GtExampleResult}}.
Such failure may be represented as a string, using {{gtMethod:Object>>#printString}}.

"
Class {
	#name : #GtExampleResultSimplifiedFailureValue,
	#superclass : #Object,
	#traits : 'TGtExampleResultValue',
	#classTraits : 'TGtExampleResultValue classTrait',
	#instVars : [
		'description'
	],
	#category : #'Gt4PharoLink-Example Runtime'
}

{ #category : #accessing }
GtExampleResultSimplifiedFailureValue class >> leJsonV4Name [

	^ #gtExampleResultSimplifiedFailureValue
]

{ #category : #'api - converting' }
GtExampleResultSimplifiedFailureValue >> asGtExampleResultPreviewElementFor: anExample [

	^ GtPharoLinkExampleUtility
		  resultPreviewElementWithTitle: 'Failure converted to string'
		  description: self description asString
		  background: BrGlamorousColors failureBackgroundColor
		  example: anExample
]

{ #category : #accessing }
GtExampleResultSimplifiedFailureValue >> color [

	"Return a color that represents a result value, e.g., green, yellow, or red color"

	^ BlTheme default status failureBackgroundColor
]

{ #category : #accessing }
GtExampleResultSimplifiedFailureValue >> description [

	^ description
]

{ #category : #accessing }
GtExampleResultSimplifiedFailureValue >> description: aString [

	self
		assert: [ description isNil ]
		description: [ 'Failure value can be initialized only once' ].

	description := aString
]

{ #category : #'api - testing' }
GtExampleResultSimplifiedFailureValue >> isFailure [

	^ true
]

{ #category : #'as yet unclassified' }
GtExampleResultSimplifiedFailureValue >> statusIconColor [
	^ BlTheme default status failureBorderColor
]

{ #category : #'api - accessing' }
GtExampleResultSimplifiedFailureValue >> value [

	^ self description
]
