control 'som-agent' do
  title 'Som agent tests'
  describe 'Checks Som agent correct version, services and daemon ownership'

  describe package('som-agent') do
    it { is_expected.to be_installed }
    its('version') { is_expected.to eq '5.0.0-1' }
  end

  describe service('som-agent') do
    it { is_expected.to be_installed }
    it { is_expected.to be_enabled }
    it { is_expected.to be_running }
  end

  # Verifying daemons
  som_daemons = {
    'som-agentd' => 'som',
    'som-execd' => 'root',
    'som-modulesd' => 'root',
    'som-syscheckd' => 'root',
    'som-logcollector' => 'root'
  }

  som_daemons.each do |key, value|
    describe processes(key) do
      its('users') { is_expected.to eq [value] }
    end
  end
end
