# frozen_string_literal: true

RSpec.describe CPU do
  subject(:cpu) { described_class.new }

  def c_inst(comp:, dest: 0, jump: 0)
    0b1110000000000000 | ((comp & 0x7F) << 6) | ((dest & 7) << 3) | (jump & 7)
  end

  describe "#register16" do
    it "stores and retrieves values" do
      reg = cpu.register16
      expect(reg[:get].call).to eq(0)
      reg[:set].call(42, 1)
      expect(reg[:get].call).to eq(42)
    end

    it "ignores input when load=0" do
      reg = cpu.register16
      reg[:set].call(42, 1)
      reg[:set].call(0, 0)
      expect(reg[:get].call).to eq(42)
    end
  end

  describe "#ram" do
    it "reads and writes" do
      r = cpu.ram(8)
      r[:write].call(3, 42)
      expect(r[:read].call(3)).to eq(42)
      expect(r[:read].call(0)).to eq(0)
    end
  end

  describe "#decode" do
    it "decodes A-instructions" do
      result = cpu.decode(42)
      expect(result[:type]).to eq(:a_instruction)
      expect(result[:value]).to eq(42)
    end

    it "decodes C-instructions" do
      inst = c_inst(comp: 0b0_001100, dest: 2, jump: 1)
      result = cpu.decode(inst)
      expect(result[:type]).to eq(:c_instruction)
      expect(result[:comp]).to eq(0b0_001100)
      expect(result[:dest]).to eq(2)
      expect(result[:jump]).to eq(1)
    end
  end

  describe "#alu_compute" do
    it "computes constant 0" do
      expect(cpu.alu_compute(0b0_101010, 100, 200, 300)).to eq(0)
    end

    it "computes D+A" do
      expect(cpu.alu_compute(0b0_000010, 10, 20, 0)).to eq(30)
    end

    it "computes D+M (a-bit set)" do
      expect(cpu.alu_compute(0b1_000010, 0, 10, 20)).to eq(30)
    end
  end

  describe "#step" do
    let(:state) { { a_reg: 0, d_reg: 0, pc: 0, ram: Array.new(32768, 0) } }

    it "handles A-instructions" do
      cpu.step(state, 42)
      expect(state[:a_reg]).to eq(42)
      expect(state[:pc]).to eq(1)
    end

    it "handles C-instructions with dest" do
      state[:a_reg] = 10
      cpu.step(state, c_inst(comp: 0b0_110000, dest: 2))  # D=A
      expect(state[:d_reg]).to eq(10)
    end

    it "handles jumps" do
      state[:d_reg] = 5
      state[:a_reg] = 100
      cpu.step(state, c_inst(comp: 0b0_001100, jump: 1))  # D;JGT
      expect(state[:pc]).to eq(100)
    end
  end

  describe "#run" do
    it "runs a simple program" do
      rom = [
        5,                                           # @5
        c_inst(comp: 0b0_110000, dest: 2),           # D=A
        0,                                           # @0
        c_inst(comp: 0b0_001100, dest: 1),           # M=D
      ]
      result = cpu.run(rom)
      expect(result[:ram][0]).to eq(5)
    end

    it "initializes RAM" do
      rom = [
        0,                                           # @0
        c_inst(comp: 0b1_110000, dest: 2),           # D=M
        1,                                           # @1
        c_inst(comp: 0b0_001100, dest: 1),           # M=D
      ]
      result = cpu.run(rom, ram_init: { 0 => 99 })
      expect(result[:ram][1]).to eq(99)
    end

    it "stops at max_cycles" do
      rom = [0, c_inst(comp: 0b0_101010, jump: 7)]  # @0; 0;JMP
      result = cpu.run(rom, max_cycles: 50)
      expect(result[:cycles]).to be <= 50
    end
  end
end
