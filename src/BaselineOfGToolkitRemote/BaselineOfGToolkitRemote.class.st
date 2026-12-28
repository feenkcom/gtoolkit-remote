"
Load the client and server components for remote Gt access.


"
Class {
	#name : #BaselineOfGToolkitRemote,
	#superclass : #BaselineOf,
	#category : #BaselineOfGToolkitRemote
}

{ #category : #baseline }
BaselineOfGToolkitRemote >> baseline: spec [
	<baseline>
	spec for: #'common' do: [
		spec
			baseline: 'GToolkitPhlow' with: [
				spec repository: 'github://feenkcom/gtoolkit-phlow:v0.9.281/src' ].
		spec
			baseline: 'GToolkitExamplesCommandLine' with: [
				spec repository: 'github://feenkcom/gtoolkit-examples:v0.8.168/src' ].

		spec package: 'GToolkit-RemotePhlow-DeclarativeSpecification'.
		spec package: 'GToolkit-RemotePhlow-Text'.
		spec package: 'GToolkit-RemotePhlow-Stencils' with: [
			spec requires: #(#'GToolkit-RemotePhlow-DeclarativeSpecification') ].
		spec package: 'GToolkit-RemotePhlow-Icons' with: [
			spec requires: #(#'GToolkit-RemotePhlow-Stencils') ].
		spec package: 'GToolkit-RemotePhlow-DeclarativeActions' with: [
			spec requires: #(#'GToolkit-RemotePhlow-DeclarativeSpecification') ].
		spec package: 'GToolkit-RemotePhlow-DeclarativeViews' with: [
			spec requires: #(#'GToolkit-RemotePhlow-Text' #'GToolkit-RemotePhlow-DeclarativeSpecification') ].
		spec package: 'GToolkit-RemotePhlow-DeclarativeViews-GTSpecific' with: [
			spec requires: #(#'GToolkit-RemotePhlow-DeclarativeViews') ].
		spec package: 'GToolkit-RemotePhlow-PhlowActions' with: [
			spec requires: #(#GToolkitPhlow) ].
		spec package: 'GToolkit-RemotePhlow-ObjectComparer' with: [
			spec requires: #(#'GToolkit-RemotePhlow-DeclarativeSpecification') ].
		spec package: 'GToolkit-RemotePhlow-PhlowViews' with: [
			spec requires: #(#GToolkitPhlow #'GToolkit-RemotePhlow-Text') ].
		spec package: 'GToolkit-RemotePhlow-InspectorCore' with: [
			spec requires: #(#'GToolkit-RemotePhlow-PhlowViews') ].
		spec package: 'GToolkit-RemotePhlow-Examples' with: [
			spec requires: #(#'GToolkit-RemotePhlow-Stencils') ].
		spec package: 'GToolkit-RemoteGt-LocalPhlow' with: [
			spec requires: #(#'GToolkit-RemotePhlow-PhlowViews') ].
		spec package: 'GToolkit-RemoteGt' with: [
			spec requires: #(#GToolkitExamplesCommandLine #GToolkitPhlow #'GToolkit-RemotePhlow-DeclarativeActions' #'GToolkit-RemotePhlow-DeclarativeViews-GTSpecific' #'GToolkit-RemotePhlow-PhlowActions' #'GToolkit-RemotePhlow-PhlowViews' #'GToolkit-RemotePhlow-Examples') ].
		spec package: 'GToolkit-RemoteGt-Examples' with: [
			spec requires: #(#'GToolkit-RemoteGt') ].
		spec package: 'GToolkit-RemotePhlow-Export' with: [
			spec requires: #(#'GToolkit-RemoteGt') ].
		spec package: 'GToolkit-RemotePhlow-Export-Examples' with: [
			spec requires: #(#'GToolkit-RemotePhlow-Export' #'GToolkit-RemotePhlow-Examples') ].
		spec package: 'GToolkit-RemoteGt-Icons' with: [
			spec requires: #(#'GToolkit-RemoteGt' #'GToolkit-RemotePhlow-DeclarativeActions') ].
		spec package: 'GToolkit-RemoteGt-Lepiter' with: [
			spec requires: #(#'GToolkit-RemoteGt') ].
		spec package: 'GToolkit-RemoteGt-InspectorCore' with: [
			spec requires: #(#'GToolkit-RemoteGt') ].
		spec package: 'GToolkit-RemoteGt-Stencils' with: [
			spec requires: #(#'GToolkit-RemotePhlow-Stencils') ].
		spec package: 'GToolkit-RemotePhlow-GeolifeDemo'.
		spec package: 'GToolkit-RemotePhlow-GeolifeDemo-GTSpecific' with: [
			spec requires: #(#'GToolkit-RemotePhlow-GeolifeDemo') ].
		spec package: 'GToolkit-RemotePhlow-MoviesDemo'.
		spec package: 'GToolkit-RemotePhlow-MoviesDemo-GTSpecific' with: [
			spec requires: #(#'GToolkit-RemotePhlow-MoviesDemo') ].
	]
]
