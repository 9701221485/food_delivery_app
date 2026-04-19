# food_delivery_app

A new Flutter project.

## Getting Started

This ia a modern food delivery app created using bloc state management, currently we are implimenting single food item selection for delivery with clean UI, this app consists of food selection and cart function with delivery fee calculated based on distance from the restaurant address(for which we have taken static co ordinates)

Home Screen:
Displays Hits of week 
Category based filtering(salad,  pizza,  beverages,  snacks,)
Items displayed based on selected category

Food Details Screen:
When the user selects a food item then detailed information of the selected food wil be displayed in a bottom sheet
Displays nutritional information (Kcal, grams, proteins, fats, carbs)
Quantity selector - Minimum one
Add to cart functionality - navigates to cart bottom sheet

Cart Screen:
View selected item
Update quantity
select number of cutlery
Remove item from cart (quantity is reduced to 0)
Total delivery fee (if delivery fee is less than $30 then the delivery fee won't be added)
Required time for delivery
Delivery address (default user current location)
Change address (To change desired delivery location)
Pay Button(At present billing functionality is not available, hence we are closing the cart bottom sheet, and pay button will only be visible if user address is available)

Map Screen:
If user want to change the food delivery address, then user can select the desired delivery address in the map 
When the user selects a address and confirm the location, then the delivery address wil be changed to selected location
The delivery billing will be updated according to new address







