---
id: contract-71534e93-rotate-signer-before-migrating
format: 2
title: Referral payouts stop if the claim signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; the admin can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x71534e930c7c16f1e374a21386ed378e15f2788b'
  code: bytecode
  code_url: https://etherscan.io/address/0x71534e930c7c16f1e374a21386ed378e15f2788b#code
  proxy_of: '0x0bc4cd9d7232c8674f8e53ba94039c1f2fd4aaba'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new signer with setSigner before the current signer key's account moves to real code.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0x0bc4cd9d7232c8674f8e53ba94039c1f2fd4aaba'
  has: 60019060a0016020604051602081039080840390855afa
  says: a STATICCALL to precompile 1 (ecrecover) forwarding all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0x0bc4cd9d7232c8674f8e53ba94039c1f2fd4aaba'
  has: 5b6001549091506001600160a01b03808316911614610e5157604051638baa57
  says: the recovered address is compared with storage slot 1 and a mismatch reverts with InvalidSignature (0x8baa579f)
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x0bc4cd9d7232c8674f8e53ba94039c1f2fd4aaba'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation never asks a signer through ERC-1271
  for:
  - notes
- id: signer
  call: '0x71534e930c7c16f1e374a21386ed378e15f2788b'
  fn: signer()(address)
  is: '0x50bf024684b02223fc07e7be03c1036ffec55543'
  says: the stored signer
  for:
  - what
- id: signereoa
  code: '0x50bf024684b02223fc07e7be03c1036ffec55543'
  is: empty
  says: the signer is a plain key account with no code
  for:
  - what
- id: usdt
  call: '0x71534e930c7c16f1e374a21386ed378e15f2788b'
  fn: usdt()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the token paid out is USDT
  for:
  - what
- id: sigbad
  call: '0x71534e930c7c16f1e374a21386ed378e15f2788b'
  from: '0x1111111111111111111111111111111111111111'
  data: '0x5eddd15700000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000000000000000000000713fb30000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041249c2af1b39559a9d2b0924f73fcfa5787b6147898daba4b275dfbc4b89186c069b177d44196ab449865cdb62936b4f63aff9ab433c7695dd6071d49d361bfec1c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x8baa579f'
  says: a claim signed by a key that is not the signer reverts with InvalidSignature
  for:
  - evidence-1
- id: sigok
  call: '0x71534e930c7c16f1e374a21386ed378e15f2788b'
  from: '0x1111111111111111111111111111111111111111'
  data: '0x5eddd15700000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000000000000000000000713fb30000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041249c2af1b39559a9d2b0924f73fcfa5787b6147898daba4b275dfbc4b89186c069b177d44196ab449865cdb62936b4f63aff9ab433c7695dd6071d49d361bfec1c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x71534e930c7c16f1e374a21386ed378e15f2788b':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
    '0xdac17f958d2ee523a2206206994597c13d831ec7':
      stateDiff:
        '0xab0b33254a7a4542dcb5ad82fc420f415d6b389ac206c97f2a95dc0de39da253': '0x00000000000000000000000000000000000000000000000000000000000f4240'
  is: ''
  says: with the signer slot set to a test key and 1 USDT given to the proxy, the same claim signed by that key
    pays out
  for:
  - evidence-1
  - what
- id: paused
  call: '0x71534e930c7c16f1e374a21386ed378e15f2788b'
  fn: paused()(bool)
  is: false
  says: claims are not paused
  for:
  - what
- id: usdtbal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x71534e930c7c16f1e374a21386ed378e15f2788b'
  is: 0
  says: the proxy holds no USDT
  for:
  - what
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x71534e930c7c16f1e374a21386ed378e15f2788b'
  is: 0
  says: the proxy holds no ETH
  for:
  - what
- id: admin
  call: '0x71534e930c7c16f1e374a21386ed378e15f2788b'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x50bf024684b02223fc07e7be03c1036ffec55543'
  is: true
  says: the signer address holds the default admin role
  for:
  - action
  - evidence-2
