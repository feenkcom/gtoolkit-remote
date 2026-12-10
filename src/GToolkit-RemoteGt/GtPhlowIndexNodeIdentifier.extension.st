Extension { #name : #GtPhlowIndexNodeIdentifier }

{ #category : #'*GToolkit-RemoteGt' }
GtPhlowIndexNodeIdentifier >> asRemoteNodeIdentifier [
	^ GtRemotePhlowNodeIdentifier forListIndex: self nodeIndex
]
