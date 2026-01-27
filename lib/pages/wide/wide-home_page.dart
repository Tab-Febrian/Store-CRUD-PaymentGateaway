import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:payment_gateaway_app/components/app_button.dart';
import 'package:payment_gateaway_app/components/app_text_field.dart';
import 'package:payment_gateaway_app/components/product_card.dart';
import 'package:payment_gateaway_app/controller/product_controller.dart';
import 'package:payment_gateaway_app/utils/app_colors.dart';
import 'package:payment_gateaway_app/utils/app_text_style.dart';

class HomeWidePage extends StatelessWidget {
  HomeWidePage({super.key});

  final ProductController controller = Get.put(ProductController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('Products', style: AppTextStyle.headingMedium),
        backgroundColor: AppColors.card,
        elevation: 0,
      ),
      body: Row(
        children: [
          Expanded(
            child: Column(
              children: [
                Expanded(
                  child: Obx(() {
                    if (controller.isLoading.value) {
                      return Center(child: CircularProgressIndicator());
                    }

                    if (controller.products.isEmpty) {
                      return Center(
                        child: Text(
                          'Produk kosong',
                          style: AppTextStyle.bodyMedium,
                        ),
                      );
                    }

                    return GridView.builder(
                      padding: EdgeInsets.all(24),
                      itemCount: controller.products.length,
                      gridDelegate:
                          SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        crossAxisSpacing: 16,
                        mainAxisSpacing: 16,
                        childAspectRatio: 1.1,
                      ),
                      itemBuilder: (context, index) {
                        final product = controller.products[index];
                        return ProductCard(
                          product: product,
                          onEdit: () {
                            controller.selectProduct(product);
                            showEditProductDialog();
                          },
                          onDelete: () {
                            controller.selectProduct(product);
                            showDeleteConfirm();
                          },
                          onBuy: () {
                            controller.selectProduct(product);
                          },
                        );
                      },
                    );
                  }),
                ),

                Container(
                  width: 500,
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.card,
                    border:
                        Border(top: BorderSide(color: AppColors.border)),
                  ),
                  child: AppButton(
                    text: 'Tambah Produk',
                    onPressed: showAddProductDialog,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget productImagePicker() {
    return Obx(() {
      final image = controller.selectedImage.value;

      return GestureDetector(
        onTap: controller.pickImage,
        child: Container(
          height: 140,
          width: 140,
          decoration: BoxDecoration(
            color: AppColors.card,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.border),
          ),
          child: image == null
              ? Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.add_a_photo,
                        color: AppColors.textSecondary),
                    const SizedBox(height: 8),
                    Text('Tambah Foto',
                        style: AppTextStyle.bodySmall),
                  ],
                )
              : ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.file(image, fit: BoxFit.cover),
                ),
        ),
      );
    });
  }

  void showAddProductDialog() {
    controller.clearForm();

    Get.dialog(
      AlertDialog(
        title: Text('Tambah Produk',
            style: AppTextStyle.headingMedium),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                margin: EdgeInsets.only(top: 10, bottom: 10),
                child: Center(
                  child: productImagePicker()
                )
              ),

              Container(
                margin: EdgeInsets.only(bottom: 10),
                child: AppTextField(
                    controller: controller.nameC,
                    label: 'Nama Produk',
                    isRequired: true),
              ),

              Container(
                margin: EdgeInsets.only(bottom: 10),
                child: AppTextField(
                  controller: controller.priceC,
                  label: 'Harga',
                  keyboardType: TextInputType.number,
                  isRequired: true,
                ),
              ),

              Container(
                margin: EdgeInsets.only(bottom: 10),
                child: AppTextField(
                  controller: controller.stockC,
                  label: 'Stock',
                  keyboardType: TextInputType.number,
                  isRequired: true,
                ),
              ),

              Container(
                margin: EdgeInsets.only(bottom: 10),
                child: AppTextField(
                    controller: controller.skuC,
                    label: 'SKU (Opsional)'),
              ),

              Container(
                margin: EdgeInsets.only(bottom: 10),
                child: AppTextField(
                    controller: controller.categoryC,
                    label: 'Kategori (Opsional)'),
              ),

              Container(
                margin: EdgeInsets.only(bottom: 10),
                child: AppTextField(
                  controller: controller.descriptionC,
                  label: 'Deskripsi (Opsional)',
                  maxLines: 3,
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: Get.back, child: Text('Batal')),
          AppButton(
              text: 'Simpan', onPressed: controller.addProduct),
        ],
      ),
    );
  }

  void showEditProductDialog() {
    controller.fillForm();

    Get.dialog(
      AlertDialog(
        title:
            Text('Edit Produk', style: AppTextStyle.headingMedium),
        content: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                margin: EdgeInsets.only(top: 10, bottom: 10),
                child: Center(
                  child: productImagePicker()
                )
              ),
              Container(
                margin: EdgeInsets.only(bottom: 10),
                child: AppTextField(
                    controller: controller.nameC,
                    label: 'Nama Produk'),
              ),
              Container(
                margin: EdgeInsets.only(bottom: 10),
                child: AppTextField(
                    controller: controller.priceC, label: 'Harga'),
              ),
              Container(
                margin: EdgeInsets.only(bottom: 10),
                child: AppTextField(
                    controller: controller.stockC, label: 'Stock'),
              ),
              Container(
                margin: EdgeInsets.only(bottom: 10),
                child: AppTextField(
                    controller: controller.skuC, label: 'SKU'),
              ),
              Container(
                margin: EdgeInsets.only(bottom: 10),
                child: AppTextField(
                    controller: controller.categoryC,
                    label: 'Kategori'),
              ),
              Container(
                margin: EdgeInsets.only(bottom: 10),
                child: AppTextField(
                    controller: controller.descriptionC,
                    label: 'Deskripsi'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: Get.back, child: const Text('Batal')),
          AppButton(
              text: 'Update',
              onPressed: controller.submitUpdate),
        ],
      ),
    );
  }

  void showDeleteConfirm() {
    Get.dialog(
      AlertDialog(
        title:
            Text('Hapus Produk', style: AppTextStyle.headingMedium),
        content:
            const Text('Yakin ingin menghapus produk ini?'),
        actions: [
          TextButton(onPressed: Get.back, child: const Text('Batal')),
          AppButton(
              text: 'Hapus',
              onPressed: controller.deleteSelectedProduct),
        ],
      ),
    );
  }
}
