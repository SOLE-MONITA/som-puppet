control 'som-manager' do
  title 'Som manager tests'
  describe 'Checks Som manager correct version, services and daemon ownership'

  describe package('som-manager') do
    it { is_expected.to be_installed }
    its('version') { is_expected.to eq '5.0.0-1' }
  end

  # Verifying service
  describe service('som-manager') do
    it { is_expected.to be_installed }
    it { is_expected.to be_enabled }
    it { is_expected.to be_running }
  end

  # Verifying daemons
  som_daemons = {
    'som-authd' => 'root',
    'som-execd' => 'root',
    'som-analysisd' => 'som',
    'som-syscheckd' => 'root',
    'som-remoted' => 'som',
    'som-logcollector' => 'root',
    'som-monitord' => 'som',
    'som-db' => 'som',
    'som-modulesd' => 'root',
  }

  som_daemons.each do |key, value|
    describe processes(key) do
      its('users') { is_expected.to eq [value] }
    end
  end
end
