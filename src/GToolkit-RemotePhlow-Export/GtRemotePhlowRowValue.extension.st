Extension { #name : #GtRemotePhlowRowValue }

{ #category : #'*GToolkit-RemotePhlow-Export' }
GtRemotePhlowRowValue >> exportedCells [
	^columnValues asArray collect: [:each | each exportedCell]
]
