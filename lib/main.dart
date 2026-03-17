// Situação de aprendizagem 01 - Carrossel de imagens no Flutter
// Usar uma lista de imagens para montar um carrossel no flutter
// Flutter pub add carousel_slider (Biblioteca do flutter pub get)

import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false, // remove a frag do debug
    home: MyApp(),
  ));
}

class MyApp extends StatelessWidget {
  MyApp({super.key}); // remover o const para usar a lista de imagens

  //Lista de imagens(array)
  List<String> imagens = [
    "https://cdn.prod.website-files.com/63504215ef0e7ccc2f6fbdf5/63f90e6ba2f67a1ffa61bf5b_Foz%20do%20Igua%C3%A7u_03.png",
    "https://magazine.zarpo.com.br/wp-content/uploads/2016/09/capa-mag_pontos-turisticos-rio-de-janeiro-1.jpg",
    "https://www.penaestrada.blog.br/wp-content/uploads/2022/10/pontos-turisticos-do-egito-09-1.jpg",
    "https://www.melhoresdestinos.com.br/wp-content/uploads/2023/01/pelourinho-salvador-bahia-capa-2023.jpg",
    "https://magazine.zarpo.com.br/wp-content/uploads/2018/09/jardim-botanico-de-curitiba_parana_zarpo.jpg",
    "https://static.poder360.com.br/2020/07/mike-swigunski-LUdSrJw-BII-unsplash.jpg",
    "https://www.guiadasemana.com.br/contentFiles/image/opt_w320h0/2018/09/FEA/57819_shutterstock-106217651-1.jpg",
    "https://www.segueviagem.com.br/wp-content/uploads/2021/05/Rio-Celeste-Costa-Rica-shutterstock_1660269913.jpg",
    "https://viaggioturismo.com.br/wp-content/uploads/2023/08/Conheca_os_05_Pontos_Turisticos_mais_visitados_do_mundo_01.png",
    "https://www.segueviagem.com.br/wp-content/uploads/2021/07/Belo-Horizonte-Credito-editorial-Anallyeze-shutterstock_1768964801-300x200.jpg",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("📷Galeria de imagens📷"),centerTitle: true, backgroundColor: Colors.blueAccent,),
      body: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          children: [
            // carrossel
            CarouselSlider(
              options: CarouselOptions(
                height: 300,
                autoPlay: true,
              ),
              items: imagens.map(
                (url)=>Container(
                  margin: EdgeInsets.all(8),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.network(url, fit: BoxFit.cover, width: 1000,),
                  ),
                )
              ).toList()),
            // Galeria de imagens
            
            Expanded(
              child: GridView.builder(
                // como vou montar o grid (layout do grid)
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3, // número de colunas
                  crossAxisSpacing: 8, // espaçamento entre colunas
                  mainAxisSpacing: 8), //espaçamento entre linhas
                itemCount: imagens.length, // quantidade de elementos da lista é a quantidade de elementos do grid
                // construtor do grid
                // construindo usando um for each
                itemBuilder: (context,index) => // arrow function
                  GestureDetector(
                    onTap: () => _mostrarImagem(context, imagens[index]),// método para mostrar a imagem no detalhe
                    child: ClipRRect(borderRadius: BorderRadius.circular(8),
                      child: Image.network(imagens[index],fit: BoxFit.cover,), // arredondar os cantos da imagem
                    )
                  )
              )
            )
          ],
        ),
      ),
    );
  }

  void _mostrarImagem(BuildContext context, String imagen){
    // imagen --> endereço url da imagem
    // mostrar imagens com mais detalhe ao ser clicada
    // precisa do index da imagem para buscar no array
    // showDialog => vai abrir em uma caixa de texto/dialogo
    showDialog(
      context: context, // contexto da tela
      builder: (context)=> Dialog(
        child: Image.network(imagen),
      ),
    );
  }
}