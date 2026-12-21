---
id: contract-152c3762-rotate-signer-before-migrating
format: 2
title: NFT market stops taking listings if its admins' accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an admin's account takes real code; admins can add a new key before that.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x152c3762d83b9c4123c9285103745cb8ff304089'
  code: bytecode
  code_url: https://etherscan.io/address/0x152c3762d83b9c4123c9285103745cb8ff304089#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 713
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new admin key with addAdmin__ and remove the old one with delAdmin__ before moving an admin's account
  to real code.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0x152c3762d83b9c4123c9285103745cb8ff304089'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: sigfail
  call: '0x152c3762d83b9c4123c9285103745cb8ff304089'
  data: '0xd378a7ee0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000000000006400000000000000000000000000000000000000000000000000000000000f423f00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: The signature is not correct
  says: a listing signed by a key that is not an admin is refused
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: isadminsel
  selector: '0x152c3762d83b9c4123c9285103745cb8ff304089'
  fn: isAdmin__(address)
  says: the market asks the registry's isAdmin__
  for:
  - evidence-1
  - what
- id: registry
  storage: '0x152c3762d83b9c4123c9285103745cb8ff304089'
  slot: 2
  is: '0xdab6efdf8de07a7d7e34d9917c3288ad9bd656cf'
  says: the admin registry the market asks
  for:
  - evidence-1
  - what
- id: inventory
  storage: '0x152c3762d83b9c4123c9285103745cb8ff304089'
  slot: 3
  is: '0x017a9ee0f0132443172bc2f090a717be1ffefc7e'
  says: the NFT contract whose tokens the market lists
  for:
  - what
- id: invname
  call: '0x017a9ee0f0132443172bc2f090a717be1ffefc7e'
  fn: name()(string)
  is: ImmortalWorks
  says: the NFT collection is ImmortalWorks
  for:
  - what
- id: isadmin
  call: '0xdab6efdf8de07a7d7e34d9917c3288ad9bd656cf'
  fn: isAdmin__(address)(bool)
  args:
  - '0x0a6f715296af4f0bdd8718d0fdcd3e93f13ca8df'
  is: true
  says: 0x0a6f7152... is an admin, the signer seen in real listings
  for:
  - notes
- id: admincode
  code: '0x0a6f715296af4f0bdd8718d0fdcd3e93f13ca8df'
  is: empty
  says: that admin's account has no code
  for:
  - notes
- id: addok
  call: '0xdab6efdf8de07a7d7e34d9917c3288ad9bd656cf'
  data: '0x5878d9af000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x0a6f715296af4f0bdd8718d0fdcd3e93f13ca8df'
  is: 0x
  says: an admin can add a new admin key
  for:
  - action
  - evidence-3
  - justification
  - what
- id: addno
  call: '0xdab6efdf8de07a7d7e34d9917c3288ad9bd656cf'
  data: '0x5878d9af000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: This operation only for admin
  says: a non-admin cannot add admins
  for:
  - action
  - evidence-3
  - what
- id: delok
  call: '0xdab6efdf8de07a7d7e34d9917c3288ad9bd656cf'
  data: '0x6ec40bd2000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x0a6f715296af4f0bdd8718d0fdcd3e93f13ca8df'
  is: 0x
  says: an admin can remove an admin key
  for:
  - action
  - evidence-3
- id: nosig1271
  selector: '0x152c3762d83b9c4123c9285103745cb8ff304089'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the market never asks a signer through ERC-1271
  for:
  - notes
- id: nosig1271legacy
  selector: '0x152c3762d83b9c4123c9285103745cb8ff304089'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 interface
  for:
  - notes
- id: lasttx
  tx: '0xe3fc413699c3f59412500cc2258826d1af9fd2d1575fa735ff3628a44e06c2af'
  to: '0x152c3762d83b9c4123c9285103745cb8ff304089'
  ok: true
  says: a createAndSale__ listing at block 23,009,043 succeeded
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x152c3762d83b9c4123c9285103745cb8ff304089'
  is: 395050000000001000
  says: the market holds 0.395 ETH
  for:
  - whose
- id: tax
  call: '0x152c3762d83b9c4123c9285103745cb8ff304089'
  fn: amountOfTax__()(uint256)
  from: '0x0a6f715296af4f0bdd8718d0fdcd3e93f13ca8df'
  is: 395050000000001000
  says: all of it is the tax the market counts for its admins
  for:
  - whose
