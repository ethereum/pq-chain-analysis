---
id: contract-312a3b54-signed-shortcut-lost
format: 2
title: IMPEPE holders whose accounts take real code lose permit approvals
status: candidate
severity: INFORMATIONAL
justification: 'Only the signed shortcut is lost: a holder whose account takes real code can still call approve
  itself.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x312a3b54251a8bb20071bcec0776c596613e9575'
  code: bytecode
  code_url: https://etherscan.io/address/0x312a3b54251a8bb20071bcec0776c596613e9575#code
  copies: 2
  family: 3b9b6facda35d02d8f21f3d4c30dc0e0
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve spenders by calling approve directly once their accounts take real code.
evidence_level: bytecode
checks:
- id: code
  code: '0x312a3b54251a8bb20071bcec0776c596613e9575'
  is: contract
  bytes: 3408
  says: the address holds 3,408 bytes of contract code
  for:
  - evidence-1
- id: name
  call: '0x312a3b54251a8bb20071bcec0776c596613e9575'
  fn: symbol()(string)
  is: IMPEPE
  says: the token's symbol is IMPEPE
  for:
  - what
- id: sel-permit
  selector: '0x312a3b54251a8bb20071bcec0776c596613e9575'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has an ERC-2612 permit function
  for:
  - what
- id: sel-approve
  selector: '0x312a3b54251a8bb20071bcec0776c596613e9575'
  fn: approve(address,uint256)(bool)
  says: the code has an approve function
  for:
  - action
- id: permit-recover
  bytecode: '0x312a3b54251a8bb20071bcec0776c596613e9575'
  has: 5f808052859160809060015afa
  says: permit calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: permit-compare
  bytecode: '0x312a3b54251a8bb20071bcec0776c596613e9575'
  has: 5163fe392a8360e01b81528590fd5b14159050
  says: permit reverts with 0xfe392a83 unless the recovered address equals the owner
  for:
  - justification
  - what
- id: permit-store
  bytecode: '0x312a3b54251a8bb20071bcec0776c596613e9575'
  has: 845f5260038352805f20865f52835281815f2055
  says: permit then writes allowance[owner][spender] in the slot-3 mapping
  for:
  - evidence-2
- id: approve
  bytecode: '0x312a3b54251a8bb20071bcec0776c596613e9575'
  has: 602435335f52600384526001600160a01b03835f20921691825f52845280835f2055
  says: approve writes allowance[caller][spender] in the same slot-3 mapping without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x312a3b54251a8bb20071bcec0776c596613e9575'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: permit-live
  call: '0x312a3b54251a8bb20071bcec0776c596613e9575'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0xfe392a83'
  says: a permit with a future deadline and a wrong signature reaches the signer check and reverts there, so permit
    is open at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-312a3b54, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: ECDSA-only permit or delegateBySig with no ERC-1271 path, direct
    approve or delegate open; the refuter agrees with no objections.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "d3862a00ff1f243d070f1832ce8f7d68f965a89d3deaf7f75cfc8234c7a2af55"
related: []
---

## What happens

The IMPEPE token lets a holder approve a spender with an ECDSA-signed permit or by calling approve. Permit is live at the block and accepts only a signature that recovers the holder. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.

## Evidence

- The [contract's code](https://etherscan.io/address/0x312a3b54251a8bb20071bcec0776c596613e9575#code) is unverified; its permit recovers the signer with ecrecover and has no ERC-1271 call.
- Its [approve](https://etherscan.io/address/0x312a3b54251a8bb20071bcec0776c596613e9575#code) writes the caller's allowance in the same storage permit writes, with no signature.

## Reviewer notes

### Mechanism

Unverified bytecode (3,408 bytes, code hash 0xa848ed5d..., matching the dossier). permit (0xd505accf) checks the deadline, builds the EIP-712 digest (0x1901 prefix), and calls the ecrecover precompile with all remaining gas (PUSH1 1, GAS, STATICCALL at 0x240). It reverts with 0xfe392a83 unless the recovered address is non-zero and equal to the owner argument (EQ ISZERO at 0x2ab), then writes allowance[owner][spender] in mapping slot 3 and emits Approval. approve (0x095ea7b3, at 0x5ea) writes allowance[msg.sender][spender] in the same slot-3 mapping with no signature. A permit call with a far deadline and a garbage signature reverts with 0xfe392a83, so the path reaches the signature check: no pause stops it at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: the bytes 1626ba7e and the isValidSignature selector are absent from the code.
- Ruled out: a fixed gas amount for the recovery: the precompile call forwards GAS; the only fixed-gas call (48,000) goes to 0x7053ec86..., not to the precompile.
- Ruled out: a proxy or upgrade: the scaffold reads no proxy and upgradeable no; the code has no delegatecall to another implementation.

### Questions

- When was permit last used at this address? The dossier records no call in the 90 days to the block, while the old row lists 3 transactions with the last on 2026-10-15; no log window was read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
