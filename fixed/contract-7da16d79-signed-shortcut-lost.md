---
id: contract-7da16d79-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose permit; approve still works
status: candidate
severity: INFORMATIONAL
justification: Only the signed permit is lost for a holder with real code; approve from its own account does the
  same.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7da16d79778371b5173147aacb0a415915d7d545'
  code: bytecode
  code_url: https://etherscan.io/address/0x7da16d79778371b5173147aacb0a415915d7d545#code
  copies: 2
  family: ef1fc719d75e4a48b247edaeacfca0b9
  upgradeable: 'no'
  admin: '0x99834733c91aae2f5bb0725105c9e843cb297a27'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 10
impact: liveness
action: Tell holders that permit stops working once their account takes real code; they approve from the account
  instead.
evidence_level: bytecode
checks:
- id: code
  code: '0x7da16d79778371b5173147aacb0a415915d7d545'
  is: contract
  bytes: 4046
  says: the address runs 4,046 bytes of contract code at the block
  for:
  - notes
- id: erc1271
  bytecode: '0x7da16d79778371b5173147aacb0a415915d7d545'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the code, so a holder with code is not asked that way
  for:
  - what
- id: sel-permit
  selector: '0x7da16d79778371b5173147aacb0a415915d7d545'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code dispatches the ERC-2612 permit function
  for:
  - what
- id: sel-approve
  selector: '0x7da16d79778371b5173147aacb0a415915d7d545'
  fn: approve(address,uint256)(bool)
  says: the code dispatches the direct approve function
  for:
  - what
- id: sel-transfer
  selector: '0x7da16d79778371b5173147aacb0a415915d7d545'
  fn: transfer(address,uint256)(bool)
  says: the code dispatches the ERC-20 transfer function, so it is a token
  for:
  - what
- id: ecrecover
  bytecode: '0x7da16d79778371b5173147aacb0a415915d7d545'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls precompile 0x01 (ecrecover) by STATICCALL with all remaining gas
  for:
  - evidence-1
  - what
- id: signer-compare
  bytecode: '0x7da16d79778371b5173147aacb0a415915d7d545'
  has: 146104fc576040516325c00723
  says: the recovered address must equal the holder, else ERC2612InvalidSigner reverts
  for:
  - action
  - evidence-1
  - what
- id: permit-approves
  bytecode: '0x7da16d79778371b5173147aacb0a415915d7d545'
  has: 5b6105078a8a8a61055056
  says: a valid permit jumps to the internal approve routine at 0x0550
  for:
  - evidence-2
  - justification
  - what
- id: approve-caller
  bytecode: '0x7da16d79778371b5173147aacb0a415915d7d545'
  has: 5f3361030d81858561055056
  says: approve calls the same routine at 0x0550 with the caller as owner
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7da16d79, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-82, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified code, read from its bytes: permit reverts unless ecrecover returns the holder, and
    a valid permit runs the same allowance routine approve runs for the caller; no ERC-1271 path. Re-rated from
    LOW to INFORMATIONAL (PQ-19), a migration notice; a candidate at bytecode level. The refuter agreed after one
    read; no correction by the reader.'
- who: "reader-82"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit reverts ERC2612InvalidSigner unless ecrecover equals the holder (ecrecover, signer-compare); approve uses the same allowance routine for the caller (permit-approves, approve-caller)"
  claims: "a23bb571076e1173f1caf9d962389a2a0956cc209b15162154065bec549998e4"
related: []
---

## What happens

This token lets a holder approve a spender by a signed permit: the code recovers the signer with ecrecover and requires it to equal the named holder. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve from the account sets the same allowance.

## Evidence

- The [runtime code](https://etherscan.io/address/0x7da16d79778371b5173147aacb0a415915d7d545#code) recovers the permit signer and reverts with ERC2612InvalidSigner unless it equals the holder.
- In the same [code](https://etherscan.io/address/0x7da16d79778371b5173147aacb0a415915d7d545#code), approve sets the allowance for the caller through the internal function permit uses.

## Reviewer notes

### Mechanism

Unverified code, read from its opcodes. permit (selector 0xd505accf) reverts with ERC2612ExpiredSignature (0x62791302) when block.timestamp is past the deadline (offset 0x03d9), hashes the Permit typehash with the holder's nonce, which it increments (0x0403), and calls the ecrecover precompile with all remaining gas (GAS, STATICCALL at 0x0bae). At 0x04cc it compares the recovered address with the owner argument and reverts with ERC2612InvalidSigner (0x4b800e46) on a mismatch; on a match it jumps to the internal approve routine at 0x0550 (0x04fc). approve (0x095ea7b3) calls the same routine at 0x0550 with CALLER as the owner (0x0301). The code makes no other ecrecover call and holds no ERC-1271 selector, so a holder with real code fails at the comparison.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the selector 0x1626ba7e is absent from the code, plain and shifted.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to the precompile forwards GAS, all remaining gas (offset 0x0bae).
- Ruled out: a lost right: approve from the holder's own address reaches the same allowance routine, so only the signed path is lost.
- Ruled out: the one other address that runs the same code is a separate row, not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
