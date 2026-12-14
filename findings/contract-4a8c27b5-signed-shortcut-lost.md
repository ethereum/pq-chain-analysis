---
id: contract-4a8c27b5-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose permit but keep approve
status: candidate
severity: INFORMATIONAL
justification: Only holders who move their accounts to real code lose permit, and they can still call approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4a8c27b5dc804e9d24948fae8dffbebe1873c140'
  code: bytecode
  code_url: https://etherscan.io/address/0x4a8c27b5dc804e9d24948fae8dffbebe1873c140#code
  copies: 2
  family: 1421180a9c9030e8f88884ef2eb4e66d
  upgradeable: 'no'
  admin: '0x8e73d76fdfe2f1b403063dc8e43546117b14d10e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders who move their accounts to real code to call approve directly instead of signing a permit.
evidence_level: bytecode
checks:
- id: sel-permit
  selector: '0x4a8c27b5dc804e9d24948fae8dffbebe1873c140'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - evidence-1
  - what
- id: sel-approve
  selector: '0x4a8c27b5dc804e9d24948fae8dffbebe1873c140'
  fn: approve(address,uint256)
  says: the code has the direct approve function
  for:
  - action
  - evidence-1
  - what
- id: no-1271
  selector: '0x4a8c27b5dc804e9d24948fae8dffbebe1873c140'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through final ERC-1271
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  selector: '0x4a8c27b5dc804e9d24948fae8dffbebe1873c140'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a signer through legacy ERC-1271
  for:
  - evidence-1
  - what
- id: approve-direct
  call: '0x4a8c27b5dc804e9d24948fae8dffbebe1873c140'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000bEEF'
  - 1
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: true
  says: any holder sets an allowance by a direct call with no signature
  for:
  - action
  - justification
  - what
- id: bc-typehash
  bytecode: '0x4a8c27b5dc804e9d24948fae8dffbebe1873c140'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: permit hashes the standard EIP-2612 permit typehash
  for:
  - what
- id: bc-signer-check
  bytecode: '0x4a8c27b5dc804e9d24948fae8dffbebe1873c140'
  has: 1461098557808a6040517f4b800e46
  says: permit reverts with ERC2612InvalidSigner when the recovered address is not owner
  for:
  - evidence-1
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4a8c27b5, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified token, read from its bytes: an EIP-2612 permit that recovers with ECDSA and must match
    the owner, beside approve for the caller. Re-rated from LOW to INFORMATIONAL (PQ-19), a migration notice; a
    candidate at bytecode level. The refuter agreed; no correction by the reader.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytes show the EIP-2612 typehash and the signer check (bc-typehash, bc-signer-check), no ERC-1271 (no-1271); a direct approve returns true (approve-direct)"
  claims: "0cdf30b2e7d64f1614ec490dd5117594da6c467b9e975a4701e9d5751da91cfb"
related: []
---

## What happens

This token lets a holder approve a spender by a direct call or by a permit signed with ECDSA. A holder whose account takes real code can no longer sign a permit; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [The contract's code](https://etherscan.io/address/0x4a8c27b5dc804e9d24948fae8dffbebe1873c140#code) has permit and approve, and no ERC-1271 check for a holder with real code.

## Reviewer notes

### Mechanism

The code is unverified; this reading is from its runtime bytecode at block 26,438,999. permit (0xd505accf) reverts after the deadline, hashes the standard EIP-2612 permit typehash with owner, spender, value, the owner's next nonce and the deadline, wraps it in the EIP-712 domain, and recovers the signer through the ecrecover precompile, forwarding all remaining gas. If the recovered address differs from owner it reverts with ERC2612InvalidSigner; otherwise it sets the allowance through the same internal approve that approve (0x095ea7b3) uses for the caller. No ERC-1271 selector, final or legacy, is in the code, so an owner whose account has real code has no signature path. A direct approve from a test holder succeeds at the block. The owner's blacklist is read only in the transfer path, not in approve.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for owners with real code: neither isValidSignature selector is in the code.
- Ruled out: a fixed gas amount for the recovery: the bytecode passes GAS to the precompile STATICCALL (DUP6 GAS STATICCALL), so no constant below 6,100.
- Ruled out: verified source: Sourcify and Etherscan have none for this address (asked 2026-12-14); the study lists one other code of its family as verified, at an address this registry does not name.
- Ruled out: a gate on approve: the blacklist that setBlacklist fills is checked in the transfer path only; approve from a test holder succeeds at the block.
- Ruled out: use at the block: the address had no call in the 90 days to block 26,438,999 and holds nothing priced; neither makes it not affected.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
