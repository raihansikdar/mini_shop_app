import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:mini_shop_app/features/cart/model/cart_item.dart';
import 'package:mini_shop_app/core/helper/app_logs/app_logs.dart';
import 'package:mini_shop_app/core/local_storage/storage_constant.dart';
import 'package:mini_shop_app/features/product_details/model/product_details_model.dart';

import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {
  static ThemeMode? _themeMode;
  static ThemeMode? get themeMode => _themeMode;
  static List<CartItem> _cartItems = const [];
  static List<CartItem> get cartItems => List.unmodifiable(_cartItems);


  // >----------------->> Theme <<------------------<

  static Future<void> setThemeMode({required ThemeMode themeMode}) async {
    final sharedPreferences = await SharedPreferences.getInstance();

    await sharedPreferences.setString(
      StorageConstant.themeMode,
      themeMode == ThemeMode.light ? 'light' : 'dark',
    );

    _themeMode = themeMode;
    AppLogs.kLog("====> Set themeMode: $_themeMode");
  }

  static Future<void> getThemeMode() async {
    final sharedPreferences = await SharedPreferences.getInstance();

    final saveThemeMode =
        sharedPreferences.getString(StorageConstant.themeMode) ?? 'light';
    _themeMode = saveThemeMode == 'light' ? ThemeMode.light : ThemeMode.dark;

    AppLogs.kLog("====> Get themeMode: $_themeMode");
  }

  static Future<void> getCartItems() async {
    final prefs = await SharedPreferences.getInstance();
    final savedItems = prefs.getString(StorageConstant.cartItems);
    if (savedItems == null || savedItems.isEmpty) {
      _cartItems = const [];
      return;
    }

    try {
      final decoded = jsonDecode(savedItems) as List<dynamic>;
      _cartItems = decoded.map((item) {
        final json = item as Map<String, dynamic>;
        return CartItem(
          product: ProductDetailsModel.fromJson(
            Map<String, dynamic>.from(json['product'] as Map),
          ),
          quantity: json['quantity'] as int,
        );
      }).toList();
    } catch (_) {
      _cartItems = const [];
      await prefs.remove(StorageConstant.cartItems);
    }
  }

  static Future<void> setCartItems(List<CartItem> items) async {
    _cartItems = List.unmodifiable(items);
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(
      items
          .map((item) => {
                'product': item.product.toJson(),
                'quantity': item.quantity,
              })
          .toList(),
    );
    await prefs.setString(StorageConstant.cartItems, encoded);
  }
}
