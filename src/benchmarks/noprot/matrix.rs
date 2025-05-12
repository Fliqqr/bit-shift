use core::ops::{AddAssign, Mul, MulAssign};

use crate::{bench_assert_eq, checkpoint::cfc::checkpoint, println, utils::exit::exit};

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
}

pub fn dot_product_test() {
    println!("TEST: Matrix");

    let m1 = Matrix::from([[1, 2, 3], [4, 5, 6], [7, 8, 9], [10, 11, 12]]);
    let m2 = Matrix::from([[13, 14, 15, 16], [17, 18, 19, 20], [21, 22, 23, 24]]);
    let res = m1.dot(&m2);

    // assert_eq!(res, Matrix::from([[58, 64], [139, 154]]));

    bench_assert_eq!(
        res,
        Matrix::from([
            [110, 116, 122, 128],
            [263, 278, 293, 308],
            [416, 440, 464, 488],
            [569, 602, 635, 668],
        ])
    );

    println!("TEST: Matrix - PASSED");
}
