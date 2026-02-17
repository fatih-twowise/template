import 'dart:io';
// import 'dart:developer'; // <-- Bunu kaldırıyoruz
import 'package:collection/collection.dart';
import 'package:process_run/shell.dart'; // process_run için doğru import
import 'package:path/path.dart' as p;

Future<void> main(List<String> arguments) async {
  // Debug: Başlangıç kontrolü
  print('------------------------------------------------');
  print('Script Başladı...');
  print('Çalışma Dizini (PWD): ${Directory.current.path}');
  print('Gelen Argümanlar: $arguments');
  print('------------------------------------------------');

  if (arguments.isEmpty) {
    print('❌ Hata: En az bir dosya yolu belirtmelisiniz!');
    return;
  }

  final shell = Shell();
  final currentDir = Directory.current;
  
  final projectRoot = currentDir.parent; 
  
  final symbolsBaseDir = Directory(p.join(projectRoot.path, 'symbols', 'android'));

  if (!symbolsBaseDir.existsSync()) {
    print('⚠️ UYARI: Sembol klasörü bulunamadı!');
    print('   Aranan yer: ${symbolsBaseDir.path}');
  }

  for (final fileName in arguments) {
    final stackTraceFile = File(p.join(projectRoot.path, fileName));

    if (!stackTraceFile.existsSync()) {
      print('❌ Hata: Dosya bulunamadı!');
      print('   Aranan yol: ${stackTraceFile.path}');
      final localFile = File(p.join(currentDir.path, fileName));
      if(localFile.existsSync()){
          print('   ℹ️ İpucu: Dosya "generator" klasörü içinde bulundu, lütfen make komutuna tam yol verin veya dosyayı ana dizine taşıyın.');
      }
      continue;
    }

    print('📄 Dosya işleniyor: ${stackTraceFile.path}');

    try {
      final contents = await stackTraceFile.readAsLines();
      final cleanedContents = contents.mapIndexed((index, line) {
        final hashIndex = line.indexOf('#');
        if (hashIndex != -1) {
          return '    ${line.substring(hashIndex)}';
        }
        return line;
      }).toList();

      await stackTraceFile.writeAsString(cleanedContents.join('\n'));
      print('✅ Stack trace formatlandı ve temizlendi.');
    } catch (e) {
      print('❌ Dosya okuma/yazma hatası: $e');
      continue;
    }

    final architectures = ['arm', 'arm64', 'x64'];
    var success = false;

    for (final arch in architectures) {
      final symbolFileName = 'app.android-$arch.symbols';
      final symbolFile = File(p.join(symbolsBaseDir.path, symbolFileName));

      if (!symbolFile.existsSync()) {
        continue;
      }

      print('🚀 $arch için çözümleme deneniyor...');
      
      try {
        final command = 'flutter symbolize -i "${stackTraceFile.path}" -d "${symbolFile.path}"';
        
        final results = await shell.run(command);
        
        final outputText = results.map((r) => r.outText).join('\n');
        final errorText = results.map((r) => r.errText).join('\n');

        if (outputText.isNotEmpty) {
           final logFile = File('${stackTraceFile.path}.$arch.decoded.txt');
           await logFile.writeAsString(outputText);
           print('🎉 BAŞARILI! Çıktı dosyası: ${logFile.path}');
           success = true;
        } 
        
        if (errorText.isNotEmpty) {
            print('⚠️ Komut hata çıktısı verdi ($arch): $errorText');
        }

      } catch (e) {
        print('❌ Komut çalıştırılamadı ($arch): $e');
      }
    }

    if (!success) {
      print('🛑 Hiçbir mimari için anlamlı bir çıktı üretilemedi.');
      print('   Sembol dosyalarının ve stacktrace dosyasının uyumlu olduğundan emin olun.');
    }
  }
  
  print('------------------------------------------------');
  print('İşlem Tamamlandı.');
}