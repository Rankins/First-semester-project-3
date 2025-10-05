# -*- coding: utf-8 -*-
"""
Created on Thu Oct  2 11:51:50 2025

@author: dukem
"""


import json

# Product and order data
products = {
    'product_Food': {'price': 150, 'name': 'Cake'},
    'product_Drinks': {'price': 100, 'name': 'Soda'},
    'product_Electronics': {'price': 2000, 'name': 'Sound System'},
    'product_Sanitary': {'price': 100, 'name': 'Soap'},
    'product_Clothing': {'price': 500, 'name': 'Shirt'},
    'product_Stationery': {'price': 50, 'name': 'Pen'},
    'product_Plastics': {'price': 300, 'name': 'Bucket'},
    'product_Machinery': {'price': 500, 'name': 'Drill'},
    'product_Toys': {'price': 500, 'name': 'Car'}
}

# simulate new orders using a list of dictionaries
orders = [
    {'order_id': 1, 'customer_id': 'cust_001', 'items': [{'product_id': 'product_Food', 'quantity': 2}, {'product_id': 'product_Drinks', 'quantity': 3}]},
    {'order_id': 2, 'customer_id': 'cust_002', 'items': [{'product_id': 'product_Electronics', 'quantity': 1}]},
    {'order_id': 3, 'customer_id': 'cust_001', 'items': [{'product_id': 'product_Machinery', 'quantity': 1}, {'product_id': 'product_Clothing', 'quantity': 4}]},
    {'order_id': 4, 'customer_id': 'cust_003', 'items': [{'product_id': 'product_Plastics', 'quantity': 2}, {'product_id': 'product_Toys', 'quantity': 1}]},
    {'order_id': 5, 'customer_id': 'cust_002', 'items': [{'product_id': 'product_Clothing', 'quantity': 1}]}
]


#currency conversion rate and a discount percentage
CONVERSION_RATE = 0.13  #  1 ksh to 0.13 usd
DISCOUNT_THRESHOLD = 50.00
DISCOUNT_PERCENTAGE = 0.10

# --- Task Functions ---

def process_orders(orders, products):
    processed_orders = []
    for order in orders:
        order_total_ksh = 0
        for item in order['items']:
            product_id = item['product_id']
            quantity = item['quantity']
            product_price = products[product_id]['price']
            order_total_ksh += product_price * quantity

        # flag large orders
        order['is_large_order'] = order_total_ksh > 100

        # discount and convert currency
        discount_amount_usd = 0
        order_total_usd = order_total_ksh * CONVERSION_RATE
        if order_total_ksh > DISCOUNT_THRESHOLD:
            discount_amount_usd = order_total_usd * DISCOUNT_PERCENTAGE
            order_total_usd -= discount_amount_usd

        order['total_ksh'] = round(order_total_ksh, 2)
        order['total_usd'] = round(order_total_usd, 2)
        order['discount_applied_usd'] = round(discount_amount_usd, 2)
        processed_orders.append(order)
        
    return processed_orders

def generate_report(processed_orders):
    report = {}
    
    # Calculate total products sold
    total_products_sold = sum(item['quantity'] for order in processed_orders for item in order['items'])
    report['total_products_sold'] = total_products_sold

    # Find the most popular product
    all_products_in_orders = [item['product_id'] for order in processed_orders for item in order['items'] for _ in range(item['quantity'])]
    if all_products_in_orders:
        most_popular_product_id = Counter(all_products_in_orders).most_common(1)[0][0]
        report['most_popular_product'] = products[most_popular_product_id]['name']
    else:
        report['most_popular_product'] = 'N/A'
    
    # Calculate revenue per customer
    revenue_per_customer = {}
    for order in processed_orders:
        customer_id = order['customer_id']
        revenue = order['total_eur']
        revenue_per_customer[customer_id] = revenue_per_customer.get(customer_id, 0) + revenue
    
    report['revenue_per_customer_usd'] = {customer: round(rev, 2) for customer, rev in revenue_per_customer.items()}
    
    return report

def print_summary(report):
  
    print(" Sales Report Summary ")
    print(f"Total Products Sold: {report['total_products_sold']}")
    print(f"Most Popular Product: {report['most_popular_product']}")
    print("Revenue per Customer (Usd):")
    for customer, revenue in report['revenue_per_customer_usd'].items():
        print(f"  - {customer}: {revenue}")

def save_report_to_json(report, filename='sales_report.json'):
   
    with open(filename, 'w') as f:
        json.dump(report, f, indent=4)
    print(f"Report saved to {filename}")

# --- Main script execution ---
if _name_ == "_main_":
    processed_orders = process_orders(orders, products)
    
    # Print the processed orders for detailed review
    print("Processed Orders")
    for order in processed_orders:
        print(f"Order {order['order_id']} for {order['customer_id']}:")
        print(f"  - Total (ksh): Ksh{order['total_usd']}")
        print(f"  - Total (Usd): ${order['total_usd']}")
        if order['discount_applied_Usd'] > 0:
            print(f"  - Discount Applied: ${order['discount_applied_usd']}")
        print(f"  - Large Order Flag: {order['is_large_order']}")
