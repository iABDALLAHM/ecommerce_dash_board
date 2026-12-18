import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce_dash_board/core/cubits/get_user_data_cubit/get_user_data_cubit.dart';
import 'package:ecommerce_dash_board/core/cubits/get_user_data_cubit/get_user_data_state.dart';
import 'package:ecommerce_dash_board/core/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CustomAdminImage extends StatelessWidget {
  const CustomAdminImage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 50,
      height: 50,
      padding: EdgeInsets.all(10),
      decoration: ShapeDecoration(
        color: context.colors.primarySurface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
          side: BorderSide(width: 3, color: context.colorScheme.primary),
        ),
      ),
      child: BlocBuilder<GetUserDataCubit, GetUserDataState>(
        builder: (context, state) {
          if (state is SuccessGetUserDataState) {
            return FittedBox(
              fit: BoxFit.scaleDown,
              child: CachedNetworkImage(
                imageUrl: state.userEntity.userImage,
                placeholder: (context, url) => const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
                errorWidget: (context, url, error) =>
                    const Icon(Icons.person, color: Color(0xff059669)),
              ),
            );
          }
          return Center(child: Icon(Icons.person));
        },
      ),
    );
  }
}
