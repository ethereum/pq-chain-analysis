---
id: contract-ac851c4c-signed-shortcut-lost
format: 2
title: TEST token holders whose accounts take real code lose permit approvals
status: candidate
severity: INFORMATIONAL
justification: Only permit stops for holders whose accounts take real code; a direct approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xac851c4ca2b259eebbebe710a2be02d7f66efabe'
  code: bytecode
  code_url: https://etherscan.io/address/0xac851c4ca2b259eebbebe710a2be02d7f66efabe#code
  copies: 5
  family: 5d62b7025764b85d6e59af29f6b4900c
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve spenders with a direct approve call once their accounts take real code.
evidence_level: bytecode
checks:
- id: name
  call: '0xac851c4ca2b259eebbebe710a2be02d7f66efabe'
  fn: name()(string)
  is: TEST
  says: the token calls itself TEST
  for:
  - what
- id: owner
  call: '0xac851c4ca2b259eebbebe710a2be02d7f66efabe'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the owner is the zero address
  for:
  - notes
- id: permit-sel
  selector: '0xac851c4ca2b259eebbebe710a2be02d7f66efabe'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - evidence-1
  - what
- id: typehash
  bytecode: '0xac851c4ca2b259eebbebe710a2be02d7f66efabe'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code holds the EIP-2612 Permit type hash
  for:
  - what
- id: recover
  bytecode: '0xac851c4ca2b259eebbebe710a2be02d7f66efabe'
  has: 60208060808960015afa90853d51036106f357
  says: permit calls the ecrecover precompile with all gas and jumps to the revert when the result differs from
    the holder
  for:
  - evidence-1
  - justification
  - what
- id: invalid-permit
  bytecode: '0xac851c4ca2b259eebbebe710a2be02d7f66efabe'
  has: 63ddafbaef
  says: the revert target loads the InvalidPermit() error
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0xac851c4ca2b259eebbebe710a2be02d7f66efabe'
  has: 1626ba7e
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - what
- id: approve-call
  call: '0xac851c4ca2b259eebbebe710a2be02d7f66efabe'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000b0'
  - 1
  from: '0x00000000000000000000000000000000000000a1'
  is: true
  says: a direct approve from any account succeeds without a signature
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ac851c4c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-65, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified TEST token: permit recovers only the holder, direct approve stays open; INFORMATIONAL
    PQ-19, candidate on bytecode. Refuter agreed; check accepted.'
- who: "reader-65"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (0xd505accf) recovers with ecrecover and reverts InvalidPermit unless the holder; direct approve call succeeds without a signature"
  claims: "c97cf538073d99e9d5226c20579b9df708e07481f9265a205352ce663f52141b"
related: []
---

## What happens

This unverified token, named TEST, lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. Permit accepts only a signature that recovers to the holder, so a holder whose account takes real code loses it; an EIP-7702 delegation keeps working.

## Evidence

- The [contract's bytecode](https://etherscan.io/address/0xac851c4ca2b259eebbebe710a2be02d7f66efabe#code) has permit, recovers its signature with ecrecover and reverts unless it returns the holder.

## Reviewer notes

### Mechanism

Selector 0xd505accf (permit) builds the EIP-712 digest from the standard Permit type hash and the domain (chain id, this address), stores v, r and s, and calls the ecrecover precompile with staticcall(gas, 0x01, ...) at offset 0x6ab. It subtracts the holder from the returned word and jumps to a revert with InvalidPermit() (0xddafbaef) when they differ; otherwise it bumps the nonce, writes the allowance and logs Approval. The code has no ERC-1271 selector, so an account with real code cannot sign permit. approve(address,uint256) is a direct path for the same allowance; a read-only call of it from an arbitrary address returns true at the block. The shape matches Solady's ERC20.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the selector 0x1626ba7e is absent from the bytecode.
- Ruled out: a fixed gas amount: the call to the precompile forwards all gas (GAS before STATICCALL), so the higher EIP-8151 price breaks nothing by itself.
- Ruled out: other recoveries: the other STATICCALLs in the code target masked addresses or this contract, not the precompile.
- Ruled out: an owner that could pause or change approve: owner() is the zero address at the block.
- Ruled out: what is at stake: the contract holds no ETH and no tokens per the scaffold; who holds the 10,000 TEST supply needs logs and is not established. The dossier lists no calls to it in the 90 days to the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