- id: wdok
  call: '0x152c3762d83b9c4123c9285103745cb8ff304089'
  data: '0x6ddd70590000000000000000000000000a6f715296af4f0bdd8718d0fdcd3e93f13ca8df000000000000000000000000000000000000000000000000057b7fe1c684a3e8'
  from: '0x0a6f715296af4f0bdd8718d0fdcd3e93f13ca8df'
  is: 0x
  says: an admin can withdraw the whole tax balance
  for:
  - whose
- id: wdno
  call: '0x152c3762d83b9c4123c9285103745cb8ff304089'
  data: '0x6ddd70590000000000000000000000000a6f715296af4f0bdd8718d0fdcd3e93f13ca8df000000000000000000000000000000000000000000000000057b7fe1c684a3e8'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: This operation only for SC admins
  says: anyone else cannot withdraw it
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-152c3762, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-34, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An ImmortalWorks NFT market (unverified code, read from the bytecode): a listing needs an ECDSA
    signature whose signer is an admin in a separate registry (one recovery, all remaining gas, no ERC-1271). An
    admin that takes real code stops counting until another admin adds a new key (addAdmin__ and delAdmin__ work
    from a live admin, nonce 127): a migration notice (PQ-17), re-rated from the old LOW to INFORMATIONAL, impact
    liveness. No call in 90 days. The 0.395 ETH equals the collected tax (operator). A candidate: unverified code.
    The refuter agreed. Read by the reader; no correction.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks settle it: listings recover the signer by ecrecover and revert unless registry isAdmin__ lists it; any admin can addAdmin__/delAdmin__; no ERC-1271 or unsigned listing path."
  claims: "73f597234f656b13a3c037378f154d95bb89929790208e31959c0a1a64032bc2"
related: []
---

## What happens

Sellers list ImmortalWorks NFTs on this market with an admin's ECDSA signature; the signer must be an admin in a separate registry. An admin whose account takes real code stops counting until an admin adds a new key; an EIP-7702 delegation keeps working.

## Evidence

- [The code](https://etherscan.io/address/0x152c3762d83b9c4123c9285103745cb8ff304089#code) recovers the signer with ecrecover and refuses one the admin registry does not list.
- [A listing on 2025-07-27](https://etherscan.io/tx/0xe3fc413699c3f59412500cc2258826d1af9fd2d1575fa735ff3628a44e06c2af) went through with an admin's signature.
- [The admin registry](https://etherscan.io/address/0xdab6efdf8de07a7d7e34d9917c3288ad9bd656cf#code) lets any admin add or remove admins.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode and a decompilation. sale__ (0xd378a7ee) and createAndSale__ (0xab21a95a) take a listing (token id, price, tax, nonce, 65-byte signature), recover the signer with ecrecover (staticcall to address 1 with all gas), and call isAdmin__ (0x13796e5f) on the registry stored in slot 2 (0xdab6efdf...); a signer it does not list reverts with 'The signature is not correct'. They then check a per-token nonce, store the price and tax and call the ImmortalWorks NFT contract (slot 3, 0x017a9ee0...). In the registry, addAdmin__ and delAdmin__ are callable by any admin (msg.sender), so an admin can add a fresh EOA key before moving its account to real code. Admin 0x0a6f7152... is an EOA with nonce 127 and is the only signer the study saw recovered (189 times, up to block 23,009,043). The 0.395 ETH held equals the tax counter in slot 1 (amountOfTax__), which only admins withdraw with withdrawal__ to a recipient they name.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for admins with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code; the recovered address goes only to isAdmin__.
- Ruled out: a direct path: no function sets a listing's price without the admin signature; close__, pause__ and cleanUp__ only clear listings (decompiled).
- Ruled out: locked funds: withdrawal__ checks the caller is an admin and sends with a 2,300-gas transfer to a recipient the admin names, so an admin with real code still withdraws to an EOA.
- Ruled out: the key is set and in use: admin 0x0a6f7152... is listed in the registry and has no code; the address was last called on 2025-07-27 and not in the 90 days before the block.
- Ruled out: copies: the dossier lists none; the code family has this one address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
