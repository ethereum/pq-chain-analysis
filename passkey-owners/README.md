# Passkey owners on the smart wallet logic `0x36d3cbd8`

For `contract-524514dd-smart-wallet-passkey` (#1160): how many accounts on this logic have a passkey owner.

The wallet logs `0xa4715788…` when it adds an owner, with the owner's key hash, its validator and its settings. Read from XATU's `canonical_execution_logs`, blocks 23,000,000 to 26,718,206:

| Validator | Accounts that added such an owner | Added as an admin |
|---|---|---|
| `1`, the built-in ECDSA check | 113,263 | 113,262 |
| `2`, the built-in passkey check | 111,170 | 111,170 |
| `0xa9215f1a…`, the outside passkey validator on the card | 2,097 | 2,097 |
| `0xd963ba3b…`, not read | 820 | 820 |
| six others, not read | 16 | 16 |

113,273 accounts logged it at least once. The settings word's flag `01` is `getOwnerSettings`' admin flag.

**Are they still owners?** 20 accounts with a built-in passkey owner, picked by a hash of their address, were asked at block 26,718,206 (`getOwnerSettings` of the last passkey added). All 20 still list it, with validator 2, as an admin with no expiry. None of the 20 holds ETH; their tokens were not read.

Query:

    SELECT substring(ifNull(data,''),91,40) AS vld, substring(ifNull(data,''),131,18) AS stg, uniqExact(address)
    FROM canonical_execution_logs
    WHERE meta_network_name='mainnet' AND block_number BETWEEN 23000000 AND 26718206
      AND topic0='0xa4715788e87597f0794c5c3d35a25a5357d7ed7eb7f09f1ca1270964a44b6e36'
    GROUP BY vld, stg
