import 'package:flutter/material.dart';
import 'dart:io';
import '../../constanes/constans.dart';





class ProdectCard extends StatelessWidget {
  const ProdectCard({super.key,this.itemIndex,this.prodect,this.prass});
  final itemIndex;
  final prodect;
  final prass;

  Widget _buildImage() {
    if (prodect.image.startsWith('assets/')) {
      // Asset image
      return Image.asset(
        prodect.image,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          print('Asset image load error: \$error');
          return Container(
            color: Colors.grey[300],
            child: Icon(
              Icons.image_not_supported,
              color: Colors.grey,
              size: 50,
            ),
          );
        },
      );
    } else {
      // File image
      return Image.file(
        File(prodect.image),
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          print('File image load error: \$error');
          return Container(
            color: Colors.grey[300],
            child: Icon(
              Icons.image_not_supported,
              color: Colors.grey,
              size: 50,
            ),
          );
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    Size size=MediaQuery.of(context).size;
    return  Container(
      margin: EdgeInsets.symmetric(
        vertical: kDefaultPadding,
        horizontal: kDefaultPadding,
      ),
      height: 190.0,

      child: InkWell(
        onTap: prass,
        child: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            Container(
              height: 166,

              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(22),
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    offset: Offset(0, 15),
                    blurRadius: 25,
                    color: Colors.black54,
                  ),
                ],
              ),
            ),
            Positioned(
              top: 0.0,
              left: 0.0,
              child: ClipRRect(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(22),
                  bottomLeft: Radius.circular(22),
                ),
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: kDefaultPadding),
                  width: 180.0,
                  height: 160.0,
                  child: _buildImage(),
                ),
              ),
            ),
            Positioned(
              bottom: 0.0,
              right: 0.0,
              child: SizedBox(
                height: 136.0,
                width: size.width-180,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Spacer(),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: kDefaultPadding),
                      child: Text('${prodect.title}',style: Theme.of(context).textTheme.bodyMedium,),
                    ),
                    Spacer(),


                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: kDefaultPadding),
                      child: Text('${prodect.subTitle}',style: Theme.of(context).textTheme.bodySmall,),
                    ),
                    Spacer(),


                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal:  kDefaultPadding-5,vertical: kDefaultPadding),
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: kDefaultPadding*1.5,vertical: kDefaultPadding/5,),
                        decoration: BoxDecoration(
                          color: kSecondaryColor,
                          borderRadius: BorderRadius.circular(22),
                        ),
                        child: Text('السعر :\$${prodect.price}'),
                      ),
                    )
                  ],
                ),


              ),
            ),
          ],
        ),
      ),

    );
  }
}
