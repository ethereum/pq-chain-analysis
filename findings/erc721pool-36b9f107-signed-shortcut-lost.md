---
id: erc721pool-36b9f107-signed-shortcut-lost
format: 2
title: Grapes Pool token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x36b9f107cb02639733a0959635c436bc61942f21'
  name: ERC721Pool
  code: verified
  code_url: https://etherscan.io/address/0x36b9f107cb02639733a0959635c436bc61942f21#code
  copies: 3
  family: bead4b7da961732e45519dc381a19c67
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: recover
  source: '0x36b9f107cb02639733a0959635c436bc61942f21'
  file: contracts/ERC-721/ERC20Wnft.sol
  lines:
  - 131
  - 135
  has: recoveredAddress != owner
  says: permit recovers the signer with ecrecover and sets the allowance only when it equals the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x36b9f107cb02639733a0959635c436bc61942f21'
  file: contracts/ERC-721/ERC20Wnft.sol
  lines:
  - 87
  - 90
  has: _approve(msg.sender, spender, value);
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x36b9f107cb02639733a0959635c436bc61942f21'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x36b9f107cb02639733a0959635c436bc61942f21'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: name
  call: '0x36b9f107cb02639733a0959635c436bc61942f21'
  fn: name()(string)
  is: The Grapes Pool
  says: the pool is initialized with the name The Grapes Pool
  for:
  - what
- id: symbol
  call: '0x36b9f107cb02639733a0959635c436bc61942f21'
  fn: symbol()(string)
  is: GRAPESp
  says: the pool token's symbol is GRAPESp
  for:
  - what
- id: asset
  call: '0x36b9f107cb02639733a0959635c436bc61942f21'
  fn: asset()(address)
  is: '0xe1dc516b1486aba548eecd2947a11273518434a4'
  says: the pool wraps the NFT collection at 0xe1dc516b
  for:
  - what
- id: asset-name
  call: '0xe1dc516b1486aba548eecd2947a11273518434a4'
  fn: name()(string)
  is: The Grapes
  says: the wrapped collection is The Grapes
  for:
  - notes
- id: registered
  call: '0x4a14cf5b8b6abea5b435634703fddb4e76a0ee43'
  fn: getPool(address)(address)
  args:
  - '0xe1dc516b1486aba548eecd2947a11273518434a4'
  is: '0x36b9f107cb02639733a0959635c436bc61942f21'
  says: the factory's registered pool for The Grapes is this address, so it is in use on its own
  for:
  - notes
- id: supply
  call: '0x36b9f107cb02639733a0959635c436bc61942f21'
  fn: totalSupply()(uint256)
  is: 0
  says: no pool tokens exist at the block
  for:
  - what
- id: holdings
  call: '0x36b9f107cb02639733a0959635c436bc61942f21'
  fn: holdingsLength()(uint256)
  is: 0
  says: the pool holds no NFT at the block
  for:
  - what
- id: nft-bal
  call: '0xe1dc516b1486aba548eecd2947a11273518434a4'
  fn: balanceOf(address)(uint256)
  args:
  - '0x36b9f107cb02639733a0959635c436bc61942f21'
  is: 0
  says: the collection records no NFT held by the pool
  for:
  - notes
- id: frozen
  call: '0x36b9f107cb02639733a0959635c436bc61942f21'
  fn: poolFrozen()(bool)
  is: false
  says: the pool is not frozen, so deposits are open
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-36b9f107, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-118, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL migration notice: Hifi ERC721Pool in use on its own (factory getPool returns it),
    permit is plain ecrecover with no ERC-1271 path, approve is direct; empty but open; refuter agrees'
- who: "reader-118"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: permit (ERC20Wnft.sol:131-135) needs ecrecover == owner with no ERC-1271 path; approve (87-90) is the direct twin; pool registered in factory, deposit open; no other card."
  claims: "169328fbadc780a1e3c75b6cd4271fffddfa1ae7bd86b3a4831bd3bb79443cd8"
related: []
---

## What happens

The Grapes Pool wraps The Grapes NFTs into GRAPESp tokens; a holder approves a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. The pool is empty at this date.

## Evidence

- [permit](https://etherscan.io/address/0x36b9f107cb02639733a0959635c436bc61942f21#code) recovers the signer with ecrecover and reverts unless it equals the owner; it never asks the owner's account.
- [approve](https://etherscan.io/address/0x36b9f107cb02639733a0959635c436bc61942f21#code) sets the caller's allowance directly, with no signature.

## Reviewer notes

### Mechanism

ERC721Pool (Hifi) inherits ERC20Wnft. permit (ERC20Wnft.sol lines 112-136) checks the deadline, builds the EIP-712 digest with the owner's nonce, recovers the signer with ecrecover (line 131) and reverts unless it equals the owner argument (line 132), then sets the allowance. Under EIP-8151 an owner whose account has real code recovers nothing, so permit reverts for it; an EIP-7702 delegated account still recovers. approve (lines 87-90) sets the caller's own allowance without a signature, so the same act stays open. permitInternal also calls permit but ERC721Pool never calls it. The address is not a clone implementation: each pool is a full deployment whose constructor fixes the factory, and this one is initialized (name, symbol, asset set) and is the factory's registered pool for The Grapes collection. At the block it holds no NFT, its pool token supply is 0, and it is not frozen, so deposit is open.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an unused implementation behind clones: the factory's getPool for The Grapes returns this address, and name, symbol and asset are set here.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector (1626ba7e, 20c13b0b) is in the runtime code.
- Ruled out: a fixed gas amount to the precompile: permit uses Solidity's ecrecover, which forwards all gas.
- Ruled out: something breaking with nobody migrating: no replays or recoveries are recorded for this address, and the pool supply is 0.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
