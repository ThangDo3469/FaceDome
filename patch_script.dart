// import 'dart:io';

// void main() {
//   final file = File('lib/features/face/presentation/screens/face_enrollment_screen.dart');
//   var content = file.readAsStringSync();

//   // 1. Update retry to throw explicit error
//   content = content.replaceFirst(
//     '''
//     throw lastError ?? StateError('Không thể chụp ảnh từ camera.');
//   }''',
//     '''
//     if (lastError != null && _isFutureCompletedTwiceError(lastError)) {
//       throw StateError('Camera hệ thống đang bận, vui lòng bấm chụp lại.');
//     }
//     throw lastError ?? StateError('Không thể chụp ảnh từ camera.');
//   }'''
//   );

//   // 2. Wrap context.pop in try-catch
//   content = content.replaceFirst(
//     '''
//       if (context.canPop() && !_didCloseScreen) {
//         _didCloseScreen = true;
//         context.pop(true);
//       }
//     } catch (error, stackTrace) {''',
//     '''
//       if (context.canPop() && !_didCloseScreen) {
//         _didCloseScreen = true;
//         try {
//           context.pop(true);
//         } catch (_) {
//           // Bỏ qua lỗi Router double-pop hoặc complete twice
//         }
//       }
//     } catch (error, stackTrace) {
//       if (_isFutureCompletedTwiceError(error)) {
//         appLog('Bỏ qua lỗi Future completed catch chung: $error');
//         return;
//       }
// '''
//   );

//   file.writeAsStringSync(content);
// }
