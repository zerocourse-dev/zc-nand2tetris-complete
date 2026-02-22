# frozen_string_literal: true

# Assembler — Hack assembler (Nand2Tetris Project 6).
#
# Translates Hack assembly (.asm) to an array of 16-bit integers (machine code).
# Unlike the standalone assembler project that outputs binary strings,
# this one outputs integers that can be fed directly to the CPU.
#
# Implement in order: parse_line → first_pass → translate → assemble

class Assembler
  PREDEFINED_SYMBOLS = {
    "SP" => 0, "LCL" => 1, "ARG" => 2, "THIS" => 3, "THAT" => 4,
    "SCREEN" => 16384, "KBD" => 24576
  }.merge((0..15).map { |i| ["R#{i}", i] }.to_h).freeze

  COMP_TABLE = {
    "0"   => 0b0_101010, "1"   => 0b0_111111, "-1"  => 0b0_111010,
    "D"   => 0b0_001100, "A"   => 0b0_110000, "!D"  => 0b0_001101,
    "!A"  => 0b0_110001, "-D"  => 0b0_001111, "-A"  => 0b0_110011,
    "D+1" => 0b0_011111, "A+1" => 0b0_110111, "D-1" => 0b0_001110,
    "A-1" => 0b0_110010, "D+A" => 0b0_000010, "D-A" => 0b0_010011,
    "A-D" => 0b0_000111, "D&A" => 0b0_000000, "D|A" => 0b0_010101,
    "M"   => 0b1_110000, "!M"  => 0b1_110001, "-M"  => 0b1_110011,
    "M+1" => 0b1_110111, "M-1" => 0b1_110010, "D+M" => 0b1_000010,
    "D-M" => 0b1_010011, "M-D" => 0b1_000111, "D&M" => 0b1_000000,
    "D|M" => 0b1_010101
  }.freeze

  DEST_TABLE = {
    nil => 0, "M" => 1, "D" => 2, "MD" => 3,
    "A" => 4, "AM" => 5, "AD" => 6, "ADM" => 7
  }.freeze

  JUMP_TABLE = {
    nil => 0, "JGT" => 1, "JEQ" => 2, "JGE" => 3,
    "JLT" => 4, "JNE" => 5, "JLE" => 6, "JMP" => 7
  }.freeze

  # Parse a line, stripping comments and whitespace. Returns nil for empty/comment lines.
  def parse_line(line)
    raise NotImplementedError, "Implement parse_line"
  end

  # First pass: build symbol table with labels mapped to ROM addresses.
  # @param lines [Array<String>] raw assembly lines
  # @return [Hash] symbol table
  def first_pass(lines)
    raise NotImplementedError, "Implement first_pass"
  end

  # Translate a single instruction to a 16-bit integer.
  # @param instruction [String] cleaned instruction (no comments/whitespace)
  # @param symbols [Hash] symbol table (may be mutated to add variables)
  # @param next_var [Integer] next variable address
  # @return [Array] [integer, updated_next_var] or [nil, next_var] for labels
  def translate(instruction, symbols, next_var)
    raise NotImplementedError, "Implement translate"
  end

  # Assemble source code into an array of 16-bit integers.
  # @param source [String] complete .asm source
  # @return [Array<Integer>] machine code
  def assemble(source)
    raise NotImplementedError, "Implement assemble"
  end
end
