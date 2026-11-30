include!(concat!(env!("OUT_DIR"), "/generated.rs"));

fn main() {
    println!(
        "env {} built {} loud {} os {} target {}",
        env!("PROBE_ENV"),
        cfg!(probe_built),
        LOUD,
        OS,
        TARGET,
    );
}