- id: rotate
  call: '0x71534e930c7c16f1e374a21386ed378e15f2788b'
  from: '0x50bf024684b02223fc07e7be03c1036ffec55543'
  data: '0x6c19e783000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: ''
  says: the admin can replace the signer with setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotateguard
  call: '0x71534e930c7c16f1e374a21386ed378e15f2788b'
  from: '0x1111111111111111111111111111111111111111'
  data: '0x6c19e783000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  reverts_with: '0xe2517d3f'
  says: an address without the admin role cannot call setSigner (AccessControlUnauthorizedAccount)
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-71534e93, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-125, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-1967 proxy running an unverified UUPS implementation (EIP-712 domain "TimeUniverse Referral")
    that pays USDT referral claims only on an ECDSA signature from one stored signer, an account with no code; no
    ERC-1271 path or code-size branch. Claims stop only if that account moves to real code: a migration notice,
    INFORMATIONAL, PQ-17 (was LOW); the signer can already void held claim signatures without migrating, so it is
    not a rechecked signature. The admin role, held by the signer''s own address, can set a new signer with setSigner
    first. Bytecode evidence only, so the card stays a candidate; the proxy holds no USDT or ETH at the block, whose
    stays empty, project left empty. Refuter agreed; no corrections.'
- who: "reader-125"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show ecrecover compared with stored signer (slot 1, an EOA); setSigner runs for the admin-role signer and reverts for others; 0 USDT/ETH, not paused."
  claims: "1bc19e8337cbd95de815e548da0e648bc3b079544e4c5e6ec3921d67650a6da0"
related: []
---

## What happens

This proxy pays USDT claims to callers holding an ECDSA signature of its stored signer, a plain key account. If that account takes real code, claims fail until the admin sets a new signer; an EIP-7702 delegation keeps working. It is not paused and holds no USDT or ETH.

## Evidence

- The [implementation](https://etherscan.io/address/0x0bc4cd9d7232c8674f8e53ba94039c1f2fd4aaba#code) recovers the claim signature with ecrecover and reverts unless it equals the stored signer.
- [setSigner](https://etherscan.io/address/0x71534e930c7c16f1e374a21386ed378e15f2788b#code) replaces the signer; only the admin role may call it, and the signer address holds that role.

## Reviewer notes

### Mechanism

The proxy delegates to a UUPS implementation with no verified source; read from its bytecode. claim(amount, deadline, signature) checks the caller is not blacklisted, amount is nonzero and the deadline not passed, hashes the EIP-712 struct Claim(address user,uint256 amount,uint256 nonce,uint256 deadline) with user = caller and the caller's nonce under the domain 'TimeUniverse Referral' version 1, recovers it through the ecrecover precompile with all remaining gas (offset 0x1fcc), and compares the result with storage slot 1 (signer()); a mismatch reverts with InvalidSignature (0x8baa579f, offset 0xe3c). On a match it bumps the nonce and transfers amount of USDT (slot 0) to the caller. A call with the signer slot replaced by a test key and a USDT balance given to the proxy succeeds with a signature built by that key; without the override the same call reverts with InvalidSignature. setSigner (offset 0xee4) is guarded by onlyRole(DEFAULT_ADMIN_ROLE); a simulated call from the signer address succeeds, from another address it reverts with AccessControlUnauthorizedAccount. The signer address has no code and nonce 105 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the selector isValidSignature(bytes32,bytes) is absent from the implementation's code (check no1271).
- Ruled out: a fixed gas amount for the recovery: the call to the precompile passes GAS, so nothing breaks under EIP-8151 with nobody migrating (check ecrec).
- Ruled out: a direct path: claim pays only on the signer's signature; the admin can move tokens out through queueWithdrawal and executeWithdrawal after a delay, which is not the claim path.
- Ruled out: other admin-role holders and tokens other than USDT and ETH were not read (logs needed); the card claims neither.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
