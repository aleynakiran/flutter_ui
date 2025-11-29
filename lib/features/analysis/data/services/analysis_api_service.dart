import 'dart:async';

import '../models/full_analysis_model.dart';

/// Placeholder service where real FastAPI calls will live later.
class AnalysisApiService {
  Future<FullAnalysisModel> analyzeFree({
    required String conversationSnippet,
    required String userSign,
    required String partnerSign,
    required String deviceId,
  }) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 2));

    const mockJson = {
      'relationship_score': 57,
      'interest_level': 43,
      'toxicity_level': 55,
      'trust_level': 48,
      'header': 'Enerjisi karışık bir sohbet',
      'summary': 'Konuşmada hem yakınlık hem de hafif gerilim izleri var...',
      'red_flags': [
        'Arada pasif-agresif ifadeler var.',
        'Yanıt gecikmeleri gerilimi artırıyor.',
      ],
      'green_flags': [
        'İlgi gösteren sorular sorulmuş.',
        'Empati yapma denemeleri var.',
      ],
      'behavior_change': 'increase',
      'behavior_comment':
          'Son günlerde cevap verme hızı belirgin şekilde düşmüş.',
      'analysis_text':
          'Metinde küçük iğnelemeler, dalga geçmeler var. Partnerin aslında ilgileniyor ama bunu çok üstten ve kontrollü bir yerden yapıyor. Sen de sessizleşerek tepki veriyorsun.',
      'suggested_replies': [
        {
          'style': 'Cool',
          'text': 'Belli ki yoğun geçiyor, sakinleşince konuşalım mı?',
        },
        {
          'style': 'Romantik',
          'text': 'Seni anlıyorum, birlikte nefes alacak bir plan yapalım mı?',
        },
        {
          'style': 'Toksik',
          'text': 'Haha, yine dertliyiz. Ben yokken daha keyifli misin?',
        },
      ],
      'fun_fact': 'Merkür retrosunda böyle anlaşmazlıklar sık görülür. Sabret!',
    };

    return FullAnalysisModel.fromJson(mockJson);
  }
}
