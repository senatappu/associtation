install.packages("arules")
install.packages("arulesViz")

library(arules)
library(arulesViz)

#Apriori Algorithm
transactions <- list(
  c("Milk", "Bread", "Butter"),
  c("Bread", "Butter"),
  c("Milk", "Bread", "Butter", "Jam"),
  c("Milk", "Bread"),
  c("Bread", "Butter", "Eggs")
)

txn <- as(transactions, "transactions")

rules_apriori <- apriori(txn, parameter = list(supp = 0.3, conf = 0.7))

inspect(rules_apriori)

plot(rules_apriori, method = "grouped", main = "Apriori Rules (Grouped Method)")


#ECLAT
library(arules)
library(arulesViz)

transactions <- list(
  c("Milk", "Bread", "Butter"),
  c("Bread", "Butter"),
  c("Milk", "Bread", "Butter", "Jam"),
  c("Milk", "Bread"),
  c("Bread", "Butter", "Eggs")
)

txn <- as(transactions, "transactions")

frequent_items <- eclat(txn, parameter = list(supp = 0.3, maxlen = 5))

inspect(frequent_items)

itemFrequencyPlot(txn, topN = 10, type = "absolute", main = "Item Frequency (ECLAT Input)")
plot(frequent_items, method = "graph", main = "Frequent Itemsets (ECLAT)")




