---
id: noderegistry-b0c7aa4c-signed-shortcut-lost
format: 2
title: Holders moving to real code lose signed delegation of voting weight
status: confirmed
severity: INFORMATIONAL
justification: Only signed delegation stops, for holders whose accounts take real code; delegate by direct call
  stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb0c7aa4ca9fff4a48b184d8425eb5b6fa772d820'
  name: NodeRegistry
  code: verified
  code_url: https://etherscan.io/address/0xb0c7aa4ca9fff4a48b184d8425eb5b6fa772d820#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders that delegate by signature to call delegate directly once their accounts take real code.
evidence_level: source
checks:
- id: recover
  source: '0xb0c7aa4ca9fff4a48b184d8425eb5b6fa772d820'
  file: lib/openzeppelin-contracts/contracts/governance/utils/Votes.sol
  line: 155
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: expiry
  source: '0xb0c7aa4ca9fff4a48b184d8425eb5b6fa772d820'
  file: lib/openzeppelin-contracts/contracts/governance/utils/Votes.sol
  line: 152
  has: if (block.timestamp > expiry) {
  says: the signed path refuses a signature past its own expiry
  for:
  - what
- id: nonce
  source: '0xb0c7aa4ca9fff4a48b184d8425eb5b6fa772d820'
  file: lib/openzeppelin-contracts/contracts/governance/utils/Votes.sol
  line: 161
  has: _useCheckedNonce(signer, nonce);
  says: the signed path consumes the signer's nonce
  for:
  - what
- id: act
  source: '0xb0c7aa4ca9fff4a48b184d8425eb5b6fa772d820'
  file: lib/openzeppelin-contracts/contracts/governance/utils/Votes.sol
  lines:
  - 144
  - 163
  has: _delegate(signer, delegatee);
  says: delegateBySig ends by delegating the signer's weight; no other guard sits between its entry and this call
  for:
  - evidence-1
  - justification
  - what
- id: twin
  source: '0xb0c7aa4ca9fff4a48b184d8425eb5b6fa772d820'
  file: lib/openzeppelin-contracts/contracts/governance/utils/Votes.sol
  lines:
  - 136
  - 139
  has: _delegate(account, delegatee);
  says: delegate(address) does the same act for the caller, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: inherits
  source: '0xb0c7aa4ca9fff4a48b184d8425eb5b6fa772d820'
  file: src/NodeRegistry.sol
  line: 22
  has: contract NodeRegistry is Locker, Votes {
  says: NodeRegistry inherits Votes and its delegation functions
  for:
  - what
- id: weight
  source: '0xb0c7aa4ca9fff4a48b184d8425eb5b6fa772d820'
  file: src/NodeRegistry.sol
  lines:
  - 45
  - 48
  has: return _balances[account];
  says: an account's voting weight is its locked balance while it is not unlocking
  for:
  - what
- id: locked
  source: '0xb0c7aa4ca9fff4a48b184d8425eb5b6fa772d820'
  file: src/Locker.sol
  lines:
  - 62
  - 72
  has: _balances[target] = newBalance;
  says: lock takes the token from the caller and credits the target's locked balance
  for:
  - what
- id: code
  code: '0xb0c7aa4ca9fff4a48b184d8425eb5b6fa772d820'
  is: contract
  bytes: 9388
  says: the contract is deployed at the block
  for:
  - what
- id: sel-sig
  selector: '0xb0c7aa4ca9fff4a48b184d8425eb5b6fa772d820'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code exposes delegateBySig
  for:
  - evidence-1
  - what
- id: sel-delegate
  selector: '0xb0c7aa4ca9fff4a48b184d8425eb5b6fa772d820'
  fn: delegate(address)
  says: the deployed code exposes delegate
  for:
  - action
  - evidence-2
- id: no1271
  bytecode: '0xb0c7aa4ca9fff4a48b184d8425eb5b6fa772d820'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: no1271-shifted
  bytecode: '0xb0c7aa4ca9fff4a48b184d8425eb5b6fa772d820'
  has: 0b135d3f
  absent: true
  says: the ERC-1271 selector is absent in its shifted form too
  for:
  - evidence-1
  - what
- id: asset
  call: '0xb0c7aa4ca9fff4a48b184d8425eb5b6fa772d820'
  fn: asset()(address)
  args: []
  is: '0x236eb848c95b231299b4aa9f56c73d6893462720'
  says: the token locked here
  for:
  - what
- id: held
  call: '0x236eb848c95b231299b4aa9f56c73d6893462720'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb0c7aa4ca9fff4a48b184d8425eb5b6fa772d820'
  is: '11100000000000000000000'
  says: the registry holds locked tokens at the block
  for:
  - what
- id: supply
  call: '0xb0c7aa4ca9fff4a48b184d8425eb5b6fa772d820'
  fn: getPastTotalSupply(uint256)(uint256)
  args:
  - '26438998'
  is: '11100000000000000000000'
  says: voting weight is held by accounts with locked tokens, so the registry is in use
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b0c7aa4c, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): Holders moving to real code lose signed
    delegation of voting weight. The refuter agreed and the card check accepted.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig (Votes.sol 144-163: expiry 152, ECDSA.recover 155, nonce 161) beside delegate (136-139), inherited by NodeRegistry line 22; no 1271 bytes; no other card for this address"
  claims: "233f082cec61aa94a1b0e7746c9a27124045762d444049d76df955266ef65919"
related: []
---

## What happens

Accounts lock a token here and get voting weight to delegate by a direct call or by an ECDSA-signed message. The signed way is live: it checks only the signature's expiry and nonce. An account that takes real code loses it; the direct call still works, and an EIP-7702 delegation keeps signing.

## Evidence

- [delegateBySig](https://etherscan.io/address/0xb0c7aa4ca9fff4a48b184d8425eb5b6fa772d820#code) recovers the signer with ECDSA only and moves that account's delegation.
- [delegate](https://etherscan.io/address/0xb0c7aa4ca9fff4a48b184d8425eb5b6fa772d820#code) does the same act for the caller, with no signature.

## Reviewer notes

### Mechanism

delegateBySig (OpenZeppelin Votes.sol, lines 144-163, inherited by NodeRegistry at NodeRegistry.sol line 22) reverts past the signed expiry (line 152), recovers the signer with ECDSA.recover (line 155), consumes the signer's nonce (line 161) and calls _delegate(signer, delegatee) (line 162). delegate(address) (lines 136-139) calls the same _delegate for msg.sender. The weight delegated is the account's locked balance while it is not unlocking (NodeRegistry.sol lines 45-48), credited by lock (Locker.sol lines 62-77). No guard on the signed path is contract state: no pause, owner, window or cap; only the signature's own expiry and the signer's nonce.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with real code: delegateBySig calls ECDSA.recover only (line 155), and the runtime code holds neither 0x1626ba7e nor 0x0b135d3f.
- Ruled out: a lost right: delegate(address) does the same act for the caller (lines 136-139), so this is a signed shortcut, not a stored signer or an only exit; lock, unlock, relock and withdraw take no signature (Locker.sol lines 62-122).
- Ruled out: a proxy or an implementation used elsewhere: the address holds its own code and state, set by its constructor (NodeRegistry.sol line 23); it has no initializer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
