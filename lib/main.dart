import 'dart:convert';

import 'package:ebook_app_ui/my_tabs.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(

        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: '',),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> with SingleTickerProviderStateMixin{
  final List<String> images = [

    'assets/images/img_1.png',
    'assets/images/img_2.png',
    'assets/images/img_3.png',
    'assets/images/img.png',
  ];
   late List popularBooks;
   late ScrollController _scrollController;
   late TabController _tabController;

  void readData()
  {
    DefaultAssetBundle.of(context).loadString("assets/json/pupolar.json").then((s)
    {
      setState(() {
        popularBooks =json.decode(s);
      });
    });
  }

  @override
  void initState()
  {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _scrollController = ScrollController();
    readData();

  }

  @override
  Widget build(BuildContext context) {

    return Container(
      color: Colors.white,
      child: SafeArea(
          child: Scaffold(
            body: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,                   children: [
                      Image.asset('assets/images/menu.png',width: 24,
                          height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [

                          Image.asset('assets/images/search.png',width: 24,height: 24,),
                          SizedBox(width: 10,),
                          Image.asset('assets/images/bell.png',width: 24,height: 24,),

                        ],
                      )
                    ],
                  ),
                ),
                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 10),
                      child: Text("Popular Books",style: TextStyle(fontSize: 30,fontWeight:FontWeight.bold),),
                    )
                  ],
                ),
                SizedBox(
                  height: 180,

                  child: PageView.builder(

                      controller: PageController(viewportFraction: 0.85),
                      itemCount: popularBooks.length,
                      itemBuilder: (_,i)
                  {
                    return Container(
                      height: 180,
                        margin: EdgeInsets.only(
                          right: 12,
                          top: 12,
                          left: i == 0? 10 : 0,),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        image: DecorationImage(
                          image: AssetImage(popularBooks[i]["img"]),
                          fit: BoxFit.fill,
                        ),

                      ),
                      
                    );
                  }
                  ),
                ),
                Expanded(child: NestedScrollView
                  (
                  controller: _scrollController,
                  headerSliverBuilder: (BuildContext context, bool isScroll) {
                    return
                        [
                          SliverAppBar(
                            backgroundColor: Colors.white,
                            pinned: true,
                            bottom: PreferredSize
                              (

                              preferredSize: Size.fromHeight(50),
                              child:Container(
                                margin: const EdgeInsets.only(bottom: 20,left: 10),
                                child: TabBar(
                                  tabAlignment: TabAlignment.center,
                                  indicatorPadding: const EdgeInsets.only(),
                                  indicatorSize: TabBarIndicatorSize.label,
                                  labelPadding: EdgeInsets.only(right: 10),
                                  controller: _tabController,
                                  isScrollable: true,
                                  indicator: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    boxShadow: [
                                      BoxShadow
                                        (
                                        color: Colors.grey.withOpacity(0.2),
                                        blurRadius: 7,
                                        offset: Offset(0, 0),
                                      )
                                    ]
                                  ),
                                  tabs: const [
                                    AppTabs(color: Colors.redAccent, text: "New"),
                                    AppTabs(color: Colors.amberAccent, text: "Popular"),
                                    AppTabs(color: Colors.lightBlueAccent, text: "Trending"),
                                  ],

                                ),
                              ),

                            ),
                          )
                        ];
                  }, body: TabBarView(
                  controller: _tabController,
                    children:
                [
                  ListView.builder(

                      itemCount: popularBooks.length
                      ,itemBuilder: (_,i)
                  {
                    return Container(
                      margin: EdgeInsets.only(right: 20,left: 20,bottom: 10,top: 10),
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: [
                            BoxShadow(
                              blurRadius: 2,
                              offset: Offset(0, 0),
                              color: Colors.grey.withOpacity(0.2),

                            )
                          ]
                        ),
                        child: Container(

                          padding: EdgeInsets.all(8),
                          child:Row(
                            children: [
                               Container(
                                 width:90 ,
                                 height: 120,
                                 decoration: BoxDecoration(
                                     borderRadius: BorderRadius.circular(10),
                                     image:DecorationImage(image: AssetImage(popularBooks[i]["img"]),fit: BoxFit.cover),
                                 ),
                               ),
                               SizedBox(width: 12,),
                              Expanded(child:
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    popularBooks[i]["title"],
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold
                                    ),
                                  ),
                                  SizedBox(height: 6,),
                                  Text(
                                    popularBooks[i]["text"],
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(color: Colors.grey),
                                  ),
                                  const SizedBox(height: 8),
                                  Row(
                                    children: [
                                      const Icon(Icons.star, color: Colors.amber, size: 18),
                                      const SizedBox(width: 4),
                                      Text(
                                        popularBooks[i]["rating"].toString(),
                                        style: const TextStyle(fontWeight: FontWeight.w600),
                                      ),
                                    ],
                                  )

                                ],
                              ))
                            ],
                          ) ,

                        ),
                      ),
                    );
                  }),
                  Material(
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Colors.grey,

                      ),
                      title: Text("content"),
                    ),
                  ),
                  Material(
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Colors.grey,

                      ),
                      title: Text("content"),
                    ),
                  ),
                  Material(
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Colors.grey,

                      ),
                      title: Text("content"),
                    ),
                  ),


                ]),

                ))
              ],
            ),
      )
      ),


    );
  }
}
