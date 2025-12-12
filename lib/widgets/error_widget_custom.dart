import 'package:flutter/material.dart';

class ErrorWidgetCustom extends StatefulWidget {
  final String message;
  final VoidCallback onRetry;
  const ErrorWidgetCustom({
    super.key, 
    required this.message,
    required this.onRetry,
    });

  @override
  State<ErrorWidgetCustom> createState() => _ErrorWidgetCustomState();
}

class _ErrorWidgetCustomState extends State<ErrorWidgetCustom> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child:  Padding(
          padding: const EdgeInsets.all(10),
          child: Container(
        padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            border: Border.all(
              color: Colors.black,
              width: 1
            ),
            borderRadius: BorderRadius.circular(20),
            color: Colors.redAccent,
          ),
          width: double.infinity,
          height: 300,
          child:  Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.max,
            children: [
              Text('Thông Báo Lỗi!', style: TextStyle( color: Colors.white)),
              SizedBox(height: 20,),
              Text(widget.message, maxLines: 4, textAlign: TextAlign.center, style: TextStyle( color: Colors.white)),
              SizedBox(height: 20,),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton.icon(
                  onPressed: () { widget.onRetry();},
                  label: Text('Thử Lại Ngay'),
                  icon: const Icon(Icons.refresh),
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15)
                      )
                  ),
                ),
              )
            ],
          ),
        )
        ),
    );
  }
}