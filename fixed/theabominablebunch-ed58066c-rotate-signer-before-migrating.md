---
id: theabominablebunch-ed58066c-rotate-signer-before-migrating
format: 2
title: 'TheAbominableBunch: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The whitelist phase is off. If the owner turns it on, a signer with real code breaks it; it can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xed58066c15bb1d5d6586bc19733a5e678c5f6e4b'
  name: TheAbominableBunch
  code: verified
  code_url: https://etherscan.io/address/0xed58066c15bb1d5d6586bc19733a5e678c5f6e4b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x20c8e2d1ed72564cfac4809e6f254d4e690e85fb'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Replace the signer with setWhitelistSigningAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xed58066c15bb1d5d6586bc19733a5e678c5f6e4b'
  file: contracts/common/EIP712Whitelisting.sol
  line: 56
  has: return digest.recover(signature) == whitelistSigningKey;
  says: checkWhitelist recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xed58066c15bb1d5d6586bc19733a5e678c5f6e4b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xed58066c15bb1d5d6586bc19733a5e678c5f6e4b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xed58066c15bb1d5d6586bc19733a5e678c5f6e4b'
  file: contracts/common/EIP712Whitelisting.sol
  line: 40
  has: function setWhitelistSigningAddress
  says: setWhitelistSigningAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x20c8e2d1ed72564cfac4809e6f254d4e690e85fb'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: dormant-condition
  source: '0xed58066c15bb1d5d6586bc19733a5e678c5f6e4b'
  file: 'contracts/TheAbominableBunch.sol'
  line: 82
  has: 'require(isWhiteList, "Is in public mode");'
  says: 'purchaseWhiteList runs only in the whitelist phase'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: dormant-wl
  call: '0xed58066c15bb1d5d6586bc19733a5e678c5f6e4b'
  fn: 'isWhiteList()(bool)'
  is: 'false'
  says: 'The whitelist phase is off at the block'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: dormant-paused
  call: '0xed58066c15bb1d5d6586bc19733a5e678c5f6e4b'
  fn: 'isPaused()(bool)'
  is: 'false'
  says: 'Minting is not paused'
  for:
  - evidence-3
  - notes
- id: dormant-public
  source: '0xed58066c15bb1d5d6586bc19733a5e678c5f6e4b'
  file: 'contracts/TheAbominableBunch.sol'
  line: 98
  has: 'require(!isWhiteList, "Not in public mode");'
  says: 'purchasePublic runs in the public phase'
  for:
  - what
  - notes
- id: dormant-wl-cost
  source: '0xed58066c15bb1d5d6586bc19733a5e678c5f6e4b'
  file: 'contracts/TheAbominableBunch.sol'
  line: 33
  has: 'uint256 public constant WHITELIST_COST = 0.065 ether;'
  says: 'The whitelist price is 0.065 ETH'
  for:
  - what
- id: dormant-public-cost
  source: '0xed58066c15bb1d5d6586bc19733a5e678c5f6e4b'
  file: 'contracts/TheAbominableBunch.sol'
  line: 34
  has: 'uint256 public constant PUBLIC_COST = 0.09 ether;'
  says: 'The public price is 0.09 ETH'
  for:
  - what
- id: dormant-setter
  source: '0xed58066c15bb1d5d6586bc19733a5e678c5f6e4b'
  file: 'contracts/TheAbominableBunch.sol'
  line: 322
  has: 'function setIsWhiteList(bool _state) external onlyOwner {'
  says: 'The owner can turn the whitelist phase on'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: dormant-owner
  call: '0xed58066c15bb1d5d6586bc19733a5e678c5f6e4b'
  fn: 'owner()(address)'
  is: '0x20c8e2d1ed72564cfac4809e6f254d4e690e85fb'
  says: 'The owner can reopen the path and replace the signer'
  for:
  - what
  - action
  - evidence-3
  - notes
- id: dormant-owner-code
  code: '0x20c8e2d1ed72564cfac4809e6f254d4e690e85fb'
  is: 'empty'
  says: 'The owner has no code'
  for:
  - evidence-3
  - notes
- id: dormant-owner-nonce
  nonce: '0x20c8e2d1ed72564cfac4809e6f254d4e690e85fb'
  min: 1
  says: 'The owner has sent transactions by the block'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isWhiteList false; owner setIsWhiteList reopens; recover vs whitelistSigningKey, setter; public path is at another price; checks ok"
  claims: "837f2e99af9717822eb443a2ffd6e08525d4910974b58f95dbde2fd8c883078f"
related: []
---

## What happens

TheAbominableBunch's purchaseWhiteList is dormant: the contract is in its public phase, paying 0.09 ETH instead of the whitelist's 0.065 ETH. The owner can switch back; whitelist purchases then need the stored signer's ECDSA signature and fail if that signer takes real code.

## Evidence

- [purchaseWhiteList](https://etherscan.io/address/0xed58066c15bb1d5d6586bc19733a5e678c5f6e4b#code) runs only in the whitelist phase, then checks an ECDSA signature against the stored signer.
- [setIsWhiteList and setWhitelistSigningAddress](https://etherscan.io/address/0xed58066c15bb1d5d6586bc19733a5e678c5f6e4b#code) switch the phase and replace the signer; only the owner can call them.
- The whitelist phase is off and minting is unpaused; the owner is [0x20c8…85fb](https://etherscan.io/address/0x20c8e2d1ed72564cfac4809e6f254d4e690e85fb), an account without code.

## Reviewer notes

### Mechanism

checkWhitelist (contracts/common/EIP712Whitelisting.sol, line 44) recovers a signer on line 56 and tests it on line 56 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setWhitelistSigningAddress (contracts/common/EIP712Whitelisting.sol, line 40) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isWhiteList is false, so purchaseWhiteList fails at line 82; buyers can use purchasePublic (line 98) at 0.09 ETH, other terms than the 0.065 ETH whitelist. The owner, an account without code that has sent transactions, can switch back with setIsWhiteList (line 322); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the public phase that holds purchaseWhiteList and the owner's setIsWhiteList that reopens it; migration notice and rating stand.
