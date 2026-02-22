# frozen_string_literal: true

# Gates — Logic gates and ALU (Nand2Tetris Projects 1-2).
#
# All gates are built from NAND. This module provides the foundation
# that the CPU builds upon.
#
# Implement in order: nand → not_gate → and_gate → or_gate → xor_gate → mux
# Then: not16 → and16 → or16 → mux16 → add16 → alu

module Gates
  # NAND gate — the only primitive. Provided. Do NOT modify.
  def nand(a, b)
    (a == 1 && b == 1) ? 0 : 1
  end

  # NOT gate — built from NAND.
  # @param a [Integer] 0 or 1
  # @return [Integer] 0 or 1
  def not_gate(a)
    raise NotImplementedError, "Implement not_gate"
  end

  # AND gate
  def and_gate(a, b)
    raise NotImplementedError, "Implement and_gate"
  end

  # OR gate
  def or_gate(a, b)
    raise NotImplementedError, "Implement or_gate"
  end

  # XOR gate
  def xor_gate(a, b)
    raise NotImplementedError, "Implement xor_gate"
  end

  # MUX — if sel=0 return a, if sel=1 return b.
  def mux(a, b, sel)
    raise NotImplementedError, "Implement mux"
  end

  # NOT16 — flip all 16 bits.
  # @param a [Integer] 16-bit unsigned (0..65535)
  # @return [Integer] 16-bit unsigned
  def not16(a)
    raise NotImplementedError, "Implement not16"
  end

  # AND16 — bitwise AND.
  def and16(a, b)
    raise NotImplementedError, "Implement and16"
  end

  # OR16 — bitwise OR.
  def or16(a, b)
    raise NotImplementedError, "Implement or16"
  end

  # MUX16 — 16-bit multiplexer.
  def mux16(a, b, sel)
    raise NotImplementedError, "Implement mux16"
  end

  # ADD16 — add two 16-bit unsigned values (wraps on overflow).
  # Must be built from full adders (which use half adders, which use gates).
  # @return [Integer] 16-bit unsigned
  def add16(a, b)
    raise NotImplementedError, "Implement add16"
  end

  # ALU — the Hack Arithmetic Logic Unit.
  #
  # @param x [Integer] 16-bit signed (-32768..32767)
  # @param y [Integer] 16-bit signed
  # @param zx, nx, zy, ny, f, no [Integer] control bits (0 or 1)
  # @return [Hash] { out:, zr:, ng: }
  #
  # Pipeline: zero → negate → compute → negate output → flags
  def alu(x, y, zx, nx, zy, ny, f, no)
    raise NotImplementedError, "Implement alu"
  end
end
