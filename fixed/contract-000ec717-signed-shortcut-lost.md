---
id: contract-000ec717-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose permit, not approve
status: candidate
severity: INFORMATIONAL
justification: Only the signed permit stops for a holder who moves to real code; the holder can still call approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x000ec7178a2001dc889454eb56c6f72cbb00a8c9'
  code: bytecode
  code_url: https://etherscan.io/address/0x000ec7178a2001dc889454eb56c6f72cbb00a8c9#code
  proxy_of: '0x81d0e61a47cc9cd041f6bb4e5f53685c687e65c7'
  copies: 47
  family: 7582f2b42c5d3627a58871ccfd516b44
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their accounts take real code, and that calling approve still works.
evidence_level: bytecode
checks:
- id: clone
  code: '0x000ec7178a2001dc889454eb56c6f72cbb00a8c9'
  is: contract
  bytes: 45
  says: the address is a 45-byte clone, not code of its own
  for:
  - notes
- id: target
  bytecode: '0x000ec7178a2001dc889454eb56c6f72cbb00a8c9'
  has: 81d0e61a47cc9cd041f6bb4e5f53685c687e65c7
  says: the clone delegates to 0x81d0e61a47cc9cd041f6bb4e5f53685c687e65c7, whose code runs here
  for:
  - notes
- id: impl
  code: '0x81d0e61a47cc9cd041f6bb4e5f53685c687e65c7'
  is: contract
  bytes: 4254
  says: the code the clone runs is 4,254 bytes, unverified
  for:
  - notes
- id: permit
  selector: '0x81d0e61a47cc9cd041f6bb4e5f53685c687e65c7'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the token code has the ERC-2612 permit function
  for:
  - what
- id: approve
  selector: '0x81d0e61a47cc9cd041f6bb4e5f53685c687e65c7'
  fn: approve(address,uint256)
  says: the token code has the ERC-20 approve function
  for:
  - what
- id: signer
  bytecode: '0x81d0e61a47cc9cd041f6bb4e5f53685c687e65c7'
  has: 5b1681810361027357610271868686610cd1565b005b86516325c00723
  says: permit approves only when the recovered address equals the owner, else reverts ERC2612InvalidSigner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: noerc1271
  bytecode: '0x81d0e61a47cc9cd041f6bb4e5f53685c687e65c7'
  has: 1626ba7e
  absent: true
  says: the token code never asks a holder with code through ERC-1271
  for:
  - evidence-1
  - what
- id: approvecall
  bytecode: '0x81d0e61a47cc9cd041f6bb4e5f53685c687e65c7'
  has: 5b6024359033610cd156
  says: approve passes the caller as owner to the same allowance routine permit uses
  for:
  - action
  - evidence-2
  - justification
  - what
- id: allgas
  bytecode: '0x81d0e61a47cc9cd041f6bb4e5f53685c687e65c7'
  has: 60015afa
  says: the recovery calls the ecrecover precompile with all remaining gas
  for:
  - notes
- id: inited
  storage: '0x000ec7178a2001dc889454eb56c6f72cbb00a8c9'
  slot: 10
  is: 1
  says: this clone is initialized at the block (slot 10 holds 1)
  for:
  - what
- id: supply
  call: '0x000ec7178a2001dc889454eb56c6f72cbb00a8c9'
  fn: totalSupply()(uint256)
  is: 0
  says: the token has no supply at the block
  for:
  - what
- id: initonce
  bytecode: '0x81d0e61a47cc9cd041f6bb4e5f53685c687e65c7'
  has: 5b90600a549160ff8316610321576001600160a01b03169283156103145760ff198316600117600a55
  says: initialize runs once (flag in slot 10), refuses a zero vault, and stores the vault
  for:
  - what
- id: mintvault
  bytecode: '0x81d0e61a47cc9cd041f6bb4e5f53685c687e65c7'
  has: 5b60085460243592916001600160a01b03918216330361071057
  says: mint jumps to a revert unless the caller is the vault stored in slot 8
  for:
  - what
- id: onlyvault
  bytecode: '0x81d0e61a47cc9cd041f6bb4e5f53685c687e65c7'
  has: 5b8251638d1af8bd60e01b
  says: that revert is OnlyVault
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-000ec717, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-82, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified code, read from its bytes: a 45-byte clone whose token code checks permit with ECDSA
    only against the owner, beside approve for the caller. The clone is initialized, has no supply at the block,
    and only its vault can mint. Re-rated from LOW to INFORMATIONAL (PQ-19), a migration notice; a candidate at
    bytecode level. The refuter agreed; no correction by the reader.'
- who: "reader-82"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit reverts unless the recovered address is the owner, no ERC-1271 (signer, noerc1271); approve uses the same routine for the caller (approvecall); clone initialized (inited)"
  claims: "bf2c258f94a327949b24c889ddad700d34be2a0a9c7f54cacdb1131971fc4da1"
related: []
---

## What happens

This token lets a holder approve a spender by a signed permit or by calling approve. It has no supply at the block; only its vault, set once at initialization, can mint. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit.

## Evidence

- In the [token code](https://etherscan.io/address/0x81d0e61a47cc9cd041f6bb4e5f53685c687e65c7#code), permit compares the recovered address with the holder and has no ERC-1271 path.
- In the [token code](https://etherscan.io/address/0x81d0e61a47cc9cd041f6bb4e5f53685c687e65c7#code), approve sets the allowance for the caller through the same routine as permit.

## Reviewer notes

### Mechanism

The address is a 45-byte clone of 0x81d0e61a47cc9cd041f6bb4e5f53685c687e65c7 (4,254 bytes, unverified; read from its bytecode, no decompiler). The dispatcher sends permit (0xd505accf) to a path that reverts with ERC2612ExpiredSignature (0x62791302, pushed as 0x313c8981 shifted left by one) after the deadline, increments the owner's nonce (a mapping at slot 7), hashes the EIP-712 digest (0x1901 prefix) and recovers the signer through the ecrecover precompile with all remaining gas (PUSH1 1, GAS, STATICCALL). The recovered address is compared with the owner argument: equal goes to the approve routine at 0xcd1, which writes the allowance and logs Approval; unequal reverts with ERC2612InvalidSigner (0x4b800e46, pushed as 0x25c00723 shifted). approve (0x095ea7b3) jumps to the same routine with CALLER as the owner. initialize(address,uint256) reverts once the flag in slot 10 is set and on a zero vault (ZeroAddress), else sets the flag, the vault in slot 8 and a series id in slot 9. mint (0x40c10f19) reverts with OnlyVault (0x8d1af8bd) unless the caller is the vault in slot 8. At the block this clone is initialized (slot 10 is 1) and its totalSupply is 0.

### Checks

- Header facts: this address alone, at block 26,438,999; 47 addresses run this code.
- Ruled out: a fixed gas budget: the recovery forwards all remaining gas (PUSH1 1, GAS, STATICCALL).
- Ruled out: an ERC-1271 path: neither 0x1626ba7e, its shifted push, nor 0x20c13b0b is in the code; the recovery is the code's only external call.
- Ruled out: a no-verified-source set-aside: neither Sourcify nor Etherscan has source for this code and the dossier records no call in the 90 days to the block, but the clone is initialized and its vault can mint again.

### Questions

- Whose money would this token carry: who holds what the vault mints, and does the vault still mint?
- The dossier records no call in the 90 days to the block, while the old row says 10 calls, the last on 2026-09-05: which is right?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
