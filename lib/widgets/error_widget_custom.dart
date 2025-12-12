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
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          mainAxisSize: MainAxisSize.max,
          children: [
            Text('Thông Báo Lỗi!'),
            SizedBox(height: 20,),
            Text(widget.message),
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
        ),
    );
  }
}