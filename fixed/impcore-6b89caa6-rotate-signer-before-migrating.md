---
id: impcore-6b89caa6-rotate-signer-before-migrating
format: 2
title: Token payouts stop if the owner's key account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code; the owner can hand ownership to a new key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6b89caa6276b83c2755baf2f41acafec4b07d9aa'
  name: ImpCore
  code: verified
  code_url: https://etherscan.io/address/0x6b89caa6276b83c2755baf2f41acafec4b07d9aa#code
  copies: 4
  family: cfd144e8afa6dd7b059654c6114440b4
  admin: '0x6e83d1bba29a66fef2ed82dc46b486b46c70f29c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer ownership with transferOwnership to a new key before moving the owner's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x6b89caa6276b83c2755baf2f41acafec4b07d9aa'
  file: ImpToken.sol
  line: 72
  has: return ecrecover(hash, v, r, s);
  says: the payout signature is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: match
  source: '0x6b89caa6276b83c2755baf2f41acafec4b07d9aa'
  file: ImpToken.sol
  line: 391
  has: require(addressRecovered == owner);
  says: the recovered address must be the owner
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0x6b89caa6276b83c2755baf2f41acafec4b07d9aa'
  file: ImpToken.sol
  line: 394
  has: require(token.transfer(msg.sender, tokenAmount));
  says: withdraw pays the caller tokens
  for:
  - what
- id: rotate
  source: '0x6b89caa6276b83c2755baf2f41acafec4b07d9aa'
  file: ImpToken.sol
  lines:
  - 113
  - 116
  has: owner = newOwner;
  says: the owner can set a new owner
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x6b89caa6276b83c2755baf2f41acafec4b07d9aa'
  fn: owner()(address)
  is: '0x6e83d1bba29a66fef2ed82dc46b486b46c70f29c'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0x6e83d1bba29a66fef2ed82dc46b486b46c70f29c'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
- id: tokenname
  call: '0x48ff53777f747cfb694101222a944de070c15d36'
  fn: name()(string)
  is: Ether Kingdoms Token
  says: the token paid out
  for:
  - what
- id: token
  call: '0x6b89caa6276b83c2755baf2f41acafec4b07d9aa'
  fn: token()(address)
  is: '0x48ff53777f747cfb694101222a944de070c15d36'
  says: the token this contract pays
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6b89caa6, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the contract is dormant (no call in 90 days; the study''s last recovery is at block 12,752,965,
    mid-2021) while its live owner could restart payouts; REFUTER.md says such a notice states the dormancy, and
    the card does not'
- who: reader-33, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ImpCore, Ether Kingdoms (verified on Blockscout): withdraw pays out the token only on a payout
    signed by the owner, a key account with no code, which can hand ownership to a new key with transferOwnership
    first; no ERC-1271. Not PQ-15: the owner can void unredeemed payouts without migrating. Re-rated from LOW to
    INFORMATIONAL PQ-17; a candidate with whose tokens it holds left open. The refuter''s objection (say it is dormant)
    is not taken: no check on the card''s block backs dormancy without a wide log read.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run ok and back the card: withdraw pays tokens only against an ecrecover signature equal to the stored owner, an EOA that can rotate with transferOwnership, so PQ-17 INFORMATIONAL with liveness and the rotate action fits. The open question on vouchers users already hold keeps the card a candidate, as the rules require."
  claims: "d6d97b34e6c1231e9a81417d423ff0740c10df40322d75c68bfabe6e5e60d9b9"
related: []
---

## What happens

This contract pays Ether Kingdoms Tokens to a caller only when the caller shows a payout signed with ECDSA by the contract's owner. If the owner's account takes real code, its signatures stop recovering and payouts stop; an EIP-7702 delegation keeps working.

## Evidence

- [withdraw](https://eth.blockscout.com/address/0x6b89caa6276b83c2755baf2f41acafec4b07d9aa?tab=contract) recovers the signer with ecrecover and requires it to be the owner.
- The [owner](https://etherscan.io/address/0x6e83d1bba29a66fef2ed82dc46b486b46c70f29c) is an account without code, and can replace itself with transferOwnership.

## Reviewer notes

### Mechanism

withdraw(tokenAmount, signedData) hashes (msg.sender, tokenAmount, nonce), recovers the signer through the ECRecovery library (ecrecover with all gas, eth_sign prefix), requires it to equal owner, then transfers tokenAmount of the token to msg.sender. Ownable.transferOwnership (onlyOwner) sets a new owner. No owner-side direct payout function exists: the owner's only role here is signing. At the block the owner is an EOA (nonce 89) and the contract holds 51,637,076,911,043 raw units (7 decimals) of Ether Kingdoms Token.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path: withdraw compares only the ecrecover result with owner (line 391).
- Ruled out: a fixed gas amount: ecrecover is called through Solidity with all gas (line 72).
- Ruled out: a direct path for the same act: the contract has no function that pays tokens without the owner's signature.
- Ruled out: address not in use: it has its own owner and token state; it is called directly, not through proxies.

### Questions

- Do users hold unredeemed payout signatures they earned in a way they cannot undo? If so this could be a rated recheck finding; the last recovery the study saw is at block 12,752,965 and nobody called the address in the 90 days to the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
