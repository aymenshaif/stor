import 'package:flutter/material.dart';
import 'dart:io';
import '../../constanes/constans.dart';



class DetalesBody extends StatefulWidget {
  const DetalesBody({super.key,this.prodect});
  final prodect;

  @override
  State<DetalesBody> createState() => _DetalesBodyState();
}

class _DetalesBodyState extends State<DetalesBody> {
  @override
  Widget build(BuildContext context) {
    Size size=MediaQuery.of(context).size;
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: kDefaultPadding*1.5),
             // height: 300.0,

              decoration: BoxDecoration(
                color: kBackgroundColor,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(50),
                  bottomRight: Radius.circular(50),

                )
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                   Center(child: ProdectImage(size: size,image: widget.prodect.image)),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: kDefaultPadding),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                         ColorDot(filcolor: kTextLightColor,isselect: true),
                        ColorDot(filcolor: Colors.blue,isselect: false),
                        ColorDot(filcolor: Colors.red,isselect: false),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: kDefaultPadding/2),
                    child: Text(widget.prodect.title,style: Theme.of(context).textTheme.headlineSmall,),
                  ),
                  Text('السعر :\$${widget.prodect.price}',style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 28,
                    color: kSecondaryColor,
                  ),),
                  SizedBox(height: kDefaultPadding,)

                ],
              ),
            ),
            Container(
              margin: EdgeInsets.symmetric(vertical: kDefaultPadding/2),
              padding: EdgeInsets.symmetric(horizontal: kDefaultPadding*1.0,vertical: kDefaultPadding/2),
              child: Text(widget.prodect.description,style: TextStyle(fontSize: 19.0,color: Colors.white),),
            )
          ],
        ),
      ),
    );
  }
}





class ColorDot extends StatefulWidget {
  const ColorDot({super.key,this.filcolor,this.isselect=false});
  final  filcolor;
  final bool isselect;

  @override
  State<ColorDot> createState() => _ColorDotState();
}

class _ColorDotState extends State<ColorDot> {
  @override
  Widget build(BuildContext context) {
    return   Container(
      margin: EdgeInsets.symmetric(horizontal: kDefaultPadding/2.5),
      padding: EdgeInsets.all(3.0),
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color:widget.isselect? kTextLightColor:Colors.transparent),

      ),
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: widget.filcolor,
        ),
      ),
    );
  }
}




class ProdectImage extends StatefulWidget {
  const ProdectImage({super.key,this.size,this.image});
  final size;
  final image;

  @override
  State<ProdectImage> createState() => _ProdectImageState();
}

class _ProdectImageState extends State<ProdectImage> {
  Widget _buildImage() {
    if (widget.image.startsWith('assets/')) {
      // Asset image
      return Image.asset(
        widget.image,
        fit: BoxFit.cover,
        height: widget.size.width*0.75,
        width: widget.size.width*0.75,
        errorBuilder: (context, error, stackTrace) {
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
        File(widget.image),
        fit: BoxFit.cover,
        height: widget.size.width*0.75,
        width: widget.size.width*0.75,
        errorBuilder: (context, error, stackTrace) {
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
    return  Container(
      height: widget.size.width*0.8,
      //color: Colors.black,
      margin: EdgeInsets.symmetric(vertical: kDefaultPadding),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            height: widget.size.width*0.7,
            width: widget.size.width*0.7,
            decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle

            ),
          ),
          _buildImage(),

        ],
      ),
    );
  }
}
