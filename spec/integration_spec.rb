# frozen_string_literal: true

# Integration tests: assemble Hack programs and execute them on the CPU.
# This proves the complete hardware-software stack works together.

RSpec.describe "Nand2Tetris Complete Computer" do
  let(:asm) { Assembler.new }
  let(:cpu) { CPU.new }

  def assemble_and_run(source, ram_init: {}, max_cycles: 10_000)
    rom = asm.assemble(source)
    cpu.run(rom, ram_init: ram_init, max_cycles: max_cycles)
  end

  describe "Add.asm — computes 2 + 3" do
    it "stores 5 in RAM[0]" do
      source = <<~ASM
        @2
        D=A
        @3
        D=D+A
        @0
        M=D
      ASM
      result = assemble_and_run(source)
      expect(result[:ram][0]).to eq(5)
    end
  end

  describe "Mult.asm — computes R0 * R1" do
    let(:source) do
      <<~ASM
        // Multiply R0 * R1, store in R2
        @R2
        M=0
        @R3
        M=0
        (LOOP)
        @R3
        D=M
        @R1
        D=D-M
        @END
        D;JGE
        @R0
        D=M
        @R2
        M=D+M
        @R3
        M=M+1
        @LOOP
        0;JMP
        (END)
        @END
        0;JMP
      ASM
    end

    it "computes 3 * 4 = 12" do
      result = assemble_and_run(source, ram_init: { 0 => 3, 1 => 4 })
      expect(result[:ram][2]).to eq(12)
    end

    it "computes 0 * 7 = 0" do
      result = assemble_and_run(source, ram_init: { 0 => 0, 1 => 7 })
      expect(result[:ram][2]).to eq(0)
    end

    it "computes 100 * 200 = 20000" do
      result = assemble_and_run(source, ram_init: { 0 => 100, 1 => 200 }, max_cycles: 50_000)
      expect(result[:ram][2]).to eq(20000)
    end
  end

  describe "Max.asm — max of R0 and R1" do
    let(:source) do
      <<~ASM
        @R0
        D=M
        @R1
        D=D-M
        @R0_WINS
        D;JGT
        @R1
        D=M
        @DONE
        0;JMP
        (R0_WINS)
        @R0
        D=M
        (DONE)
        @R2
        M=D
        (END)
        @END
        0;JMP
      ASM
    end

    it "picks the larger value" do
      result = assemble_and_run(source, ram_init: { 0 => 10, 1 => 25 })
      expect(result[:ram][2]).to eq(25)
    end

    it "handles equal values" do
      result = assemble_and_run(source, ram_init: { 0 => 7, 1 => 7 })
      expect(result[:ram][2]).to eq(7)
    end
  end

  describe "Sum1toN.asm — sum of 1..N" do
    let(:source) do
      <<~ASM
        // R1 = sum of 1..R0
        @R1
        M=0
        @i
        M=1
        (LOOP)
        @i
        D=M
        @R0
        D=D-M
        @END
        D;JGT
        @i
        D=M
        @R1
        M=D+M
        @i
        M=M+1
        @LOOP
        0;JMP
        (END)
        @END
        0;JMP
      ASM
    end

    it "computes 1+2+...+10 = 55" do
      result = assemble_and_run(source, ram_init: { 0 => 10 })
      expect(result[:ram][1]).to eq(55)
    end

    it "handles N=1" do
      result = assemble_and_run(source, ram_init: { 0 => 1 })
      expect(result[:ram][1]).to eq(1)
    end
  end

  describe "variable allocation" do
    it "allocates variables starting at RAM[16]" do
      source = <<~ASM
        @counter
        M=0
        @total
        M=0
        @counter
        D=M
      ASM
      rom = asm.assemble(source)
      # counter → 16, total → 17
      expect(rom[0]).to eq(16)
      expect(rom[2]).to eq(17)
      expect(rom[4]).to eq(16)  # same variable reused
    end
  end
end
