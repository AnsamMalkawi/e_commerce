import 'package:e_commerce/models/items.dart';
import 'package:e_commerce/models/offer_data.dart';
import 'package:e_commerce/models/section.dart';

class DummyData {
  // Dummy Sections Data
  static List<Section> getDummySections() {
    return [
      Section(
        id: '1',
        imageURL: 'fruitsandvege.png',
        name: 'Fruits & Vegetables',
        number: 1,
      ),
      Section(
        id: '2',
        imageURL: 'bakery.png',
        name: 'Bakery & Snacks',
        number: 2,
      ),
      Section(
        id: '3',
        imageURL: 'beverages.png',
        name: 'Beverages',
        number: 3,
      ),
      Section(
        id: '4',
        imageURL: 'diary.png',
        name: 'Dairy & Eggs',
        number: 4,
      ),
      Section(
        id: '5',
        imageURL: 'pulses.png',
        name: 'Pulses & Grains',
        number: 5,
      ),
    ];
  }

  // Dummy Offers Data
  static List<OfferData> getDummyOffers() {
    return [
      OfferData(
        id: '1',
        shopName: 'Carrefour',
        backgroundColorHex: '0xFF10B981',
        foreGroundColorHex: '0xFFFFFFFF',
        logoUrl: 'carrefour.png',
        offerText: 'Get 20% off on fresh fruits and vegetables',
      ),
      OfferData(
        id: '2',
        shopName: 'Cozmo',
        backgroundColorHex: '0xFFFF6B6B',
        foreGroundColorHex: '0xFFFFFFFF',
        logoUrl: 'cozmo.png',
        offerText: 'Buy 2 Get 1 Free on selected items',
      ),
      OfferData(
        id: '3',
        shopName: 'Safeway',
        backgroundColorHex: '0xFF3B82F6',
        foreGroundColorHex: '0xFFFFFFFF',
        logoUrl: 'safeway.png',
        offerText: 'Special weekend deals on dairy products',
      ),
      OfferData(
        id: '4',
        shopName: 'Al Rayhan',
        backgroundColorHex: '0xFFF59E0B',
        foreGroundColorHex: '0xFFFFFFFF',
        logoUrl: 'alrayhan.png',
        offerText: 'Fresh bakery items at amazing prices',
      ),
      OfferData(
        id: '5',
        shopName: 'Paradise',
        backgroundColorHex: '0xFF8B5CF6',
        foreGroundColorHex: '0xFFFFFFFF',
        logoUrl: 'paradise.png',
        offerText: 'Up to 30% off on beverages and snacks',
      ),
    ];
  }

