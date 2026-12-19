---
id: contract-3b63395f-rotate-signer-before-migrating
format: 2
title: Activity claims stop if the stored signer's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code, and the owner can set a new signer key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3b63395f55c7272cbe9bff920061a55c7f3045e7'
  code: bytecode
  code_url: https://etherscan.io/address/0x3b63395f55c7272cbe9bff920061a55c7f3045e7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x85ad014af2cb96a3d1a2048014012a53b4d4814c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 29
impact: liveness
action: Set a new signer key with the owner's setter before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: rec
  bytecode: '0x3b63395f55c7272cbe9bff920061a55c7f3045e7'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) forwarding all remaining gas
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x3b63395f55c7272cbe9bff920061a55c7f3045e7'
  has: 6003546001600160a01b039081169116036108c357
  says: the recovered address is compared with the address in storage slot 3, and a mismatch jumps to a revert
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x3b63395f55c7272cbe9bff920061a55c7f3045e7'
  data: '0xd80afc6c'
  is: '0x0000000000000000000000009d1d3206d215a8b562cbe944c209900acf788d88'
  says: the stored signer at the block is 0x9d1d...8d88
  for:
  - evidence-1
  - what
- id: signercode
  code: '0x9d1d3206d215a8b562cbe944c209900acf788d88'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: setter
  bytecode: '0x3b63395f55c7272cbe9bff920061a55c7f3045e7'
  has: 60035490806bffffffffffffffffffffffff60a01b831617600355
  says: selector 0x743e9995 writes a new address into the signer slot 3
  for:
  - action
  - evidence-1
  - justification
  - what
- id: onlyowner
  call: '0x3b63395f55c7272cbe9bff920061a55c7f3045e7'
  data: '0x743e9995000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x118cdaa7'
  says: a caller that is not the owner cannot set the signer (OwnableUnauthorizedAccount)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0x3b63395f55c7272cbe9bff920061a55c7f3045e7'
  fn: owner()(address)
  is: '0x85ad014af2cb96a3d1a2048014012a53b4d4814c'
  says: the owner that can set the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ownercode
  nonce: '0x85ad014af2cb96a3d1a2048014012a53b4d4814c'
  min: 14
  says: the owner is a live account that has sent transactions
  for:
  - action
- id: no1271
  bytecode: '0x3b63395f55c7272cbe9bff920061a55c7f3045e7'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the code
  for:
  - notes
- id: no1271oz
  bytecode: '0x3b63395f55c7272cbe9bff920061a55c7f3045e7'
  has: 0b135d3f
  absent: true
  says: no shifted ERC-1271 selector in the code
  for:
  - notes
- id: uses
  storage: '0xbafbc1b6914d53dec3c1e712b145c1730208a51e'
  slot: 2
  is: '0x0000000000000000000000003b63395f55c7272cbe9bff920061a55c7f3045e7'
  says: the paying contract keeps this verifier's address in its storage
  for:
  - evidence-2
  - what
- id: tx
  tx: '0x4b039a1896e2573d62ff49ecc7240bf8dc2a1d451dfe463d4db203f0b4da118b'
  to: '0xbafbc1b6914d53dec3c1e712b145c1730208a51e'
  ok: true
  says: a claim sent to the paying contract succeeded
  for:
  - evidence-2
- id: claimlog
  logs: '0x3b63395f55c7272cbe9bff920061a55c7f3045e7'
  topic: '0xbbbbed87c65ba95ba194fcd65ba38507e3ad90bf636a4b1a5ea7f41b8950cbef'
  from: 26314836
  to: 26314836
  has: 93e21001370ebfc72e5f3e8c8a8338fb7c6907bc
  says: in that block the verifier emitted its nonce event for the claimer
  for:
  - evidence-2
  - what
- id: paid
  logs: '0xf31698ddad0d11160fe85c500397a470cd3d492e'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x000000000000000000000000bafbc1b6914d53dec3c1e712b145c1730208a51e'
  - '0x00000000000000000000000093e21001370ebfc72e5f3e8c8a8338fb7c6907bc'
  from: 26314836
  to: 26314836
  min: 1
  says: in that block the paying contract transferred WEXO to the claimer
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3b63395f, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-74, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified TokenLockrActivityVerifier (bytecode evidence, candidate): activity claims are accepted
    only when ECDSA-signed by the signer in slot 3 (an account with no code). There is no ERC-1271 or code-size
    path, and all gas is forwarded. The owner (no code, 14 transactions) can replace the signer through the owner-only
    setter 0x743e9995. Migration notice under PQ-17, INFORMATIONAL (re-rated from the study''s LOW). The verifier
    holds nothing; the caller 0xbafb...a51e stores its address and holds WEXO. The claim deadline and the owner''s
    setter let the team cancel claims without migrating, so it is not a later re-check. The refuter agreed on every
    part; no corrections.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode checks show ecrecover compared with slot-3 signer, owner-only setter (reverts 0x118cdaa7 for others), live EOA owner; caller stores verifier and paid WEXO in tx 0x4b03"
  claims: "32ef51483ec65a9fc2a1913d22cce7ffd035c859893b6c416f1313ba6d99188b"
related: []
---

## What happens

This verifier accepts an activity claim only with an ECDSA signature from one stored signer key; the contract that pays out WEXO for these claims calls it. If the signer's account takes real code, claims revert until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- The [bytecode](https://etherscan.io/address/0x3b63395f55c7272cbe9bff920061a55c7f3045e7#code) compares the recovered address with the stored signer and reverts on a mismatch; only the owner can replace it.
- In [this claim](https://etherscan.io/tx/0x4b039a1896e2573d62ff49ecc7240bf8dc2a1d451dfe463d4db203f0b4da118b) the verifier used a nonce and the calling contract, which stores its address, paid the claimer WEXO.

## Reviewer notes

### Mechanism

Unverified code; EIP-712 domain TokenLockrActivityVerifier version 1.0. Selectors 0x3ac41749 and 0xfe0741a7 build an EIP-712 digest that includes a per-account nonce, recover it with the ecrecover precompile (STATICCALL to 0x01 forwarding all gas, OpenZeppelin tryRecover shape), then compare the result with storage slot 3 (getter 0xd80afc6c, 0x9d1d...8d88 at the block). On a mismatch it reverts with 0x0dbe6fc0. On a match it increments the nonce and emits event 0xbbbbed87. Selector 0x743e9995 is owner-only (slot 2 compared with CALLER, else OwnableUnauthorizedAccount) and writes a new non-zero address to slot 3. The owner is 0x85ad...814c, an account with no code and nonce 14. The caller 0xbafb...a51e is an immutable forwarder to 0xde3a...7169; it keeps this verifier in its slot 2, and in tx 0x4b03... it transferred WEXO to the claimer right after this verifier's nonce event.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: neither 0x1626ba7e nor its shifted form 0b135d3f is in the code.
- Ruled out: a fixed gas amount: the recovery forwards all remaining gas (PUSH1 0x01 GAS STATICCALL), so nothing breaks under EIP-8151 with nobody migrating; the family has no replays.
- Ruled out: an unset or code-holding key: the signer is set to 0x9d1d...8d88, which has no code and has sent 4 transactions; the owner has no code and has sent 14.
- Ruled out: an unused address: 29 calls in the 90 days to the block, the latest on 2026-10-31, through 0xbafb...a51e.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
