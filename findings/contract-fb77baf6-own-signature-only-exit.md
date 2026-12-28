---
id: contract-fb77baf6-own-signature-only-exit
format: 2
title: ETH here cannot be paid out once the named user's account has real code
status: confirmed
severity: CRITICAL
justification: "The user's signature releases ETH to it and a fixed address; real code locks both, and no update exists."
category: migration-notice
pattern: PQ-16
study: ecrecover-caller-census
as_of: 2026-12-18
block: 26660000
contract:
  address: '0xfb77baf6387594715de8e8b61ce881d72f1ee7cb'
  name: null
  project: null
  label: null
  code: decompiled
  code_url: code/574343b84b3760ab4bc32028856f2938486f2740d187b3aafb3de4290f486a8d.sol
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: null
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: Tell users to have the ETH paid out before their account takes real code, or to use an account that stays a key account.
evidence_level: bytecode
sources:
- study: ecrecover-caller-census
  who: parithosh:01a257b2-46d3, Claude
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a16b-635e-72fc-9f9d-0e33f6d13ac8, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The relayer's real call with the user's signature passes the check one block before it was sent and fails with one digit changed; only the relayer can send and no other way pays the ETH out."
  claims: "95c33c4be3cc9adf368a5825bd3a25f67ebfcdb71605ac00f6cdc8fd35e62eee"
- who: "skylenet:T-01a2acf2-dc05-7404-b5dc-b5f2dac32128, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at the block; the card's claims hold."
  claims: "11823367c3bb1c3cd40372c23b86162464cf47e3408bcfe4c55ce4c9bfe500c0"
related: []
unfixed: no-vouch
checks:
- id: other-key
  call: '0xfb77baf6387594715de8e8b61ce881d72f1ee7cb'
  data: '0x4b8a04b600000000000000000000000063ed62e2922f340ab3924a0bd64600aae605ed6f00000000000000000000000000000000000000000000000000005af3107a4000000000000000000000000000000000000000000000000000000000007735940000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041e1066007d71c7b99fea997f5ef180dbb26fad315ff52452492a0b76cd4454f852bc05e0fd7a45816830caf8bf6e93d4f411381348a00ca4ea2b90cb4a6efb2b91b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: bad sig
  from: '0xb64a53def402e93b7faa484f0a65d0a40a8be2b4'
  says: the relayer's payout signed by another key than the user is refused
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: user-key
  call: '0xfb77baf6387594715de8e8b61ce881d72f1ee7cb'
  data: '0x4b8a04b600000000000000000000000063ed62e2922f340ab3924a0bd64600aae605ed6f00000000000000000000000000000000000000000000000000005af3107a4000000000000000000000000000000000000000000000000000000000007735940000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041df10b1d5652fef98a8cef8da17779582295209f30527b7317c6e2c39f926e0567e3ae2b2fa8cd8a34ede7f0c2a72ee45d2361f195e9288cb9708c3715b4c920d1b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: pull failed
  from: '0xb64a53def402e93b7faa484f0a65d0a40a8be2b4'
  says: with the user's own signature the call gets past the check and stops only because the contract is empty
  for:
  - what
  - evidence-1
  - notes
- id: user-sends
  call: '0xfb77baf6387594715de8e8b61ce881d72f1ee7cb'
  data: '0x4b8a04b600000000000000000000000063ed62e2922f340ab3924a0bd64600aae605ed6f00000000000000000000000000000000000000000000000000005af3107a4000000000000000000000000000000000000000000000000000000000007735940000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041df10b1d5652fef98a8cef8da17779582295209f30527b7317c6e2c39f926e0567e3ae2b2fa8cd8a34ede7f0c2a72ee45d2361f195e9288cb9708c3715b4c920d1b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: only relayer
  from: '0x63ed62e2922f340ab3924a0bd64600aae605ed6f'
  says: the user cannot send the call itself
  for:
  - what
  - evidence-2
  - justification
  - notes
  - action
- id: constant
  bytecode: '0xfb77baf6387594715de8e8b61ce881d72f1ee7cb'
  has: b64a53def402e93b7faa484f0a65d0a40a8be2b4
  says: the relayer is written into the code
  for:
  - evidence-2
  - notes
