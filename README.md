# roommind

A voice-controlled AI assistant for room automation, built with a Rust core and Python-based speech/LLM services.

## Architecture

```
┌─────────────────────────────────────────────────────────────┐
│                        roommind                              │
├─────────────────────────────────────────────────────────────┤
│                                                              │
│  ┌──────────────┐      gRPC       ┌───────────────────────┐ │
│  │              │◄───────────────►│   Speech Service      │ │
│  │              │                 │   (Python)            │ │
│  │  Rust Core   │                 │   - Whisper/Vosk STT  │ │
│  │              │                 │   - TTS synthesis     │ │
│  │  - Command   │                 └───────────────────────┘ │
│  │    routing   │                                           │
│  │  - Device    │      gRPC       ┌───────────────────────┐ │
│  │    mgmt      │◄───────────────►│   LLM Service         │ │
│  │  - State     │                 │   (Python)            │ │
│  │              │                 │   - OpenAI/Anthropic  │ │
│  └──────────────┘                 │   - Command parsing   │ │
│                                   └───────────────────────┘ │
└─────────────────────────────────────────────────────────────┘
```

## Project Structure

```
roommind/
├── Cargo.toml              # Rust workspace root
├── core/                   # Rust core application
│   ├── Cargo.toml
│   ├── build.rs            # Proto compilation
│   └── src/
│       ├── main.rs
│       └── lib.rs
├── services/               # Python microservices
│   ├── pyproject.toml
│   ├── speech/             # Speech-to-text & TTS
│   ├── llm/                # LLM integration
│   └── common/             # Shared utilities & generated protos
├── proto/                  # gRPC service definitions
│   ├── speech.proto
│   └── llm.proto
├── config/                 # Configuration files
│   └── config.example.toml
└── scripts/                # Development scripts
    ├── generate_protos.sh
    └── dev.sh
```

## Getting Started

### Prerequisites

- Rust 1.75+ (install via [rustup](https://rustup.rs/))
- Python 3.11+
- Protocol Buffers compiler (`protoc`)

### Setup

1. **Clone and enter the project:**
   ```bash
   git clone https://github.com/samisrana/roommind.git
   cd roommind
   ```

2. **Set up Python environment:**
   ```bash
   cd services
   python -m venv .venv
   source .venv/bin/activate  # or `.venv\Scripts\activate` on Windows
   pip install -e ".[speech,llm,dev]"
   ```

3. **Generate gRPC code:**
   ```bash
   ./scripts/generate_protos.sh
   ```

4. **Build the Rust core:**
   ```bash
   cargo build
   ```

5. **Copy and configure:**
   ```bash
   cp config/config.example.toml config/config.toml
   # Edit config/config.toml with your settings
   ```

### Running

```bash
./scripts/dev.sh
```

Or run services individually:

```bash
# Terminal 1: Speech service
cd services && python speech/server.py

# Terminal 2: LLM service
cd services && python llm/server.py

# Terminal 3: Core
cargo run
```

## Configuration

See `config/config.example.toml` for all available options.

Key settings:
- **Speech backend**: Choose between local (Whisper, Vosk) or cloud (Google, Azure)
- **LLM provider**: OpenAI, Anthropic, or local models
- **Audio input**: Configure microphone settings

## License

MIT
