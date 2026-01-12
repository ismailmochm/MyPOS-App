import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:geolocator/geolocator.dart';
import 'package:mypos/app/app_constants.dart';
import 'package:mypos/app/app_routing.dart';
import 'package:mypos/app/app_size.dart';
import 'package:mypos/data/api_response.dart';
import 'package:mypos/data/api_service.dart';
import 'package:mypos/helpers/device_helper.dart';
import 'package:mypos/helpers/extension_helper.dart';
import 'package:mypos/helpers/location_helper.dart';
import 'package:mypos/models/outlet_list_models.dart';
import 'package:mypos/models/product_list_model.dart';
import 'package:mypos/models/transaction_argument.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  Position? currentPosition;
  OutletListModels? selectedOutlet;
  bool isLoadingOutlets = false;
  bool isLoadingProduct = false;
  List<OutletListModels>? dataOutlets = [];
  List<ProductListModel>? dataProducts = [];
  List<int>? quantities;

  List<ProductListModel>? dataProductsCart = [];

  @override
  void initState() {
    getCurrentPosition();
    super.initState();
  }

  void plusQuantity(int index) {
    if (quantities != null) {
      setState(() {
        quantities![index]++;
      });
    }
  }

  void minusQuantity(int index) {
    if (quantities != null && quantities![index] > 0) {
      setState(() {
        quantities![index]--;
      });
    }
  }

  void getCurrentPosition() async {
    try {
      Position position = await LocationHelper.determinePosition();
      setState(() {
        currentPosition = position;
      });
      getApiOutlets();
    } catch (e) {
      if (!mounted) return;
      context.showSnackBar(e.toString());
    }
  }

  void getProducts() async {
    try {
      setState(() {
        isLoadingProduct = true;
      });
      ApiResponse response = await ApiService().get(
        AppConstants.apiProducts,
        queryParameters: {'outlet_id': selectedOutlet?.id ?? 0},
      );
      setState(() {
        isLoadingProduct = false;
      });
      if (response.data != null) {
        final listData = response.data as List;
        setState(() {
          dataProducts = listData
              .map((e) => ProductListModel.fromJson(e))
              .toList();
          quantities = List<int>.filled(listData.length, 0);
        });
      }
    } catch (e) {
      setState(() {
        isLoadingProduct = false;
      });
    }
  }

  void getApiOutlets() async {
    try {
      setState(() {
        isLoadingOutlets = true;
      });
      ApiResponse response = await ApiService().get(
        AppConstants.apiOutlets,
        queryParameters: {
          'lat': currentPosition?.latitude ?? 0,
          'long': currentPosition?.longitude ?? 0,
        },
      );
      setState(() {
        isLoadingOutlets = false;
      });
      if (response.data != null) {
        final listData = response.data as List;
        setState(() {
          dataOutlets = listData
              .map((e) => OutletListModels.fromJson(e))
              .toList();
        });
      }
    } catch (e) {
      setState(() {
        isLoadingOutlets = false;
      });
    }
  }

  final GlobalKey cartKey = GlobalKey();

  void runAddToCartAnimation(
    BuildContext context,
    GlobalKey itemKey,
    ProductListModel product,
  ) {
    final overlay = Overlay.of(context);

    final itemBox = itemKey.currentContext!.findRenderObject() as RenderBox;
    final cartBox = cartKey.currentContext!.findRenderObject() as RenderBox;

    final itemPos = itemBox.localToGlobal(Offset.zero);
    final cartPos = cartBox.localToGlobal(Offset.zero);

    final overlayEntry = OverlayEntry(
      builder: (context) {
        return AnimatedAddToCart(start: itemPos, end: cartPos);
      },
    );

    overlay.insert(overlayEntry);

    Future.delayed(const Duration(milliseconds: 800), () {
      addToCart(product);
      overlayEntry.remove();
    });
  }

  void addToCart(ProductListModel product) {
    final index = dataProductsCart?.indexWhere((e) => e.id == product.id);
    if (index != -1) {
      final i = index ?? 0;
      dataProductsCart![i] = dataProductsCart![i].copyWith(
        qty: dataProductsCart![i].qty + 1,
      );
    } else {
      dataProductsCart?.add(product.copyWith(qty: 1));
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        key: cartKey,
        backgroundColor: Colors.amber,
        onPressed: () {
          context.push(
            AppRouting.cart,
            arguments: TransactionArgument(
              product: dataProductsCart ?? [],
              outletId: selectedOutlet?.id ?? 0,
            ),
          );
        },
        child: Badge(
          label: Text('${dataProductsCart?.length}'),
          child: Icon(
            Icons.shopping_cart,
            color: Colors.white,
            size: AppSize.size30,
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(AppSize.size16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(child: Text('Pilih Outlets')),
                Builder(
                  builder: (context) {
                    if (isLoadingOutlets) {
                      return SizedBox(
                        width: AppSize.size20.w,
                        height: AppSize.size20.h,
                        child: const CircularProgressIndicator(),
                      );
                    }
                    if (dataOutlets == null || dataOutlets!.isEmpty) {
                      return SizedBox.shrink();
                    }
                    return DropdownButton<OutletListModels>(
                      hint: const Text(
                        'Pilih Outlet',
                      ), // Placeholder text when no item is selected
                      value: selectedOutlet,
                      icon: const Icon(Icons.arrow_downward),
                      elevation: 16,
                      style: const TextStyle(color: Colors.deepPurple),
                      underline: Container(
                        height: 2,
                        color: Colors.deepPurpleAccent,
                      ),
                      onChanged: (OutletListModels? newValue) {
                        setState(() {
                          selectedOutlet = newValue;
                        });
                        getProducts();
                      },
                      items: dataOutlets!
                          .map<DropdownMenuItem<OutletListModels>>((
                            OutletListModels value,
                          ) {
                            return DropdownMenuItem<OutletListModels>(
                              value: value,
                              child: Text(value.name ?? ''),
                            );
                          })
                          .toList(),
                    );
                  },
                ),
              ],
            ),

            SizedBox(height: AppSize.size16),

            Expanded(
              child: Builder(
                builder: (context) {
                  if (isLoadingProduct) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (dataProducts?.isEmpty ?? true) {
                    return const Center(child: Text('No products available.'));
                  }

                  return GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: DeviceHelper.isTablet(context) ? 3 : 1,
                      crossAxisSpacing: 12.w,
                      mainAxisSpacing: 12.h,
                      childAspectRatio:
                          1.6.h, // sesuaikan agar tidak terlalu tinggi
                    ),
                    itemCount: dataProducts!.length,
                    itemBuilder: (context, index) {
                      final product = dataProducts![index];
                      final GlobalKey itemKey = GlobalKey();
                      return Container(
                        key: itemKey,
                        padding: EdgeInsets.all(AppSize.size12.r),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey.shade300),
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        child: Column(
                          spacing: AppSize.size5.h,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              spacing: AppSize.size10.w,
                              crossAxisAlignment: .start,
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(8.r),
                                  child: Image.network(
                                    product.image ?? '',
                                    width: 80.w,
                                    height: 80.w,
                                    fit: BoxFit.cover,
                                    errorBuilder: (_, _, _) => Container(
                                      width: 80.w,
                                      height: 80.w,
                                      color: Colors.grey[300],
                                      child: const Icon(Icons.image),
                                    ),
                                  ),
                                ),

                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: .start,
                                    children: [
                                      Text(
                                        product.name ?? '',
                                        style: context.textMedium,
                                      ),
                                      SizedBox(height: AppSize.size8.h),
                                      Text(
                                        'Price: \$${product.price?.toStringAsFixed(2) ?? '0.00'}',
                                        style: context.textRegular,
                                      ),
                                      SizedBox(height: AppSize.size4.h),
                                      Text(
                                        'Stock: ${product.stock ?? 0}',
                                        style: context.textRegular,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),

                            Row(
                              spacing: AppSize.size10.w,
                              children: [
                                IconButton(
                                  onPressed: () => minusQuantity(index),
                                  icon: const Icon(Icons.remove),
                                ),
                                Expanded(
                                  child: Text(
                                    "${quantities?[index] ?? 0}", // Replace with actual quantity
                                    style: context.textRegular,
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                                IconButton(
                                  onPressed: () => plusQuantity(index),
                                  icon: const Icon(Icons.add),
                                ),
                              ],
                            ),

                            Row(
                              spacing: AppSize.size10.w,
                              children: [
                                Expanded(
                                  child: ElevatedButton(
                                    style: ButtonStyle(
                                      backgroundColor: WidgetStatePropertyAll(
                                        Colors.orangeAccent,
                                      ),
                                    ),
                                    onPressed: () {
                                      runAddToCartAnimation(
                                        context,
                                        itemKey,
                                        product,
                                      );
                                    },
                                    child: Text(
                                      'Add to Cart',
                                      style: context.textRegular.copyWith(
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: ElevatedButton(
                                    style: ButtonStyle(
                                      backgroundColor: WidgetStatePropertyAll(
                                        Colors.greenAccent,
                                      ),
                                    ),
                                    onPressed: () {
                                      if (quantities?[index] == null ||
                                          quantities![index] == 0) {
                                        context.showSnackBar(
                                          'Please select quantity first.',
                                        );
                                        return;
                                      }
                                      context.push(
                                        AppRouting.transaction,
                                        arguments: TransactionArgument(
                                          product: [
                                            product.copyWith(
                                              qty: quantities?[index] ?? 0,
                                            ),
                                          ],
                                          outletId: selectedOutlet?.id ?? 0,
                                        ),
                                      );
                                    },
                                    child: Text(
                                      'Pay',
                                      style: context.textSemiBold.copyWith(
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class AnimatedAddToCart extends StatefulWidget {
  final Offset start;
  final Offset end;

  const AnimatedAddToCart({super.key, required this.start, required this.end});

  @override
  State<AnimatedAddToCart> createState() => _AnimatedAddToCartState();
}

class _AnimatedAddToCartState extends State<AnimatedAddToCart>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;
  late Animation<Offset> positionAnimation;
  late Animation<double> scaleAnimation;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );

    positionAnimation = Tween<Offset>(
      begin: widget.start,
      end: widget.end,
    ).animate(CurvedAnimation(parent: controller, curve: Curves.easeInOut));

    scaleAnimation = Tween<double>(begin: 1.0, end: 0.2).animate(controller);

    controller.forward();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (_, child) {
        return Positioned(
          left: positionAnimation.value.dx,
          top: positionAnimation.value.dy,
          child: Transform.scale(scale: scaleAnimation.value, child: child),
        );
      },
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: Colors.orange.shade300,
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
}
