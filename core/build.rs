fn main() -> Result<(), Box<dyn std::error::Error>> {
    // Compile proto files when they're added
    // tonic_build::compile_protos("../proto/speech.proto")?;
    // tonic_build::compile_protos("../proto/llm.proto")?;
    Ok(())
}
