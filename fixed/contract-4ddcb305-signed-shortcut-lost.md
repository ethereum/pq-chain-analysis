---
id: contract-4ddcb305-signed-shortcut-lost
format: 2
title: Test token holders whose accounts take real code lose signed permits
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its own account to real code loses permit; approve still works for it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4ddcb305e86133851c455edfd56a6b77065a6bc0'
  code: bytecode
  code_url: https://etherscan.io/address/0x4ddcb305e86133851c455edfd56a6b77065a6bc0#code
  copies: 1
  admin: '0x02a8e7aec3938c8e56db525ef8b5ecbeff1bbf3a'
value:
  usd: 2
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Tell holders to call approve from their own account, not permit, once that account takes real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x4ddcb305e86133851c455edfd56a6b77065a6bc0'
  fn: name()(string)
  is: Test
  says: the token's name on chain is Test
  for:
  - what
- id: permit-sel
  selector: '0x4ddcb305e86133851c455edfd56a6b77065a6bc0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - evidence-1
  - justification
  - what
- id: approve-sel
  selector: '0x4ddcb305e86133851c455edfd56a6b77065a6bc0'
  fn: approve(address,uint256)
  says: the code has approve, which a holder calls directly without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0x4ddcb305e86133851c455edfd56a6b77065a6bc0'
  has: 60208060808960015afa90853d51036112b957
  says: permit calls the ecrecover precompile (address 1) with all gas and jumps to the revert when the result differs
    from the owner argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invalid
  bytecode: '0x4ddcb305e86133851c455edfd56a6b77065a6bc0'
  has: 63ddafbaef
  says: the revert target loads the InvalidPermit error selector
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x4ddcb305e86133851c455edfd56a6b77065a6bc0'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 isValidSignature selector is not in the code
  for:
  - evidence-2
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x4ddcb305e86133851c455edfd56a6b77065a6bc0'
  has: 20c13b0b
  absent: true
  says: the legacy isValidSignature(bytes,bytes) selector is not in the code
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4ddcb305, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. 0x4ddcb305 is an unverified token named Test whose permit, its only
    ecrecover, forwards all gas and reverts InvalidPermit unless the recovered address is the holder, with no ERC-1271
    selector in the token or its one fixed delegatecall library; approve needs no signature. A holder whose account
    takes real code loses permit only: PQ-19, INFORMATIONAL, liveness. It is the live token, not a proxy. Bytecode
    evidence only, so it stays a candidate; whose is empty. The refuter agreed with no objections (noting the fixed
    Permit2 allowance as a further path). No corrections by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass at block 26438999: permit recovers via ecrecover and reverts InvalidPermit unless signer is owner, no 1271 selector, and approve from any caller returns true."
  claims: "35227ba08e0f0be99d8ada9224750ac9f2fde318e6467c28085a28af1ae2a29b"
related: []
---

## What happens

This token, named Test, lets a holder set an allowance by calling approve or by signing a permit with ECDSA. The permit must recover the holder's own address and asks no account any other way. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- The [contract code](https://etherscan.io/address/0x4ddcb305e86133851c455edfd56a6b77065a6bc0#code) has permit and approve; permit reverts unless the ECDSA signer is the holder.
- The [contract code](https://etherscan.io/address/0x4ddcb305e86133851c455edfd56a6b77065a6bc0#code) holds no ERC-1271 selector, so an account with real code is never asked.

## Reviewer notes

### Mechanism

Unverified bytecode in the Solady ERC20 style. permit (0xd505accf) checks the deadline, builds the EIP-712 digest from the stored nonce, the Permit typehash 0x6e71edae..., the domain and the chain id, then calls the ecrecover precompile with all remaining gas (offset 0x1268: PUSH1 0x20 DUP1 PUSH1 0x80 DUP10 PUSH1 0x01 GAS STATICCALL). It subtracts the owner argument from the returned word and jumps to a revert with InvalidPermit (0xddafbaef) if they differ; otherwise it increments the nonce, writes the allowance and emits Approval. approve (0x095ea7b3) sets the allowance for msg.sender with no signature, so a holder whose account takes real code keeps the right and loses only the signed shortcut.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b appears anywhere in the runtime code.
- Ruled out: a fixed gas amount: the only call to the ecrecover precompile forwards GAS, so EIP-8151's higher price breaks nothing by itself.
- Ruled out: a second recovery in the 21 delegate-calls: they all go to the linked library 0x6867a482e05c00bcf872b471f5f8cfda4abc5358, whose 5,214-byte code has no CALL, STATICCALL or DELEGATECALL at block 26,438,999.
- Ruled out: the other STATICCALLs go to other contracts (constants 0x2e6db4bb..., 0xbd216513... and computed addresses), not to the precompile.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
