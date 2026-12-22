---
id: unicloaksafe-ce29aaa9-rotate-signer-before-migrating
format: 2
title: UniCloak vault users must replace a guardian key before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a guardian's account takes real code; before that, the guardian can sign its own replacement.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xce29aaa94e746c9fe27de9653fcbd6d88b430c37'
  name: UniCloakSafe
  project: unicloak
  code: verified
  code_url: https://etherscan.io/address/0xce29aaa94e746c9fe27de9653fcbd6d88b430c37#code
  copies: 4
  family: 0cf25780aaa0e5bc7581d90a344ecf3f
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
action: Tell users with a guardian to replace it (setGuardian) or remove it before that guardian's account takes
  real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xce29aaa94e746c9fe27de9653fcbd6d88b430c37'
  file: UniCloakSafe.sol
  lines:
  - 1195
  - 1196
  has: address recovered = ecrecover(digest, v, r, s);
  says: the signer is recovered with ecrecover and must equal the expected guardian
  for:
  - evidence-1
  - justification
  - what
- id: checksig
  source: '0xce29aaa94e746c9fe27de9653fcbd6d88b430c37'
  file: UniCloakSafe.sol
  lines:
  - 1178
  - 1183
  has: _requireSig(guardian, hash, sig);
  says: when a user has a guardian, its signature is required
  for:
  - evidence-1
  - what
- id: withdraw-sig
  source: '0xce29aaa94e746c9fe27de9653fcbd6d88b430c37'
  file: UniCloakSafe.sol
  lines:
  - 1109
  - 1115
  has: _checkSig(msg.sender, keccak256(abi.encode(
  says: withdraw checks the guardian signature
  for:
  - what
- id: rotate
  source: '0xce29aaa94e746c9fe27de9653fcbd6d88b430c37'
  file: UniCloakSafe.sol
  lines:
  - 1147
  - 1158
  has: guardians[msg.sender] = newGuardian;
  says: setGuardian writes a new guardian for the caller
  for:
  - action
  - evidence-2
  - justification
- id: rotate-sig
  source: '0xce29aaa94e746c9fe27de9653fcbd6d88b430c37'
  file: UniCloakSafe.sol
  lines:
  - 1151
  - 1152
  has: _requireSig(current, keccak256(abi.encode(
  says: replacing an existing guardian requires the current guardian's signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove
  source: '0xce29aaa94e746c9fe27de9653fcbd6d88b430c37'
  file: UniCloakSafe.sol
  lines:
  - 1163
  - 1171
  has: _requireSig(current, keccak256(abi.encode(
  says: removing a guardian requires the current guardian's signature
  for:
  - action
  - what
- id: credit
  source: '0xce29aaa94e746c9fe27de9653fcbd6d88b430c37'
  file: UniCloakSafe.sol
  line: 1228
  has: balances[depositor][token] += actual;
  says: deposits are credited to the depositor's own balance
  for:
  - what
  - whose
- id: guardian-comment
  source: '0xce29aaa94e746c9fe27de9653fcbd6d88b430c37'
  file: UniCloakSafe.sol
  line: 1061
  has: Argon2id-derived address
  says: the guardian is an address derived from the user's password
  for:
  - action
  - what
- id: count
  call: '0xce29aaa94e746c9fe27de9653fcbd6d88b430c37'
  fn: guardianCount()(uint256)
  args: []
  is: '3'
  says: three users have a guardian set at the block
  for:
  - what
- id: team
  source: '0xce29aaa94e746c9fe27de9653fcbd6d88b430c37'
  file: UniCloakSafe.sol
  line: 1027
  has: '@author UniCloak Protocol'
  says: the verified source names UniCloak as its author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-ce29aaa9, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-148, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: UniCloakSafe guardian signatures are checked with ecrecover only; a guardian must
    be replaced before its account takes code. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-148"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "f9732103d4b1ce1d0d905048e1c2b91bdec4f8a388a47e1a48ffb383d8d541cf"
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the user loses its own balance; the user sends withdraw/setGuardian/removeGuardian itself (msg.sender, UniCloakSafe.sol:1109-1115, 1147-1155, 1163-1169) and calls its own password-derived guardian's wallet (UniCloakSafe.sol:1037-1039, 1061) first so that it vouches for the signature _requireSig checks (UniCloakSafe.sol:1195-1196)."
related: []
---

## What happens

The vault holds users' deposits; a user may set a password-derived guardian key that must sign withdrawals and transfers. Three accounts have a guardian set. If a guardian's account takes real code, its signatures fail and that user cannot withdraw or change it; an EIP-7702 delegation still works.

## Evidence

- [_requireSig](https://etherscan.io/address/0xce29aaa94e746c9fe27de9653fcbd6d88b430c37#code) recovers the signer with ecrecover and requires it to equal the stored guardian.
- [setGuardian](https://etherscan.io/address/0xce29aaa94e746c9fe27de9653fcbd6d88b430c37#code) replaces a guardian only with the current guardian's signature.

## Reviewer notes

### Mechanism

withdraw (lines 1109-1120) and internalTransfer (1125-1143) call _checkSig (1178-1184), which, when guardians[user] is set, calls _requireSig: ecrecover over an EIP-712 digest, required equal to the stored guardian (1195-1196). With no guardian, msg.sender alone suffices. setGuardian (1147-1160) sets a first guardian freely but replaces an existing one only with the current guardian's signature (1151-1155); removeGuardian (1163-1174) also needs that signature. Under EIP-8151 a guardian whose account has real code recovers to nothing, so withdraw, internalTransfer, setGuardian and removeGuardian all revert for that user. The guardian key is a password-derived address per the source comment (1061), so the user holds it. No owner or admin function moves balances; unlockCallback accepts only the PoolManager.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a guardian with code: _requireSig (1186-1197) uses ecrecover only.
- Ruled out: a direct path: with a guardian set, every function that moves a user's balance or changes the guardian goes through _requireSig; no owner or rescue function exists in the source.
- Ruled out: a break with nobody migrating: ecrecover is called through Solidity with all remaining gas, no fixed gas amount.
- Ruled out: holdings: the address holds 0 ETH; its ERC-6909 claim in the PoolManager for ETH, USDC, USDT and WETH is 0 at the block, and cumulative ETH deposits equal ETH withdrawals. Other tokens were not enumerated, so the card says nothing about what it holds.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
