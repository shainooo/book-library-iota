// Copyright (c) Mysten Labs, Inc.
// Modifications Copyright (c) 2024 IOTA Stiftung
// SPDX-License-Identifier: Apache-2.0

/// Book Library Contract
/// A shared object for managing booklibrary.
/// Rules:
/// - anyone can create and share a booklibrary
/// - owner can add items
/// - owner can remove items
/// - owner can query count
module booklibrary::contract {
  /// A shared booklibrary object.
  public struct Booklibrary has key {
    id: UID,
    owner: address,
    book_count: u64
  }

  /// Create and share a Booklibrary object.
  public fun create(ctx: &mut TxContext) {
    transfer::share_object(Booklibrary {
      id: object::new(ctx),
      owner: ctx.sender(),
      book_count: 0
    })
  }

  /// Add an item (only owner can add)
  public fun add_book(manager: &mut Booklibrary, ctx: &TxContext) {
    assert!(manager.owner == ctx.sender(), 0);
    manager.book_count = manager.book_count + 1;
  }

  /// Remove an item (only owner can remove)
  public fun remove_book(manager: &mut Booklibrary, ctx: &TxContext) {
    assert!(manager.owner == ctx.sender(), 0);
    assert!(manager.book_count > 0, 1);
    manager.book_count = manager.book_count - 1;
  }

  /// Get count
  public fun get_book_count(manager: &Booklibrary): u64 {
    manager.book_count
  }
}
