---
id: contract-148c4ad2-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose permit; approve still works
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its own account to real code loses permit; it can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x148c4ad20c5e0c533d705725df76509583c0ee83'
  code: bytecode
  code_url: https://etherscan.io/address/0x148c4ad20c5e0c533d705725df76509583c0ee83#code
  proxy_of: '0xb5c31a0e22cae98ac08233e512bd627885aa24e5'
  copies: 28
  family: d1842b189d98ad2b42acd34adcc2590b
  upgradeable: 'no'
  admin: '0x0d492b8b6c24b8e593e9a4ba12e213680ed0f4d5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops for accounts with real code, and that they can still call approve directly.
evidence_level: bytecode
checks:
- id: selpermit
  selector: '0xb5c31a0e22cae98ac08233e512bd627885aa24e5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the token's code has permit
  for:
  - what
- id: selapprove
  selector: '0xb5c31a0e22cae98ac08233e512bd627885aa24e5'
  fn: approve(address,uint256)
  says: the token's code has approve
  for:
  - what
- id: ecrec
  bytecode: '0xb5c31a0e22cae98ac08233e512bd627885aa24e5'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: permitcmp
  bytecode: '0xb5c31a0e22cae98ac08233e512bd627885aa24e5'
  has: 8973ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614611452576040517f08c379a000000000000000000000000000000000000000000000000000000000815260206004820152601e60248201527f45524332305065726d69743a20696e76616c6964207369676e6174757265
  says: 'permit compares the recovered address with the holder argument and reverts with ''ERC20Permit: invalid
    signature'' when they differ'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permitapprove
  bytecode: '0xb5c31a0e22cae98ac08233e512bd627885aa24e5'
  has: 5b61145d8a8a8a61199356
  says: on a match, permit calls the internal approve at 0x1993 with holder, spender and value
  for:
  - what
- id: approve
  bytecode: '0xb5c31a0e22cae98ac08233e512bd627885aa24e5'
  has: 5b600061061c33848461199356
  says: approve calls the same internal approve with the caller as the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0xb5c31a0e22cae98ac08233e512bd627885aa24e5'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - what
- id: owner
  call: '0x148c4ad20c5e0c533d705725df76509583c0ee83'
  fn: owner()(address)
  is: '0x0d492b8b6c24b8e593e9a4ba12e213680ed0f4d5'
  says: 'the clone is initialized: it has an owner at the block'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-148c4ad2, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified code behind a clone, read from its bytes: permit compares the ecrecover result with
    the holder and then approves, beside approve for the caller; no ERC-1271 path; the clone is initialized. Re-rated
    from LOW to INFORMATIONAL (PQ-19), a migration notice; a candidate at bytecode level. The refuter agreed; no
    correction by the reader.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: clone's permit compares ecrecover with the holder then approves (ecrec, permitcmp, permitapprove); approve uses the caller (approve); no ERC-1271 (no1271); initialized (owner)"
  claims: "80412b8e070ba793cdba243a6b680e57bd43bd3f486f2cf5d7bc7ec2f77403d4"
related: []
---

## What happens

This token lets a holder set an allowance by a signed permit or by calling approve. Permit recovers the signer with ECDSA and requires it to be the holder, with no ERC-1271 path. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve stays open.

## Evidence

- [The token's code](https://etherscan.io/address/0xb5c31a0e22cae98ac08233e512bd627885aa24e5#code) checks permit with ecrecover against the holder, and approve sets the caller's own allowance.

## Reviewer notes

### Mechanism

The address is a minimal clone of 0xb5c31a0e...24e5 (unverified). permit (0xd505accf) checks the deadline against the block time (offset 0x12c8), takes and increments the holder's nonce (mapping at slot 0xce, offset 0x233b), builds the EIP-712 digest, and recovers the signer through the ecrecover precompile (STATICCALL to address 1 at offset 0x28f8, with OpenZeppelin's ECDSA checks of s and v). It then compares the recovered address with the owner argument (offset 0x13be) and reverts with 'ERC20Permit: invalid signature' when they differ; on a match it calls the internal approve at 0x1993. approve (0x095ea7b3, offset 0x060f) calls the same internal approve with the caller as owner, with no policy check. Under EIP-8151 the recovery returns nothing for a holder whose account has real code, so permit reverts for that holder, while approve keeps working.

### Checks

- Header facts: this address alone, at block 26,438,999; 28 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the bytes 1626ba7e are absent from the implementation's code.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to the precompile forwards GAS (offset 0x28f7).
- Ruled out: a signature that another party relies on later: permit is checked in the same call that sets the allowance.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
