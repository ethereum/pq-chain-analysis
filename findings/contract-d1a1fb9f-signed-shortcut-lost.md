---
id: contract-d1a1fb9f-signed-shortcut-lost
format: 2
title: TEST token holders whose accounts take real code lose signed permits
status: candidate
severity: INFORMATIONAL
justification: Only the signed permit stops for a holder that moves to real code; approve by direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd1a1fb9f008bf1b503f1066a45bb64c232c9e18f'
  code: bytecode
  code_url: https://etherscan.io/address/0xd1a1fb9f008bf1b503f1066a45bb64c232c9e18f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4e60a706345694b2dcacd449a7123bcafd6e6537'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Tell holders to call approve directly, not sign a permit, once their accounts take real code.
evidence_level: bytecode
checks:
- id: name
  call: '0xd1a1fb9f008bf1b503f1066a45bb64c232c9e18f'
  fn: symbol()(string)
  is: TEST
  says: the token's symbol is TEST
  for:
  - what
- id: permit-sel
  selector: '0xd1a1fb9f008bf1b503f1066a45bb64c232c9e18f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has an EIP-2612 permit function
  for:
  - what
- id: permit-typehash
  bytecode: '0xd1a1fb9f008bf1b503f1066a45bb64c232c9e18f'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code builds the standard EIP-2612 Permit struct hash
  for:
  - what
- id: permit-recover
  bytecode: '0xd1a1fb9f008bf1b503f1066a45bb64c232c9e18f'
  has: 60208060808960015afa90853d5103610bcc57
  says: permit calls the ecrecover precompile with all remaining gas and jumps to a revert unless the recovered
    address equals the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-error
  bytecode: '0xd1a1fb9f008bf1b503f1066a45bb64c232c9e18f'
  has: 63ddafbaef
  says: the revert on a signer mismatch is InvalidPermit()
  for:
  - evidence-1
- id: no-1271
  bytecode: '0xd1a1fb9f008bf1b503f1066a45bb64c232c9e18f'
  has: 1626ba7e
  absent: true
  says: the code never asks an account through ERC-1271
  for:
  - evidence-1
  - what
- id: approve-direct
  bytecode: '0xd1a1fb9f008bf1b503f1066a45bb64c232c9e18f'
  has: 637f5e9f20600c52335f52806034600c2055
  says: approve stores the allowance under the caller's own address, with no signature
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
- who: r-d1a1fb9f, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified TEST token with a Solady-style permit checked by ecrecover against the holder, no
    ERC-1271 path; approve stays open directly. A migration notice: re-rated from the study''s LOW to INFORMATIONAL
    (PQ-19). Refuter agreed. Candidate on bytecode evidence; whose open (most supply sits in the Uniswap v4 PoolManager).'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "65d2bd7ee54ce7ba64074f9deea32f20f70302790f201f97f1712a72d7a60f92"
related: []
---

## What happens

This TEST token lets a holder grant an allowance with a signed permit, checked with ECDSA against the holder's address, or with a direct approve call. A holder whose account takes real code loses the permit; approve still works, and an EIP-7702 delegation keeps the permit working.

## Evidence

- The [runtime code](https://etherscan.io/address/0xd1a1fb9f008bf1b503f1066a45bb64c232c9e18f#code) recovers the permit signer with ecrecover and reverts unless it equals the holder; it has no ERC-1271 path.
- The same [code](https://etherscan.io/address/0xd1a1fb9f008bf1b503f1066a45bb64c232c9e18f#code) has approve, which sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. permit (selector 0xd505accf) builds the EIP-712 digest with the standard Permit typehash and the holder's nonce, then calls the ecrecover precompile with all remaining gas (PUSH1 0x01 GAS STATICCALL), compares the returned address with the owner argument (DUP6 RETURNDATASIZE MLOAD SUB) and reverts with InvalidPermit (0xddafbaef) when they differ; on success it bumps the nonce and stores the allowance. This is the Solady ERC20 permit layout. approve (0x095ea7b3) stores the allowance under keccak(CALLER, seed 0x7f5e9f20, spender) and takes no signature. Under EIP-8151 a holder whose account has real code recovers to nothing, so its permit reverts; it can still call approve itself.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the selector 0x1626ba7e is absent from the runtime code.
- Ruled out: a fixed gas amount on the recovery: the precompile call passes GAS (all remaining gas); the constant-gas staticcalls (100,000 and 5,000) go to other contracts (a hook and token0/token1 reads), not to the precompile.
- Ruled out: an upgrade path: the code has no upgradeTo or upgradeToAndCall selector and no delegatecall (scanner count 0).
- Ruled out: Permit2: approve and permit to the Permit2 address are special-cased (infinite allowance), and Permit2 verifies its own signatures; that is Permit2's matter, not this token's.
- Ruled out: what the address holds: about 0.00000018 ETH and none of its own tokens; most of the 555,555 TEST supply sits in the Uniswap v4 PoolManager and 27,778 with the owner.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
