---
id: contract-264fb0be-signed-shortcut-lost
format: 2
title: EURO token holders with real code lose permit but keep approve
status: candidate
severity: INFORMATIONAL
justification: Only a holder moving its own account to real code loses permit; approve still works for it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x264fb0bed39c5cd02f095fada0e03fd664b4015e'
  code: bytecode
  code_url: https://etherscan.io/address/0x264fb0bed39c5cd02f095fada0e03fd664b4015e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3dadd6166c8904d50b74d399010e2f5fda69a20b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 23
impact: liveness
action: Tell holders that permit stops for accounts with real code; they keep approve.
evidence_level: bytecode
checks:
- id: code
  code: '0x264fb0bed39c5cd02f095fada0e03fd664b4015e'
  is: contract
  bytes: 5252
  says: the address holds 5,252 bytes of contract code
  for:
  - notes
- id: name
  call: '0x264fb0bed39c5cd02f095fada0e03fd664b4015e'
  fn: name()(string)
  args: []
  is: EURO
  says: the token's name on chain is EURO
  for:
  - what
- id: permit
  selector: '0x264fb0bed39c5cd02f095fada0e03fd664b4015e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - action
  - evidence-1
  - justification
  - what
- id: typehash
  bytecode: '0x264fb0bed39c5cd02f095fada0e03fd664b4015e'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: permit signs the standard EIP-2612 Permit type
  for:
  - what
- id: invalid-signer
  bytecode: '0x264fb0bed39c5cd02f095fada0e03fd664b4015e'
  has: 6325c00723
  says: the code reverts with ERC2612InvalidSigner (0x4b800e46, pushed shifted) when the recovered address is not
    the holder
  for:
  - justification
  - what
- id: approve
  selector: '0x264fb0bed39c5cd02f095fada0e03fd664b4015e'
  fn: approve(address,uint256)
  says: the code has approve, the direct call for the same act
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x264fb0bed39c5cd02f095fada0e03fd664b4015e'
  has: 1626ba7e
  absent: true
  says: the code never asks an ERC-1271 isValidSignature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271-shifted
  bytecode: '0x264fb0bed39c5cd02f095fada0e03fd664b4015e'
  has: 0b135d3f
  absent: true
  says: nor the shifted form of that selector
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-pause
  selector: '0x264fb0bed39c5cd02f095fada0e03fd664b4015e'
  fn: paused()
  absent: true
  says: the code has no paused() function
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-264fb0be, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: ''Add ERC-1271 to keep permit for them'' cannot be done at this immutable address; it
    should say that keeping permit for code accounts needs a new token deployment that holders move to, or drop
    the sentence (the card was edited after this answer)'
- who: reader-75, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified ERC-20 named EURO on chain (bytecode evidence, candidate): permit requires the recovered
    address to equal the holder, with no ERC-1271 selector in either form, while approve uses the same internal
    approval: PQ-19 INFORMATIONAL. Live: no pause function in the code. Correction from the refuter: the action
    no longer suggests adding ERC-1271, since the address is not a proxy and has no upgrade path. Card check accepted.'
- who: "reader-75"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks pass: permit and approve selectors, Permit typehash, ERC2612InvalidSigner revert, no 1271 in either form, no paused(); no other card for this address"
  claims: "67e447a90c37836cb77aca122b9fa078aefd7c79182a402c7cedbfe8b8a8903b"
related: []
---

## What happens

The EURO token lets a holder approve a spender by a signed permit, checked with ECDSA against the holder. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. It has no pause function, so permit is live at the block.

## Evidence

- The [contract code](https://etherscan.io/address/0x264fb0bed39c5cd02f095fada0e03fd664b4015e#code) has permit and approve, and no ERC-1271 call for signers with code.

## Reviewer notes

### Mechanism

Unverified bytecode, read from the runtime code. permit (0xd505accf) reverts past its deadline, hashes the standard Permit typehash with the holder's nonce (incremented), recovers the signer with ECDSA (a staticcall to the precompile with all remaining gas) and reverts with ERC2612InvalidSigner (selector 0x4b800e46, compiled shifted as 0x25c00723) unless it equals the named holder; then it sets the allowance. approve (0x095ea7b3) sets the same allowance by a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor its shifted form 0x0b135d3f is in the code.
- Ruled out: a pause guard: no paused() selector; permit reads only the deadline and the holder's nonce.
- Ruled out: a fixed gas amount: the recovery staticcall takes GAS, all remaining gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
