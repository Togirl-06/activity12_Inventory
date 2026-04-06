import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/items.dart';

class ItemService {
  final itemsRef = FirebaseFirestore.instance.collection('items');

  Future<void> addItem(Item item) async {
    await itemsRef.add(item.toMap());
  }

  Future<void> updateItem(Item item) async {
    await itemsRef.doc(item.id).update(item.toMap());
  }

  Future<void> deleteItem(String id) async {
    await itemsRef.doc(id).delete();
  }

  Stream<List<Item>> streamItems() {
    return itemsRef.snapshots().map(
      (snap) => snap.docs
          .map((d) => Item.fromMap(d.data(), d.id))
          .toList(),
    );
  }
}