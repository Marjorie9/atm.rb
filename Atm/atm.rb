class ATM
  def initialize
    @balance = 1000.0
    @passbook = [] # Initialize transaction history
  end

  def start
    puts "🏦 Welcome to Your Account!"
    loop do
      show_menu
      choice = gets.chomp.to_i
      case choice
      when 1
        check_balance
      when 2
        deposit
      when 3
        withdraw
      when 4
        show_passbook
      when 5
        puts "👋 Thank you for using the ATM. Have a nice day!"
        break
      else
        puts "Invalid option. Please choose again."
      end
    end
  end

  private

  def show_menu
    puts "\n📋 Please select an option:"
    puts "1. Check Balance"
    puts "2. Deposit Money"
    puts "3. Withdraw Money"
    puts "4. View Passbook"
    puts "5. Logout"
    print "Enter your choice: "
  end

  def check_balance
    puts "💰 Your current balance is $#{'%.2f' % @balance}"
  end

  def deposit
    print "Enter amount to deposit: $"
    amount = gets.chomp.to_f
    if amount <= 0
      puts "❌ Invalid deposit amount."
    else
      @balance += amount
      record_transaction("Deposit", amount)
      puts "✅ Deposited $#{'%.2f' % amount}. New balance: $#{'%.2f' % @balance}"
    end
  end

  def withdraw
    print "Enter amount to withdraw: $"
    amount = gets.chomp.to_f
    if amount <= 0
      puts "❌ Invalid withdrawal amount."
    elsif amount > @balance
      puts "❌ Insufficient funds."
    else
      @balance -= amount
      record_transaction("Withdrawal", amount)
      puts "✅ Withdrew $#{'%.2f' % amount}. New balance: $#{'%.2f' % @balance}"
    end
  end

  def record_transaction(type, amount)
    @passbook << {
      type: type,
      amount: amount,
      balance: @balance,
      time: Time.now.strftime("%Y-%m-%d %H:%M:%S")
    }
  end

  def show_passbook
    if @passbook.empty?
      puts "📘 No transactions yet."
    else
      puts "\n📘 Passbook History:"
      puts "Date & Time          | Type       | Amount    | Balance"
      puts "----------------------------------------------------------"
      @passbook.each do |entry|
        puts "#{entry[:time]} | #{entry[:type].ljust(10)} | $#{'%.2f' % entry[:amount].to_s.ljust(8)} | $#{'%.2f' % entry[:balance]}"
      end
    end
  end
end

# Start the ATM
atm = ATM.new
atm.start