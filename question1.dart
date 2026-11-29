class GeometricObject
{
  String color;
  bool filled;

  GeometricObject({this.color = 'white', this.filled = false});
  @override
  String toString()
  {
  return 'GeometricObject color = $color , filled = $filled';
  }
}

class Triangle extends GeometricObject
{
  double side1;
  double side2;
  double side3;

  Triangle({this.side1=1.0,this.side2=1.0,this.side3=1.0});
  double getArea()
  {
    double s = (side1 + side2 + side3) / 2;
    return sqrt(s * (s - side1) * (s - side2) * (s - side3));
  }
  double getPerimeter()
    {return side1 + side2 + side3;}
  @override
  String toString()
  {return 'Triangle: side1 = $side1, side2 = $side2, side3 = $side3';}
}

class Rectangle extends GeometricObject
{
  double height;
  double width;

  Rectangle({this.height = 1.0, this.width = 1.0, super.color, super.filled});
  double getArea(){return height * width;}
  double getPerimeter()
  {
   return 2 * (height + width);
  }
  @override
  String toString()
  { return 'Rectangle: height = $height, width = $width';}
}
