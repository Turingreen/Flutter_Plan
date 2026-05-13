import 'package:flutter/material.dart';
import 'package:ticket_clippers/ticket_clippers.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 9, 37, 22),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              couponDesign1(),
              couponDesign2(),
              stamDesign(),
            ],
          ),
        ),
      ),
    );
  }

  Widget stamDesign() => Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Align(
            child: ClipPath(
              clipper: RoundedEdgeClipper(
                edge: Edge.all,
              ),
              child: Container(
                height: 150,
                width: 150,
                decoration: const BoxDecoration(
                  color: Colors.lightGreen,
                ),
                child: Container(
                  margin: const EdgeInsets.all(15),
                  padding: const EdgeInsets.all(5),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      width: 1.5,
                      color: Colors.white,
                    ),
                  ),
                  child: Image.asset('assets/Images/grid.png'),
                ),
              ),
            ),
          ),
          Align(
            child: ClipPath(
              clipper: RoundedEdgeClipper(
                edge: Edge.all,
              ),
              child: Container(
                height: 150,
                width: 150,
                decoration: const BoxDecoration(
                  color: Colors.orange,
                ),
                child: Container(
                  margin: const EdgeInsets.all(15),
                  padding: const EdgeInsets.all(5),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      width: 1.5,
                      color: Colors.white,
                    ),
                  ),
                  child: Image.asset('assets/Images/search.png'),
                ),
              ),
            ),
          ),
        ],
      );

  Widget couponDesign2() => ClipPath(
        clipper: RoundedEdgeClipper(
          edge: Edge.horizontal,
          points: 10,
        ),
        child: ClipPath(
          clipper: TicketRoundedEdgeClipper(
            radius: 30,
            position: 75,
            edge: Edge.vertical,
          ),
          child: Container(
            height: 150,
            width: 360,
            color: const Color.fromARGB(255, 253, 31, 31),
            child: Row(
              children: [
                Expanded(
                    child: Container(
                  decoration: const BoxDecoration(color: Colors.white),
                )),
                Expanded(
                  flex: 4,
                  child: Container(
                    decoration: BoxDecoration(
                        color: Colors.transparent,
                        border: Border.all(width: 1.5, color: Colors.white),
                        borderRadius: BorderRadius.circular(10)),
                    margin: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 15,
                    ),
                    child: Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'coupon'.toUpperCase(),
                            style: const TextStyle(
                              fontSize: 45,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            'Market discount'.toUpperCase(),
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );

  Widget couponDesign1() => Align(
        alignment: Alignment.center,
        child: ClipPath(
          clipper: TicketRoundedEdgeClipper(
            edge: Edge.vertical,
            position: 0,
            radius: 30,
          ),
          child: ClipPath(
            clipper: TicketRoundedEdgeClipper(
              edge: Edge.vertical,
              position: 0,
              radius: 30,
            ),
            child: ClipPath(
              clipper: TicketRoundedEdgeClipper(
                edge: Edge.vertical,
                position: 285,
                radius: 30,
              ),
              child: SizedBox(
                height: 180,
                width: 360,
                child: Row(children: [
                  Expanded(
                    flex: 2,
                    child: ColoredBox(
                      color: Colors.white,
                      child: Container(
                        color: Colors.white,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // 蓝色区域
                            Container(
                              decoration: const BoxDecoration(
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(20),
                                  topRight: Radius.circular(20),
                                ),
                                color: Colors.blue,
                              ),
                              padding: const EdgeInsets.symmetric(
                                  vertical: 15, horizontal: 20),
                              child: const Center(
                                child: Text(
                                  '70%',
                                  style: TextStyle(
                                    fontSize: 40,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 3),
                            // 粉色区域
                            Container(
                              decoration: const BoxDecoration(
                                borderRadius: BorderRadius.only(
                                  bottomLeft: Radius.circular(20),
                                  bottomRight: Radius.circular(20),
                                ),
                                color: Colors.pink,
                              ),
                              padding: const EdgeInsets.symmetric(
                                  vertical: 8, horizontal: 20),
                              child: const Center(
                                child: Text(
                                  'SPECIAL DISCOUNT',
                                  style: TextStyle(
                                    fontSize: 12,
                                    letterSpacing: 1,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: Container(color: Colors.blue),
                  ),
                ]),
              ),
            ),
          ),
        ),
      );
}
