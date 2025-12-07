Dir[File.join(__dir__, "application/**/*.rb")].sort.each { |file| require file }
Dir[File.join(__dir__, "adapter/**/*.rb")].sort.each { |file| require file }

module App
  AccountPersistenceAdapter = Adapter::Out::Persistence::AccountPersistenceAdapter
  SendMoneyService = Application::Domain::Service::SendMoneyService

  SendMoneyCommand = Adapter::In::CLI::SendMoneyCommand.new(
    send_money_service: SendMoneyService,
    account_repo: AccountPersistenceAdapter
  )
end
