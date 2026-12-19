---
id: simplemultisig-ed2e7178-wallets-fixed-signers
format: 2
title: Two-of-three wallet with fixed owners stops if two move to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if owners move to real code; the owner list is fixed, so nothing can replace a key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xed2e71780da57d57fe711ab80446439a25485cf4'
  name: SimpleMultiSig
  code: verified
  code_url: https://etherscan.io/address/0xed2e71780da57d57fe711ab80446439a25485cf4#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a second owner moves its account to real code, have two owners sign anything still needed to a wallet
  whose owners can change.
evidence_level: source
checks:
- id: recover
  source: '0xed2e71780da57d57fe711ab80446439a25485cf4'
  file: SimpleMultiSig.sol
  lines:
  - 57
  - 58
  has: require(recovered > lastAdd && isOwner[recovered]);
  says: each signature is recovered with ecrecover and must be an owner
  for:
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0xed2e71780da57d57fe711ab80446439a25485cf4'
  file: SimpleMultiSig.sol
  lines:
  - 25
  - 34
  has: ownersArr = owners_;
  says: the owners are set only in the constructor
  for:
  - evidence-1
  - justification
  - what
- id: exec
  source: '0xed2e71780da57d57fe711ab80446439a25485cf4'
  file: SimpleMultiSig.sol
  line: 47
  has: function execute(
  says: execute is the wallet's only function that moves value
  for:
  - action
- id: thr
  call: '0xed2e71780da57d57fe711ab80446439a25485cf4'
  fn: threshold()(uint256)
  is: 2
  says: two owner signatures are needed
  for:
  - action
  - justification
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xed2e71780da57d57fe711ab80446439a25485cf4'
  is: 0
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
- who: r-ed2e7178, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-20, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Verified SimpleMultiSig, 2 of 3 owners fixed in the constructor with no setter, no ERC-1271 path,
    recovery not on fixed gas: nothing breaks unless owners move their accounts to real code. Re-rated from HIGH
    to INFORMATIONAL PQ-17; holds 0 ETH. The refuter agreed.'
- who: "reader-20"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute recovers via ecrecover and requires isOwner (SimpleMultiSig.sol:57-58); owners and threshold set only in the constructor, no other function; threshold 2, balance 0 on node"
  claims: "8b04bf981094561a1034d82a479786aa2c4c2e8e52844b00bdcfbad23de8442b"
related: []
---

## What happens

This multisig runs a call only when two of its three owners sign it with ECDSA; the owner list is set once at deployment. An owner whose account takes real code stops counting; an EIP-7702 delegation keeps working. It holds no ETH now.

## Evidence

- [execute](https://etherscan.io/address/0xed2e71780da57d57fe711ab80446439a25485cf4#code) recovers each signature with ecrecover and requires an owner from the list fixed in the constructor.

## Reviewer notes

### Mechanism

execute (lines 47-70) requires exactly threshold signatures, recovers each with ecrecover over an EIP-712 hash, requires each recovered address to be ascending and in isOwner, then calls the destination. isOwner, ownersArr and threshold are written only in the constructor (lines 25-43); the contract has no other function besides the payable fallback. The caller (executor) does not count as a signer. Threshold is 2 of 3 owners; nonce is 3.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an owner setter or ERC-1271 path: the source has neither (lines 17-78).
- Ruled out: a proxy: the tool found no DELEGATECALL and no proxy slots.
- Ruled out: a fixed gas amount: ecrecover is called as a Solidity builtin, which forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
