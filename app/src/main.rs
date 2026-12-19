mod mac;
use std::time::Instant;
const N: usize = 256;

#[inline(never)]
fn product(a: &[i32], b: &[i32], c: &mut [i32]) {
    for v in c.iter_mut() { *v = 0; }
    for i in 0..N {
        for k in 0..N {
            let x = a[i*N+k];
            for j in 0..N {
                let t = i*N+j;
                c[t] = mac::bounded(c[t], x, b[k*N+j]);
            }
        }
    }
}

fn main() {
    let mut a = vec![0i32; N*N];
    let mut b = vec![0i32; N*N];
    let mut c = vec![0i32; N*N];
    let mut seed = 42u64;
    let args: Vec<String> = std::env::args().collect();
    let max = args[1] == "max";
    for i in 0..2*N*N {
        seed = (seed * 1103515245 + 12345) % 2147483648;
        let x = if max {255} else {((seed >> 16) % 256) as i32};
        if i < N*N {a[i] = x;} else {b[i-N*N] = x;}
    }
    let start = Instant::now();
    product(&a,&b,&mut c);
    let elapsed = start.elapsed().as_nanos();
    println!("{elapsed}");
    if args[2] == "full" {
        for v in &c {println!("{v}");}
    } else {
        let mut sum = 0i64;
        for v in &c {sum += *v as i64;}
        println!("{sum}");
    }
}
