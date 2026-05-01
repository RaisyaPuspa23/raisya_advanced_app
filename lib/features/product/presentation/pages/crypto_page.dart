import 'package:flutter/material.dart';
import 'package:web_socket_channel/web_socket_channel.dart';
import 'dart:convert';

class CryptoPage extends StatefulWidget {
  const CryptoPage({super.key});

  @override
  State<CryptoPage> createState() =>
      _CryptoPageState();
}

class _CryptoPageState
    extends State<CryptoPage> {
  late WebSocketChannel _channel;

  @override
  void initState() {
    super.initState();

    _channel =
        WebSocketChannel.connect(
      Uri.parse(
        'wss://ws.coincap.io/prices?assets=bitcoin',
      ),
    );
  }

  @override
  void dispose() {
    _channel.sink.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Live Harga Bitcoin',
        ),
        backgroundColor:
            Colors.orange.shade800,
      ),
      body: StreamBuilder(
        stream: _channel.stream,
        builder: (
          context,
          snapshot,
        ) {
          if (snapshot.connectionState ==
                  ConnectionState.waiting ||
              !snapshot.hasData) {
            return const Center(
              child:
                  CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return const Center(
              child: Text(
                'Koneksi Terputus!',
              ),
            );
          }

          final String dataString =
              snapshot.data as String;

          final Map<String, dynamic>
              dataJson =
              jsonDecode(dataString);

          final String currentPrice =
              dataJson['bitcoin'] ??
                  '0.00';

          return Center(
            child: Column(
              mainAxisAlignment:
                  MainAxisAlignment
                      .center,
              children: [
                const Icon(
                  Icons.currency_bitcoin,
                  size: 100,
                  color: Colors.orange,
                ),
                const SizedBox(height: 20),

                const Text(
                  'Harga BTC/USD Saat Ini:',
                  style: TextStyle(
                    fontSize: 18,
                  ),
                ),

                Text(
                  '\$ $currentPrice',
                  style: const TextStyle(
                    fontSize: 40,
                    fontWeight:
                        FontWeight.bold,
                    color: Colors.green,
                  ),
                ),

                const SizedBox(height: 40),

                const CircularProgressIndicator(),

                const SizedBox(height: 20),

                ElevatedButton(
                  style:
                      ElevatedButton.styleFrom(
                    backgroundColor:
                        Colors.red,
                  ),
                  onPressed: () {
                    print(
                      "Mulai menghitung...",
                    );

                    int hasil = 0;

                    for (
                      int i = 0;
                      i < 4000000000;
                      i++
                    ) {
                      hasil += i;
                    }

                    print(
                      "Selesai! Hasilnya: $hasil",
                    );
                  },
                  child: const Text(
                    'Siksa Main Thread (Layar akan Macet!)',
                    style: TextStyle(
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}