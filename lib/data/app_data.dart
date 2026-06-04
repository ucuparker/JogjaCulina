class Culinary {
  final String id, name, category, rating, description, address, tag, distance, imageUrl, mapsUrl;
  final List<String> ingredients;
  Culinary({
    required this.id, required this.name, required this.category, required this.rating, 
    required this.description, required this.address, required this.tag, required this.distance, 
    required this.ingredients, required this.imageUrl, required this.mapsUrl
  });
}

class QuizQuestion {
  final String question, correctAnswer;
  final List<String> options;
  QuizQuestion({required this.question, required this.options, required this.correctAnswer});
}

class AppData {
  // 8 DATA KULINER LENGKAP DENGAN GAMBAR & MAPS
  static List<Culinary> culinaryList = [
    Culinary(
      id: '1', name: 'Gudeg Yu Djum', category: 'Tradisional', rating: '4.8',
      description: 'Gudeg adalah hidangan khas Yogyakarta yang terbuat dari nangka muda yang dimasak perlahan dengan santan, gula aren, dan rempah-rempah.',
      address: 'Jl. Wijilan No.167, Panembahan, Kraton, Yogyakarta',
      tag: 'Legendaris', distance: '2.5 km',
      ingredients: ['Nangka Muda', 'Santan Kental', 'Gula Aren'],
      imageUrl: 'assets/Gudeg.jpg',
      mapsUrl: 'https://www.google.com/maps/search/?api=1&query=Gudeg+Yu+Djum+Wijilan',
    ),
    Culinary(
      id: '2', name: 'Sate Klathak Pak Bari', category: 'Tradisional', rating: '4.8',
      description: 'Sate kambing legendaris yang dibakar menggunakan jeruji besi sepeda untuk distribusi panas yang sempurna.',
      address: 'Pasar Wonokromo, Jl. Imogiri Timur No.5, Bantul, Yogyakarta',
      tag: 'Dine-in', distance: '2.4 km',
      ingredients: ['Daging Kambing', 'Garam', 'Bawang Putih'],
      imageUrl: 'assets/klathak.jpg',
      mapsUrl: 'https://www.google.com/maps/search/?api=1&query=Sate+Klathak+Pak+Bari+Bantul',
    ),
    Culinary(
      id: '3', name: 'Bakmi Jawa Pak Pale', category: 'Street Food', rating: '4.9',
      description: 'Mie kuning khas Jawa yang dimasak secara tradisional menggunakan tungku arang (anglo) dengan kuah kaldu ayam kampung yang gurih.',
      address: 'Jl. Alun-Alun Utara, Panembahan, Kraton, Yogyakarta',
      tag: 'Legendaris', distance: '1.8 km',
      ingredients: ['Mie Kuning', 'Telur Bebek', 'Ayam Kampung'],
      imageUrl: 'assets/bakmijawa.jpg',
      mapsUrl: 'https://www.google.com/maps/search/?api=1&query=Bakmi+Jawa+Pak+Pale',
    ),
    Culinary(
      id: '4', name: 'Kopi Joss Lik Man', category: 'Minuman', rating: '4.8',
      description: 'Kopi hitam unik dengan celupan arang panas yang memberikan aroma smoky yang khas dan dipercaya dapat menetralisir kafein.',
      address: 'Kawasan Stasiun Tugu, Jl. Wongsodirjan, Sosromenduran, Yogyakarta',
      tag: 'Ikonik', distance: '1.2 km',
      ingredients: ['Kopi Hitam', 'Gula', 'Arang Panas'],
      imageUrl: 'assets/kopijoss.jpg',
      mapsUrl: 'https://www.google.com/maps/search/?api=1&query=Kopi+Joss+Lik+Man',
    ),
    Culinary(
      id: '5', name: 'Lumpia Samijaya', category: 'Street Food', rating: '4.9',
      description: 'Lumpia legendaris di kawasan Malioboro dengan isian ayam dan rebung yang gurih, disajikan dengan saus bawang putih.',
      address: 'Jl. Malioboro No.18, Suryatmajan, Danurejan, Yogyakarta',
      tag: 'Camilan', distance: '1.5 km',
      ingredients: ['Rebung', 'Daging Ayam', 'Kulit Lumpia'],
      imageUrl: 'assets/lumpia.jpg',
      mapsUrl: 'https://www.google.com/maps/search/?api=1&query=Lumpia+Samijaya+Malioboro',
    ),
    Culinary(
      id: '6', name: 'Sate Kere Beringharjo', category: 'Street Food', rating: '4.7',
      description: 'Sate legendaris dari lemak sapi atau tempe gembus yang dibakar dengan bumbu kecap manis dan disiram sambal kacang.',
      address: 'Pasar Beringharjo, Jl. Margo Mulyo No.16, Yogyakarta',
      tag: 'Bakaran', distance: '1.6 km',
      ingredients: ['Lemak Sapi', 'Tempe Gembus', 'Bumbu Kacang'],
      imageUrl: 'assets/satekere.jpg',
      mapsUrl: 'https://www.google.com/maps/search/?api=1&query=Sate+Kere+Beringharjo',
    ),
    Culinary(
      id: '7', name: 'Bakpia Pathok 25', category: 'Oleh-oleh', rating: '4.8',
      description: 'Kue lembut berisi kacang hijau manis yang dipanggang. Oleh-oleh klasik yang wajib dibawa pulang dari Yogyakarta.',
      address: 'Jl. AIP KS Tubun Blok NG I No.504, Kadipaten, Kraton, Yogyakarta',
      tag: 'Populer', distance: '3.0 km',
      ingredients: ['Kacang Hijau', 'Tepung Terigu', 'Gula'],
      imageUrl: 'assets/bakpia.jpg',
      mapsUrl: 'https://www.google.com/maps/search/?api=1&query=Bakpia+Pathok+25',
    ),
    Culinary(
      id: '8', name: 'Mangut Lele Mbah Marto', category: 'Tradisional', rating: '4.7',
      description: 'Ikan lele asap yang dimasak perlahan di dalam kuah santan berwarna kuning kemerahan yang pedas dan sangat gurih.',
      address: 'Nggeneng, Panggungharjo, Sewon, Bantul, Yogyakarta',
      tag: 'Pedas Gurih', distance: '6.5 km',
      ingredients: ['Lele Asap', 'Santan', 'Cabai', 'Rempah'],
      imageUrl: 'assets/mangutlele.jpg',
      mapsUrl: 'https://www.google.com/maps/search/?api=1&query=Mangut+Lele+Mbah+Marto',
    ),
  ];

