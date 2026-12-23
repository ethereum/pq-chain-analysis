---
id: contract-0bc49479-rotate-signer-before-migrating
format: 2
title: Date NFT discount signatures stop if the owner moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the owner moves to real code, and the owner can hand the role to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0bc494796f6fbb8a0b67b0ea76643c2799c8fb38'
  code: bytecode
  code_url: https://etherscan.io/address/0x0bc494796f6fbb8a0b67b0ea76643c2799c8fb38#code
  copies: 4
  family: 184cd1b43c9016af5640ef4acf8ea8db
  upgradeable: 'no'
  admin: '0xb72ca09fe5a4440c1b2c73e0454285865c9359fc'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Transfer ownership to a new key with transferOwnership before moving the owner account to real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x0bc494796f6fbb8a0b67b0ea76643c2799c8fb38'
  fn: name()(string)
  is: SaveTheDate
  says: the contract is the SaveTheDate NFT
  for:
  - what
- id: prefix
  bytecode: '0x0bc494796f6fbb8a0b67b0ea76643c2799c8fb38'
  has: 7f19457468657265756d205369676e6564204d6573736167653a0a333200000000
  says: the code hashes a date with the Ethereum Signed Message prefix before recovering it
  for:
  - evidence-1
- id: sigcmp
  bytecode: '0x0bc494796f6fbb8a0b67b0ea76643c2799c8fb38'
  has: 5b6001600160a01b03166143dd600a546001600160a01b031690565b6001600160a01b03161494935050505056
  says: the recovered address is compared with the address in storage slot 10
  for:
  - evidence-1
  - justification
  - what
- id: slot10
  storage: '0x0bc494796f6fbb8a0b67b0ea76643c2799c8fb38'
  slot: '0xa'
  is: '0x000000000000000000000000b72ca09fe5a4440c1b2c73e0454285865c9359fc'
  says: slot 10 holds the owner
  for:
  - evidence-1
  - what
- id: owner
  call: '0x0bc494796f6fbb8a0b67b0ea76643c2799c8fb38'
  fn: owner()(address)
  is: '0xb72ca09fe5a4440c1b2c73e0454285865c9359fc'
  says: the owner is the address in slot 10
  for:
  - action
  - evidence-2
- id: ownercode
  code: '0xb72ca09fe5a4440c1b2c73e0454285865c9359fc'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
  - what
- id: ownernonce
  nonce: '0xb72ca09fe5a4440c1b2c73e0454285865c9359fc'
  min: 76
  says: the owner key has sent transactions
  for:
  - evidence-2
- id: xfer
  call: '0x0bc494796f6fbb8a0b67b0ea76643c2799c8fb38'
  fn: transferOwnership(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'Ownable: caller is not the owner'
  says: transferOwnership exists and only the owner can call it
  for:
  - action
  - evidence-2
  - justification
- id: price
  bytecode: '0x0bc494796f6fbb8a0b67b0ea76643c2799c8fb38'
  has: 611ddb60808a0160608b016157ef565b8015611de5575083155b8015611df55750611df5896142da565b15611e115750601154600090815260216020526040902060040154
  says: when the date is flagged and its signature matches, mintDate charges the fourth price field of the drop
    tier
  for:
  - what
- id: full
  storage: '0x0bc494796f6fbb8a0b67b0ea76643c2799c8fb38'
  slot: '0x2b59c9df127166d3570f589f0cb7377a6b175795e70ab275ebf42fa16c0a23f7'
  is: '0x000000000000000000000000000000000000000000000000016345785d8a0000'
  says: drop tier 1's normal price is 0.1 ETH
  for:
  - what
- id: discount
  storage: '0x0bc494796f6fbb8a0b67b0ea76643c2799c8fb38'
  slot: '0x2b59c9df127166d3570f589f0cb7377a6b175795e70ab275ebf42fa16c0a23f8'
  is: '0x00000000000000000000000000000000000000000000000000b1a2bc2ec50000'
  says: drop tier 1's signed price is 0.05 ETH
  for:
  - what
- id: phase
  call: '0x0bc494796f6fbb8a0b67b0ea76643c2799c8fb38'
  fn: salesPhase()(uint8)
  is: 0
  says: the sale phase is 0
  for:
  - what
- id: phasegate
  bytecode: '0x0bc494796f6fbb8a0b67b0ea76643c2799c8fb38'
  has: 5b600160145462010000900460ff166002811115611d2657611d2661575a565b1480611d4e5750600260145462010000900460ff166002811115611d4c57611d4c61575a565b14
  says: mintDate requires sale phase 1 or 2, else it reverts with 'Sale is not active'
  for:
  - what
- id: count
  call: '0x0bc494796f6fbb8a0b67b0ea76643c2799c8fb38'
  fn: tokenCount()(uint256)
  is: 0
  says: no date has been minted
  for:
  - what
- id: reopen
  call: '0x0bc494796f6fbb8a0b67b0ea76643c2799c8fb38'
  fn: beginPhase(uint8)()
  args:
  - 1
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'Ownable: caller is not the owner'
  says: only the owner can open a sale phase
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0bc49479, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-35, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified SaveTheDate NFT: owner-signed dates mint at a discount, signer compared with the owner
    slot; transferOwnership replaces it. Dormant (phase 0) but the live owner can open a sale. Migration notice
    PQ-17, INFORMATIONAL, candidate on bytecode evidence. Refuter agreed.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode recovers a prefixed date hash via precompile 1 and compares it with slot 10 (the owner); owner-only transferOwnership rotates it; checkDatePrice gives 0.05 vs 0.1 ETH"
  claims: "519f0b93887bdcd5820df201d616a3eca449bc4945f5bfa49ad4b94815aa473d"
related: []
---

## What happens

SaveTheDate sells calendar dates as NFTs; a buyer with a date signed by the owner pays 0.05 ETH instead of 0.1 ETH. If the owner's account takes real code, those signatures stop counting; an EIP-7702 delegation keeps working. No date has been minted, and the sale is closed until the owner opens it.

## Evidence

- The [contract's bytecode](https://etherscan.io/address/0x0bc494796f6fbb8a0b67b0ea76643c2799c8fb38#code) recovers the signer of a date with ECDSA and compares it with the owner.
- The [owner](https://etherscan.io/address/0xb72ca09fe5a4440c1b2c73e0454285865c9359fc) is an account without code that can hand the role to a new key with transferOwnership.

## Reviewer notes

### Mechanism

mintDate (0x51217ac9) requires salesPhase 1 or 2 (bytes at 0x1d07, else 'Sale is not active'). It then sets the price from the drop tier of dropSeries (slot 0x11 = 1) in mapping slot 0x21: field 3 (0.1 ETH) by default; when the date's bool flag is set, the buyer has no community claim and the function at 0x42da returns true, field 4 (0.05 ETH). 0x42da builds the date hash, wraps it with the Ethereum Signed Message prefix, recovers the date's signature bytes through OpenZeppelin's ECDSA (staticcall to precompile 1 with all gas, at 0x50e1) and compares the result with slot 10, which holds the owner (Ownable). transferOwnership and beginPhase are onlyOwner. checkDatePrice(1,true) returns 0.05 ETH and (1,false) 0.1 ETH. The owner is an EOA with nonce 76 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: neither 0x1626ba7e nor 0x20c13b0b appears in the bytecode.
- Ruled out: a closed path: the sale phase is 0, but beginPhase is owner-only and the owner is a live EOA (nonce 76), so the sale can be opened again.
- Ruled out: a fixed gas amount: the recovery forwards all gas (GAS before STATICCALL at 0x50e0).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
