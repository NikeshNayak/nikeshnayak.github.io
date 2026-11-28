class Work {
  final int id;
  final String title;
  final String category;
  final String image;
  final String description;
  final String duration;
  final String projectConcept;
  final String projectArchitecture;
  final String frontendSide;
  final String backendSide;
  final String database;
  final String paymentGateway;
  final String firebaseServices;
  final String googleMapsServices;
  final String clientGoal;
  final String rolesResponsibilities;
  final String projectSummary;
  final String platform;
  final String androidLink;
  final String iOSLink;
  final String websiteLink;
  final String windowsLink;

  Work({
    required this.id,
    required this.image,
    required this.category,
    required this.title,
    this.frontendSide = "",
    this.backendSide = "",
    this.database = "",
    this.paymentGateway = "",
    this.firebaseServices = "",
    this.googleMapsServices = "",
    this.clientGoal = "",
    this.rolesResponsibilities = "",
    this.projectSummary = "",
    this.description = "",
    this.duration = "",
    this.projectConcept = "",
    this.projectArchitecture = "",
    this.platform = "",
    this.androidLink = "",
    this.iOSLink = "",
    this.websiteLink = "",
    this.windowsLink = "",
  });
}

// Demo List of my works
List<Work> workList = [
  Work(
    id: 1,
    title: "Food Hunt 247",
    category: "Food Hunt",
    image: "assets/images/food_hunt.png",
    description:
        "It is a food delivery app which is designed for customers to get their favourite food dish at their doorstep  from near by restaurants with simply making an order from the this app.",
    duration: "5 months",
    projectConcept: "Food Delivery System",
    projectArchitecture: "BLoC Pattern",
    frontendSide: "Flutter",
    backendSide: "Node Js",
    database: "MySQL",
    paymentGateway: "Stripe",
    firebaseServices: "Push Notifications, Phone Authentication, Remote Config",
    googleMapsServices: "Maps SDK for Android & iOS, Maps Static API, Geocoding API, Directions API, Distance Matrix API",
    platform: "Android & iOS",
    clientGoal:
        "Client goal was to develop an food delivery system same like a zomato, swiggy and many more. Client was from Canada so he’s idea was to make this food delivery system for Thompson City in Manitoba state of Canada.",
    rolesResponsibilities:
        "My roles was to plan, design & develop the whole system from scratch as per client requirements. My role was to design the app as per client requirements, and develop the app including developing the db & web services from the very scratch. I had worked as Full Stack Flutter Developer. I planned the project, developed and test the app. Delivered the project to client within 5 months of period with all features & functionality full developed and in working condition.",
    projectSummary: "In the end, project was successfully developed and delivered to client, client was very with work. It is successfully running on play store an app store.",
    androidLink: "https://play.google.com/store/apps/details?id=com.foodhunt24x7.foodhunt24x7",
    iOSLink: "https://apps.apple.com/ca/app/food-hunt-247/id1612839969",
  ),
  Work(
    id: 2,
    title: "Food Hunt - Restaurant Partner",
    category: "Food Hunt",
    image: "assets/images/food_hunt.png",
    description: "It is a food delivery app which is designed for restaurants to manage food categories, food dishes & orders which they get from food hunt 247.",
    duration: "5 months",
    projectConcept: "Food Delivery System",
    projectArchitecture: "BLoC Pattern",
    frontendSide: "Flutter",
    backendSide: "Node Js",
    database: "MySQL",
    firebaseServices: "Push Notifications, Remote Config",
    platform: "Android & iOS",
    clientGoal:
        "Client goal was to develop an food delivery system same like a zomato, swiggy and many more. Client was from Canada so he’s idea was to make this food delivery system for Thompson City in Manitoba state of Canada.",
    rolesResponsibilities:
        "My roles was to plan, design & develop the whole system from scratch as per client requirements. My role was to design the app as per client requirements, and develop the app including developing the db & web services from the very scratch. I had worked as Full Stack Flutter Developer. I planned the project, developed and test the app. Delivered the project to client within 5 months of period with all features & functionality full developed and in working condition.",
    projectSummary: "In the end, project was successfully developed and delivered to client, client was very with work. It is successfully running on play store an app store.",
    androidLink: "https://play.google.com/store/apps/details?id=com.foodhunt.foodhuntrestaurant",
  ),
  Work(
    id: 3,
    title: "Food Hunt - Delivery Partner",
    category: "Food Hunt",
    image: "assets/images/food_hunt.png",
    description: "It is a food delivery app which is designed for delivery boys to accept, manage their orders & their daily earnings.",
    duration: "5 months",
    projectConcept: "Food Delivery System",
    projectArchitecture: "BLoC Pattern",
    frontendSide: "Flutter",
    backendSide: "Node Js",
    database: "MySQL",
    firebaseServices: "Push Notifications, Phone Authentication, Remote Config",
    googleMapsServices: "Maps SDK for Android & iOS, Maps Static API, Geocoding API, Directions API",
    platform: "Android & iOS",
    clientGoal:
        "Client goal was to develop an food delivery system same like a zomato, swiggy and many more. Client was from Canada so he’s idea was to make this food delivery system for Thompson City in Manitoba state of Canada.",
    rolesResponsibilities:
        "My roles was to plan, design & develop the whole system from scratch as per client requirements. My role was to design the app as per client requirements, and develop the app including developing the db & web services from the very scratch. I had worked as Full Stack Flutter Developer. I planned the project, developed and test the app. Delivered the project to client within 5 months of period with all features & functionality full developed and in working condition.",
    projectSummary: "In the end, project was successfully developed and delivered to client, client was very with work. It is successfully running on play store an app store.",
    androidLink: "https://play.google.com/store/apps/details?id=com.foodhunt.foodhuntdelivery",
    iOSLink: "https://apps.apple.com/ca/app/food-hunt-delivery-partner/id1613029459",
  ),
  Work(
    id: 4,
    title: "Food Hunt - Admin Panel",
    category: "Food Hunt",
    image: "assets/images/food_hunt.png",
    description:
        "It is a admin panel of food delivery system which is designed for admin of this system by this they can manage restaurants, manage delivery boys, manage orders, manage customers, manage delivery charges and many more to do with.",
    duration: "5 months",
    projectConcept: "Food Delivery System",
    projectArchitecture: "BLoC Pattern",
    frontendSide: "Flutter",
    backendSide: "Node Js",
    database: "MySQL",
    googleMapsServices: "Maps Javascript API, Maps Static API, Geocoding API",
    platform: "Website",
    clientGoal:
        "Client goal was to develop an food delivery system same like a zomato, swiggy and many more. Client was from Canada so he’s idea was to make this food delivery system for Thompson City in Manitoba state of Canada.",
    rolesResponsibilities:
        "My roles was to plan, design & develop the whole system from scratch as per client requirements. My role was to design the app as per client requirements, and develop the app including developing the db & web services from the very scratch. I had worked as Full Stack Flutter Developer. I planned the project, developed and test the app. Delivered the project to client within 5 months of period with all features & functionality full developed and in working condition.",
    projectSummary: "In the end, project was successfully developed and delivered to client, client was very with work. It is successfully running on play store and app store.",
    websiteLink: "https://www.foodhunt24x7.com/admin",
  ),
  Work(
    id: 5,
    title: "Mataji Fashion",
    category: "Mataji Fashion",
    image: "assets/images/mataji_fashion.png",
    description:
        "It is an E-commerce Platform which is specially designed for Online Fabric Sellers. Sellers can manage their store through admin panel and Customers can buy their products through customer side app or website.",
    duration: "8 months",
    projectConcept: "E-commerce Platform",
    projectArchitecture: "BLoC Pattern",
    frontendSide: "Flutter",
    backendSide: "PHP",
    database: "MySQL",
    paymentGateway: "Razorpay",
    firebaseServices: "Push Notifications, Remote Config",
    platform: "Android & Website",
    clientGoal:
        "Client goal was to develop an e-commerce platform for Fabric Business, so they can reach more customers by selling their products over through their own online fabric selling platform.",
    rolesResponsibilities:
        "My roles was to plan, design & develop the whole system from scratch as per client requirements. My role was to design the app as per client requirements, and develop the app including developing the db & web services from the very scratch. I had worked as Full Stack Flutter Developer. I planned the project, developed and test the app. Delivered the project to client within 8 months of period with all features & functionality full developed and in working condition.",
    projectSummary: "In the end, project was successfully developed and delivered to client, client was very with work. It is successfully running on play store and app store.",
    androidLink: "https://play.google.com/store/apps/details?id=com.matajifashion.matajifashion",
    websiteLink: "https://matajifashion.com",
  ),
  Work(
    id: 6,
    title: "Mataji Fashion - Admin Panel",
    category: "Mataji Fashion",
    image: "assets/images/mataji_fashion.png",
    description:
        "It is an E-commerce Platform which is specially designed for Online Fabric Sellers. Sellers can manage their store through admin panel and Customers can buy their products through customer side app or website.",
    duration: "8 months",
    projectConcept: "E-commerce Platform",
    projectArchitecture: "BLoC Pattern",
    frontendSide: "Flutter",
    backendSide: "PHP",
    database: "MySQL",
    platform: "Website",
    clientGoal:
        "Client goal was to develop an e-commerce platform for Fabric Business, so they can reach more customers by selling their products over through their own online fabric selling platform.",
    rolesResponsibilities:
        "My roles was to plan, design & develop the whole system from scratch as per client requirements. My role was to design the app as per client requirements, and develop the app including developing the db & web services from the very scratch. I had worked as Full Stack Flutter Developer. I planned the project, developed and test the app. Delivered the project to client within 8 months of period with all features & functionality full developed and in working condition.",
    projectSummary: "In the end, project was successfully developed and delivered to client, client was very with work. It is successfully running on play store and app store.",
    websiteLink: "https://matajifashion.com/admin",
  ),
  Work(
    id: 7,
    title: "Beflow",
    category: "Makeasy",
    image: "assets/images/makeasy.png",
    description:
        "It is an E-commerce Android-IOS Application which is specially designed for local vendors. Vendor can create their digital shop and add products, staff, users to the shop. They can share their store's website link to the customers, through which customers can placed their orders.",
    duration: "6 months",
    projectConcept: "Clone of Dukan App",
    projectArchitecture: "BLoC Pattern",
    frontendSide: "Flutter",
    backendSide: "Node Js",
    database: "MySQL",
    firebaseServices: "Push Notifications, Phone Authentication",
    platform: "Android & iOS",
    clientGoal:
        "Client goal was to develop an cross-platform mobile app same like a Dukan App which was running very successfully in the Indian market especially for local vendors. so project idea was clear at very first meet. Client provides the UI design of the project.",
    rolesResponsibilities:
        "My roles was to plan, design & develop the whole system from scratch as per client requirements. My role was to design the app as per client provides the Adobe XD file of the project, and develop the app including developing the db & web services from the very scratch. I worked as Full Stack Flutter Developer. I planned the project, developed and test the app. Delivered the project to client within 6 month of period with all features & functionality full developed and in working condition.",
    projectSummary:
        "My roles was to plan, design & develop the whole system from scratch as per client requirements. My role was to design the app as per client provides the Adobe XD file of the project, and develop the app including developing the db & web services from the very scratch. I worked as Full Stack Flutter Developer. I planned the project, developed and test the app. Delivered the project to client within 6 month of period with all features & functionality full developed and in working condition.",
    androidLink: "https://www.google.com",
    iOSLink: "https://www.google.com",
  ),
  Work(
    id: 8,
    title: "Fight On Time",
    category: "Fight On Time",
    image: "assets/images/fightontime.png",
    description:
        "It is created for fans who have to watch the UFC and boxing events late at night. With its unique function, user only need to choose which fight they want to see, then the app wakes them up in perfect timing for that fight. It makes the experience comfortable and save user’s a lot of sleep.",
    duration: "2 months",
    projectConcept: "Sports Event App",
    projectArchitecture: "Provider Pattern",
    frontendSide: "Flutter",
    backendSide: "PHP",
    database: "MySQL",
    firebaseServices: "Push Notifications, Remote Config",
    platform: "Android & iOS",
    clientGoal:
        "Client goal was to develop an app for users who wakes up at night and watches UFC & Boxing Events. Clients requirements was to develop an app who notify users about upcoming fights with ringing an alarm when the fight gets started. Users only need to choose which fight they wants to ring the alarm.",
    rolesResponsibilities:
        "My roles was to plan, design & develop the whole system from scratch as per client requirements. My role was to design the app as per client requirements, and develop the app including developing the db & web services from the very scratch. I had worked as Full Stack Flutter Developer. I planned the project, developed and test the app. Delivered the project to client within 2 months of period with all features & functionality full developed and in working condition.",
    projectSummary: "In the end, project was successfully developed and delivered to client, client was very with work. It was successfully running on play store an app store. ",
    androidLink: "https://play.google.com/store/apps/details?id=com.fightontime.fightontime&hl=en",
  ),
  Work(
    id: 9,
    title: "Finance Express",
    category: "Finance Express",
    image: "",
    description: "It is an finance management system which designed for small finance company who manages their customers and their loans through this software.",
    duration: "2 months",
    projectConcept: "Finance Management System",
    projectArchitecture: "Provider Pattern",
    frontendSide: "Flutter",
    backendSide: "Node Js",
    database: "MySQL",
    platform: "Website & Windows",
    clientGoal: "Client goal was to develop an desktop software for finance company so they can manage their customers and their loan details & status easily. They can maintain their records through a software which solves the problems of data loss, security & integrity.",
    rolesResponsibilities: "My roles was to plan, design & develop the whole system from scratch as per client requirements. My role was to design the software as per client provide the Adobe XD file, and develop the software including developing the db & web services from the very scratch. I had worked as Full Stack Flutter Developer. I planned the project, developed and test the app. Delivered the project to client within 2 months of period with all features & functionality fully developed and in working condition.",
    projectSummary: "In the end, project was successfully developed and delivered to client, client was very with work. ",
    websiteLink: "http://82.180.161.238/finance_express_web/",
    windowsLink: "https://www.google.com",
  ),
];
