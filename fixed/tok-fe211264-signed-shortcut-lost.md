---
id: tok-fe211264-signed-shortcut-lost
format: 2
title: Tok token holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfe21126447c596f672700f550b7971b08e2db1c0'
  name: Tok
  code: bytecode
  code_url: https://etherscan.io/address/0xfe21126447c596f672700f550b7971b08e2db1c0#code
  copies: 3
  family: 862870457b4026aecf45629b98b22098
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell Tok holders whose accounts will take real code to set allowances with approve; permit stops working
  for them.
evidence_level: bytecode
checks:
- id: name
  call: '0xfe21126447c596f672700f550b7971b08e2db1c0'
  fn: name()(string)
  args: []
  is: Tok
  says: the token names itself Tok on chain
  for:
  - name
- id: permit-sel
  selector: '0xfe21126447c596f672700f550b7971b08e2db1c0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - what
- id: permit-body
  bytecode: '0xfe21126447c596f672700f550b7971b08e2db1c0'
  has: 3461018b5760e036600319011261018b576102576109d9565b61025f6109ef565b90604435606435926084359260ff841680940361018b5784421161017c575f60806001600160a01b036020931695868352600584526040832054946040516001600160a01b03868201927f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c984528a604084015216998a606083015288858301528760a083015260c082015260c081526102f960e082610979565b5190206040518581019161190160f01b83527f60d9509d64d48c2f3c1d1053de3314978cea9284be4d8a78585102bfdc662f006022830152604282015260428152610345606282610979565b519020906040519182528482015260a435604082015260c435606082015282805260015afa15610405576001600160a01b035f51168381159182156103fa575b505061017c57600181018091116103e6577f8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b92591602091845f526005835260405f2055835f526004825260405f20855f5282528060405f2055604051908152a3005b634e487b7160e01b5f52601160045260245ffd5b141590508386610385565b6040513d5f823e3d90fd5b
  says: 'permit: deadline, EIP-712 digest, ecrecover with all gas, revert unless the holder, nonce bump, allowance
    set; no other guard'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  bytecode: '0xfe21126447c596f672700f550b7971b08e2db1c0'
  has: 60243591335f52600460205260405f208282165f526020528260405f2055
  says: approve writes allowance[msg.sender][spender] in the same slot-4 mapping, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0xfe21126447c596f672700f550b7971b08e2db1c0'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  selector: '0xfe21126447c596f672700f550b7971b08e2db1c0'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fe211264, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-94, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified Tok token, judged from bytecode: permit accepts only an ECDSA signature from the holder,
    no ERC-1271; a holder whose account takes real code loses permit and keeps approve. INFORMATIONAL PQ-19 candidate;
    live (only deadline, nonce and signature guard it). Refuter agreed; after verification a sentence on the supply''s
    holder with no check was dropped.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via precompile 1 with all gas and requires owner, guarded only by deadline and nonce (live); approve (0x095ea7b3, byte 0x86b) writes the same slot-4 allowance"
  claims: "8eb2fda1d12bc273ce6929792b8e1aca14f87865d3869474fa1a3cb442e753da"
related: []
---

## What happens

Tok's permit sets an allowance when the holder's ECDSA signature recovers to that holder; it checks only the deadline, nonce and signature, so the path is live. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve still works by direct call.

## Evidence

- [permit](https://etherscan.io/address/0xfe21126447c596f672700f550b7971b08e2db1c0#code) (unverified code) recovers the signer with ECDSA, requires it to be the holder and never asks ERC-1271.
- [approve](https://etherscan.io/address/0xfe21126447c596f672700f550b7971b08e2db1c0#code) sets the caller's own allowance in the same table, with no signature.

## Reviewer notes

### Mechanism

Unverified code, read from the runtime bytecode. permit (0xd505accf, bytes 575-1030) requires deadline >= block.timestamp, builds the EIP-712 Permit digest (standard typehash 0x6e71edae..., nonce from mapping slot 5), calls precompile 1 with all gas, reverts unless the result is nonzero and equals owner, increments the nonce and writes allowance[owner][spender] in mapping slot 4. approve (0x095ea7b3) writes allowance[msg.sender][spender] in the same slot-4 mapping with no signature. No owner, pause or switch sits on the permit path; the contract has no owner functions among its selectors.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: ERC-1271: neither 0x1626ba7e nor 0x20c13b0b appears in the runtime code; a holder with real code has no signed path.
- Ruled out: a rated issue: the recovery forwards all gas (GAS before STATICCALL to precompile 1), so no fixed gas amount; no signature is stored or rechecked later.
- Ruled out: path closed: permit's only guards are the deadline, the per-holder nonce and the signature; nothing can switch it off.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
