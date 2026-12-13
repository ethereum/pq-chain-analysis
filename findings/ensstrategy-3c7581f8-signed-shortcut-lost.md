---
id: ensstrategy-3c7581f8-signed-shortcut-lost
format: 2
title: ENSStrategy holders whose accounts take real code lose permit approvals
status: candidate
severity: INFORMATIONAL
justification: Breaks only for a holder that moves its account to real code; that holder can still call approve
  directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3c7581f8a54bb011c9dfe2abbd8a26f65923a3d8'
  name: ENSStrategy
  code: bytecode
  code_url: https://etherscan.io/address/0x3c7581f8a54bb011c9dfe2abbd8a26f65923a3d8#code
  copies: 4
  family: 6cd0e590ca7aedd3125f58f87cfb9d42
  upgradeable: 'no'
  admin: '0xafa9e15bd0321eb698d1c9365d90e32ffa0764c4'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve spenders with a direct approve call, not a signed permit, once their accounts take
  real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x3c7581f8a54bb011c9dfe2abbd8a26f65923a3d8'
  fn: name()(string)
  is: ENSStrategy
  says: the token's name on chain is ENSStrategy
  for:
  - name
  - what
- id: permit-sel
  selector: '0x3c7581f8a54bb011c9dfe2abbd8a26f65923a3d8'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has an EIP-2612 permit function
  for:
  - what
- id: approve-sel
  selector: '0x3c7581f8a54bb011c9dfe2abbd8a26f65923a3d8'
  fn: approve(address,uint256)
  says: the code has an approve function
  for:
  - action
  - evidence-2
  - what
- id: permit-recover
  bytecode: '0x3c7581f8a54bb011c9dfe2abbd8a26f65923a3d8'
  has: 60208060805f60015afa8c3d51146126a25763ddafbaef
  says: permit calls ecrecover (precompile 0x01) with all gas and reverts with InvalidPermit unless the recovered
    address equals the owner argument
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: approve-caller
  bytecode: '0x3c7581f8a54bb011c9dfe2abbd8a26f65923a3d8'
  has: 82602052637f5e9f20600c52335f52
  says: approve stores the allowance under the caller's own address (CALLER), with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: no-1271
  bytecode: '0x3c7581f8a54bb011c9dfe2abbd8a26f65923a3d8'
  has: 1626ba7e
  absent: true
  says: the code never calls ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-3c7581f8, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL (PQ-19), candidate (bytecode only): the ENSStrategy token''s permit
    uses ecrecover only and requires the named owner, with no ERC-1271 path; approve needs no signature, so a holder
    whose account takes real code loses only permit. Refuter agreed; no corrections.'
- who: "reader-52"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check: permit recovers with ecrecover and requires the named owner with no ERC-1271 path, and approve records the caller's allowance with no signature, so only the signed shortcut is lost: PQ-19 at INFORMATIONAL, candidate on bytecode evidence."
  claims: "48078775a3a438ff79c6ee7ffaae20547dd74d10ec7153c15432ba5372ab7faa"
related: []
---

## What happens

The ENSStrategy (ENSTR) token lets a holder approve a spender by calling approve or by signing a permit with ECDSA. A holder whose account takes real code can no longer use permit; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- The token's [bytecode](https://etherscan.io/address/0x3c7581f8a54bb011c9dfe2abbd8a26f65923a3d8#code) recovers the permit signer with ecrecover and reverts unless it is the owner named; it never asks the owner's own code.
- The same [bytecode](https://etherscan.io/address/0x3c7581f8a54bb011c9dfe2abbd8a26f65923a3d8#code) sets an approval for the caller in approve, with no signature.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. permit (selector 0xd505accf) builds the EIP-712 digest from the stored nonce, the Permit typehash, owner, spender, value and deadline, then calls the ecrecover precompile with all remaining gas (PUSH1 0x01 GAS STATICCALL at 0x268d) and compares the returned address with the owner argument; on mismatch it reverts with InvalidPermit (0xddafbaef), else it bumps the nonce, writes the allowance and emits Approval. This is Solady's ERC20 permit. approve (0x095ea7b3, body at 0x0ed8) writes the allowance keyed by CALLER and emits Approval, with no signature. Under EIP-8151 ecrecover returns nothing for an owner with real code, so permit reverts for that owner while approve keeps working.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path: the isValidSignature selector 0x1626ba7e does not appear in the runtime code, so permit never asks an owner's code.
- Ruled out: a fixed gas amount: the precompile call forwards all remaining gas (GAS before STATICCALL), so the higher recovery cost breaks nothing by itself.
- Ruled out: a proxy or an unused implementation: the tool found no proxy slots and no DELEGATECALL; the address runs its own token with a total supply of 1e27 units.
- Ruled out: a second recovery: the only call to precompile 0x01 in the code is the one in permit; the other STATICCALLs target addresses taken from the stack (external token or pool reads).
- Ruled out: copies: the row says 3 more addresses run this code; they are not part of this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
