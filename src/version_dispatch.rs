#[derive(Debug)]
pub enum Error {
    ExhaustedVersions,
}

pub struct VersionDispatch<A, T, E, const N: usize> {
    versions: [fn(A) -> Result<T, E>; N],
}

impl<A: Clone, T, E, const N: usize> VersionDispatch<A, T, E, N> {
    pub fn new(versions: [fn(A) -> Result<T, E>; N]) -> Self {
        Self { versions }
    }

    pub fn execute(&self, args: A) -> Result<T, Error> {
        for version in &self.versions {
            if let Ok(result) = version(args.clone()) {
                return Ok(result);
            }
        }
        Err(Error::ExhaustedVersions)
    }
}
