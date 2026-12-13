---
id: bank-65fbae61-signed-shortcut-lost
format: 2
title: tBTC Bank balance owners whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: An owner loses only the signed way to approve, and only by moving its account to real code; direct
  calls still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x65fbae61ad2c8836ffbfb502a0da41b0789d9fc6'
  name: Bank
  code: verified
  code_url: https://etherscan.io/address/0x65fbae61ad2c8836ffbfb502a0da41b0789d9fc6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9f6e831c8f8939dc0c830c6e492e7cef4f9c2f5f'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 961
impact: liveness
action: Tell balance owners that permit stops once their account takes real code; approveBalance keeps working.
evidence_level: source
checks:
- id: name
  source: '0x65fbae61ad2c8836ffbfb502a0da41b0789d9fc6'
  file: contracts/bank/Bank.sol
  line: 31
  has: contract Bank is Ownable {
  says: the verified contract is named Bank
  for:
  - name
  - what
- id: domain
  source: '0x65fbae61ad2c8836ffbfb502a0da41b0789d9fc6'
  file: contracts/bank/Bank.sol
  line: 433
  has: keccak256(bytes("TBTC Bank")),
  says: the signing domain is TBTC Bank
  for:
  - what
- id: depositors
  source: '0x65fbae61ad2c8836ffbfb502a0da41b0789d9fc6'
  file: contracts/bank/Bank.sol
  lines:
  - 24
  - 28
  has: are updated for depositors who deposited their Bitcoin into the
  says: balances in the Bank belong to depositors of Bitcoin
  for:
  - whose
- id: permit-body
  source: '0x65fbae61ad2c8836ffbfb502a0da41b0789d9fc6'
  file: contracts/bank/Bank.sol
  line: 248
  has: function permit(
  says: permit is defined here
  for:
  - what
- id: recover
  source: '0x65fbae61ad2c8836ffbfb502a0da41b0789d9fc6'
  file: contracts/bank/Bank.sol
  line: 286
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x65fbae61ad2c8836ffbfb502a0da41b0789d9fc6'
  file: contracts/bank/Bank.sol
  lines:
  - 287
  - 291
  has: recoveredAddress != address(0) && recoveredAddress == owner,
  says: the recovered address must be the owner before the allowance is set
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x65fbae61ad2c8836ffbfb502a0da41b0789d9fc6'
  file: contracts/bank/Bank.sol
  lines:
  - 122
  - 128
  has: _approveBalance(msg.sender, spender, amount);
  says: approveBalance sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x65fbae61ad2c8836ffbfb502a0da41b0789d9fc6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x65fbae61ad2c8836ffbfb502a0da41b0789d9fc6'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: bridge
  call: '0x65fbae61ad2c8836ffbfb502a0da41b0789d9fc6'
  fn: bridge()(address)
  is: '0x5e4861a80B55f035D899f66772117F00FA0E8e7B'
  says: the Bank has a bridge set at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-65fbae61, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: tBTC Bank: permit ECDSA only, approveBalance direct. PQ-19 INFORMATIONAL. Refuter agreed.'
- who: "reader-58"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified tBTC Bank: permit requires ecrecover to return the owner, no 1271; approveBalance is direct. PQ-19 INFORMATIONAL fits."
  claims: "a52a84393715bae79b98be40486a1b555f28cb7d3a945012a017bf94670ddc03"
related: []
---

## What happens

The tBTC Bank lets a balance owner approve a spender with an ECDSA-signed permit or with a direct approveBalance call. An owner whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x65fbae61ad2c8836ffbfb502a0da41b0789d9fc6#code) recovers the signer with ECDSA and requires it to equal the owner; the code never asks the owner's account.
- [approveBalance](https://etherscan.io/address/0x65fbae61ad2c8836ffbfb502a0da41b0789d9fc6#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (Bank.sol, lines 248-292) checks the deadline, s and v, builds an EIP-712 digest in the 'TBTC Bank' domain, recovers the signer with ecrecover (line 286) and requires it to equal owner (lines 287-290) before setting the allowance. approveBalance (lines 122-128), increaseBalanceAllowance and approveBalanceAndCall set the caller's own allowance with no signature, and transferBalance moves the caller's own balance. No ERC-1271 selector is in the code. Under EIP-8151 the recovery returns no address for an owner whose account has real code, so its permits are refused; a delegated account still recovers. Nothing is locked.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: neither isValidSignature selector is in the code, and permit has no such branch (lines 248-292).
- Ruled out: another signed function: permit is the only function in Bank.sol that recovers a signature.
- Ruled out: an unused address: the contract is called in the last 90 days per the dossier, and its bridge is set at the block.
- Ruled out: a fixed gas amount for the recovery: permit uses Solidity's ecrecover, which forwards the gas it needs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
