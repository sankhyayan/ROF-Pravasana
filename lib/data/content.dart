
class HeroContent {
  static const title = 'ROF Pravasa – Luxury Wellness Living on Dwarka Expressway';
  static const subtitle = 'Spacious 3 BHK Premium Floors | Pay ₹72 Lakhs Now, Balance on Possession';
  static const supporting = 'Starting at ₹2.40 Cr | Sector 88A, Gurugram';
  static const ctaEnquire = 'Enquire Now';
  static const ctaBrochure = 'Download Brochure';
}

class AboutContent {

  static const body =
    "Welcome to ROF Pravasa – Luxury 3 BHK Builder Floors in Sector 88A, Dwarka Expressway, Gurugram\n\n"
    "ROF Pravasa offers more than just a home it’s a lifestyle where luxury meets wellness. Thoughtfully"
    " located in Sector 88A, New Gurugram, on the prestigious Dwarka Expressway, Pravasa presents ultra-luxury 3 BHK independent builder floors designed for those who seek elegance, comfort and holistic well-being in every aspect of life.\n\n"
    "Here, every detail is crafted to enhance both mind and body. From wellness-inspired amenities, landscaped"
    "gardens and Club Pravasa facilities to spacious layouts with premium specifications, each element reflects ROF’s commitment to refined living and long-term value.\n\n"
    "ROF Pravasa isn’t just a residential project it’s your gateway to a sophisticated lifestyle in one of Gurugram’s most elite locations. With world-class amenities, unmatched connectivity and future-ready infrastructure," 
    "it’s an investment opportunity in Gurugram real estate that delivers today and appreciates tomorrow.";
}

class SummaryBullets {
  static const items = [
    '2 mins from Dwarka Expressway',
    '25 mins from IGI Airport & IFFCO Chowk',
    '20 mins from Medanta Medicity & Rajiv Chowk',
    '10 mins from Proposed Diplomatic Enclave',
    '7 mins from NH-8, Manesar & Hyatt Regency Hotel',
    'Centrally located corner plot',
  ];
}

class ConnectivityContent {
  static const title = 'Connecting You to What Matters Most';
  static const body =
      'Situated in Sector 88A, Gurugram, ROF Pravasa is strategically located on the Dwarka Expressway, offering seamless access to Delhi, NH-8, and the city’s top landmarks.';
  static const highlights = [
    '20 minutes from New Delhi — direct access via Dwarka Expressway',
    '7 minutes from Manesar Toll Plaza, NH-8, Hyatt Regency & IMT Manesar',
    '20 minutes from Medanta Medicity & Rajiv Chowk',
    '10 minutes from upcoming Diplomatic Enclaves & Embassies',
    'Adjacent to Dwarka Expressway — Gurugram’s growth corridor',
    '25 minutes from IGI Airport, New Delhi',
  ];
}

class AmenitiesContent {
  static const items = [
    'Yoga Lawn', 'Gazebo', 'Badminton Court', 'Basketball Court', 'Guard Room',
    'Senior Citizen Court', 'Sit Out', 'Wooden Deck', 'Whispering Garden',
    'Lifts', 'CCTV Surveillance', 'Community Hall'
  ];
}

class HighlightsContent {
  static const hifghlightSubHeading = 'Discover what makes ROF Pravasa exceptional';
  static const items = [
    'Ultra-Luxury 3 BHK Independent Floors',
    'Located at Sector 88A, Dwarka Expressway',
    'Premium wellness amenities for all ages',
    'Italian marble, modular kitchens, home automation',
    'Secure gated community with 24×7 surveillance',
    'Designed by ROF – trusted in luxury real estate',
  ];
}

class PricingContent {
  static const plans = [
    ('30:70 Possession-linked Plan', 'Pay ₹72 Lakhs now, balance on possession', ['Booking & Allotment', 'During Construction', 'On Possession']),
  ];
}

