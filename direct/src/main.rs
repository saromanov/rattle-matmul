#![targets("x86_64-linux")]
mod mac;
use std::time::Instant;
const N: usize = 256;


fn main() {
    let mut a = vec![mac::byte(0); N*N];
    let mut b = vec![mac::byte(0); N*N];
    let mut c = vec![0i32; N*N];
    let mut seed = 42u64;
    let args: Vec<String> = std::env::args().collect();
    let max = args[1] == "max";
    for i in 0..2*N*N {
        seed = (seed * 1103515245 + 12345) % 2147483648;
        let x = mac::byte(if max {255} else {((seed >> 16) % 256) as u8});
        if i < N*N {a[i] = x;} else {b[i-N*N] = x;}
    }
    let start = Instant::now();
    mac::product(&a,&b,&mut c);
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
