import 'package:ecommerce_app/feature/view/tabs/amazonlikepage/model/amazonlikecard_model.dart';
import 'package:flutter/material.dart';

class AmazonItem extends StatefulWidget {
  const AmazonItem({super.key});

  @override
  _AmazonItemState createState() => _AmazonItemState();
}

class _AmazonItemState extends State<AmazonItem> with TickerProviderStateMixin {
  int? expandedIndex;
  late AnimationController _animationController;
  late Animation<double> _slideAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: Duration(milliseconds: 400),
      vsync: this,
    );

    _slideAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.elasticOut),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeIn),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  final List<CardData> cardItems = [
    CardData(
      title: "العروض",
      color: Color.fromARGB(255, 88, 133, 178),
      image: "🎁",
      hasExpansion: true,
      expansionItems: [
        ExpansionItem("برايم فيديو", "prime video", Colors.blue),
        ExpansionItem("قم بتجربة برايم", "prime", Colors.blue),
        ExpansionItem("برايم ميوزك", "prime music", Colors.blue),
      ],
    ),
    CardData(
      title: "برايم",
      color: Color.fromARGB(255, 88, 133, 178),
      image: "📦",
      hasExpansion: true,
      expansionItems: [
        ExpansionItem("برايم فيديو", "prime video", Colors.blue),
        ExpansionItem("قم بتجربة برايم", "prime", Colors.blue),
        ExpansionItem("برايم ميوزك", "prime music", Colors.blue),
      ],
    ),
    CardData(
      title: "العناية الشخصية والصحية",
      color: Color.fromARGB(255, 88, 133, 178),
      image: "🧴",
      hasExpansion: true,
      expansionItems: [
        ExpansionItem("برايم فيديو", "prime video", Colors.blue),
        ExpansionItem("قم بتجربة برايم", "prime", Colors.blue),
        ExpansionItem("برايم ميوزك", "prime music", Colors.blue),
      ],
    ),
    CardData(
      title: "العناية الشخصية والصحية",
      color: Color.fromARGB(255, 88, 133, 178),
      image: "🧴",
      hasExpansion: true,
      expansionItems: [
        ExpansionItem("برايم فيديو", "prime video", Colors.blue),
        ExpansionItem("قم بتجربة برايم", "prime", Colors.blue),
        ExpansionItem("برايم ميوزك", "prime music", Colors.blue),
      ],
    ),
    CardData(
      title: "العناية الشخصية والصحية",
      color: Color.fromARGB(255, 88, 133, 178),
      image: "🧴",
      hasExpansion: true,
      expansionItems: [
        ExpansionItem("برايم فيديو", "prime video", Colors.blue),
        ExpansionItem("قم بتجربة برايم", "prime", Colors.blue),
        ExpansionItem("برايم ميوزك", "prime music", Colors.blue),
      ],
    ),
    CardData(
      title: "العناية الشخصية والصحية",
      color: Color.fromARGB(255, 88, 133, 178),
      image: "🧴",
      hasExpansion: true,
      expansionItems: [
        ExpansionItem("برايم فيديو", "prime video", Colors.blue),
        ExpansionItem("قم بتجربة برايم", "prime", Colors.blue),
        ExpansionItem("برايم ميوزك", "prime music", Colors.blue),
      ],
    ),
    CardData(
      title: "العناية الشخصية والصحية",
      color: Color.fromARGB(255, 88, 133, 178),
      image: "🧴",
      hasExpansion: true,
      expansionItems: [
        ExpansionItem("برايم فيديو", "prime video", Colors.blue),
        ExpansionItem("قم بتجربة برايم", "prime", Colors.blue),
        ExpansionItem("برايم ميوزك", "prime music", Colors.blue),
      ],
    ),
    CardData(
      title: "السوبرماركت",
      color: Color.fromARGB(255, 88, 133, 178),
      image: "🛒",
      hasExpansion: true,
      expansionItems: [
        ExpansionItem("خضروات طازجة", "fresh", Colors.green),
        ExpansionItem("منتجات الألبان", "dairy", Colors.orange),
      ],
    ),
    CardData(
      title: "الأزياء والجمال",
      color: Color.fromARGB(255, 88, 133, 178),
      image: "👜",
      hasExpansion: true,
      expansionItems: [
        ExpansionItem("برايم فيديو", "prime video", Colors.blue),
        ExpansionItem("قم بتجربة برايم", "prime", Colors.blue),
        ExpansionItem("برايم ميوزك", "prime music", Colors.blue),
      ],
    ),
    CardData(
      title: "الأزياء والجمال",
      color: Color.fromARGB(255, 88, 133, 178),
      image: "👜",
      hasExpansion: true,
      expansionItems: [
        ExpansionItem("برايم فيديو", "prime video", Colors.blue),
        ExpansionItem("قم بتجربة برايم", "prime", Colors.blue),
        ExpansionItem("برايم ميوزك", "prime music", Colors.blue),
      ],
    ),
    CardData(
      title: "الأزياء والجمال",
      color: Color.fromARGB(255, 88, 133, 178),
      image: "👜",
      hasExpansion: true,
      expansionItems: [
        ExpansionItem("برايم فيديو", "prime video", Colors.blue),
        ExpansionItem("قم بتجربة برايم", "prime", Colors.blue),
        ExpansionItem("برايم ميوزك", "prime music", Colors.blue),
      ],
    ),
    CardData(
      title: "الأزياء والجمال",
      color: Color.fromARGB(255, 88, 133, 178),
      image: "👜",
      hasExpansion: true,
      expansionItems: [
        ExpansionItem("برايم فيديو", "prime video", Colors.blue),
        ExpansionItem("قم بتجربة برايم", "prime", Colors.blue),
        ExpansionItem("برايم ميوزك", "prime music", Colors.blue),
      ],
    ),
    CardData(
      title: "الأزياء والجمال",
      color: Color.fromARGB(255, 88, 133, 178),
      image: "👜",
      hasExpansion: true,
      expansionItems: [
        ExpansionItem("برايم فيديو", "prime video", Colors.blue),
        ExpansionItem("قم بتجربة برايم", "prime", Colors.blue),
        ExpansionItem("برايم ميوزك", "prime music", Colors.blue),
      ],
    ),
    CardData(
      title: "مستلزمات الحيوانات الأليفة",
      color: Color.fromARGB(255, 88, 133, 178),
      image: "🐕",
      hasExpansion: true,
      expansionItems: [
        ExpansionItem("برايم فيديو", "prime video", Colors.blue),
        ExpansionItem("قم بتجربة برايم", "prime", Colors.blue),
        ExpansionItem("برايم ميوزك", "prime music", Colors.blue),
      ],
    ),
  ];

  void toggleExpansion(int index) {
    setState(() {
      if (expandedIndex == index) {
        expandedIndex = null;
        _animationController.reverse();
      } else {
        if (expandedIndex != null) {
          _animationController.reset();
        }
        expandedIndex = index;
        _animationController.forward();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Expanded(
            child: CustomScrollView(
              slivers: [
                SliverPadding(
                  padding: EdgeInsets.all(16),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) => _buildCardPair(index),
                      childCount: (cardItems.length / 2).ceil(),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCardPair(int pairIndex) {
    int leftIndex = pairIndex * 2;
    int rightIndex = leftIndex + 1;

    bool hasLeftCard = leftIndex < cardItems.length;
    bool hasRightCard = rightIndex < cardItems.length;

    bool hasExpansionHere =
        (expandedIndex == leftIndex) ||
        (hasRightCard && expandedIndex == rightIndex);

    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (hasLeftCard)
              Expanded(child: _buildCard(cardItems[leftIndex], leftIndex)),

            if (hasLeftCard && hasRightCard) SizedBox(width: 12),

            if (hasRightCard)
              Expanded(child: _buildCard(cardItems[rightIndex], rightIndex))
            else
              Expanded(child: SizedBox()),
          ],
        ),

        if (hasExpansionHere)
          AnimatedBuilder(
            animation: _slideAnimation,
            builder: (context, child) {
              return ClipRect(
                child: Align(
                  alignment: Alignment.topCenter,
                  heightFactor: _slideAnimation.value,
                  child: Container(
                    margin: EdgeInsets.only(top: 16, bottom: 8),
                    child: FadeTransition(
                      opacity: _fadeAnimation,
                      child: _buildExpansionContent(),
                    ),
                  ),
                ),
              );
            },
          ),

        SizedBox(height: 16),
      ],
    );
  }

  Widget _buildCard(CardData cardData, int index) {
    bool isExpanded = expandedIndex == index;

    return GestureDetector(
      onTap: () {
        if (cardData.hasExpansion) {
          toggleExpansion(index);
        }
      },
      child: AnimatedContainer(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isExpanded ? Colors.blue : Colors.grey[200]!,
            width: isExpanded ? 2.5 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color:
                  isExpanded
                      ? Colors.blue.withOpacity(0.15)
                      : Colors.black.withOpacity(0.06),
              blurRadius: isExpanded ? 12 : 6,
              offset: Offset(0, isExpanded ? 6 : 3),
            ),
          ],
        ),
        child: Column(
          children: [
            Container(
              height: 120,
              decoration: BoxDecoration(
                color: cardData.color,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(15),
                  topRight: Radius.circular(15),
                ),
              ),
              child: Stack(
                children: [
                  Center(
                    child: Text(cardData.image, style: TextStyle(fontSize: 48)),
                  ),

                  if (cardData.hasExpansion)
                    Positioned(
                      top: 8,
                      right: 8,
                      child: AnimatedRotation(
                        duration: Duration(milliseconds: 300),
                        turns: isExpanded ? 0.5 : 0,
                        child: Container(
                          padding: EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.9),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.expand_more,
                            size: 18,
                            color: Colors.grey[600],
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),

            Container(
              height: 55,
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Center(
                child: Text(
                  cardData.title,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                    height: 1.3,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExpansionContent() {
    if (expandedIndex == null || !cardItems[expandedIndex!].hasExpansion) {
      return SizedBox();
    }

    CardData expandedCard = cardItems[expandedIndex!];

    return Container(
      width: double.infinity,
      margin: EdgeInsets.symmetric(horizontal: 4),
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Colors.white, Colors.blue[50]!],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.blue[100]!, width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.withOpacity(0.1),
            blurRadius: 20,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.blue[100],
                  shape: BoxShape.circle,
                ),
                child: Text(expandedCard.image, style: TextStyle(fontSize: 20)),
              ),
              SizedBox(width: 12),
              Expanded(
                child: Text(
                  expandedCard.title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue[800],
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: 16),

          ...expandedCard.expansionItems!
              .map(
                (item) => Container(
                  margin: EdgeInsets.only(bottom: 12),
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey[200]!),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.04),
                        blurRadius: 8,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: item.color,
                          shape: BoxShape.circle,
                        ),
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          item.title,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: item.color,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          item.subtitle,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              )
              .toList(),
        ],
      ),
    );
  }
}
