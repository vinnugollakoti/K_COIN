module k_coin::k_coin {

    use sui::coin;
    use sui::transfer;
    use sui::tx_context::TxContext;
    use sui::url;
    use std::option;

    /// One-Time Witness (MUST match module name)
    public struct K_COIN has drop {}

    fun init(witness: K_COIN, ctx: &mut TxContext) {
        let icon = option::some(
            url::new_unsafe_from_bytes(
                b"https://res.cloudinary.com/dxflnmfxl/image/upload/v1772019907/k_coin_pd0rg6.png"
            )
        );

        let (treasury_cap, metadata) = coin::create_currency<K_COIN>(
            witness,
            9,
            b"KALVIUM",
            b"Kalvium coin",
            b"A super coin for kalvium students",
            icon,
            ctx
        );

        transfer::public_transfer(treasury_cap, ctx.sender());
        transfer::public_transfer(metadata, ctx.sender());
    }

    public fun mint(
        treasury: &mut coin::TreasuryCap<K_COIN>,
        amount: u64,
        recipient: address,
        ctx: &mut TxContext
    ) {
        let coin_obj = coin::mint(treasury, amount, ctx);
        transfer::public_transfer(coin_obj, recipient);
    }
}