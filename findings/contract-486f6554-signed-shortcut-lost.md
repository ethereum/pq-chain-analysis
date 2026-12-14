---
id: contract-486f6554-signed-shortcut-lost
format: 2
title: Holders of this token lose permit once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x486f6554c5fe6202512a2d2eb8cc1f7615f8b643'
  code: bytecode
  code_url: https://etherscan.io/address/0x486f6554c5fe6202512a2d2eb8cc1f7615f8b643#code
  copies: 5
  family: fdb153fb1f92d0f568b9bfa723b5cc69
  upgradeable: 'no'
  admin: '0xc5e9fb1396bfa05ceda702a7ea02cdedd1ca98de'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts will take real code to set allowances with approve; permit stops working for
  them.
evidence_level: bytecode
checks:
- id: code
  code: '0x486f6554c5fe6202512a2d2eb8cc1f7615f8b643'
  is: contract
  bytes: 10166
  says: the address holds 10,166 bytes of real contract code at the block
  for:
  - evidence-1
- id: permit
  selector: '0x486f6554c5fe6202512a2d2eb8cc1f7615f8b643'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the selector of an ERC-20 permit
  for:
  - evidence-1
  - what
- id: approve
  selector: '0x486f6554c5fe6202512a2d2eb8cc1f7615f8b643'
  fn: approve(address,uint256)
  says: the code has the selector of a direct approve
  for:
  - evidence-1
  - what
- id: permit-typehash
  bytecode: '0x486f6554c5fe6202512a2d2eb8cc1f7615f8b643'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: permit hashes the standard EIP-2612 Permit typehash
  for:
  - what
- id: permit-signer
  bytecode: '0x486f6554c5fe6202512a2d2eb8cc1f7615f8b643'
  has: 8973ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614610c1757808a6040517f4b800e46
  says: permit reverts with ERC2612InvalidSigner unless the recovered address equals the owner argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-caller
  bytecode: '0x486f6554c5fe6202512a2d2eb8cc1f7615f8b643'
  has: 5b5f5f61063c610dee565b9050610649818585610df5
  says: approve passes the caller as holder to the allowance setter, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x486f6554c5fe6202512a2d2eb8cc1f7615f8b643'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x486f6554c5fe6202512a2d2eb8cc1f7615f8b643'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: msg-sender
  bytecode: '0x486f6554c5fe6202512a2d2eb8cc1f7615f8b643'
  has: 5b5f33905090565b
  says: the helper approve calls at 0x0dee returns the caller
  for:
  - action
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
- who: r-486f6554, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified token, read from its bytes: permit recovers with ECDSA (all gas) and must match the
    owner, beside approve for the caller; no ERC-1271 path. Re-rated from LOW to INFORMATIONAL (PQ-19), a migration
    notice; a candidate at bytecode level. The refuter agreed after four reads; no correction by the reader.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytes show permit reverting unless the recovered signer is the holder (permit-signer), no ERC-1271 (no-1271); approve acts for the caller (approve-caller, msg-sender); use stays a question"
  claims: "219407edc1412d2921754ed161fc1b1d821f4f5f23c6399a233cfd5bbd29b04f"
related: []
---

## What happens

Its permit sets an allowance from an ECDSA signature and reverts unless the recovered address is the holder named in the call. It never asks a holder's account through ERC-1271. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. Approve still works directly.

## Evidence

- The [runtime code](https://etherscan.io/address/0x486f6554c5fe6202512a2d2eb8cc1f7615f8b643#code) has permit, which reverts unless the recovered signer is the named holder, and approve for the caller.

## Reviewer notes

### Mechanism

Unverified code, read from the runtime bytecode at the block. The dispatcher sends permit (0xd505accf) to 0x0ae9. It reverts with ERC2612ExpiredSignature (0x62791302) past the deadline, hashes the EIP-2612 Permit typehash with owner, spender, value, the holder's next nonce (0x1409) and the deadline, wraps it in the EIP-712 domain (0x145c), and recovers the signer at 0x1475, whose helper at 0x1885 rejects high s values and calls precompile 1 with all remaining gas (GAS STATICCALL). At 0x0ba6 it compares the recovered address with the owner argument and reverts with ERC2612InvalidSigner (0x4b800e46) when they differ; otherwise it calls the allowance setter at 0x0df5. approve (0x095ea7b3) goes to 0x0632, which calls the same setter with the caller (CALLER at 0x0dee) as holder. Neither path checks the pause flag. No ERC-1271 selector appears in the code.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: verified source: Sourcify returns no match and Etherscan says the source is not verified (both asked 2026-12-14); the card rests on the bytecode, which keeps it a candidate.
- Ruled out: a fixed gas amount for the recovery: the call to precompile 1 at 0x18f5 forwards GAS, not a constant.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor 0x20c13b0b appears anywhere in the code.
- Ruled out: a replay: the code family has none recorded, and no signer was recovered in the trace window.
- Ruled out: other signed paths: the code holds one call to precompile 1, used only by permit.

### Questions

- Is this address in use? The dossier's use read shows no call in the 90 days to block 26,438,999, while the old row said 2 transactions with the last on 2026-09-01; only a transaction list or logs can settle which is right.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
