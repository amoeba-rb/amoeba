# frozen_string_literal: true

require 'spec_helper'

RSpec.describe Amoeba::Config do
  subject(:config) { described_class.new(klass) }

  let(:klass) { TestClass }

  before { stub_const('TestClass', Class.new(ActiveRecord::Base)) }

  describe '#include_association' do
    subject(:include_association) { config.include_association(value, **options) }

    let(:options) { {} }

    context 'with an array of fields' do
      let(:value) { %i[one two] }

      it { expect { include_association }.not_to(change { value }) }
    end
  end

  describe '#exclude_association' do
    subject(:exclude_association) { config.exclude_association(value, **options) }

    let(:options) { {} }

    context 'with an array of fields' do
      let(:value) { %i[one two] }

      it { expect { exclude_association }.not_to(change { value }) }
    end
  end
end
