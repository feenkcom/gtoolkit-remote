Extension { #name : #GtRemotePhlowItemErrorValue }

{ #category : #'*GToolkit-RemotePhlow-Export' }
GtRemotePhlowItemErrorValue >> exportedCell [
	^GtPhlowExportedErrorCell string: itemText asString
]
