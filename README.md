Sentiment Analysis
HBOMax Vs DisneyPlus sentiment analysis from tweets after the latest decision to release new movies free of cost and for cost.


Sentiment Analysis of Disney Plus and HBO Max tweets 

**Purpose: **

With the COVID-19 pandemic, streaming services made interesting strategic decisions for releasing new movies on their platforms. While Disney Plus charged their subscribers $30 to watch Mulan, HBO Max will release all new Warner Bros movies to their subscribers for no additional cost. I want to analyze if HBO Max positive sentiment is higher than the Disney Plus among twitter users with recent developments. 
The audience for my analysis is executives of similar subscription services in streaming and other industries. The results can drive a larger scale data analysis initiative and ultimately future strategy and subscription pricing to stay ahead of the competition. 

**Data Collection and Processing: **

Tweets were collected using REST API and searching keywords #DisneyPlus and #HBOMax. In total, 2500 tweets were collected. Retweets were captured to review the popularity. The list was filtered down to 1981 tweets by removing irrelevant tweets. The tweets with both hashtags were removed and punctuation, numbers were removed from the tweet text. 

**Analysis:** 

Figure 1 shows the number of tweets for Disney Plus and HBO Max services. Sentiment analysis was performed on each tweet and resulted in a sentiment score. The tweet was categorized into 3 categories based on the sentiment score results as follows: 
•	• positive: score > 0.5 
•	• negative: score < 0 
•	• neutral: score = 0 

Figure 2 shows the distribution of tweets in 3 sentiment categories for both service providers. 
A statistical test was performed to see if HBO Max indeed has higher positive sentiment compared to Disney Plus with the recent developments. 
Findings and Conclusion: 
I want to note that Disney Plus has about twice the number of subscribers compared to HBO Max. Our processed tweets file had 1210 tweets for Disney Plus and 771 for HBO Max. 
The results from our test did not provide enough evidence to conclude HBO Max has higher positive sentiment than Disney Plus (p-value = 0.5). However, our dataset analysis showed that both services have more positive sentiment than negative or neutral tweets and that is indicative that their current strategies are working. 
With larger tweets data spread over few weeks and refined sentiment analyzer; the test could provide more significant and specific results.

Figure 1

<img width="849" height="845" alt="image" src="https://github.com/user-attachments/assets/407ec841-4570-4146-9de0-873719e6fe98" />

 

Figure 2

<img width="849" height="849" alt="image" src="https://github.com/user-attachments/assets/c0541e2d-9487-4e9b-8487-12aa58eeaa31" />
 
