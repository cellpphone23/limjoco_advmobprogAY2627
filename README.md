# John Lorenzo C. Limjoco
## INF233
## CTADMOBL Advance Mobile PRogramming

A new Flutter project that focuses on advance topics. Covering the web to mobilew transaction.

## Lab Activity Instance

## Discussion - Lab 1
setState is used for managing small and local changes in a widget. In my activity, I used it for the counter because it only affects one screen. Provider is used for managing data that needs to be shared across the app. I used it for the theme switch because the light and dark mode affects the whole application. Overall, setState is better for simple changes, while Provider is better for app-wide states.

## Discussion - Lab 2
In this activity, I learned how the model, service, and screen work together. The model stores and organizes the API data, while the service connects to the API and converts the JSON response into Product objects. The screen then displays these products to the user using FutureBuilder.

The flow is:

API → Service → Model → Screen

I also learned about the new design pattern of separating responsibilities. By keeping the model, API service, and UI in separate files, my code becomes more organized, easier to understand, and easier to modify. This also made it easier for me to add the search bar and product details page without affecting the API code.