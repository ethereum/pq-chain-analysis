---
id: contract-1ec6acb0-signed-shortcut-lost
format: 2
title: Wallet owner with real code loses signed calls that a named sender submits
status: confirmed
severity: INFORMATIONAL
justification: Only an owner's own move to real code breaks its signed calls; it can still call its wallet directly, with no signature.
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-12-18
block: 26660000
contract:
  address: '0x1ec6acb085f1bfc863d3b1106670c65cf92b0529'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x1ec6acb085f1bfc863d3b1106670c65cf92b0529#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: null
  admin: null
value:
  usd: 33
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Tell wallet owners to call the wallet themselves, instead of signing, once their account has real code.
evidence_level: bytecode
sources:
- study: ecrecover-caller-census
  who: parithosh:01a257b2-46d3, Claude
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a0e0-ebf1-7244-aad2-20ae168db33c, Ergo"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The wallet skips the signature only for its stored owner and otherwise recovers it to that owner; a named sender submits, and the owner's direct call survives."
  claims: "bf63731e11885373cb57ef21acfed742858d661c6945c56c7cf565c1b12cbeea"
related: []
unfixed: no-vouch
checks:
- id: owner
  call: '0x1ec6acb085f1bfc863d3b1106670c65cf92b0529'
  data: '0x96fc35110000000000000000000000000000000000000000000000000000000000000000'
  is: '0x5c74224fe18ede21e9a05d9a6236b0086fd0451a000000000000000000000000'
  says: the wallet stores its owner
  for:
  - what
  - notes
- id: signed
  call: '0x1ec6acb085f1bfc863d3b1106670c65cf92b0529'
  data: '0x2945195900000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000160569e75fc77c1a856f6daaf9e69d8a9566ca34aa47f9133711ce065a571af0cfd777777777777777777777777777777777777777777777777777777777777777700000000000000000000000000000000000000000000000000000000773594008f731aa799c0d003b7982bff5a860ba6d50e42cf8eef45fd833028049c06d22c1604181b68915f1da1cefe443b6bed1dccaa80462df9be5fca0350474a037e11000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  from: '0x1111111111111111111111111111111111111122'
  override: &id001
    '0x1ec6acb085f1bfc863d3b1106670c65cf92b0529':
      stateDiff:
        '0xad3228b676f7d3cd4284a5443f17f1962b36e491b30a40b2405849e597ba5fb5': '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000'
  says: with a test key put in the owner's place, the sender named in the signed call can submit it
  for:
  - what
  - evidence-1
  - notes
- id: signed-other
  call: '0x1ec6acb085f1bfc863d3b1106670c65cf92b0529'
  data: '0x2945195900000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000160569e75fc77c1a856f6daaf9e69d8a9566ca34aa47f9133711ce065a571af0cfd777777777777777777777777777777777777777777777777777777777777777700000000000000000000000000000000000000000000000000000000773594008f731aa799c0d003b7982bff5a860ba6d50e42cf8eef45fd833028049c06d22c1604181b68915f1da1cefe443b6bed1dccaa80462df9be5fca0350474a037e11000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x074c5f7b'
  from: '0x4444444444444444444444444444444444444444'
  override: *id001
  says: another sender of the same signed call is refused
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: signed-real
  call: '0x1ec6acb085f1bfc863d3b1106670c65cf92b0529'
  data: '0x2945195900000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000160569e75fc77c1a856f6daaf9e69d8a9566ca34aa47f9133711ce065a571af0cfd777777777777777777777777777777777777777777777777777777777777777700000000000000000000000000000000000000000000000000000000773594008f731aa799c0d003b7982bff5a860ba6d50e42cf8eef45fd833028049c06d22c1604181b68915f1da1cefe443b6bed1dccaa80462df9be5fca0350474a037e11000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x074c5f7b'
  from: '0x1111111111111111111111111111111111111122'
  says: the call is refused when the owner is the real one, because another key signed it
  for:
  - what
  - notes
- id: direct
  call: '0x1ec6acb085f1bfc863d3b1106670c65cf92b0529'
  data: '0x2945195900000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000160569e75fc77c1a856f6daaf9e69d8a9566ca34aa47f9133711ce065a571af0cfd777777777777777777777777777777777777777777777777777777777777777700000000000000000000000000000000000000000000000000000000773594008f731aa799c0d003b7982bff5a860ba6d50e42cf8eef45fd833028049c06d22c1604181b68915f1da1cefe443b6bed1dccaa80462df9be5fca0350474a037e11000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  from: '0x5c74224fe18ede21e9a05d9a6236b0086fd0451a'
  says: the owner can send the same call itself, whatever the signature
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
  - whose
- id: sibling
  tx: '0x3feb232bfab154f256f22a72308b620761aa4772843332e308eb88d06d9199dc'
  to: '0xbe3fe1db6dbc23a1496c99a72c63e4643603fc87'
  ok: true
  says: a wallet with the same implementation ran a signed call from its named sender
  for:
  - evidence-3
  - notes
- id: sibling-code
  bytecode: '0xbe3fe1db6dbc23a1496c99a72c63e4643603fc87'
  has: 73cd6d080024b64cf55152679322bae3f8b69bcbfb
  says: the sibling wallet delegates to the same implementation
  for:
  - evidence-3
  - notes
- id: no-1271
  bytecode: '0xcd6d080024b64cf55152679322bae3f8b69bcbfb'
  has: 1626ba7e
  absent: true
  says: the code never asks the owner for an ERC-1271 answer
  for:
  - notes
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch for its signature
  for:
  - what
  - justification
---

## What happens

This wallet runs calls that its owner signs and a named sender submits. If the owner's account takes real code, the wallet refuses those signatures, and the owner cannot send that call to vouch in it. It can still call the wallet itself, with no signature.

## Evidence

- The [wallet](https://etherscan.io/address/0x1ec6acb085f1bfc863d3b1106670c65cf92b0529#code) accepts a signed call from the sender named in it and refuses the same call from anyone else, run as calls at the block.
- The [decompiled wallet code](code/c60181798bb9a79937e847c0aaf2372f6bd90d86fff4765a4b18d61db53f2f79.sol) lets the stored owner call it without a signature; the same call from the owner passes at the block.
- [A wallet with the same implementation](https://etherscan.io/tx/0x3feb232bfab154f256f22a72308b620761aa4772843332e308eb88d06d9199dc) ran a signed call this way.

## Reviewer notes

### Mechanism

multicall(bytes) delegates to 0xcd6d080024b64cf55152679322bae3f8b69bcbfb. It compares the caller with the owner stored in sigs[0]. For the owner it skips the signature; for anyone else it wants a deadline, an unused nonce and an EIP-712 signature (domain "CEW") over the caller, targets, values and data, recovers it with ecrecover and compares it with the owner. The digest names the caller, so only that sender can submit it.

### Checks

- eth_getCode at block 26,660,000: 721 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,660,000: no answer
- Sourcify and Etherscan for 0x1ec6acb085f1bfc863d3b1106670c65cf92b0529: not verified
- value at block 26,660,000: 0.02 ETH + 1 priced token = $33
- Ruled out: an ERC-1271 path.

### History

- 2026-12-23: second reader: added the sibling code check and trimmed notes that no check backed.
- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: read the disassembly and ran the calls for #4702 and filed: the signer is the wallet's owner, which loses the signed path, and only the named sender can submit it.
