---
id: ensstrategy-f2e33ac2-signed-shortcut-lost
format: 2
title: ENSStrategy token holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Holders with real code lose only the signed approval; approve does the same by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf2e33ac2bbf4ca9d8a57e3b8f410cfffb90213e0'
  name: ENSStrategy
  code: bytecode
  code_url: https://etherscan.io/address/0xf2e33ac2bbf4ca9d8a57e3b8f410cfffb90213e0#code
  copies: 1
  upgradeable: 'no'
  admin: '0xafa9e15bd0321eb698d1c9365d90e32ffa0764c4'
value:
  usd: 18
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to call approve directly instead of signing a permit once their accounts take real code.
evidence_level: bytecode
checks:
- id: name
  call: '0xf2e33ac2bbf4ca9d8a57e3b8f410cfffb90213e0'
  fn: name()(string)
  is: ENSStrategy
  says: the token's name is ENSStrategy
  for:
  - name
  - what
- id: supply
  call: '0xf2e33ac2bbf4ca9d8a57e3b8f410cfffb90213e0'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the token has a supply of 1e27 units, so the code is in use here
  for:
  - notes
- id: permit-sel
  selector: '0xf2e33ac2bbf4ca9d8a57e3b8f410cfffb90213e0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has an EIP-2612 permit function
  for:
  - evidence-1
  - what
- id: permit-recover
  bytecode: '0xf2e33ac2bbf4ca9d8a57e3b8f410cfffb90213e0'
  has: 60208060805f60015afa8c3d51146122f45763ddafbaef5f526004601cfd
  says: permit calls the ecrecover precompile with all gas and reverts with InvalidPermit unless the recovered address
    equals the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: approve-sel
  selector: '0xf2e33ac2bbf4ca9d8a57e3b8f410cfffb90213e0'
  fn: approve(address,uint256)
  says: the code has an approve function
  for:
  - action
  - evidence-2
  - what
- id: approve-direct
  bytecode: '0xf2e33ac2bbf4ca9d8a57e3b8f410cfffb90213e0'
  has: 82602052637f5e9f20600c52335f52816034600c2055
  says: approve stores the allowance in the slot keyed by the caller and the spender, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xf2e33ac2bbf4ca9d8a57e3b8f410cfffb90213e0'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer contract through ERC-1271
  for:
  - what
- id: no-proxy
  storage: '0xf2e33ac2bbf4ca9d8a57e3b8f410cfffb90213e0'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r46-f2e33ac2, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ENSStrategy (unverified Solady-style ERC20): permit is ECDSA-only, approve direct. PQ-19, INFORMATIONAL
    from LOW; bytecode, candidate. Refuter agrees.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode permit compares ecrecover with owner, no 1271; approve sets the caller's allowance directly"
  claims: "da47c5f7f3b04fad76b816c5e347062bae6c4a0e92de71e76a1c5237eead4f9c"
related: []
---

## What happens

The ENSStrategy token lets a holder approve a spender by calling approve or by signing a permit with ECDSA. A holder whose account takes real code can no longer sign a permit; approve still works, and an EIP-7702 delegation keeps working.

## Evidence

- permit in the [contract's code](https://etherscan.io/address/0xf2e33ac2bbf4ca9d8a57e3b8f410cfffb90213e0#code) recovers the signer with ecrecover and reverts unless it is the owner named in the call.
- approve in the [contract's code](https://etherscan.io/address/0xf2e33ac2bbf4ca9d8a57e3b8f410cfffb90213e0#code) sets the caller's own allowance and takes no signature.

## Reviewer notes

### Mechanism

Unverified bytecode in the style of Solady's ERC20. permit (selector 0xd505accf) builds the EIP-712 digest, stores it with v, r and s and calls the ecrecover precompile with all remaining gas (PUSH1 0x01, GAS, STATICCALL at 0x22dc-0x22df); the returned address must equal the owner argument, else it reverts with InvalidPermit (0xddafbaef); it then bumps the nonce and writes the allowance slot (seed 0x7f5e9f20). approve (selector 0x095ea7b3, body at 0xf1b) writes the same allowance slot keyed by CALLER (0xf58-0xf6d) with no signature. Under EIP-8151 an owner whose account holds real code recovers to nothing, so permit reverts for it; approve from that account still sets the same allowance.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: neither 0x1626ba7e nor 0x20c13b0b appears in the code.
- Ruled out: a fixed gas amount: the precompile call passes GAS, all remaining gas.
- Ruled out: a proxy: the EIP-1967 implementation slot is empty and the dossier reads no proxy; the code is used at this address itself (total supply 1e27 minted).
- Ruled out: the infinite Permit2 allowance in approve and transferFrom: Permit2 is a separate contract that checks its own signatures, not this token.
- Ruled out: replays: the dossier lists none, and no transaction called the address in the 90 days to the block.

### Questions

- Whose is the 0.01 ETH this address holds (fees for the owner, or proceeds owed to holders)? Not established from unverified code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
