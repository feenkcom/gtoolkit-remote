Extension { #name : #GtPhlowListingViewSingleSelection }

{ #category : #'*GToolkit-RemoteGt' }
GtPhlowListingViewSingleSelection >> asRemoteSelection [
	^ GtRemotePhlowListingViewSingleSelection new
		selectionItem: self selectionItem asRemoteSelectionItem
]
