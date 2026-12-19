---
id: contract-1ebdefab-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose signed approvals
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1ebdefab372efe3300c02ab72f0996c6ec316eed'
  code: bytecode
  code_url: https://etherscan.io/address/0x1ebdefab372efe3300c02ab72f0996c6ec316eed#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 10
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: sel-permit
  selector: '0x1ebdefab372efe3300c02ab72f0996c6ec316eed'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code dispatches permit
  for:
  - what
- id: sel-approve
  selector: '0x1ebdefab372efe3300c02ab72f0996c6ec316eed'
  fn: approve(address,uint256)
  says: the code dispatches approve
  for:
  - justification
  - what
- id: recover
  bytecode: '0x1ebdefab372efe3300c02ab72f0996c6ec316eed'
  has: 60208060805f60015afa93853d5103610dd257
  says: permit calls the ecrecover precompile with all gas and jumps to the InvalidPermit revert unless the returned
    word equals the owner argument
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: bad-permit
  bytecode: '0x1ebdefab372efe3300c02ab72f0996c6ec316eed'
  has: 63ddafbaef5f526004601cfd
  says: the mismatch branch reverts with InvalidPermit()
  for:
  - evidence-1
  - what
- id: approve
  bytecode: '0x1ebdefab372efe3300c02ab72f0996c6ec316eed'
  has: 637f5e9f20600c52335f52
  says: approve keys the allowance slot by the caller (allowance seed 0x7f5e9f20 with CALLER)
  for:
  - evidence-2
  - what
  - whose
- id: no-1271
  bytecode: '0x1ebdefab372efe3300c02ab72f0996c6ec316eed'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1ebdefab372efe3300c02ab72f0996c6ec316eed'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: approve-ok
  call: '0x1ebdefab372efe3300c02ab72f0996c6ec316eed'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - 1
  from: '0x000000000000000000000000000000000000beef'
  is: true
  says: a direct approve from an account's own address succeeds at the block without a signature
  for:
  - action
  - evidence-2
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1ebdefab, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-82, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified code, read from its bytes: permit reverts unless the ECDSA result equals the owner,
    with no ERC-1271 path, beside approve for the caller. Re-rated from LOW to INFORMATIONAL (PQ-19), a migration
    notice; a candidate at bytecode level. The refuter agreed; no correction by the reader.'
- who: "reader-82"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit reverts InvalidPermit unless the ecrecover result equals owner (recover, bad-permit); no ERC-1271 selector (no-1271); direct approve succeeds (approve-ok)"
  claims: "25343add83018391d70ff7af4e9b1331b9cd0375b7946d5cc81fa241493a691a"
related: []
---

## What happens

This token lets a holder grant an allowance with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x1ebdefab372efe3300c02ab72f0996c6ec316eed#code) recovers the signer with ECDSA and reverts unless it is the owner named in the call; it never asks the account.
- [approve](https://etherscan.io/address/0x1ebdefab372efe3300c02ab72f0996c6ec316eed#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The code is unverified and was read from its disassembly; it has the shape of a Solady ERC20. permit(address,address,uint256,uint256,uint8,bytes32,bytes32) requires v to fit in a byte, refuses a finite allowance to Permit2, reverts PermitExpired (0x1a15a3cc) past the deadline, builds the EIP-712 digest from the name in storage slot 1, the owner's nonce, chain id and this address, and calls the ecrecover precompile with all remaining gas. It compares the returned word with the owner argument and reverts InvalidPermit (0xddafbaef) on a mismatch or an empty answer; otherwise it increments the nonce, writes the allowance and emits Approval. No flag, pause or phase stands on this path. approve(address,uint256) writes the same allowance slot for msg.sender with no signature. Under EIP-8151 the recovery of an owner with real code returns nothing, so its permits revert; a delegated account still recovers. Nothing is locked.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: a fixed gas amount: the precompile gets all remaining gas (GAS before STATICCALL).
- Ruled out: a second recovery: the only other STATICCALL byte lies in the data after the code, not on a path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
