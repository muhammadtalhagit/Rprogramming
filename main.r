# Task no 1

# Compare Plot Data (Battery capacity vs backup time for 3 days)
mobiles <- data.frame(
      Mobile = c("Samsung A52", "iPhone 13", "OnePlus 9", "Xiaomi Note 10", "Oppo F19"),
      Battery_mAh = c(4500, 3200, 4500, 5020, 5000),
  Day1_Backup = c(12, 10, 14, 15, 13),
  Day2_Backup = c(11, 9, 13, 14, 12),
  Day3_Backup = c(12, 10, 13, 15, 13)
)
matplot(
  t(mobiles[,3:5]), type = "b", pch = 19, col = 1:5,
  xaxt="n", xlab = "Days", ylab = "Backup Time (hours)",
  main = "Mobiles Battery Backup in 3 Days"
)
axis(1, at=1:3, labels=c("Day 1", "Day 2", "Day 3"))
legend("bottomright", legend = mobiles$Mobile, col = 1:5, pch = 19)

# Explanation:

# mobiles[,3:5]

# mobiles dataset me se columns 3 to 5 select karega (Day1_Backup, Day2_Backup, Day3_Backup).

# t(mobiles[,3:5])

# t() transpose karta hai data ko → rows ko columns me aur columns ko rows me badal deta hai.

# Isse har mobile ki backup values ek line ban jaati hai plot ke liye.

# matplot()

# Multiple columns ko ek saath plot karne ke liye use hota hai.

# Yahaan har mobile ki backup values 3 dinon ke against draw hoti hain.

# Parameters:

# type = "b" → "both" (points + lines).

# pch = 19 → Point character style = filled circle.

# col = 1:5 → Har mobile ke liye alag rang (5 mobiles hain).

# xaxt = "n" → X-axis default ticks/labels ko na dikhaye.

# xlab, ylab → X-axis aur Y-axis ke labels.

# main → Graph ka title.

# axis(1, at=1:3, labels=c("Day 1", "Day 2", "Day 3"))

# X-axis (axis = 1 → bottom) me custom labels add kar raha hai.

# at=1:3 matlab 3 positions pe label lagega.

# labels=c("Day 1", "Day 2", "Day 3") → un positions pe yeh likha hoga.

# legend("bottomright", legend = mobiles$Mobile, col = 1:5, pch = 19)

# Graph me ek legend banata hai (bottom-right side pe).

# legend = mobiles$Mobile → Mobiles ke naam use karta hai (Samsung A52, iPhone 13, …).

# col = 1:5 → Har line ka rang match karega.

# pch = 19 → Filled circles (same as points in graph).


# Task no 2


# Cryptos Data
cryptos <- c(Bitcoin = 900, Ethereum = 400, BinanceCoin = 70, Cardano = 50, Solana = 30)
# Explanation
# Yeh ek named numeric vector hai.
# names = cryptocurrency ke naam.
# values = unki market value (billion USD).

# # Pie Chart
 pie(
  cryptos,
  main = "Market Value of Cryptocurrencies",
  col = rainbow(length(cryptos))
)
# Explanation
# pie(cryptos, ...)

# cryptos ke values ko proportion me convert karke ek circle chart banata hai.

# Har crypto ka slice uske value ke proportion ke barabar hota hai.

# Bitcoin sabse bada hoga (900),

# Solana sabse chhota (30).

# main = "..."

# Chart ka title show karega.

# col = rainbow(length(cryptos))

# rainbow(5) se 5 alag rang generate hote hain (kyunki 5 cryptos hain).

# Har slice ka rang unique hoga.


# Task no 3 

barplot(
  cryptos,
  main = "Market Value of Cryptocurrencies",
  col = rainbow(length(cryptos)),
  ylab = "Market Value (Billion USD)"
)















