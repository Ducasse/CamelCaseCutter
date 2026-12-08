"
I describe how Metacello loads the CamelCaseCutter project: the package `CamelCaseCutter` and its tests `CamelCaseCutter-Tests`.

## Usage

Metacello finds me by name when it is asked for the baseline `'CamelCaseCutter'`:

```
Metacello new
	baseline: 'CamelCaseCutter';
	repository: 'github://Ducasse/CamelCaseCutter:master/src';
	load
```

The group `'Core'` loads only the cutter, `'Tests'` adds its tests, and `'default'` loads both.

## Design Rationale

- The project depends only on kernel packages, so I declare no external dependency.
"
Class {
	#name : 'BaselineOfCamelCaseCutter',
	#superclass : 'BaselineOf',
	#category : 'BaselineOfCamelCaseCutter',
	#package : 'BaselineOfCamelCaseCutter'
}

{ #category : 'baselines' }
BaselineOfCamelCaseCutter >> baseline: spec [

	<baseline>
	spec for: #common do: [
		spec
			package: 'CamelCaseCutter';
			package: 'CamelCaseCutter-Tests' with: [ spec requires: #( 'CamelCaseCutter' ) ].
		spec
			group: 'Core' with: #( 'CamelCaseCutter' );
			group: 'Tests' with: #( 'CamelCaseCutter-Tests' );
			group: 'default' with: #( 'Core' 'Tests' ) ]
]
