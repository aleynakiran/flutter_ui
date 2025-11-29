import '../analysis/data/models/full_analysis_model.dart';

class HomeMocks {
  static final List<FullAnalysisModel> recentAnalyses = [
    FullAnalysisModel(
      relationshipScore: 72,
      interestLevel: 64,
      toxicityLevel: 32,
      trustLevel: 70,
      header: 'Nazik ama soğuk',
      summary: 'Partnerin ilgili ama mesafeli. Senden adım bekliyor olabilir.',
      redFlags: const ['Cevaplar kısa ve resmi kalmış.'],
      greenFlags: const ['Seni günlük rutinine dahil ediyor.'],
      behaviorChange: null,
      behaviorComment: null,
      analysisText: 'Detaylı metin',
      suggestedReplies: const [
        SuggestedReplyModel(style: 'Cool', text: ''),
        SuggestedReplyModel(style: 'Romantik', text: ''),
        SuggestedReplyModel(style: 'Toksik', text: ''),
      ],
      funFact: null,
    ),
    FullAnalysisModel(
      relationshipScore: 57,
      interestLevel: 43,
      toxicityLevel: 55,
      trustLevel: 48,
      header: 'Enerji karışık',
      summary: 'Hem yakınlık hem de hafif gerilim var.',
      redFlags: const [],
      greenFlags: const [],
      behaviorChange: null,
      behaviorComment: null,
      analysisText: 'Detaylı metin',
      suggestedReplies: const [
        SuggestedReplyModel(style: 'Cool', text: ''),
        SuggestedReplyModel(style: 'Romantik', text: ''),
        SuggestedReplyModel(style: 'Toksik', text: ''),
      ],
      funFact: null,
    ),
    FullAnalysisModel(
      relationshipScore: 38,
      interestLevel: 28,
      toxicityLevel: 71,
      trustLevel: 30,
      header: 'Riskli hava',
      summary: 'Sarkastik ifadeler ilişkiyi zedeliyor.',
      redFlags: const [],
      greenFlags: const [],
      behaviorChange: null,
      behaviorComment: null,
      analysisText: 'Detaylı metin',
      suggestedReplies: const [
        SuggestedReplyModel(style: 'Cool', text: ''),
        SuggestedReplyModel(style: 'Romantik', text: ''),
        SuggestedReplyModel(style: 'Toksik', text: ''),
      ],
      funFact: null,
    ),
  ];
}
