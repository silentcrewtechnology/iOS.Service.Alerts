// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
	name: "AlertService",
	platforms: [
		.iOS(.v15),
	],
	products: [
		.library(
			name: "AlertService",
			targets: [
				"AlertService",
				"AlertExtensions"
			]
		),
	],
	targets: [
		.target(
			name: "AlertService",
			dependencies: [
				.target(name: "AlertExtensions"),
			]
		),
		.target(
			name: "AlertExtensions")
	]
)

