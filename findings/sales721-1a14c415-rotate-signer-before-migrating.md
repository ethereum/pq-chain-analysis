---
id: sales721-1a14c415-rotate-signer-before-migrating
format: 2
title: Sales721 purchases stop if the server key it trusts moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the server key's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1a14c41537f3a507c28973b35683e543275f8b09'
  name: Sales721
  code: verified
  code_url: https://etherscan.io/address/0x1a14c41537f3a507c28973b35683e543275f8b09#code
  copies: 1
  upgradeable: 'no'
  admin: '0x81fc6f6e44a2313743bcaa060681d24597adbdfb'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the server key with setServerAddress before moving that key's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x1a14c41537f3a507c28973b35683e543275f8b09'
  file: contracts/Sales721.sol
  line: 414
  has: require(ecrecover(hash, v, r, s) == serverAddress,"verify server sign failed") ;
  says: purchase recovers the signature with ECDSA and compares it with the stored server key
  for:
  - evidence-1
  - justification
  - what
- id: salelookup
  source: '0x1a14c41537f3a507c28973b35683e543275f8b09'
  file: contracts/Sales721.sol
  lines:
  - 419
  - 442
  has: FlashSale memory flashSale = _getFlashSaleByID(_saleID);
  says: purchase buys from a flash sale
  for:
  - what
- id: setter
  source: '0x1a14c41537f3a507c28973b35683e543275f8b09'
  file: contracts/Sales721.sol
  lines:
  - 403
  - 405
  has: function setServerAddress(address targetAddress) public onlyOwner{
  says: the owner replaces the stored server key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0x1a14c41537f3a507c28973b35683e543275f8b09'
  file: contracts/Dependencies/Ownable.sol
  line: 43
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner compares the caller with the owner, with no signature
  for:
  - action
  - evidence-2
  - justification
- id: unset
  call: '0x1a14c41537f3a507c28973b35683e543275f8b09'
  fn: serverAddress()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the server key is unset at the block
  for:
  - what
- id: counter
  call: '0x1a14c41537f3a507c28973b35683e543275f8b09'
  fn: getCurrentSaleID()(uint256)
  is: '0'
  says: no flash sale or auction has been created
  for:
  - what
- id: owner
  call: '0x1a14c41537f3a507c28973b35683e543275f8b09'
  fn: owner()(address)
  is: '0x81fc6f6e44a2313743bcaa060681d24597adbdfb'
  says: the owner is this account
  for:
  - action
  - justification
  - what
- id: ownerlive
  nonce: '0x81fc6f6e44a2313743bcaa060681d24597adbdfb'
  min: 648
  says: the owner account has sent 648 transactions and is live
  for:
  - action
  - justification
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
- who: r-1a14c415, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-125, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Sales721: purchase accepts a sale only when ECDSA recovers the stored serverAddress, with no
    ERC-1271 path; the owner (no code, nonce 648, an EIP-7702 delegation) replaces it with setServerAddress. At
    block 26,438,999 the server key is unset and no sale has ever been created, so the signed path is dormant; the
    owner can set a key and open sales. A key moving to real code would stop purchases: a migration notice, INFORMATIONAL,
    PQ-17 (was LOW). Holds no ETH; whose stays empty. No copies in the study''s tables. Refuter agreed; no corrections.'
- who: "reader-125"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: purchase requires ecrecover == serverAddress (Sales721.sol:414); onlyOwner setServerAddress (403-405); owner live with 7702 delegation, key unset and counter 0 read at block"
  claims: "53563a6d2435305a9bb70d557eee547443d42a80ff7b5a0a8301724ee9425eec"
related: []
---

## What happens

Sales721 sells NFTs in flash sales; each purchase needs a signature it recovers with ECDSA and compares with a stored server key. Here the key is unset and no sale exists yet; the owner can set the key. If the key's account takes real code, purchases stop; an EIP-7702 delegation keeps working.

## Evidence

- [purchase](https://etherscan.io/address/0x1a14c41537f3a507c28973b35683e543275f8b09#code) requires ecrecover of the signed hash to equal serverAddress.
- [setServerAddress](https://etherscan.io/address/0x1a14c41537f3a507c28973b35683e543275f8b09#code) lets the owner replace the server key at any time.

## Reviewer notes

### Mechanism

purchase (Sales721.sol, lines 413-478) first requires ecrecover(hash, v, r, s) == serverAddress (line 414), then loads the flash sale, which must exist (line 513), takes payment and moves the seller's NFTs to the buyer. serverAddress is a stored address that setServerAddress (lines 401-405, onlyOwner, Ownable line 43 compares msg.sender) replaces. At block 26,438,999 serverAddress() returns the zero address and getCurrentSaleID() returns 0, so no flash sale or auction has ever been created and the signed path is dormant. owner() is 0x81fc6f6e44a2313743bcaa060681d24597adbdfb, an account with an EIP-7702 delegation and nonce 648, so it is live and can set or replace the key by a direct call. Under EIP-8151 a server key whose account takes real code recovers nothing, purchases revert, and the owner must install a new key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a server key with code: purchase has none (line 414).
- Ruled out: the path is closed for good: no, the key is unset and no sale exists, but the live owner can set a key (setServerAddress) and whitelisted sellers can create sales.
- Ruled out: a fixed gas amount: the recovery is a plain Solidity ecrecover, which forwards the gas it needs.
- Ruled out: auctions: bid, settleAuction and cancelAuction use no signature, so they are unaffected.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
