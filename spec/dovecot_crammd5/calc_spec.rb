require 'spec_helper'

describe DovecotCrammd5 do
  describe 'pattern normal' do
    it 'returns cram-md5 hash when strings passed.' do
      expect(DovecotCrammd5.calc('hogehoge')).to eql 'dcbe8064d829ee98ad16817611150a6c7ee5fe1c9dfd79f5395be892f162bfd3'
    end

    it 'returns cram-md5 hash when string and numbers passed.' do
      expect(DovecotCrammd5.calc('knight2000')).to eql '527435f1729f9f52e1ff10ce6e72a6a26a43e2937823849d83500c6c55690565'
    end

    it 'returns cram-md5 hash when upcase and downcase strings passed.' do
      expect(DovecotCrammd5.calc('HOGEhoge')).to eql '764cc43ce35fced4614805835d5925f5254505fba878adb050403cefcb1e70d8'
    end

    it 'returns cram-md5 hash when long strings(100) passed' do
      expect(DovecotCrammd5.calc('a'*100)).to eql 'f468fcff219b517f6814f5fefa4e894aa8abc2884f2718fa15e07f4cda81f854'
    end

    it 'returns cram-md5 hash when none alphabetical charactors' do
      expect(DovecotCrammd5.calc('!@#$%^&*()')).to eql '75a21ee215b3ca9a9efdbe712076324414c7388a6a04bedcfdc47c852fd67b25'
    end
  end

  describe 'pattern multibyte' do
    # Expected values are computed over the raw UTF-8 bytes, as Dovecot does.
    it 'returns cram-md5 hash when multibyte strings passed.' do
      expect(DovecotCrammd5.calc('あいう')).to eql '34c985493d532bc2a45bebe9207d6d2e308be2bf974a95bdcfeb7378b59e0e80'
    end

    it 'returns cram-md5 hash when ascii and multibyte strings passed.' do
      expect(DovecotCrammd5.calc('pass日本語')).to eql '78dbaeb6e7e61959e2d3b68075415a14ea98eef1e91d1efae4860bde8b5d84a4'
    end

    it 'returns different hashes when only the last character differs.' do
      expect(DovecotCrammd5.calc('あい')).not_to eql DovecotCrammd5.calc('あう')
    end

    it 'returns cram-md5 hash when exactly 64 bytes passed.' do
      expect(DovecotCrammd5.calc('あ' * 21 + 'a')).to eql '225f4e03e3a7a3915c477ae85ca1b81f2fb75a714579733d5935967f3d05f889'
    end

    it 'returns cram-md5 hash when 65 bytes (22 characters) passed.' do
      expect(DovecotCrammd5.calc('あ' * 21 + 'ab')).to eql '240bf3f8f708f74b4414d12f37235060515a37bffc5c466887edc373863e9d68'
    end

    it 'returns cram-md5 hash when more than 64 characters passed.' do
      expect(DovecotCrammd5.calc('あ' * 65)).to eql '31cfc53dbc9ffd0748bf5c5ff037184f7e3c989a41904f362faef690e5fce0a5'
    end

    it 'returns the same hash regardless of string encoding tag.' do
      expect(DovecotCrammd5.calc('あ' * 22)).to eql DovecotCrammd5.calc(('あ' * 22).b)
    end
  end

  describe 'pattern abnormal' do
    describe 'case none String' do
      it 'raise expection when nil passed.' do
        expect{DovecotCrammd5.calc(nil)}.to raise_error(ArgumentError)
      end

      it 'raise expection when Fixnum passed.' do
        expect{DovecotCrammd5.calc(1)}.to raise_error(ArgumentError)
      end

      it 'raise expection when Array passed.' do
        expect{DovecotCrammd5.calc([])}.to raise_error(ArgumentError)
      end

      it 'raise expection when Hash passed.' do
        expect{DovecotCrammd5.calc({})}.to raise_error(ArgumentError)
      end
    end
  end
end
