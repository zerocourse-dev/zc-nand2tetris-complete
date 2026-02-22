# frozen_string_literal: true

RSpec.describe Gates do
  let(:g) { Object.new.extend(Gates) }

  describe "#not_gate" do
    it "inverts bits" do
      expect(g.not_gate(0)).to eq(1)
      expect(g.not_gate(1)).to eq(0)
    end
  end

  describe "#and_gate" do
    it "returns 1 only when both inputs are 1" do
      expect(g.and_gate(0, 0)).to eq(0)
      expect(g.and_gate(0, 1)).to eq(0)
      expect(g.and_gate(1, 0)).to eq(0)
      expect(g.and_gate(1, 1)).to eq(1)
    end
  end

  describe "#or_gate" do
    it "returns 1 when either input is 1" do
      expect(g.or_gate(0, 0)).to eq(0)
      expect(g.or_gate(0, 1)).to eq(1)
      expect(g.or_gate(1, 0)).to eq(1)
      expect(g.or_gate(1, 1)).to eq(1)
    end
  end

  describe "#xor_gate" do
    it "returns 1 when inputs differ" do
      expect(g.xor_gate(0, 0)).to eq(0)
      expect(g.xor_gate(0, 1)).to eq(1)
      expect(g.xor_gate(1, 0)).to eq(1)
      expect(g.xor_gate(1, 1)).to eq(0)
    end
  end

  describe "#mux" do
    it "selects a when sel=0, b when sel=1" do
      expect(g.mux(0, 1, 0)).to eq(0)
      expect(g.mux(0, 1, 1)).to eq(1)
    end
  end

  describe "#not16" do
    it "flips all 16 bits" do
      expect(g.not16(0)).to eq(65535)
      expect(g.not16(65535)).to eq(0)
    end
  end

  describe "#and16" do
    it "bitwise ANDs two values" do
      expect(g.and16(0xFF00, 0x0FF0)).to eq(0x0F00)
    end
  end

  describe "#or16" do
    it "bitwise ORs two values" do
      expect(g.or16(0xFF00, 0x00FF)).to eq(0xFFFF)
    end
  end

  describe "#mux16" do
    it "selects between two 16-bit values" do
      expect(g.mux16(0x1234, 0x5678, 0)).to eq(0x1234)
      expect(g.mux16(0x1234, 0x5678, 1)).to eq(0x5678)
    end
  end

  describe "#add16" do
    it "adds two 16-bit values" do
      expect(g.add16(100, 200)).to eq(300)
    end

    it "wraps on overflow" do
      expect(g.add16(65535, 1)).to eq(0)
    end
  end

  describe "#alu" do
    it "computes zero" do
      result = g.alu(10, 20, 1, 0, 1, 0, 1, 0)
      expect(result[:out]).to eq(0)
      expect(result[:zr]).to eq(1)
    end

    it "computes x+y" do
      result = g.alu(10, 20, 0, 0, 0, 0, 1, 0)
      expect(result[:out]).to eq(30)
    end

    it "computes x-y" do
      result = g.alu(30, 10, 0, 1, 0, 0, 1, 1)
      expect(result[:out]).to eq(20)
    end

    it "sets ng flag for negative results" do
      result = g.alu(10, 30, 0, 1, 0, 0, 1, 1)
      expect(result[:out]).to eq(-20)
      expect(result[:ng]).to eq(1)
    end
  end
end
