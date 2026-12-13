---
id: contract-5e8d35fa-rotate-signer-before-migrating
format: 2
title: Auction listings stop if its admin signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until an admin signer moves to real code; an admin can add a new admin key in the registry
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5e8d35faaf36f09c98d2e0eacd01292b87476384'
  code: bytecode
  code_url: https://etherscan.io/address/0x5e8d35faaf36f09c98d2e0eacd01292b87476384#code
  copies: 2
  family: 47a67ef665d361346d0b2ea1a16012a1
  upgradeable: 'no'
value:
  usd: 1
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new admin key with addAdmin__ and sign listings with it before moving an admin's account to real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x5e8d35faaf36f09c98d2e0eacd01292b87476384'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: isadmin-path
  bytecode: '0x5e8d35faaf36f09c98d2e0eacd01292b87476384'
  has: 5b6002546040805183356020808301919091528401358183015290830135606080830191909152830135608082015282916001600160a01b0316906313796e5f906108169060a00160408051601f198184030181529082905280516020918201207f19457468657265756d205369676e6564204d6573736167653a0a3332
  says: loads the registry from slot 2, hashes the terms with the signed-message prefix and asks isAdmin__ of the
    signer
  for:
  - evidence-1
  - justification
  - what
- id: badsig
  bytecode: '0x5e8d35faaf36f09c98d2e0eacd01292b87476384'
  has: 546865207369676e6174757265206973206e6f7420636f7272656374
  says: the code holds the revert reason 'The signature is not correct'
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0x5e8d35faaf36f09c98d2e0eacd01292b87476384'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271-legacy
  bytecode: '0x5e8d35faaf36f09c98d2e0eacd01292b87476384'
  has: 20c13b0b
  absent: true
  says: nor through the legacy isValidSignature(bytes,bytes)
  for:
  - what
- id: registry
  storage: '0x5e8d35faaf36f09c98d2e0eacd01292b87476384'
  slot: 2
  is: '0xdab6efdf8de07a7d7e34d9917c3288ad9bd656cf'
  says: slot 2 holds the admin registry
  for:
  - evidence-1
  - what
- id: admin-now
  call: '0xdab6efdf8de07a7d7e34d9917c3288ad9bd656cf'
  fn: isAdmin__(address)(bool)
  args:
  - '0x0a6f715296af4f0bdd8718d0fdcd3e93f13ca8df'
  is: true
  says: the signer recovered in the listings is an admin at the block
  for:
  - evidence-2
- id: admin-eoa
  code: '0x0a6f715296af4f0bdd8718d0fdcd3e93f13ca8df'
  is: empty
  says: that admin has no code at the block
  for:
  - evidence-2
- id: listing-tx
  tx: '0x8ea21015cfd3154a95d323e4b6857dc1d0c0ee344b25e177b64f34d68181947f'
  to: '0x5e8d35faaf36f09c98d2e0eacd01292b87476384'
  ok: true
  says: a signed listing call to this auction succeeded
  for:
  - evidence-2
  - what
- id: addadmin-ok
  call: '0xdab6efdf8de07a7d7e34d9917c3288ad9bd656cf'
  data: '0x5878d9af0000000000000000000000001111111111111111111111111111111111111111'
  from: '0x0a6f715296af4f0bdd8718d0fdcd3e93f13ca8df'
  is: 0x
  says: the admin can call addAdmin__ to add a new admin key
  for:
  - action
  - evidence-3
  - justification
- id: addadmin-other
  call: '0xdab6efdf8de07a7d7e34d9917c3288ad9bd656cf'
  data: '0x5878d9af0000000000000000000000001111111111111111111111111111111111111111'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: This operation only for admin
  says: a caller that is not an admin cannot add one
  for:
  - action
  - evidence-3
  - justification
- id: inventory
  storage: '0x5e8d35faaf36f09c98d2e0eacd01292b87476384'
  slot: 3
  is: '0xeb10880d5ebdbec2e9869179d5020312da514eee'
  says: slot 3 holds the inventory the auction lists into
  for:
  - notes
- id: trader-ok
  call: '0xeb10880d5ebdbec2e9869179d5020312da514eee'
  data: '0x32f7101400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000002222222222222222222222222222222222222222'
  from: '0x5e8d35faaf36f09c98d2e0eacd01292b87476384'
  reverts_with: Token not found
  says: the inventory lets this auction past its approval check
  for:
  - notes
