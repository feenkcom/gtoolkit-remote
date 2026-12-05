Extension { #name : #GtExampleResultErrorValue }

{ #category : #'*GT4PharoLink' }
GtExampleResultErrorValue >> asGtSimplifiedExampleResultValue [

	^ GtExampleResultSimplifiedErrorValue new description:
		  self exception printString
]
