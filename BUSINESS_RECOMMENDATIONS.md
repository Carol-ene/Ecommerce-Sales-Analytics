# Business Recommendations

These recommendations come from the cleaned data in this project. Amazon figures cover 31 March to 29 June 2022, and revenue counts shipped and delivered orders only. International figures cover June 2021 to May 2022.

## Summary

| Priority | Recommendation | Main evidence |
|---|---|---|
| 1 | Restock the best sellers | Six of the seven sizes of JNE3797 have 13 units or fewer left |
| 2 | Clear slow-moving stock | 52% of stock units would last more than a year at the current Amazon sales rate |
| 3 | Reduce merchant-fulfilled cancellations | 17.5% are cancelled, against 12.9% for Amazon-fulfilled orders |
| 4 | Find out why sales are falling | Average daily revenue fell 20% from April to June |
| 5 | Win repeat international orders | 105 of 149 customers bought in only one month |
| 6 | Record returns for every order | Amazon-fulfilled orders have no return records |

## 1. Restock the best sellers

JNE3797 is one of the strongest product lines, with five sizes in the top 10 SKUs, but it has almost run out.

| SKU | Units sold in the period | Units in stock |
|---|---|---|
| JNE3797-KR-L | 598 | 5 |
| JNE3797-KR-M | 489 | 6 |
| JNE3797-KR-S | 438 | 2 |
| JNE3797-KR-XL | 358 | 13 |
| JNE3797-KR-XXL | 328 | 0 |
| JNE3797-KR-XXXL | 325 | 4 |

The problem is wider than one product. Of the 100 highest-revenue SKUs, 51 have less than 30 days of stock at their recent sales rate.

**Actions**

- Reorder JNE3797 first, then J0230 in sizes S, L and XL, which have about two to three weeks of stock left.
- Set a reorder alert for the top 100 SKUs when stock falls below 30 days of sales.

## 2. Clear slow-moving stock

- 1,937 SKUs hold more than a year of stock at their Amazon sales rate. Together they make up 1,25,891 units, or 52% of all stock.
- Another 2,326 SKUs have stock but no completed Amazon sales in the period. They hold 44,955 units, or 19% of all stock.

**Actions**

- Check whether these products sell on other channels before making a decision.
- Discount or bundle the ones that do not, and pause reorders until stock comes down.
- Use the money released to restock the best sellers.

## 3. Reduce merchant-fulfilled cancellations

- Merchant-fulfilled orders are cancelled more often than Amazon-fulfilled orders: 17.5% against 12.9%. The gap appears in all four of the largest categories.
- Cancelled orders had a recorded value of ₹69.2 lakh. The true value is higher, because many cancelled orders have no amount.
- Among states with at least 1,000 orders, Kerala has the highest cancellation rate at 17.8%.

**Actions**

- Move a group of popular merchant-fulfilled products to Amazon fulfilment as a trial, and compare cancellations and costs.
- Record a reason for each cancellation. The data does not show whether the cause is delivery time, stock or a change of mind.
- Review delivery times and courier performance in Kerala.

## 4. Find out why sales are falling

- Average daily revenue fell from ₹8.55 lakh in April to ₹7.57 lakh in May and ₹6.81 lakh in June.
- Set, Kurta and Western Dress bring in 91% of revenue, so a drop in any of them has a large effect.

**Actions**

- Compare with the same months in another year to see whether the fall is seasonal. This dataset covers only one quarter.
- Check whether low stock of the best sellers contributed to the fall.
- Focus marketing on Maharashtra, Karnataka, Telangana, Uttar Pradesh and Tamil Nadu, which bring in 57% of revenue.
- Test promotions properly. Orders with a promotion are worth more on average (₹733 against ₹603), but this does not prove that the promotion caused it.

## 5. Win repeat international orders

- The top 10 customers bring in 44% of international revenue. The largest, Mulberries Boutique, brings in 13.5% alone.
- 105 of the 149 customers bought in only one month. They account for 44% of international revenue.

**Actions**

- Contact the largest one-time buyers first: Rivaan LLC, Sure Fashions LLC and Cotton Closet Ltd. Each spent more than ₹3 lakh.
- Give the top 10 customers a named contact and early access to new styles.

## 6. Record returns for every order

The overall return rate of 1.54% is too low to rely on. Returns appear only for merchant-fulfilled orders, where the rate is 5.1%. Amazon-fulfilled orders stay at "Shipped", so their returns are not visible, and some of the revenue counted here may have been refunded.

**Actions**

- Add Amazon's returns report to the dataset.
- Use 5.1% as the working return rate for merchant-fulfilled orders until then.

## Limits of this analysis

- The stock report has no date, so stock and sales may not be from the same time. Check current stock before reordering.
- Stock cover uses Amazon sales only. Sales on other channels would make stock run out sooner.
- The data has no product costs for these orders, so the recommendations are based on revenue, not profit.
- Differences between groups show a pattern, not a proven cause.
