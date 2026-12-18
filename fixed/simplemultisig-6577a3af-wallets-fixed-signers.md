---
id: simplemultisig-6577a3af-wallets-fixed-signers
format: 2
title: Unused wallet with three fixed owners locks its ETH if two move to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if owners move to real code; two owners can first sign the ETH out to another wallet.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6577a3af5e29d9a08f7b754d75453d4f6a87e664'
  name: SimpleMultiSig
  code: verified
  code_url: https://etherscan.io/address/0x6577a3af5e29d9a08f7b754d75453d4f6a87e664#code
  copies: 11
  family: 17da11332b2149830ead5d7e5bfba69a
  upgradeable: 'no'
value:
  usd: 80
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Before a second owner moves its account to real code, have two owners sign a transfer of the 0.044 ETH to
  a wallet whose owners can change.
evidence_level: source
checks:
- id: set
  source: '0x6577a3af5e29d9a08f7b754d75453d4f6a87e664'
  file: SimpleMultiSig.sol
  line: 19
  has: ownersArr = owners_;
  says: owners are stored only in the constructor
  for:
  - what
- id: len
  source: '0x6577a3af5e29d9a08f7b754d75453d4f6a87e664'
  file: SimpleMultiSig.sol
  line: 25
  has: require(sigR.length == threshold);
  says: execute needs exactly threshold signatures
  for:
  - what
- id: rec
  source: '0x6577a3af5e29d9a08f7b754d75453d4f6a87e664'
  file: SimpleMultiSig.sol
  lines:
  - 33
  - 34
  has: require(recovered > lastAdd && isOwner[recovered]);
  says: each signature is recovered with ecrecover and must be a distinct owner
  for:
  - evidence-1
  - justification
  - what
- id: thr
  call: '0x6577a3af5e29d9a08f7b754d75453d4f6a87e664'
  fn: threshold()(uint256)
  is: 2
  says: two owner signatures are needed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: nonce
  call: '0x6577a3af5e29d9a08f7b754d75453d4f6a87e664'
  fn: nonce()(uint256)
  is: 0
  says: no execute has ever run
  for:
  - what
- id: o0
  call: '0x6577a3af5e29d9a08f7b754d75453d4f6a87e664'
  fn: ownersArr(uint256)(address)
  args:
  - 0
  is: '0x33f470ab13f868e324dcdd37f20d6636f62e71b7'
  says: owner 0
  for:
  - action
  - what
- id: o1
  call: '0x6577a3af5e29d9a08f7b754d75453d4f6a87e664'
  fn: ownersArr(uint256)(address)
  args:
  - 1
  is: '0x423dad5d31c8655ba3aca59efd9bdb6a25d0ab7d'
  says: owner 1
  for:
  - action
  - what
- id: o2
  call: '0x6577a3af5e29d9a08f7b754d75453d4f6a87e664'
  fn: ownersArr(uint256)(address)
  args:
  - 2
  is: '0xc7db6954e0ea777a06d1787ed11274da9b4005d9'
  says: owner 2
  for:
  - action
  - what
- id: o3
  call: '0x6577a3af5e29d9a08f7b754d75453d4f6a87e664'
  fn: ownersArr(uint256)(address)
  args:
  - 3
  reverts: true
  says: there is no fourth owner
  for:
  - what
- id: c0
  code: '0x33f470ab13f868e324dcdd37f20d6636f62e71b7'
  is: empty
  says: owner 0 has no code
  for:
  - action
  - justification
- id: c1
  code: '0x423dad5d31c8655ba3aca59efd9bdb6a25d0ab7d'
  is: empty
  says: owner 1 has no code
  for:
  - action
  - justification
- id: c2
  code: '0xc7db6954e0ea777a06d1787ed11274da9b4005d9'
  is: empty
  says: owner 2 has no code
  for:
  - action
  - justification
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6577a3af5e29d9a08f7b754d75453d4f6a87e664'
  is: '44413700000000000'
  says: the wallet holds 0.044 ETH
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-6577a3af, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SimpleMultiSig (0.044 ETH, never executed, nonce 0): 2 of 3 fixed owners sign with ECDSA; no
    setter. Locks once two owners take real code. Re-rated HIGH to INFORMATIONAL, PQ-17. Refuter agreed with no
    objection.'
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose; execute (SimpleMultiSig.sol:24-41) is open to any caller, so an owner or a helper contract they use sends the transaction, calls each migrated owner's wallet first to vouch, then calls execute; the payout is a call with all gas (line 47)."
related: []
---

## What happens

This wallet pays out only when two of its three fixed owners sign with ECDSA; the caller never counts. It has never paid out. An owner whose account takes real code can no longer sign; a delegation still works. Once two owners take real code, the 0.044 ETH is locked.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x6577a3af5e29d9a08f7b754d75453d4f6a87e664#code) recovers each signature with ecrecover and requires owners in increasing order, two in all.

## Reviewer notes

### Mechanism

SimpleMultiSig (solc 0.4). The constructor (lines 10-21) stores the owners in isOwner and ownersArr and the threshold. execute (line 24) requires exactly threshold signatures (line 25), hashes the ERC-191 transaction with the nonce, and for each signature calls ecrecover (line 33), requiring the recovered address to exceed the previous one and be an owner (line 34). It then increments the nonce and calls the destination. The only other function is the payable fallback; nothing writes owners or threshold after deployment, and there is no ERC-1271 path or delegatecall.

### Checks

- Header facts: this address alone, at block 26,438,999; 11 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: the source never calls isValidSignature.
- Ruled out: a direct path for an owner: execute never checks msg.sender.
- Ruled out: a way to replace owners: only the constructor writes them; execute and the fallback are the only functions.
- Ruled out: owners already with code: all three owners are empty accounts at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
