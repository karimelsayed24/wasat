import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../config/language/locale_keys.g.dart';
import '../../../../../config/res/config_imports.dart';
import '../../../../../core/extensions/context_extension.dart';
import '../../../../../core/extensions/text_style_extensions.dart';
import '../../../../../core/extensions/widgets/sized_box_helper.dart';
import '../../../../../core/widgets/inner_app_bar.dart';

class ConsultationChatScreen extends StatefulWidget {
  const ConsultationChatScreen({super.key, required this.presenterName});

  final String presenterName;

  @override
  State<ConsultationChatScreen> createState() => _ConsultationChatScreenState();
}

class _ChatMessage {
  final String body;
  final String time;
  final bool fromMe;
  const _ChatMessage({
    required this.body,
    required this.time,
    required this.fromMe,
  });
}

class _ConsultationChatScreenState extends State<ConsultationChatScreen> {
  final _inputController = TextEditingController();
  final List<_ChatMessage> _messages = [
    _ChatMessage(
      body: LocaleKeys.chatMessageInquiry,
      time: '02:58 PM',
      fromMe: true,
    ),
    _ChatMessage(
      body: LocaleKeys.chatMessageReply,
      time: '02:58 PM',
      fromMe: false,
    ),
  ];

  @override
  void dispose() {
    _inputController.dispose();
    super.dispose();
  }

  void _send() {
    final text = _inputController.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _messages.add(
        _ChatMessage(body: text, time: '02:59 PM', fromMe: true),
      );
      _inputController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    context.locale;
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Container(
          
          margin: EdgeInsets.symmetric(horizontal: 18.w),
          padding: EdgeInsets.symmetric(horizontal: 18.w),
          child: Column(
            children: [
              12.szH,
              const InnerAppBar(showSearch: true),
              14.szH,
              _PresenterBar(name: widget.presenterName),
              const Divider(color: AppColors.grey1, height: 24, thickness: 0.5),
              Expanded(
                child: ListView.separated(
                  itemCount: _messages.length,
                  padding: EdgeInsets.all(6.w),
                  separatorBuilder: (_, _) => 14.szH,
                  itemBuilder: (_, i) => _MessageBubble(message: _messages[i]),
                ),
              ),
              12.szH,
              _ChatInput(
                controller: _inputController,
                onSend: _send,
              ),
              12.szH,
            ],
          ),
        ),
      ),
    );
  }
}

class _PresenterBar extends StatelessWidget {
  const _PresenterBar({required this.name});
  final String name;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
         Container(
          width: 40.r,
          height: 40.r,
          decoration: BoxDecoration(
            color: AppColors.grey1,
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: Icon(
            Icons.storefront,
            size: 18.r,
            color: AppColors.neutral400,
          ),
        ),
         8.szW,
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              name,
              style: context.textStyle.s12.bold.setMainTextColor,
            ),
            2.szH,
            Text(
              LocaleKeys.chatActiveNow,
              style: context.textStyle.s10.medium.copyWith(
                color: AppColors.success,
              ),
            ),
          ],
        ),
        8.szW,
       
      ],
    );
  }
}

class _MessageBubble extends StatelessWidget {
  const _MessageBubble({required this.message});
  final _ChatMessage message;

  @override
  Widget build(BuildContext context) {
    final bg = message.fromMe ? AppColors.main : AppColors.primary50;
    final textColor = message.fromMe ? AppColors.white : AppColors.main;
    return Column(
      crossAxisAlignment: message.fromMe
          ? CrossAxisAlignment.start
          : CrossAxisAlignment.end,
      children: [
        ConstrainedBox(
          constraints: BoxConstraints(maxWidth: 260.w),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
            decoration: BoxDecoration(
              color: bg,
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Text(
              message.body,
              textAlign: TextAlign.right,
              style: context.textStyle.s12.regular.copyWith(color: textColor),
            ),
          ),
        ),
        4.szH,
        Text(
          message.time,
          style: context.textStyle.s10.regular.copyWith(
            color: AppColors.neutral400,
          ),
        ),
      ],
    );
  }
}

class _ChatInput extends StatelessWidget {
  const _ChatInput({required this.controller, required this.onSend});
  final TextEditingController controller;
  final VoidCallback onSend;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 46.h,
      decoration: BoxDecoration(
        color: AppColors.main,
        borderRadius: BorderRadius.circular(28.r),
      ),
      padding: EdgeInsetsDirectional.only(start: 12.w, end: 18.w),
      child: Row(
        children: [
         
          Expanded(
            child: TextField(
              controller: controller,
              textAlign: TextAlign.right,
              style: context.textStyle.s12.regular.setWhiteColor,
              decoration: InputDecoration(
                border: InputBorder.none,
                isDense: true,
                hintText: LocaleKeys.chatTypeMessage,
                hintStyle: context.textStyle.s12.regular.copyWith(
                  color: AppColors.neutral100,
                ),
              ),
            ),
          ),
           GestureDetector(
            onTap: onSend,
            behavior: HitTestBehavior.opaque,
            child: Icon(
              Icons.send_outlined,
              size: 18.r,
              color: AppColors.white,
            ),
          ),
        ],
      ),
    );
  }
}
