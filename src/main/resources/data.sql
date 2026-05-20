INSERT INTO menu_item (menu_id, name, description, price, currency, category, is_available, created_at) VALUES
    (RANDOM_UUID(), 'Butter Chicken',       'Creamy tomato based curry with tender chicken',                18.50, 'AUD', 'MAIN_COURSE', true,  CURRENT_TIMESTAMP()),
    (RANDOM_UUID(), 'Spring Rolls',         'Crispy vegetable spring rolls with sweet chilli sauce',        12.00, 'AUD', 'STARTER',     true,  CURRENT_TIMESTAMP()),
    (RANDOM_UUID(), 'Garlic Bread',         'Toasted sourdough with herb garlic butter',                    8.00,  'AUD', 'STARTER',     true,  CURRENT_TIMESTAMP()),
    (RANDOM_UUID(), 'Margherita Pizza',     'Classic San Marzano tomato and buffalo mozzarella pizza',      22.00, 'AUD', 'MAIN_COURSE', true,  CURRENT_TIMESTAMP()),
    (RANDOM_UUID(), 'Grilled Barramundi',   'Locally sourced barramundi with lemon butter and capers',      29.00, 'AUD', 'MAIN_COURSE', true,  CURRENT_TIMESTAMP()),
    (RANDOM_UUID(), 'Caesar Salad',         'Cos lettuce, parmesan, croutons and house Caesar dressing',    16.00, 'AUD', 'STARTER',     true,  CURRENT_TIMESTAMP()),
    (RANDOM_UUID(), 'Chocolate Lava Cake',  'Warm dark chocolate cake with a molten centre and ice cream',  14.00, 'AUD', 'DESSERT',     true,  CURRENT_TIMESTAMP()),
    (RANDOM_UUID(), 'Mango Sorbet',         'House-made mango sorbet with fresh mint',                      9.00,  'AUD', 'DESSERT',     true,  CURRENT_TIMESTAMP()),
    (RANDOM_UUID(), 'Mango Lassi',          'Chilled yoghurt and mango drink',                              6.50,  'AUD', 'BEVERAGE',    true,  CURRENT_TIMESTAMP()),
    (RANDOM_UUID(), 'Masala Chai',          'Spiced milk tea with cardamom and ginger',                     5.00,  'AUD', 'BEVERAGE',    true,  CURRENT_TIMESTAMP()),
    (RANDOM_UUID(), 'Steamed Jasmine Rice', 'Fragrant jasmine rice steamed to perfection',                  4.00,  'AUD', 'SIDE_DISH',   true,  CURRENT_TIMESTAMP()),
    (RANDOM_UUID(), 'Naan Bread',           'Freshly baked tandoor naan, plain or garlic',                  5.50,  'AUD', 'SIDE_DISH',   false, CURRENT_TIMESTAMP());
