use core::ops::{AddAssign, Mul, MulAssign};

use crate::{
    checkpoint::cfc::checkpoint,
    println,
    utils::exit::{exit, exit_with_message},
};

fn mult_sum_array<T, const N: usize>(a: [T; N], b: [T; N]) -> T
where
    T: Default + Copy + Mul<Output = T> + AddAssign,
{
    let mut out = T::default();
    for i in 0..N {
        out += a[i] * b[i];
    }
    out
}

// N rows, M cols matrix
#[derive(Debug, PartialEq)]
pub struct Matrix<T, const R: usize, const C: usize> {
    matrix: [[T; C]; R],
}

impl<T, const R: usize, const C: usize> Matrix<T, R, C>
where
    T: Default + Copy + Mul<Output = T> + AddAssign,
{
    pub fn zero() -> Self {
        Matrix {
            matrix: [[T::default(); C]; R],
        }
    }

    pub fn from(matrix: [[T; C]; R]) -> Self {
        Self { matrix }
    }

    // Mirrors the matrix along f(x) = -x
    pub fn flip(&self) -> Matrix<T, C, R> {
        let mut flipped = Matrix::zero();

        let col_len = self.matrix.len();
        let row_len = self.matrix[0].len();

        for r in 0..col_len {
            for c in 0..row_len {
                flipped.matrix[c][r] = self.matrix[r][c];
            }
        }

        flipped
    }

    pub fn dot<const N: usize>(&self, other: &Matrix<T, C, N>) -> Matrix<T, R, N> {
        let mut out = Matrix::zero();
        let other = other.flip();

        for r in 0..self.matrix.len() {
            for c in 0..other.matrix.len() {
                let sm = mult_sum_array(self.matrix[r], other.matrix[c]);
                out.matrix[r][c] = sm;
            }
        }

        out
    }

    // An alternative dot product implementation
    pub fn dot_alt<const N: usize>(&self, other: &Matrix<T, C, N>) -> Matrix<T, R, N> {
        let mut out = Matrix::zero();

        for r in 0..R {
            for c in 0..N {
                let mut sum = T::default();
                for k in 0..C {
                    sum += self.matrix[r][k] * other.matrix[k][c];
                }
                out.matrix[r][c] = sum;
            }
        }

        out
    }
}

pub fn dot_product_test() {
    println!("TEST: Matrix");

    if let Ok(res) = checkpoint(0, || {
        let m1 = Matrix::from([[1, 2, 3], [4, 5, 6]]);
        let m2 = Matrix::from([[7, 8], [9, 10], [11, 12]]);
        Ok(m1.dot(&m2))
    }) {
        assert_eq!(res, Matrix::from([[58, 64], [139, 154]]));
        println!("TEST: Matrix - PASSED");
        exit(0);
        return;
    }

    if let Ok(res) = checkpoint(1, || {
        let m1 = Matrix::from([[1, 2, 3], [4, 5, 6]]);
        let m2 = Matrix::from([[7, 8], [9, 10], [11, 12]]);
        Ok(m1.dot_alt(&m2))
    }) {
        assert_eq!(res, Matrix::from([[58, 64], [139, 154]]));
        println!("TEST: Matrix - PASSED");
        exit(0);
        return;
    }

    exit_with_message("Matrix test failed");

    // let m1 = Matrix::from([[1, 2, 3], [4, 5, 6]]);
    // let m2 = Matrix::from([[7, 8], [9, 10], [11, 12]]);

    // assert_eq!(m1.dot(&m2), Matrix::from([[58, 64], [139, 154]]));

    // println("TEST: Matrix - PASSED");
}
