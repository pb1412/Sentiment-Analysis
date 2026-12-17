#Paras Bedmutha
#DS 705 Final Project


#loading the required packages
require(readr)
require(tidyverse)
require(ggformula)

#loading the tweets dataset from python code output
tweet_data = read.csv("tweets.csv")  
head(tweet_data)


#Boxplot for service providers
gf_boxplot(Sentiment_Score~ Service, data = tweet_data)

#creating table of tweet counts over categories
counts <- table(tweet_data$Service,tweet_data$Sentiment_Category)
counts


#Number of tweets for service providers
tweet_data %>%
  gf_bar(~Service, color = "blue", fill = c("lightblue", "darkgreen")) %>%
  gf_labs(title = "Number of Tweets for Services",
          x = "Service",
          y = "Count of tweets")


#Tweets across sentiment categories
tweet_data %>%
  gf_bar(~Sentiment_Category, color = "blue", fill = c("lightblue","yellow", "darkgreen")) %>%
  gf_labs(title = "Tweets across sentiment categories",
          x = "Sentiment category",
          y = "Count of tweets")


#Tweets distribution over sentiment categories
ggplot(tweet_data, aes(x=Sentiment_Category, fill=Service))+
      geom_bar(position = "stack") + labs(title = 'Tweets distribution over Sentiment categories')


#distribution of tweets over sentiment scores
ggplot(tweet_data, aes(x=Sentiment_Score))+
  geom_histogram(aes(color = Service, fill = Service),
                 position = "identity", bins = 30)


#defining groups for overall sentiment comparison
HBO_Max <- tweet_data$Sentiment_Score[tweet_data$Service =="hbomax"]
Disney_Plus <- tweet_data$Sentiment_Score[tweet_data$Service =="disneyplus"]

#t-test to compare overall sentiment of service providers
t.test(HBO_Max, Disney_Plus, alternative="two.sided")
# p -value is very low (8.822e-06). Therefore, we can reject the null hypothesis and have sufficient evidence to conclude that sentiment mean difference between HBO Max and Disney Plus is greater not 0.


#defining groups to compare positive sentiment for both groups
hbo_Max <- tweet_data$Sentiment_Score[tweet_data$Sentiment_Category =="positive"]
disney_Plus <- tweet_data$Sentiment_Score[tweet_data$Sentiment_Category =="positive"]

#t-test for positive sentiment comparison of providers
t.test(hbo_Max, disney_Plus, alternative="greater")
# p-value is 0.5. We do not have sufficient evidence to reject null hypothesis and we cannot conclude that HBO Max has higher positive sentiment.












