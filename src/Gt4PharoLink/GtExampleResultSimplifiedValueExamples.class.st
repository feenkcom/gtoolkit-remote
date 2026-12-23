Class {
	#name : #GtExampleResultSimplifiedValueExamples,
	#superclass : #Object,
	#category : #'Gt4PharoLink-Examples'
}

{ #category : #examples }
GtExampleResultSimplifiedValueExamples >> colorsAreOwnedByExamplesExtensions [
	<gtExample>
	| classes nativeDefinitions extensionDefinitions colors |
	classes := {GtExampleResultSimplifiedErrorValue.
			GtExampleResultSimplifiedFailureValue.
			GtExampleResultSimplifiedNestedErrorValue.
			GtExampleResultSimplifiedSuccessValue}.
	nativeDefinitions := (MCPackage named: 'Gt4PharoLink') snapshot definitions.
	extensionDefinitions := (MCPackage named: 'GToolkit-Examples-Extensions')
			snapshot definitions.
	colors := {BlTheme default status errorBackgroundColor.
			BlTheme default status failureBackgroundColor.
			BlTheme default status errorBackgroundColor.
			BlTheme default status successBackgroundColor}.
	classes
		with: colors
		do: [ :class :color | 
			| definitions |
			self
				assert: (class >> #color) package name
				equals: #'GToolkit-Examples-Extensions'.
			self assert: class new color equals: color.
			self
				assert: (nativeDefinitions
						noneSatisfy: [ :definition | 
							definition isMethodDefinition
								and: [ definition className = class name and: [ definition selector = #color ] ] ]).
			definitions := extensionDefinitions
					select: [ :definition | 
						definition isMethodDefinition
							and: [ definition className = class name and: [ definition selector = #color ] ] ].
			self assert: definitions size equals: 1.
			self assert: definitions first isExtensionMethod.
			self assert: definitions first source equals: (class >> #color) sourceCode ].
	^ classes
]
