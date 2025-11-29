import 'package:equatable/equatable.dart';

class SuggestedReplyModel extends Equatable {
  const SuggestedReplyModel({required this.style, required this.text});

  final String style;
  final String text;

  factory SuggestedReplyModel.fromJson(Map<String, dynamic> json) {
    return SuggestedReplyModel(
      style: json['style'] as String,
      text: json['text'] as String,
    );
  }

  Map<String, dynamic> toJson() => {'style': style, 'text': text};

  @override
  List<Object?> get props => [style, text];
}

class FullAnalysisModel extends Equatable {
  const FullAnalysisModel({
    required this.relationshipScore,
    required this.interestLevel,
    required this.toxicityLevel,
    required this.trustLevel,
    required this.header,
    required this.summary,
    required this.redFlags,
    required this.greenFlags,
    required this.behaviorChange,
    required this.behaviorComment,
    required this.analysisText,
    required this.suggestedReplies,
    required this.funFact,
  });

  final int relationshipScore;
  final int interestLevel;
  final int toxicityLevel;
  final int trustLevel;
  final String header;
  final String summary;
  final List<String> redFlags;
  final List<String> greenFlags;
  final String? behaviorChange;
  final String? behaviorComment;
  final String analysisText;
  final List<SuggestedReplyModel> suggestedReplies;
  final String? funFact;

  factory FullAnalysisModel.fromJson(Map<String, dynamic> json) {
    final data = json;
    return FullAnalysisModel(
      relationshipScore: data['relationship_score'] as int,
      interestLevel: data['interest_level'] as int,
      toxicityLevel: data['toxicity_level'] as int,
      trustLevel: data['trust_level'] as int,
      header: data['header'] as String,
      summary: data['summary'] as String,
      redFlags: List<String>.from(data['red_flags'] as List),
      greenFlags: List<String>.from(data['green_flags'] as List),
      behaviorChange: data['behavior_change'] as String?,
      behaviorComment: data['behavior_comment'] as String?,
      analysisText: data['analysis_text'] as String,
      suggestedReplies: (data['suggested_replies'] as List)
          .map(
            (item) =>
                SuggestedReplyModel.fromJson(item as Map<String, dynamic>),
          )
          .toList(),
      funFact: data['fun_fact'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
    'relationship_score': relationshipScore,
    'interest_level': interestLevel,
    'toxicity_level': toxicityLevel,
    'trust_level': trustLevel,
    'header': header,
    'summary': summary,
    'red_flags': redFlags,
    'green_flags': greenFlags,
    'behavior_change': behaviorChange,
    'behavior_comment': behaviorComment,
    'analysis_text': analysisText,
    'suggested_replies': suggestedReplies.map((e) => e.toJson()).toList(),
    'fun_fact': funFact,
  };

  @override
  List<Object?> get props => [
    relationshipScore,
    interestLevel,
    toxicityLevel,
    trustLevel,
    header,
    summary,
    redFlags,
    greenFlags,
    behaviorChange,
    behaviorComment,
    analysisText,
    suggestedReplies,
    funFact,
  ];
}

class AnalyzeFreeResponse extends Equatable {
  const AnalyzeFreeResponse({required this.status, required this.data});

  final String status;
  final FullAnalysisModel data;

  factory AnalyzeFreeResponse.fromJson(Map<String, dynamic> json) {
    return AnalyzeFreeResponse(
      status: json['status'] as String,
      data: FullAnalysisModel.fromJson(json['data'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() => {'status': status, 'data': data.toJson()};

  @override
  List<Object?> get props => [status, data];
}
