---
id: xrp-55134be8-signed-shortcut-lost
format: 2
title: Token holders lose permit once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Permit stops for holders whose accounts take real code; they can still call approve themselves.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x55134be864e3057bbf54746278bd28f2a32e7a05'
  name: XRP
  code: bytecode
  code_url: https://etherscan.io/address/0x55134be864e3057bbf54746278bd28f2a32e7a05#code
  copies: 79
  family: 115277b7d4d6bd81f68499f48f707446
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use approve instead of permit once your account takes real code; permit then refuses your signature.
evidence_level: bytecode
checks:
- id: name
  call: '0x55134be864e3057bbf54746278bd28f2a32e7a05'
  fn: name()(string)
  is: XRP
  says: the token's name on chain is XRP
  for:
  - name
  - what
- id: permit-sel
  selector: '0x55134be864e3057bbf54746278bd28f2a32e7a05'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - evidence-1
  - what
- id: approve-sel
  selector: '0x55134be864e3057bbf54746278bd28f2a32e7a05'
  fn: approve(address,uint256)
  says: the code has approve, which a holder calls from its own account
  for:
  - action
  - justification
  - what
- id: ecdsa
  bytecode: '0x55134be864e3057bbf54746278bd28f2a32e7a05'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the code holds the secp256k1 half-order bound used by ECDSA recovery
  for:
  - evidence-1
  - what
- id: invalid-signer
  bytecode: '0x55134be864e3057bbf54746278bd28f2a32e7a05'
  has: 4b800e46
  says: the code holds the ERC2612InvalidSigner error raised when the recovered address is not the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0x55134be864e3057bbf54746278bd28f2a32e7a05'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an account through ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: no-owner
  call: '0x55134be864e3057bbf54746278bd28f2a32e7a05'
  fn: owner()(address)
  reverts: true
  says: the token has no owner function
  for:
  - what
- id: no-pause
  selector: '0x55134be864e3057bbf54746278bd28f2a32e7a05'
  fn: pause()
  absent: true
  says: the code has no pause function
  for:
  - what
- id: supply
  call: '0x55134be864e3057bbf54746278bd28f2a32e7a05'
  fn: totalSupply()(uint256)
  is: '100000000000000000000000000'
  says: the supply is 100,000,000 tokens
  for:
  - evidence-2
- id: holder-bal
  call: '0x55134be864e3057bbf54746278bd28f2a32e7a05'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7d979366652069858ff4d34b2804ba32b4112702'
  is: '99759309000000000000000000'
  says: the largest holder holds 99,759,309 tokens, 99.8% of the supply
  for:
  - evidence-2
- id: holder-nonce
  call: '0x55134be864e3057bbf54746278bd28f2a32e7a05'
  fn: nonces(address)(uint256)
  args:
  - '0x7d979366652069858ff4d34b2804ba32b4112702'
  is: '0'
  says: the largest holder has never used permit
  for:
  - evidence-2
- id: first-transfer
  tx: '0xb6d78fe828d0633e4a7ebc9209a51aaddaf6371b7fe90ba385e3abbeb0e7498a'
  to: '0x55134be864e3057bbf54746278bd28f2a32e7a05'
  ok: true
  says: the minting account sent the whole supply to the largest holder
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-55134be8, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: ECDSA-only permit or relayed call with no ERC-1271 path, direct approve
    or call open; the refuter agrees with no objections.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "d86390c2f0d600170c4729def5a065b33c9e6ad09669692ae0dc6c0675242a04"
related: []
---

## What happens

This token, named XRP on chain, lets holders approve spenders by an ECDSA-signed permit or by calling approve. Permit asks no ERC-1271 wallet, so holders whose accounts take real code lose it; an EIP-7702 delegation still works. Permit has no pause or owner and stays open.

## Evidence

- The [unverified code](https://etherscan.io/address/0x55134be864e3057bbf54746278bd28f2a32e7a05#code) has permit, an ECDSA recovery and an invalid-signer error, and no ERC-1271 isValidSignature.
- The [largest holder](https://etherscan.io/tx/0xb6d78fe828d0633e4a7ebc9209a51aaddaf6371b7fe90ba385e3abbeb0e7498a), with 99.8% of the supply, has never used permit: its permit nonce is 0.

## Reviewer notes

### Mechanism

Unverified runtime code (6,997 bytes, code hash 0xc2c616c7…9088, the dossier's hash) whose selectors and errors match an OpenZeppelin v5 ERC20Permit: permit (0xd505accf), nonces, DOMAIN_SEPARATOR, eip712Domain, approve, transfer, transferFrom. Permit reverts with ERC2612ExpiredSignature (0x62791302) past the deadline, recovers the signer with a STATICCALL to the ecrecover precompile that forwards all remaining gas (GAS before STATICCALL at 0x10bb), rejects high-s values (the secp256k1 half-order constant is in the code), and reverts with ERC2612InvalidSigner (0x4b800e46) when the recovered address is not the owner. Under EIP-8151 a holder whose account has real code recovers nothing, so permit reverts for it; approve from the holder's own account is unaffected. The code has no owner, pause or mint function, so nobody can switch permit off or change it.

### Checks

- Header facts: this address alone, at block 26,438,999; 79 addresses run this code.
- Ruled out: an ERC-1271 path: the isValidSignature selector 0x1626ba7e is absent from the code.
- Ruled out: a fixed gas amount for the recovery: the call forwards all gas (GAS, STATICCALL) and the constant 3,000 (0x0bb8) is not in the code.
- Ruled out: a closed path: owner() reverts and no pause, owner or mint selector (0x8456cb59, 0x8da5cb5b, 0x40c10f19) is in the code.
- Ruled out: a proxy: the tool read no proxy and upgradeable no; the code has no delegatecall.
- Ruled out: other copies: the row's family has 79 addresses with similar code; this card covers this address only.

### Questions

- Whose are the tokens? At the block 99.8% of the supply sits at 0x7d979366652069858ff4d34b2804ba32b4112702, an account without code that received the whole mint from the minting account 0x64fbed3003168165cdde40e610ad5054b67c67d3 in its first transfer; whether that holder is the issuer (operator) or a user is not shown.
- When was permit last used on this token? Reading it needs Approval logs over the token's life since block 22,023,044, which were not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
