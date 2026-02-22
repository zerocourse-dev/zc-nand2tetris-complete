# Nand2Tetris: Complete Computer

A ZeroCourse capstone project for Quarter 5: Computer Architecture.

## What You'll Build

Build an entire computer from NAND gates to assembly language — the complete Nand2Tetris stack. This capstone integrates Projects 1-6 into a working system where you write assembly programs, assemble them to machine code, and execute them on your own CPU simulator.

### Architecture

```
Assembly Source (.asm)
        ↓
   [Assembler]        ← lib/assembler.rb
        ↓
Machine Code (integers)
        ↓
   [CPU + RAM]         ← lib/cpu.rb (uses Gates)
        ↓
   [Logic Gates + ALU] ← lib/gates.rb
        ↓
   [NAND gate]         ← the only primitive
```

### Files

| File | What You Build |
|------|----------------|
| `lib/gates.rb` | Logic gates (NOT, AND, OR, XOR, MUX) + 16-bit variants + ALU |
| `lib/cpu.rb` | Registers, RAM, instruction decoder, CPU step/run |
| `lib/assembler.rb` | Hack assembly parser, symbol resolution, code generation |

### Key Methods

**Gates** (module, included by CPU):
`not_gate`, `and_gate`, `or_gate`, `xor_gate`, `mux`, `not16`, `and16`, `or16`, `mux16`, `add16`, `alu`

**CPU**:
`register16`, `ram`, `decode`, `alu_compute`, `step`, `run`

**Assembler**:
`parse_line`, `first_pass`, `translate`, `assemble`

## Getting Started

1. Install dependencies:
   ```bash
   bundle install
   ```

2. Run the tests (they will all fail initially):
   ```bash
   bundle exec rspec
   ```

3. Implement in this order:
   - **Gates first** (`lib/gates.rb`): NOT → AND → OR → XOR → MUX → 16-bit variants → ADD16 → ALU
   - **CPU next** (`lib/cpu.rb`): register16 → ram → decode → alu_compute → step → run
   - **Assembler last** (`lib/assembler.rb`): parse_line → first_pass → translate → assemble

4. The integration tests (assembling and running real programs) will pass once all three files are complete.

## Tips

- Every gate must be built from `nand` and previously-built gates. No Ruby `&&`, `||`, `^`, `~`.
- For 16-bit operations, extract bits with `(value >> i) & 1`, reassemble with `result |= (bit << i)`.
- The ALU pipeline: zero inputs → negate → compute (add or and) → negate output → set flags.
- The CPU's `alu_compute` uses a 7-bit comp field with 28 possible computations.
- The assembler outputs integers (not binary strings) so the CPU can execute them directly.

## Running Tests

```bash
bundle exec rspec                          # Run all tests
bundle exec rspec spec/gates_spec.rb       # Just gates
bundle exec rspec spec/cpu_spec.rb         # Just CPU
bundle exec rspec spec/assembler_spec.rb   # Just assembler
bundle exec rspec spec/integration_spec.rb # End-to-end tests
```