- id: no-1271
  bytecode: '0xfb77baf6387594715de8e8b61ce881d72f1ee7cb'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer for an ERC-1271 answer
  for:
  - justification
  - notes
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch for its signature
  for:
  - what
  - justification
- id: real
  call: '0xfb77baf6387594715de8e8b61ce881d72f1ee7cb'
  data: '0x4b8a04b6000000000000000000000000b64a53def402e93b7faa484f0a65d0a40a8be2b40000000000000000000000000000000000000000000000000001c6bf52634000000000000000000000000000000000000000000000000000000000006b0e3a130000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000004141f3fa7e280ba982373eb28be867cb67e7781e637f3cfd21ed6540095e1aca1e6b4ff5f7a310ef0700e71dd618c7f62072a21a0c330da34a6c63432c28f291241b00000000000000000000000000000000000000000000000000000000000000'
  at: 26532426
  from: '0xb64a53def402e93b7faa484f0a65d0a40a8be2b4'
  reverts_with: pull failed
  says: the relayer's real call with the user's signature passes the check in the block before it was sent and stops because the contract is empty
  for:
  - what
  - evidence-1
  - notes
- id: changed
  call: '0xfb77baf6387594715de8e8b61ce881d72f1ee7cb'
  data: '0x4b8a04b6000000000000000000000000b64a53def402e93b7faa484f0a65d0a40a8be2b40000000000000000000000000000000000000000000000000001c6bf52634000000000000000000000000000000000000000000000000000000000006b0e3a130000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000004141f3fa7e280ba982373eb280e867cb67e7781e637f3cfd21ed6540095e1aca1e6b4ff5f7a310ef0700e71dd618c7f62072a21a0c330da34a6c63432c28f291241b00000000000000000000000000000000000000000000000000000000000000'
  at: 26532426
  from: '0xb64a53def402e93b7faa484f0a65d0a40a8be2b4'
  reverts_with: bad sig
  says: the same call with one digit of the user's signature changed is refused
  for:
  - what
  - evidence-1
  - justification
  - notes
---

## What happens

This contract pays ETH to a user, and what is left to a fixed address, on the user's signature, which one relayer can submit. If the user's account takes real code, the signature is refused, the user cannot vouch in the relayer's call, and the ETH locks, so the user and the fixed address lose it.

## Evidence

- The [contract](https://etherscan.io/address/0xfb77baf6387594715de8e8b61ce881d72f1ee7cb#code) refuses a payout that another key signed, and gets past that check with the user's key; run as calls at the block.
- The [decompiled code](code/574343b84b3760ab4bc32028856f2938486f2740d187b3aafb3de4290f486a8d.sol) takes the call only from one relayer, a constant, and has no other function that moves ETH.

## Reviewer notes

### Mechanism

0x4b8a04b6 `(address,uint256,uint256,bytes)` wants the constant relayer 0xb64a53def402e93b7faa484f0a65d0a40a8be2b4 ("only relayer") and a deadline, recovers an EIP-712 signature over the user, the amount, the user's nonce and the deadline, compares the signer with the user ("bad sig"), sends the amount to the user ("pull failed" when it cannot) and the whole remaining balance to 0xee2c679b92e685e0b407acd2df7a80da08b3bc33. The contract takes ETH by a plain transfer and has no withdrawal.

Rated CRITICAL (R3/R4, the owner, 2026-12-25): the fixed address loses its remainder too, and the code has no update path.

### Checks

- eth_getCode at block 26,660,000: 1,478 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,660,000: no answer
- Sourcify and Routescan for 0xfb77baf6387594715de8e8b61ce881d72f1ee7cb: not verified
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- With 0.001 ETH in the contract, the same call pays; this was run and is not a check because a check cannot set a balance.
- The one call so far, in block 26,532,427, failed because the contract was empty. It holds nothing.
- Deployed by the relayer of contract-16b628a4.
- The relayer's real call with the user's signature passes the check one block before it was sent and stops because the contract is empty (check real); with one digit of the user's signature changed it is refused with bad sig (check changed).
- Ruled out: an ERC-1271 path, a setter, an upgrade.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: read for #4709: the decompiled code, every branch of the signed functions, and calls at the block. Filed: the user signs and loses, only the relayer can send.
- 2026-12-25: re-rated INFORMATIONAL to CRITICAL (R3/R4, the owner, 2026-12-25): the user's real code locks the fixed address's remainder too; no update path exists.

