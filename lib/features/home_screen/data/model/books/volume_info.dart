import 'image_links.dart';
import 'industry_identifier.dart';
import 'panelization_summary.dart';
import 'reading_modes.dart';

class VolumeInfo {
	String? title;
	String? subtitle;
	List<String>? authors;
	String? publisher;
	String? publishedDate;
	String? description;
	List<IndustryIdentifier>? industryIdentifiers;
	ReadingModes? readingModes;
	int? pageCount;
	String? printType;
	List<String>? categories;
	String? maturityRating;
	bool? allowAnonLogging;
	String? contentVersion;
	PanelizationSummary? panelizationSummary;
	ImageLinks? imageLinks;
	String? language;
	String? previewLink;
	String? infoLink;
	String? canonicalVolumeLink;

	VolumeInfo({
		this.title,
		this.subtitle,
		this.authors,
		this.publisher,
		this.publishedDate,
		this.description,
		this.industryIdentifiers,
		this.readingModes,
		this.pageCount,
		this.printType,
		this.categories,
		this.maturityRating,
		this.allowAnonLogging,
		this.contentVersion,
		this.panelizationSummary,
		this.imageLinks,
		this.language,
		this.previewLink,
		this.infoLink,
		this.canonicalVolumeLink,
	});

	factory VolumeInfo.fromJson(Map<String, dynamic> json) => VolumeInfo(
		title: json['title']?.toString(),
		subtitle: json['subtitle']?.toString(),
		authors: (json['authors'] as List?)
				?.map((e) => e?.toString() ?? "")
				.where((e) => e.isNotEmpty)
				.toList(),
		publisher: json['publisher']?.toString(),
		publishedDate: json['publishedDate']?.toString(),
		description: json['description']?.toString(),
		industryIdentifiers: (json['industryIdentifiers'] as List?)
				?.map((e) => e == null
				? null
				: IndustryIdentifier.fromJson(
				e as Map<String, dynamic>))
				.whereType<IndustryIdentifier>()
				.toList(),
		readingModes: json['readingModes'] == null
				? null
				: ReadingModes.fromJson(
				json['readingModes'] as Map<String, dynamic>),
		pageCount: (json['pageCount'] is int)
				? json['pageCount'] as int
				: int.tryParse(json['pageCount']?.toString() ?? ''),
		printType: json['printType']?.toString(),
		categories: (json['categories'] as List?)
				?.map((e) => e?.toString() ?? "")
				.where((e) => e.isNotEmpty)
				.toList(),
		maturityRating: json['maturityRating']?.toString(),
		allowAnonLogging: json['allowAnonLogging'] as bool?,
		contentVersion: json['contentVersion']?.toString(),
		panelizationSummary: json['panelizationSummary'] == null
				? null
				: PanelizationSummary.fromJson(
				json['panelizationSummary'] as Map<String, dynamic>),
		imageLinks: json['imageLinks'] == null
				? null
				: ImageLinks.fromJson(
				json['imageLinks'] as Map<String, dynamic>),
		language: json['language']?.toString(),
		previewLink: json['previewLink']?.toString(),
		infoLink: json['infoLink']?.toString(),
		canonicalVolumeLink: json['canonicalVolumeLink']?.toString(),
	);

	Map<String, dynamic> toJson() => {
		'title': title,
		'subtitle': subtitle,
		'authors': authors,
		'publisher': publisher,
		'publishedDate': publishedDate,
		'description': description,
		'industryIdentifiers':
		industryIdentifiers?.map((e) => e.toJson()).toList(),
		'readingModes': readingModes?.toJson(),
		'pageCount': pageCount,
		'printType': printType,
		'categories': categories,
		'maturityRating': maturityRating,
		'allowAnonLogging': allowAnonLogging,
		'contentVersion': contentVersion,
		'panelizationSummary': panelizationSummary?.toJson(),
		'imageLinks': imageLinks?.toJson(),
		'language': language,
		'previewLink': previewLink,
		'infoLink': infoLink,
		'canonicalVolumeLink': canonicalVolumeLink,
	};
}
