pub(crate) fn find_majority<T: Eq + Copy>(values: &[T]) -> Result<T, &'static str> {
    // First pass: find a candidate
    let mut count = 0;
    let mut candidate: Option<T> = None;

    for &val in values {
        if count == 0 {
            candidate = Some(val);
            count = 1;
        } else if Some(val) == candidate {
            count += 1;
        } else {
            count -= 1;
        }
    }

    // Second pass: verify candidate
    if let Some(cand) = candidate {
        let occurrences = values.iter().filter(|&&x| x == cand).count();
        if occurrences > values.len() / 2 {
            return Ok(cand);
        }
    }

    Err("No majority element found")
}
