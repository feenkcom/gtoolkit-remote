Class {
	#name : #GtExampleResultSimplifiedValueExamples,
	#superclass : #Object,
	#category : #'Gt4PharoLink-Examples'
}

{ #category : #examples }
GtExampleResultSimplifiedValueExamples >> colorsAreOwnedByExamplesExtensions [
	<gtExample>
	| classes colors |
	classes := {GtExampleResultSimplifiedErrorValue.
			GtExampleResultSimplifiedFailureValue.
			GtExampleResultSimplifiedNestedErrorValue.
			GtExampleResultSimplifiedSuccessValue}.
	colors := {BlTheme default status errorBackgroundColor.
			BlTheme default status failureBackgroundColor.
			BlTheme default status errorBackgroundColor.
			BlTheme default status successBackgroundColor}.
	classes
		with: colors
		do: [ :class :color | 
			self assert: class new color equals: color ].
	^ classes
]
