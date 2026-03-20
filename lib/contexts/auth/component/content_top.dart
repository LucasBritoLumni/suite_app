import 'package:flutter/material.dart';
import 'package:suite14/core/components/text/text.dart';

class ContentTopRecoveryPassword extends StatelessWidget {
  final String title;
  final String text;

  const ContentTopRecoveryPassword({
    Key? key,
    required this.title,
    required this.text,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          alignment: Alignment.centerLeft,
          child: Padding(
            padding: const EdgeInsets.only(left: 21),
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              AppText.title(
                text: title,
               
                fontSize: 18,
              ),
              const SizedBox(
                height: 16,
              ),
              SizedBox(
                width: 280,
                child: AppText.description(
                  text: text,
                 
                  fontSize: 14,
                  textAlign: TextAlign.start,
                ),
              )
            ]),
          ),
        ),
      ],
    );
  }
}
