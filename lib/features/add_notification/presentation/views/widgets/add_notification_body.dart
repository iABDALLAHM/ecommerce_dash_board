import 'package:ecommerce_dash_board/core/cubits/get_image_cubit/get_image_cubit.dart';
import 'package:ecommerce_dash_board/core/cubits/get_image_cubit/get_image_state.dart';
import 'package:ecommerce_dash_board/core/function/show_snack_bar.dart';
import 'package:ecommerce_dash_board/core/utils/app_colors.dart';
import 'package:ecommerce_dash_board/core/widgets/custom_progress_widget.dart';
import 'package:ecommerce_dash_board/core/widgets/custom_text_form_field.dart';
import 'package:ecommerce_dash_board/features/add_notification/add_notification.dart';
import 'package:ecommerce_dash_board/features/add_notification/presentation/views/widgets/add_notification_view_bloc_listener.dart';
import 'package:ecommerce_dash_board/features/add_notification/presentation/views/widgets/get_notification_image.dart';
import 'package:ecommerce_dash_board/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddNotificationBody extends StatefulWidget {
  const AddNotificationBody({super.key});

  @override
  State<AddNotificationBody> createState() => _AddNotificationBodyState();
}

class _AddNotificationBodyState extends State<AddNotificationBody> {
  late String notificationMessage;
  String? notificationImage;
  AutovalidateMode autovalidateMode = AutovalidateMode.disabled;
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return AddNotificationViewBlocListener(
      child: BlocBuilder<AddNotificationCubit, AddNotificationStates>(
        builder: (context, state) {
          return CustomProgressWidget(
            state: state is LoadingAddNotificationState,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Form(
                key: formKey,
                autovalidateMode: autovalidateMode,
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 20),
                      Text(LocaleKeys.addNotification_notificationTitle.tr()),
                      const SizedBox(height: 8),
                      CustomTextFormField(
                        hintText: LocaleKeys.addNotification_titleHint.tr(),
                        onSaved: (value) {
                          notificationMessage = value ?? "";
                        },
                      ),
                      const SizedBox(height: 16),
                      // Text(LocaleKeys.addNotification_message.tr()),
                      // const SizedBox(height: 8),
                      // CustomTextFormField(
                      //   maxLines: 3,
                      //   hintText: LocaleKeys.addNotification_messageHint.tr(
                      //     namedArgs: {'discount': '30', 'minutes': '30'},
                      //   ),
                      //   onSaved: (value) {},
                      // ),
                      const SizedBox(height: 22),
                      Text(LocaleKeys.addNotification_imageOptional.tr()),
                      const SizedBox(height: 8),
                      BlocListener<GetImageCubit, GetImageState>(
                        listener: (context, state) {
                          if (state is GetImageSuccessState) {
                            notificationImage = state.imagePath;
                          }
                        },
                        child: GetNotificationImage(),
                      ),
                      const SizedBox(height: 40),

                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                            backgroundColor: context.colorScheme.primary,
                            foregroundColor: context.colorScheme.onPrimary,
                          ),
                          onPressed: () {
                            if (formKey.currentState!.validate()) {
                              formKey.currentState!.save();
                              if (notificationImage != null) {
                                final notification = NotificationEntity(
                                  notificationBody: notificationMessage,
                                  notificationImage: notificationImage!,
                                  notificationDate: DateTime.now(),
                                  notificationId: "12345",
                                  notificationSeen: false,
                                );
                                context
                                    .read<AddNotificationCubit>()
                                    .addNotification(
                                      notification: notification,
                                    );
                              } else {
                                showSnackBar(
                                  context,
                                  message: LocaleKeys
                                      .addNotification_messages_imageRequired
                                      .tr(),
                                );
                              }
                            } else {
                              autovalidateMode = AutovalidateMode.always;
                            }
                          },
                          label: Text(
                            LocaleKeys.addNotification_sendButton.tr(),
                          ),
                          icon: RotatedBox(
                            quarterTurns: 5,
                            child: Icon(Icons.send),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
