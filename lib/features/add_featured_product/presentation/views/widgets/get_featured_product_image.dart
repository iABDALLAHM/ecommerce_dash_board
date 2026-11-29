import 'dart:io';
import 'package:ecommerce_dash_board/core/cubits/get_image_cubit/get_image_cubit.dart';
import 'package:ecommerce_dash_board/core/cubits/get_image_cubit/get_image_state.dart';
import 'package:ecommerce_dash_board/core/utils/app_colors.dart';
import 'package:ecommerce_dash_board/core/utils/app_styles.dart';
import 'package:ecommerce_dash_board/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class GetFeaturedProductImage extends StatelessWidget {
  const GetFeaturedProductImage({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 30, vertical: 40),
      width: double.infinity,
      decoration: BoxDecoration(
        color: context.colorScheme.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: context.colors.primaryBorder, width: 2),
      ),
      child: BlocBuilder<GetImageCubit, GetImageState>(
        builder: (context, state) {
          if (state is GetImageSuccessState) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IconButton(
                  style: IconButton.styleFrom(
                    backgroundColor: Color(0xffaf2423),
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    context.read<GetImageCubit>().removeImage();
                  },
                  icon: Icon(Icons.delete),
                ),
                Center(
                  child: Image.file(
                    height: height * 0.4,
                    File(state.imagePath),
                  ),
                ),
              ],
            );
          }
          return Column(
            children: [
              InkWell(
                onTap: () {
                  context.read<GetImageCubit>().pickImage();
                },
                child: Container(
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: context.colorScheme.primaryContainer,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    Icons.cloud_upload_outlined,
                    color: context.colorScheme.primary,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                LocaleKeys.addFeaturedProduct_selectImage.tr(),
                style: AppStyles.textStyle13Bold,
              ),
              Text(
                LocaleKeys.addFeaturedProduct_imageRequirements.tr(
                  namedArgs: {'width': '1080', 'height': '500'},
                ),
                style: AppStyles.textStyle13Regular.copyWith(
                  color: context.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
