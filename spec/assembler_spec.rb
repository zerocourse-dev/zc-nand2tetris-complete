# frozen_string_literal: true

RSpec.describe Assembler do
  subject(:asm) { described_class.new }

  describe "#parse_line" do
    it "strips whitespace and comments" do
      expect(asm.parse_line("  @42  // comment")).to eq("@42")
    end

    it "returns nil for blank/comment lines" do
      expect(asm.parse_line("// comment")).to be_nil
      expect(asm.parse_line("   ")).to be_nil
    end
  end

  describe "#first_pass" do
    it "resolves labels to ROM addresses" do
      lines = ["@R0", "(LOOP)", "D=M", "@LOOP", "0;JMP"]
      syms = asm.first_pass(lines)
      expect(syms["LOOP"]).to eq(1)
    end

    it "includes predefined symbols" do
      syms = asm.first_pass(["@R0"])
      expect(syms["R0"]).to eq(0)
      expect(syms["SCREEN"]).to eq(16384)
    end
  end

  describe "#translate" do
    it "translates numeric A-instructions" do
      val, next_var = asm.translate("@42", {}, 16)
      expect(val).to eq(42)
      expect(next_var).to eq(16)
    end

    it "translates symbol A-instructions" do
      val, _ = asm.translate("@LOOP", { "LOOP" => 10 }, 16)
      expect(val).to eq(10)
    end

    it "allocates variables" do
      symbols = {}
      val, next_var = asm.translate("@x", symbols, 16)
      expect(val).to eq(16)
      expect(next_var).to eq(17)
      expect(symbols["x"]).to eq(16)
    end

    it "translates C-instructions to integers" do
      val, _ = asm.translate("D=A", {}, 16)
      expect(val).to eq(0b1110_110000_010_000)
    end

    it "returns nil for labels" do
      val, _ = asm.translate("(LOOP)", {}, 16)
      expect(val).to be_nil
    end
  end

  describe "#assemble" do
    it "assembles Add.asm" do
      source = "@2\nD=A\n@3\nD=D+A\n@0\nM=D\n"
      result = asm.assemble(source)
      expect(result.length).to eq(6)
      expect(result[0]).to eq(2)    # @2
      expect(result[2]).to eq(3)    # @3
    end

    it "handles labels and jumps" do
      source = <<~ASM
        @R0
        D=M
        (END)
        @END
        0;JMP
      ASM
      result = asm.assemble(source)
      expect(result.length).to eq(4)
      # @END refers to ROM[2]
      expect(result[2]).to eq(2)
    end

    it "allocates variables" do
      source = "@counter\nM=0\n@total\nM=0\n"
      result = asm.assemble(source)
      expect(result[0]).to eq(16)   # counter → 16
      expect(result[2]).to eq(17)   # total → 17
    end
  end
end
