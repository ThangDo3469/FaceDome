// import 'dart:io';

// void main() {
//   final file = File('lib/core/network/dio_client.dart');
//   var content = file.readAsStringSync();
//   content = content.replaceFirst(
//     '''
//       onError: (error, handler) {
//         appLog(
//           'HTTP xx \${error.response?.statusCode} '
//           '\${error.requestOptions.uri.path}',
//           error: error,
//           stackTrace: error.stackTrace,
//         );
//         handler.next(error);
//       },
// ''',
//     '''
//       onError: (error, handler) {
//         // Bỏ qua log nếu là lỗi 400/409 (Subject đã tồn tại) khi gọi API subjects
//         final code = error.response?.statusCode;
//         final path = error.requestOptions.uri.path;
//         final isIgnored = (code == 400 || code == 409) && path.endsWith('/subjects');

//         if (!isIgnored) {
//           appLog(
//             'HTTP xx \$code \$path',
//             error: error,
//             stackTrace: error.stackTrace,
//           );
//         }
//         handler.next(error);
//       },
// '''
//   );
//   file.writeAsStringSync(content);
// }
