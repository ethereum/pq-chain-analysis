---
id: contract-f23ef4f4-signed-shortcut-lost
format: 2
title: EMA007 token holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Only the gasless permit stops for a holder that moves to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf23ef4f498d52f1a36f9f6031436efa211ea5823'
  code: bytecode
  code_url: https://etherscan.io/address/0xf23ef4f498d52f1a36f9f6031436efa211ea5823#code
  copies: 1
  upgradeable: 'no'
  admin: '0x39f9306e9bb9dce805a9585484122bf1abfe88f4'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 404
impact: liveness
action: Grant allowances with approve, not permit, once your account takes real code; an EIP-7702 delegation keeps
  permit.
evidence_level: bytecode
checks:
- id: name
  call: '0xf23ef4f498d52f1a36f9f6031436efa211ea5823'
  fn: name()(string)
  is: EMA007
  says: the token's on-chain name is EMA007
  for:
  - what
- id: permit-sel
  selector: '0xf23ef4f498d52f1a36f9f6031436efa211ea5823'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - justification
  - what
- id: permit-typehash
  bytecode: '0xf23ef4f498d52f1a36f9f6031436efa211ea5823'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: permit hashes the EIP-2612 Permit typehash
  for:
  - what
- id: ecrecover
  bytecode: '0xf23ef4f498d52f1a36f9f6031436efa211ea5823'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signature is recovered by a staticcall to precompile 1 that forwards all remaining gas
  for:
  - evidence-1
  - what
- id: owner-match
  bytecode: '0xf23ef4f498d52f1a36f9f6031436efa211ea5823'
  has: 896001600160a01b0316816001600160a01b031614610b4f576040516325c0072360e11b
  says: permit reverts with ERC2612InvalidSigner unless the recovered address equals the owner argument
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: no-1271
  selector: '0xf23ef4f498d52f1a36f9f6031436efa211ea5823'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an account through ERC-1271
  for:
  - action
  - evidence-1
  - what
- id: no-1271-bytes
  bytecode: '0xf23ef4f498d52f1a36f9f6031436efa211ea5823'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector appears nowhere in the code
  for:
  - what
- id: approve-sel
  selector: '0xf23ef4f498d52f1a36f9f6031436efa211ea5823'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-body
  bytecode: '0xf23ef4f498d52f1a36f9f6031436efa211ea5823'
  has: 6000336105eb818585610bfc565b5060019392505050
  says: approve sets the allowance of the caller (CALLER) itself and returns true
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f23ef4f4, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: EMA007 token (unverified): permit accepts only an ECDSA signature recovering to the owner, no ERC-1271
    or code-size branch, all gas forwarded; approve sets the caller''s own allowance. INFORMATIONAL PQ-19, candidate
    from bytecode. Refuter agreed; no corrections.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All nine checks pass at block 26438999: permit's single precompile-1 recovery must equal owner (ERC2612InvalidSigner), no 1626ba7e anywhere, approve sets CALLER's allowance."
  claims: "4cc2f5015c5b0f466c727f5f330ffd2e7a2b8aa22afa7f5c52a6ac368bc0e125"
related: []
---

## What happens

EMA007 is a token whose permit lets a holder approve a spender with an ECDSA signature. Permit accepts only a signature that recovers to the holder and never asks the holder's account code. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- The [contract code](https://etherscan.io/address/0xf23ef4f498d52f1a36f9f6031436efa211ea5823#code) compares the address recovered in permit with the holder and has no ERC-1271 call.
- The same [contract](https://etherscan.io/address/0xf23ef4f498d52f1a36f9f6031436efa211ea5823#code) has a direct approve that sets the caller's own allowance.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode (an OpenZeppelin ERC20Permit, ERC-1363, Ownable2Step, capped token). permit(owner,spender,value,deadline,v,r,s) (selector 0xd505accf) reverts after the deadline, hashes the EIP-2612 Permit typehash with the owner's nonce under the EIP-712 domain (name EMA007, version 1), and recovers with ECDSA.tryRecover: low-s check, then a staticcall to precompile 1 that forwards all remaining gas. The recovered address must equal owner, else it reverts with ERC2612InvalidSigner (0x4b800e46); on a match it sets the allowance. There is no ERC-1271 call. approve(spender,value) (0x095ea7b3) sets msg.sender's allowance directly, so the same act stays open by a direct call. The ERC-1363 callbacks (onTransferReceived, onApprovalReceived) are receiver hooks, not signature checks.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither the selector 0x1626ba7e nor its bytes appear in the code.
- Ruled out: a fixed gas amount to the precompile: the staticcall to address 1 forwards GAS, so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: unused code: the address is not a proxy and is called directly (404 transactions in the 90 days to the block, per the dossier's lead).
- Ruled out: a second recovery path: the code holds one ecrecover call site, used by permit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
