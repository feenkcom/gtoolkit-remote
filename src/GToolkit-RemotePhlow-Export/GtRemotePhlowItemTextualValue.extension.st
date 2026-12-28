Extension { #name : #GtRemotePhlowItemTextualValue }

{ #category : #'*GToolkit-RemotePhlow-Export' }
GtRemotePhlowItemTextualValue >> exportedCell [
	^GtPhlowExportedTextCell string: itemText asString
]

{ #category : #'*GToolkit-RemotePhlow-Export' }
GtRemotePhlowItemTextualValue >> exportedCells [
	^{self exportedCell}
]