class FaqItemData {
  final String q; final String a;
  const FaqItemData(this.q, this.a);
}

class FaqsContent {
  static const items = [
    FaqItemData('What is the price range of ROF Pravasa floors?', 'The price of ROF Pravasa luxury floors in Sector 88A, Gurugram starts at ₹2.40 Cr onwards. The cost varies depending on the configuration and floor plan. With attractive payment plans, including the 30:70 possession-linked scheme, buyers can enjoy flexible investment options.'),
    FaqItemData('What configurations are available?', 'ROF Pravasa offers spacious 3 BHK premium builder floors with areas ranging from 1848 sq. ft. to 2744 sq. ft. Each floor is designed with Italian marble flooring, modular kitchens, home automation, and premium specifications to ensure a refined lifestyle.'),
    FaqItemData('What amenities are in Club Pravasa?', 'Gym & spa, banquet hall & restaurant, business centre, meeting rooms, AV room, library, guest rooms, indoor games, squash, TT, and kids’ play.'),
    FaqItemData('How is the connectivity?', 'Adjacent to Dwarka Expressway; 20 mins New Delhi & Medanta; 25 mins IGI; 7 mins NH-8 & Hyatt; 10 mins Diplomatic Enclave.'),
    FaqItemData('Is the project RERA registered?', 'Yes. HARERA Registration No. 21 of 2025.'),
  ];
}

class FooterContent {
  static const reraNumber = 'Unique No.: RERA-GRG-PROJ-1775-2024';
  
  static const footerDetails =
      "Utkrasht Landbase (Channel Partner)\n"
      "Office No-120 GF, SVH 83 Metro Street, Sector 83, Gurugram-122004\n\n"
      "Email: info@utkrashtlandbase.com\n"
      "Website: www.utkrashtlandbase.com\n\n"
      "RERA No.: RC/REP/HARERA/GGM/918/650/2025/21 | Dated 04.03.2025 $reraNumber";


  static const disclaimer = 
      "Disclaimer: This website is not the official website of ROF PRAVASA. It is operated by Utkrasht Landbase, a RERA-authorized channel partner."
      " All marketing activities, including advertisements and promotions, are managed by Utkrasht Landbase."
      "This website is for informational purposes only and does not offer or guarantee direct services from the developer."
      " Property details such as pricing, floor plans, specifications and availability are subject to change without prior notice and should be verified with the official sales team. All visuals are for representational purposes only."
      "By using this website, you authorize us to share your contact details with RERA-registered associates for further communication. We may also send updates to your registered email or phone number."
      "All rights reserved. The content and design of this website are protected under copyright and intellectual property laws. Unauthorized use is prohibited."
      "For accurate and updated information, please get in touch through the contact details provided above.";
}

class PriceRowData {
  final List<String> cells;
  final bool isQuote;

  PriceRowData(this.cells, {this.isQuote = false});
}

class PriceData {
  static final rows = [
    PriceRowData(["3 BHK", "1848 Sq.Ft", "₹2.40 Cr"]),
    PriceRowData(["3 BHK", "2016 Sq.Ft", "Get Quote"], isQuote: true),
    PriceRowData(["3 BHK", "2547 Sq.Ft", "Get Quote"], isQuote: true),
    PriceRowData(["3 BHK", "2743 Sq.Ft", "Get Quote"], isQuote: true),
  ];
}


class ContactInformation{
  static const viewingSubheading = "Experience the project and property first-hand, fill the form to plan a site visit.";
  static const checkBoxData = "Authorize the team to contact me. This will override the registry with DNC / NDNC. I agree to Privacy Policy.";
  static const checkBoxCheckSnackbar = "Please agree to the authorization before submitting.";
}

class NavBArItems{
  static const navItems = [
    'Home',
    'About',
    'Summary',
    'Connectivity',
    'Amenities',
    'Highlights',
    'Pricing',
    'FAQs',
    'Contact'
  ];
}

