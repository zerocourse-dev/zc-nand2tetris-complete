# frozen_string_literal: true

# CPU — The Hack CPU and Computer (Nand2Tetris Projects 3-5).
#
# Builds on the Gates module to create registers, RAM, and the CPU.
# The CPU fetches instructions from ROM, decodes them, and executes.
#
# Implement in order: register16 → ram → decode → alu_compute → step → run

class CPU
  include Gates

  # Create a 16-bit register (closure-based).
  # @return [Hash] { set: ->(value, load) { ... }, get: -> { ... } }
  def register16
    raise NotImplementedError, "Implement register16"
  end

  # Create a RAM with the given number of addresses.
  # @param size [Integer] number of 16-bit words
  # @return [Hash] { read: ->(addr) { ... }, write: ->(addr, value) { ... } }
  def ram(size)
    raise NotImplementedError, "Implement ram"
  end

  # Decode a 16-bit instruction.
  # Returns :a_instruction or :c_instruction with fields.
  #
  # @param instruction [Integer] 16-bit instruction
  # @return [Hash]
  #   A-instruction: { type: :a_instruction, value: Integer }
  #   C-instruction: { type: :c_instruction, comp: Integer, dest: Integer, jump: Integer }
  def decode(instruction)
    raise NotImplementedError, "Implement decode"
  end

  # Compute ALU result for a C-instruction comp field.
  #
  # @param comp [Integer] 7-bit comp field
  # @param a_reg [Integer] A register value
  # @param d_reg [Integer] D register value
  # @param m_val [Integer] RAM[A] value
  # @return [Integer] 16-bit signed result
  def alu_compute(comp, a_reg, d_reg, m_val)
    raise NotImplementedError, "Implement alu_compute"
  end

  # Execute one CPU cycle. Mutates the state hash.
  #
  # @param state [Hash] { a_reg:, d_reg:, pc:, ram: Array }
  # @param instruction [Integer] 16-bit instruction from ROM
  # @return [Hash] the mutated state
  def step(state, instruction)
    raise NotImplementedError, "Implement step"
  end

  # Run a complete program.
  #
  # @param rom [Array<Integer>] program instructions
  # @param ram_init [Hash] { address => value } initial RAM
  # @param max_cycles [Integer] safety limit
  # @return [Hash] { ram: Array, a_reg:, d_reg:, pc:, cycles: }
  def run(rom, ram_init: {}, max_cycles: 10_000)
    raise NotImplementedError, "Implement run"
  end
end
