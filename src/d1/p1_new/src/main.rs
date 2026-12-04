#![no_std]
#![no_main]

use core::arch::{asm, naked_asm};
use core::panic::PanicInfo;

static mut COUNT: [u16; 1000] = [0; 1000];

#[panic_handler]
fn panic(_: &PanicInfo) -> ! {
    loop {}
}

#[unsafe(no_mangle)]
#[unsafe(naked)]
pub unsafe extern "C" fn _start() -> ! {
    naked_asm!("call {run}", run = sym run);
}

extern "C" fn run() -> ! {
    let input = include_str!("../input.txt");

    let count = unsafe { &mut *core::ptr::addr_of_mut!(COUNT) };
    let mut num = 0usize;
    let mut has_digits = false;

    for &b in input.as_bytes() {
        if b.is_ascii_digit() {
            num = num * 10 + (b - b'0') as usize;
            has_digits = true;
        } else if has_digits {
            count[num] += 1;
            num = 0;
            has_digits = false;
        }
    }
    if has_digits {
        count[num] += 1;
    }

    let mut sorted: [(usize, u16); 3] = [(0, 0); 3];

    for (key, &val) in count.iter().enumerate() {
        if val > sorted[2].1 {
            if val > sorted[1].1 {
                if val > sorted[0].1 {
                    sorted = [(key, val), sorted[0], sorted[1]];
                } else {
                    sorted = [sorted[0], (key, val), sorted[1]];
                }
            } else {
                sorted = [sorted[0], sorted[1], (key, val)];
            }
        }
    }

    let mut ans = sorted[0].0 * sorted[1].0 * sorted[2].0;
    let mut buf = [0u8; 21];
    let mut i = 20;
    buf[i] = b'\n';
    if ans == 0 {
        i -= 1;
        buf[i] = b'0';
    } else {
        while ans > 0 {
            i -= 1;
            buf[i] = b'0' + (ans % 10) as u8;
            ans /= 10;
        }
    }

    unsafe {
        asm!(
            "syscall",
            in("rax") 1usize,
            in("rdi") 1usize,
            in("rsi") buf.as_ptr().add(i),
            in("rdx") 21 - i,
            out("rcx") _,
            out("r11") _,
            lateout("rax") _,
        );
        asm!(
            "syscall",
            in("rax") 60usize,
            in("rdi") 0usize,
            options(noreturn)
        );
    }
}
