Extension { #name : #GtPhlowListingViewMultipleSelection }

{ #category : #'*GToolkit-RemoteGt' }
GtPhlowListingViewMultipleSelection >> asRemoteSelection [
	^ GtRemotePhlowListingViewMultipleSelection new
		selectionItems: (self selectionItems collect: [ :each | each asRemoteSelectionItem ])
]