- id: trader-other
  call: '0xeb10880d5ebdbec2e9869179d5020312da514eee'
  data: '0x32f7101400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000002222222222222222222222222222222222222222'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: This operation only for approved
  says: another caller is refused at the approval check
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5e8d35faaf36f09c98d2e0eacd01292b87476384'
  is: 561000000000000
  says: the auction holds 0.000561 ETH
  for:
  - whose
- id: tax-slot
  storage: '0x5e8d35faaf36f09c98d2e0eacd01292b87476384'
  slot: 1
  is: 561000000000000
  says: the stored tax counter equals the whole ETH balance
  for:
  - whose
- id: withdraw-admin
  call: '0x5e8d35faaf36f09c98d2e0eacd01292b87476384'
  data: '0x6ddd70590000000000000000000000000a6f715296af4f0bdd8718d0fdcd3e93f13ca8df0000000000000000000000000000000000000000000000000001fe39fdb81000'
  from: '0x0a6f715296af4f0bdd8718d0fdcd3e93f13ca8df'
  is: 0x
  says: an admin can withdraw the whole tax balance by a direct call
  for:
  - whose
- id: withdraw-other
  call: '0x5e8d35faaf36f09c98d2e0eacd01292b87476384'
  data: '0x6ddd70590000000000000000000000000a6f715296af4f0bdd8718d0fdcd3e93f13ca8df0000000000000000000000000000000000000000000000000001fe39fdb81000'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: This operation only for SC admins
  says: other callers cannot withdraw it
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5e8d35fa, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL (PQ-17), candidate (bytecode only): the auction lists a lot only
    when the ECDSA-recovered signer of its terms is an admin of the registry 0xdab6...56cf (no ERC-1271 path); admins
    add and remove admins there by direct calls. Its 0.000561 ETH is stored tax for the operator. Same code family
    as 0x0751bc86. Refuter agreed; no corrections.'
- who: "reader-52"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check: listings need the ECDSA-recovered signer to be a registry admin, with no ERC-1271 path, and admins add admins by direct calls. A PQ-17 notice at INFORMATIONAL, candidate on bytecode evidence."
  claims: "8db41560692853466b6eff59f7c658e4700386a98b8f0d654606649c4acfab47"
related: []
---

## What happens

This auction lists a seller's lot when the terms carry a signature from a key that its admin registry marks as admin. An admin whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- The [contract's code](https://etherscan.io/address/0x5e8d35faaf36f09c98d2e0eacd01292b87476384#code) recovers the signer of the listing terms and reverts unless the registry calls it an admin.
- A [signed listing](https://etherscan.io/tx/0x8ea21015cfd3154a95d323e4b6857dc1d0c0ee344b25e177b64f34d68181947f) went through with an admin's signature.
- In the [admin registry](https://etherscan.io/address/0xdab6efdf8de07a7d7e34d9917c3288ad9bd656cf#code), an admin can add another admin, which other callers cannot.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly and a decompiler. The listing functions 0xc736e12b and 0xe6d1652c take a tuple of four words and a 65-byte signature. The code hashes the four words, wraps them in the Ethereum signed-message prefix, recovers the signer with the ecrecover precompile (all gas forwarded) and calls isAdmin__ on the registry stored in slot 2; if it answers false it reverts 'The signature is not correct'. The registry (0xdab6...56cf) keeps one admin flag per address: addAdmin__ and delAdmin__ need the caller to be an admin, and an admin cannot delete itself. Because the registry checks the caller, not a signature, an admin with real code can still add or delete admins; only its signatures on listing terms stop counting. The inventory in slot 3 (0xeb10...4eee) still accepts calls from this auction at the block. Admin functions of the auction (withdrawal__, setInventory__) check isAdmin__ of the caller directly and are not affected.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for an admin with code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: a fixed gas amount: the precompile call forwards all remaining gas (GAS before STATICCALL).
- Ruled out: a closed path: the inventory answers this auction's sale call with 'Token not found' (it passes the approval check), while another caller gets 'This operation only for approved'.
- Ruled out: users' money held: the ETH balance equals the stored tax counter, which admins withdraw with withdrawal__; whether lots are escrowed here was not read, and the code has no ERC-1155 receiver hook (0xf23a6e61 absent).
- Ruled out: a signature another party relies on later: a seller submits the signed terms itself in the listing; an unsubmitted signature only fails to list, nothing is locked.
- Ruled out: one more address runs the same code; it is not this card's.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
