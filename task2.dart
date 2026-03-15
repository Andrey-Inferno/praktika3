class Matrix {
  List<List<double>> data;
  int rows;
  int cols;

  Matrix(this.data) : rows = data.length, cols = data[0].length;

  Matrix add(Matrix other) {
    List<List<double>> result = [];

    for (int i = 0; i < rows; i++) {
      List<double> row = [];
      for (int j = 0; j < cols; j++) {
        row.add(data[i][j] + other.data[i][j]);
      }
      result.add(row);
    }

    return Matrix(result);
  }

  Matrix multiplyByNumber(double number) {
    List<List<double>> result = [];

    for (int i = 0; i < rows; i++) {
      List<double> row = [];
      for (int j = 0; j < cols; j++) {
        row.add(data[i][j] * number);
      }
      result.add(row);
    }

    return Matrix(result);
  }

  Matrix multiply(Matrix other) {
    List<List<double>> result = List.generate(
      rows,
      (_) => List.filled(other.cols, 0),
    );

    for (int i = 0; i < rows; i++) {
      for (int j = 0; j < other.cols; j++) {
        for (int k = 0; k < cols; k++) {
          result[i][j] += data[i][k] * other.data[k][j];
        }
      }
    }

    return Matrix(result);
  }

  void printMatrix() {
    for (int i = 0; i < rows; i++) {
      print(data[i]);
    }
  }
}

void main() {
  Matrix matrix1 = Matrix([
    [1, 2],
    [3, 4],
  ]);

  Matrix matrix2 = Matrix([
    [5, 6],
    [7, 8],
  ]);

  print("Матрица 1:");
  matrix1.printMatrix();

  print("Матрица 2:");
  matrix2.printMatrix();

  print("Сложение:");
  Matrix sum = matrix1.add(matrix2);
  sum.printMatrix();

  print("Умножение на число 2:");
  Matrix byNumber = matrix1.multiplyByNumber(2);
  byNumber.printMatrix();

  print("Умножение матриц:");
  Matrix mult = matrix1.multiply(matrix2);
  mult.printMatrix();
}
