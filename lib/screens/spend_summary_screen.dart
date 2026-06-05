import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/spend_controller.dart';
import '../utils/appcolors.dart';

class SpendSummaryScreen extends StatelessWidget {
  SpendSummaryScreen({super.key});

  final SpendController controller =
  Get.put(SpendController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     backgroundColor: AppColors.categoryIconBg,

      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        elevation: 8,
        label: const Text("Add Expense"),
        icon: const Icon(Icons.add),
      ),

      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "Spend Summary",
                          style: TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        CircleAvatar(
                          radius: 24,
                          backgroundColor:
                          Colors.deepPurple.withOpacity(.1),
                          child: const Icon(
                            Icons.person,
                            color: AppColors.primary,
                          ),
                        )
                      ],
                    ),

                    const SizedBox(height: 24),

                    _summaryCard(),

                    const SizedBox(height: 28),

                    const Text(
                      "Categories",
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 20,
                      ),
                    ),

                    const SizedBox(height: 16),

                    _categoryList(),

                    const SizedBox(height: 30),

                    const Text(
                      "Recent Transactions",
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 20,
                      ),
                    ),

                    const SizedBox(height: 12),
                  ],
                ),
              ),
            ),

            SliverPadding(
              padding:
              const EdgeInsets.symmetric(horizontal: 20),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                      (context, index) {
                    final tx =
                    controller.transactions[index];

                    return Container(
                      margin:
                      const EdgeInsets.only(bottom: 14),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.cardBg,
                        borderRadius:
                        BorderRadius.circular(22),
                        boxShadow: [
                          BoxShadow(
                            blurRadius: 18,
                            color: Colors.black
                                .withOpacity(.05),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 24,
                            backgroundColor:
                            Colors.deepPurple
                                .withOpacity(.1),
                            child: Icon(
                              tx.icon,
                              color: AppColors.primary,
                            ),
                          ),

                          const SizedBox(width: 14),

                          Expanded(
                            child: Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              children: [
                                Text(
                                  tx.title,
                                  style: const TextStyle(
                                    fontWeight:
                                    FontWeight.w700,
                                    fontSize: 16,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  "${tx.date} • ${tx.category}",
                                  style: TextStyle(
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          Text(
                            "- ₹${tx.amount.toStringAsFixed(0)}",
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                  childCount:
                  controller.transactions.length,
                ),
              ),
            ),

            const SliverToBoxAdapter(
              child: SizedBox(height: 100),
            ),
          ],
        ),
      ),
    );
  }

  Widget _summaryCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        gradient: AppColors.primaryGradient,
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          const Text(
            "Total Spend",
            style: TextStyle(
              color: Colors.white70,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            "₹24,560",
            style: TextStyle(
              color: AppColors.cardBg,
              fontSize: 38,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 8,
            ),
            decoration: BoxDecoration(
              color: Colors.white24,
              borderRadius:
              BorderRadius.circular(30),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.trending_up,
                  color: AppColors.cardBg,
                  size: 18,
                ),
                SizedBox(width: 6),
                Text(
                  "12.4% vs last month",
                  style: TextStyle(
                    color: AppColors.cardBg,
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _categoryList() {
    return SizedBox(
      height: 130,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: controller.categories.length,
        itemBuilder: (_, index) {
          final item = controller.categories[index];

          return Obx(() {
            final selected =
                controller.selectedCategory.value == index;

            return GestureDetector(
              onTap: () {
                controller.selectedCategory.value = index;
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                width: 120,
                margin: const EdgeInsets.only(right: 14),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: selected
                      ? AppColors.primary
                      :AppColors.cardBg,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [
                    Icon(
                      item.icon,
                      color: selected
                          ? AppColors.cardBg
                          : AppColors.primary,
                    ),
                    const Spacer(),
                    Text(
                      item.name,
                      style: TextStyle(
                        color: selected
                            ? Colors.white
                            : Colors.black,
                      ),
                    ),
                    Text(
                      "₹${item.amount.toInt()}",
                      style: TextStyle(
                        color: selected
                            ? Colors.white70
                            : Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
            );
          });
        },
      ),
    );
  }
}