  // 10 SOAL KUIS
  static List<QuizQuestion> quizQuestions = [
    QuizQuestion(
      question: 'Apa bahan utama dari Gudeg?', //
      options: ['Nangka Muda', 'Pisang', 'Pepaya', 'Singkong'], //
      correctAnswer: 'Nangka Muda', //
    ),
    QuizQuestion(
      question: 'Sate Klathak menggunakan tusuk dari...', //
      options: ['Bambu', 'Jeruji Besi Sepeda', 'Lidi', 'Kawat'], //
      correctAnswer: 'Bambu', //
    ),
    QuizQuestion(
      question: 'Keunikan dari Kopi Joss adalah penyajiannya yang menggunakan...',
      options: ['Susu Kental Manis', 'Jahe Merah', 'Arang Panas', 'Telur Mentah'],
      correctAnswer: 'Arang Panas',
    ),
    QuizQuestion(
      question: 'Di jalan manakah Lumpia Samijaya yang legendaris berada?',
      options: ['Jl. Kaliurang', 'Jl. Malioboro', 'Jl. Wijilan', 'Jl. Prawirotaman'],
      correctAnswer: 'Jl. Malioboro',
    ),
    QuizQuestion(
      question: 'Sate Kere aslinya terbuat dari bahan apa?',
      options: ['Daging Sapi Mahal', 'Lemak Sapi & Tempe Gembus', 'Daging Ayam', 'Daging Kambing'],
      correctAnswer: 'Lemak Sapi & Tempe Gembus',
    ),
    QuizQuestion(
      question: 'Oleh-oleh kue berisi kacang hijau yang sangat terkenal dari Jogja adalah...',
      options: ['Geplak', 'Yangko', 'Bakpia', 'Cethil'],
      correctAnswer: 'Bakpia',
    ),
    QuizQuestion(
      question: 'Kawasan di Jogja yang terkenal sebagai pusat penjual Gudeg adalah...',
      options: ['Wijilan', 'Kotagede', 'Kaliurang', 'Bantul'],
      correctAnswer: 'Wijilan',
    ),
    QuizQuestion(
      question: 'Bakmi Jawa Pak Pale dimasak secara tradisional menggunakan...',
      options: ['Kompor Gas', 'Oven', 'Tungku Arang (Anglo)', 'Microwave'],
      correctAnswer: 'Tungku Arang (Anglo)',
    ),
    QuizQuestion(
      question: 'Makanan pedas berisi koyor (otot sapi) yang populer di Jogja disebut...',
      options: ['Oseng Mercon', 'Mangut Lele', 'Brongkos', 'Gudeg Mercon'],
      correctAnswer: 'Oseng Mercon',
    ),
    QuizQuestion(
      question: 'Gudeg memiliki cita rasa dominan yang seperti apa?',
      options: ['Asam Pedas', 'Manis Gurih', 'Pahit', 'Sangat Asin'],
      correctAnswer: 'Manis Gurih',
    ),
  ];
}