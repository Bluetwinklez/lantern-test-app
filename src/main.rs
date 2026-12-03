#![cfg_attr(windows, windows_subsystem = "windows")]

#[cfg(windows)]
#[link(name = "user32")]
unsafe extern "system" {
    fn MessageBoxW(window: isize, text: *const u16, caption: *const u16, style: u32) -> i32;
}

fn main() {
    let title = concat!("Craft Hub Test App ", env!("CARGO_PKG_VERSION"));
    #[cfg(windows)]
    {
        let text: Vec<u16> = title.encode_utf16().chain([0]).collect();
        // SAFETY: MessageBoxW takes two live, terminated UTF-16 buffers and permits a null owner.
        unsafe { MessageBoxW(0, text.as_ptr(), text.as_ptr(), 0) };
    }
    #[cfg(not(windows))]
    println!("{title}");
}