  // Dummy Items Data
  static List<Item> getDummyItems() {
    return [
      // Fruits & Vegetables
      Item(
        id: '1',
        shopId: 'shop1',
        subCategoryId: 'cat1',
        name: 'Fresh Red Apples',
        image:
            'https://images.unsplash.com/photo-1560806887-1e4cd0b6cbd6?w=200',
        itemDetails:
            'Fresh organic red apples, perfect for snacking or baking. 1kg pack.',
        price: 4.99,
        priceToAdd: 4.99,
        isOutOfStock: false,
      ),
      Item(
        id: '2',
        shopId: 'shop1',
        subCategoryId: 'cat1',
        name: 'Organic Bananas',
        image:
            'https://images.unsplash.com/photo-1571771894821-ce9b6c11b08e?w=200',
        itemDetails: 'Sweet and ripe organic bananas. Bundle of 6.',
        price: 2.49,
        priceToAdd: 2.49,
        isOutOfStock: false,
      ),
      Item(
        id: '3',
        shopId: 'shop1',
        subCategoryId: 'cat1',
        name: 'Fresh Strawberries',
        image:
            'https://images.unsplash.com/photo-1464965911861-746a04b4bca6?w=200',
        itemDetails: 'Juicy fresh strawberries. 500g pack.',
        price: 5.99,
        priceToAdd: 5.99,
        isOutOfStock: false,
      ),
      Item(
        id: '4',
        shopId: 'shop1',
        subCategoryId: 'cat1',
        name: 'Orange Carrots',
        image:
            'https://images.unsplash.com/photo-1598170845058-32b9d6a5da37?w=200',
        itemDetails: 'Fresh crunchy carrots. 1kg pack.',
        price: 1.99,
        priceToAdd: 1.99,
        isOutOfStock: false,
      ),
      Item(
        id: '5',
        shopId: 'shop1',
        subCategoryId: 'cat1',
        name: 'Green Broccoli',
        image:
            'https://images.unsplash.com/photo-1459411552884-841db9b3cc2a?w=200',
        itemDetails: 'Fresh green broccoli heads. Per piece.',
        price: 2.29,
        priceToAdd: 2.29,
        isOutOfStock: false,
      ),
      // Dairy Products
      Item(
        id: '6',
        shopId: 'shop1',
        subCategoryId: 'cat2',
        name: 'Fresh Milk 1L',
        image:
            'https://images.unsplash.com/photo-1563636619-e9143da7973b?w=200',
        itemDetails: 'Fresh whole milk. 1 liter bottle.',
        price: 1.49,
        priceToAdd: 1.49,
        isOutOfStock: false,
      ),
      Item(
        id: '7',
        shopId: 'shop1',
        subCategoryId: 'cat2',
        name: 'Greek Yogurt',
        image:
            'https://images.unsplash.com/photo-1488477181946-6428a0291777?w=200',
        itemDetails: 'Creamy Greek yogurt. 500g tub.',
        price: 3.99,
        priceToAdd: 3.99,
        isOutOfStock: false,
      ),
      Item(
        id: '8',
        shopId: 'shop1',
        subCategoryId: 'cat2',
        name: 'Free Range Eggs',
        image:
            'https://images.unsplash.com/photo-1582722872445-44dc5f7e3c8f?w=200',
        itemDetails: 'Free range eggs. Pack of 12.',
        price: 4.49,
        priceToAdd: 4.49,
        isOutOfStock: false,
      ),
      // Bakery
      Item(
        id: '9',
        shopId: 'shop1',
        subCategoryId: 'cat3',
        name: 'Sourdough Bread',
        image:
            'https://images.unsplash.com/photo-1509440159596-0249088772ff?w=200',
        itemDetails: 'Freshly baked sourdough bread loaf.',
        price: 4.99,
        priceToAdd: 4.99,
        isOutOfStock: false,
      ),
      Item(
        id: '10',
        shopId: 'shop1',
        subCategoryId: 'cat3',
        name: 'Croissants',
        image:
            'https://images.unsplash.com/photo-1555507036-ab1f4038808a?w=200',
        itemDetails: 'Butter croissants. Pack of 4.',
        price: 3.99,
        priceToAdd: 3.99,
        isOutOfStock: false,
      ),
      Item(
        id: '11',
        shopId: 'shop1',
        subCategoryId: 'cat3',
        name: 'Chocolate Muffins',
        image:
            'https://images.unsplash.com/photo-1607958996333-41aef7caefaa?w=200',
        itemDetails: 'Delicious chocolate chip muffins. Pack of 6.',
        price: 5.49,
        priceToAdd: 5.49,
        isOutOfStock: false,
      ),
      // Beverages
      Item(
        id: '12',
        shopId: 'shop1',
        subCategoryId: 'cat4',
        name: 'Orange Juice',
        image:
            'https://images.unsplash.com/photo-1621506289937-a8e4df240d0b?w=200',
        itemDetails: 'Fresh squeezed orange juice. 1L bottle.',
        price: 3.49,
        priceToAdd: 3.49,
        isOutOfStock: false,
      ),
      Item(
        id: '13',
        shopId: 'shop1',
        subCategoryId: 'cat4',
        name: 'Sparkling Water',
        image:
            'https://images.unsplash.com/photo-1523362628745-0c100150b504?w=200',
        itemDetails: 'Natural sparkling mineral water. 6 pack.',
        price: 4.99,
        priceToAdd: 4.99,
        isOutOfStock: false,
      ),
      Item(
        id: '14',
        shopId: 'shop1',
        subCategoryId: 'cat4',
        name: 'Green Tea',
        image:
            'https://images.unsplash.com/photo-1556881286-fc6915169721?w=200',
        itemDetails: 'Premium green tea bags. Box of 20.',
        price: 2.99,
        priceToAdd: 2.99,
        isOutOfStock: false,
      ),
      // Snacks
      Item(
        id: '15',
        shopId: 'shop1',
        subCategoryId: 'cat5',
        name: 'Mixed Nuts',
        image:
            'https://images.unsplash.com/photo-1599599810769-bcde5a160d32?w=200',
        itemDetails: 'Premium mixed nuts. 250g pack.',
        price: 6.99,
        priceToAdd: 6.99,
        isOutOfStock: false,
      ),
      Item(
        id: '16',
        shopId: 'shop1',
        subCategoryId: 'cat5',
        name: 'Potato Chips',
        image:
            'https://images.unsplash.com/photo-1566478989037-eec170784d0b?w=200',
        itemDetails: 'Classic salted potato chips. Family size.',
        price: 3.49,
        priceToAdd: 3.49,
        isOutOfStock: false,
      ),
      Item(
        id: '17',
        shopId: 'shop1',
        subCategoryId: 'cat5',
        name: 'Dark Chocolate',
        image:
            'https://images.unsplash.com/photo-1548907040-4baa42d10919?w=200',
        itemDetails: 'Premium 70% dark chocolate bar. 100g.',
        price: 4.49,
        priceToAdd: 4.49,
        isOutOfStock: true,
      ),
      Item(
        id: '18',
        shopId: 'shop1',
        subCategoryId: 'cat5',
        name: 'Granola Bars',
        image:
            'https://images.unsplash.com/photo-1558961363-fa8fdf82db35?w=200',
        itemDetails: 'Healthy oat and honey granola bars. Pack of 6.',
        price: 4.29,
        priceToAdd: 4.29,
        isOutOfStock: false,
      ),
    ];
  }
}
