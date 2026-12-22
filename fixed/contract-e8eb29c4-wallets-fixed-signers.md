---
id: contract-e8eb29c4-wallets-fixed-signers
format: 2
title: Two-owner wallet locks new ETH if an owner's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until an owner's account takes real code; no function replaces an owner, so ETH sent later
  would be stuck.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe8eb29c4fdbdb0335008e73ee7fd7f4b50aa6cb7'
  code: bytecode
  code_url: https://etherscan.io/address/0xe8eb29c4fdbdb0335008e73ee7fd7f4b50aa6cb7#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Move any ETH out with a signed spend before either owner's account takes real code; the owners cannot be
  replaced.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0xe8eb29c4fdbdb0335008e73ee7fd7f4b50aa6cb7'
  has: 63ffffffff1680631398a5f6146100c857806398ad68a7146100f3578063a0e67e2b14610229578063c6a2a9f114610295578063d0590bad146102c0578063d74f8edd14610329575b
  says: the dispatcher has six functions (spend and five getters); none adds or replaces an owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0xe8eb29c4fdbdb0335008e73ee7fd7f4b50aa6cb7'
  has: 60206040516020810390808403906000865af1
  says: spend calls the recovery precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: is-owner
  bytecode: '0xe8eb29c4fdbdb0335008e73ee7fd7f4b50aa6cb7'
  has: 60002060009054906101000a900460ff161515610a9757600080fd
  says: each recovered address must be marked in the owner mapping at slot 0, else spend reverts
  for:
  - evidence-1
  - justification
  - what
- id: nonce-write
  bytecode: '0xe8eb29c4fdbdb0335008e73ee7fd7f4b50aa6cb7'
  has: 5b600160035401600381905550
  says: spend writes only the spend nonce (slot 3)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owners
  call: '0xe8eb29c4fdbdb0335008e73ee7fd7f4b50aa6cb7'
  fn: getOwners()(address[])
  is:
  - '0x02c63d0b7ef23407128ea7e7acd93377f0fd72b2'
  - '0xa8a0802224769a61d950ee70419fad07cba27ecd'
  says: the wallet has two owners
  for:
  - evidence-2
  - what
- id: required
  call: '0xe8eb29c4fdbdb0335008e73ee7fd7f4b50aa6cb7'
  fn: getRequired()(uint256)
  is: '2'
  says: both owners must sign
  for:
  - evidence-2
  - what
- id: owner1-code
  code: '0x02c63d0b7ef23407128ea7e7acd93377f0fd72b2'
  is: empty
  says: owner 1 is a plain key
  for:
  - evidence-2
- id: owner2-code
  code: '0xa8a0802224769a61d950ee70419fad07cba27ecd'
  is: empty
  says: owner 2 is a plain key
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe8eb29c4fdbdb0335008e73ee7fd7f4b50aa6cb7'
  is: '0'
  says: the wallet holds no ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-e8eb29c4, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-18, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified 2-of-2 wallet: spend sends ETH only with ECDSA signatures from both owners, set
    at deployment; the only storage writes bump the spend nonce, so the owners can never change, and an empty recovery
    reads as address zero, which is not an owner. Its only ETH exit is a 2,300-gas transfer that needs both signatures,
    and the token branch moves nothing. Re-rated from HIGH to INFORMATIONAL (PQ-17, migration notice): ETH sent
    later is stuck once either owner''s account takes real code. It holds no ETH. The refuter agrees; no correction
    to the author''s draft.'
- who: "reader-18"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check and header fact holds on the node. The bytecode checks show a 2-of-2 ECDSA wallet whose owners are set at deployment with no setter and no ERC-1271 path, owners without code, and an all-gas recovery: a migration notice (INFORMATIONAL, PQ-17). The only ETH exit needs both signatures, so funds-locked fits."
  claims: "1ee9660bb381cf8da93b686e3ea74fbf87db9e37b8475e532dc15c00500de441"
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the two fixed owners lose; an owner sends spend (open to any caller) and first calls each migrated owner's wallet so it vouches; the 2,300-gas transfer goes to the destination the owners sign, so they can name an address without code."
related: []
---

## What happens

This wallet sends ETH only when both of its two owners sign the spend with ECDSA. No function changes the owners: if an owner's account takes real code, its signature stops counting and ETH sent later is stuck. An EIP-7702 delegation keeps working. It holds no ETH at the block.

## Evidence

- The [bytecode](https://etherscan.io/address/0xe8eb29c4fdbdb0335008e73ee7fd7f4b50aa6cb7#code) recovers each spend signature, requires an owner, and writes only the spend nonce.
- [getOwners and getRequired](https://etherscan.io/address/0xe8eb29c4fdbdb0335008e73ee7fd7f4b50aa6cb7#readContract) return two owners and 2; neither owner's account has code.

## Reviewer notes

### Mechanism

Unverified code; read from the disassembly. The dispatcher has six selectors: getRequired, spend (0x98ad68a7: destination, token, value, v[], r[], s[]), getOwners, getSpendNonce, generateMessageToSign and MAX_OWNER_COUNT, plus a payable fallback that logs deposits. spend with token zero checks the balance, then _validSignature: hashes this address, destination, value and the nonce, prefixes the Ethereum signed message header, recovers each signature through the precompile with all gas, requires each recovered address to be set in the isOwner mapping (slot 0) and distinct, and at least required (slot 2 = 2) signatures. It then increments the nonce (slot 3) and sends the value with a 2,300-gas transfer to the destination. The only SSTOREs in the runtime write slot 3; owners (slot 1 array) and isOwner are set only by the constructor. Under EIP-8151 an owner whose account takes real code recovers to nothing and fails the isOwner check, so with required = 2 of 2 owners no spend can pass.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: the recovery call forwards all gas (GAS CALL), so nothing breaks with nobody migrating.
- Ruled out: an ERC-1271 or direct-call path for owners: no such selector in the dispatcher; spend needs signatures from any sender.
- Ruled out: a token path: spend with a non-zero token argument only increments the nonce and logs, with no external call, so it moves no tokens either way; the card speaks of ETH only.
- Ruled out: owners already contracts: both owner accounts have no code and nonce 0 at the block (never sent a transaction, presumed live).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
