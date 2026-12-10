"
Examples of {{gtMethod:GtPhlowAction>>#menuItemGroup:}} with a remote menu item group configuration.
"
Class {
	#name : #GtRemotePhlowMenuItemGroupExamples,
	#superclass : #Object,
	#category : #'GToolkit-RemoteGt-Examples'
}

{ #category : #examples }
GtRemotePhlowMenuItemGroupExamples >> remoteConfigurationIsAcceptedByAction [
	<gtExample>
	<return: #GtPhlowButtonAction>
	| anAction aGroup |
	aGroup := GtRemotePhlowMenuItemGroupConfiguration new.
	anAction := GtPhlowButtonAction new.
	self assert: aGroup isPhlowMenuItemGroupConfiguration.
	anAction menuItemGroup: aGroup.
	self assert: (anAction optionAt: #menuItemGroup) equals: aGroup.
	^ anAction
]
