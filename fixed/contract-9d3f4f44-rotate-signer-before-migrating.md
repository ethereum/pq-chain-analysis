---
id: contract-9d3f4f44-rotate-signer-before-migrating
format: 2
title: The stored order signer must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signer's account takes real code; the admin can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9d3f4f44ca6eb2b57ae42fa32bc464809c85bb53'
  code: bytecode
  code_url: https://etherscan.io/address/0x9d3f4f44ca6eb2b57ae42fa32bc464809c85bb53#code
  copies: 3
  family: a0c475332c113c438a305143bc9c543b
  upgradeable: 'no'
  admin: '0xa8c0a76cd2fb1bf60bc81c5efcfdc8f1b60b52bc'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the stored signer key through the admin setter before the signer's account takes real code.
evidence_level: bytecode
checks:
- id: signer-key
  call: '0x9d3f4f44ca6eb2b57ae42fa32bc464809c85bb53'
  data: '0xc1b3cc30'
  is: '0x0000000000000000000000002e6d7f178e3316abf8495ce15e684e1925323aa9'
  says: the stored signer key is 0x2e6d7f178e3316abf8495ce15e684e1925323aa9
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  bytecode: '0x9d3f4f44ca6eb2b57ae42fa32bc464809c85bb53'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the code holds the half-order bound of the standard ECDSA recovery
  for:
  - evidence-1
  - what
- id: ecrecover-gas
  bytecode: '0x9d3f4f44ca6eb2b57ae42fa32bc464809c85bb53'
  has: 60015afa15
  says: a staticcall to precompile 1 forwards all remaining gas
  for:
  - evidence-1
- id: no-1271
  bytecode: '0x9d3f4f44ca6eb2b57ae42fa32bc464809c85bb53'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x9d3f4f44ca6eb2b57ae42fa32bc464809c85bb53'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: usdt-transfer
  bytecode: '0x9d3f4f44ca6eb2b57ae42fa32bc464809c85bb53'
  has: a9059cbb
  says: the code can call transfer on a token
  for:
  - what
- id: setter
  bytecode: '0x9d3f4f44ca6eb2b57ae42fa32bc464809c85bb53'
  has: 63c60fedf0
  says: the dispatcher holds the signer setter's selector 0xc60fedf0
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-role
  call: '0x9d3f4f44ca6eb2b57ae42fa32bc464809c85bb53'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xa8c0a76cd2fb1bf60bc81c5efcfdc8f1b60b52bc'
  is: true
  says: the Safe holds the default admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-safe
  call: '0xa8c0a76cd2fb1bf60bc81c5efcfdc8f1b60b52bc'
  fn: getThreshold()(uint256)
  is: 1
  says: the admin is a Safe whose threshold is 1
  for:
  - action
  - evidence-2
- id: signer-eoa
  code: '0x2e6d7f178e3316abf8495ce15e684e1925323aa9'
  is: empty
  says: the stored signer has no code
  for:
  - what
- id: not-paused
  call: '0x9d3f4f44ca6eb2b57ae42fa32bc464809c85bb53'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: usdt-zero
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9d3f4f44ca6eb2b57ae42fa32bc464809c85bb53'
  is: 0
  says: the contract holds no USDT
  for:
  - what
- id: eth-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9d3f4f44ca6eb2b57ae42fa32bc464809c85bb53'
  is: 0
  says: the contract holds no ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-9d3f4f44, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The stored order signer must be replaced before its account takes real code. Its USDT payout function
    accepts an order signed by one stored signer key, checked with ECDSA. A signer account that takes real code
    stops counting and its orders revert; an EIP-7702 delegation keeps working. The admin, a Safe, can replace the
    key. It is not paused and holds no USDT or ETH. Replace the stored signer key through the admin setter before
    the signer''s account takes real code. INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter agree.'
related: []
---

## What happens

Its USDT payout function accepts an order signed by one stored signer key, checked with ECDSA. A signer account that takes real code stops counting and its orders revert; an EIP-7702 delegation keeps working. The admin, a Safe, can replace the key. It is not paused and holds no USDT or ETH.

## Evidence

- [The bytecode](https://etherscan.io/address/0x9d3f4f44ca6eb2b57ae42fa32bc464809c85bb53#code) recovers a signature with ECDSA and matches it to the stored signer 0x2e6d7f178e3316abf8495ce15e684e1925323aa9.
- [The admin Safe](https://etherscan.io/address/0xa8c0a76cd2fb1bf60bc81c5efcfdc8f1b60b52bc#code) holds the default admin role, which calls the signer setter.

## Reviewer notes

### Mechanism

Unverified bytecode, read by disassembly. The order function (selector 0xac5a62dd, entry offset 2223) requires a caller holding a role, an unexpired deadline and a non-zero stored signer (storage slot 0x0a, getter 0xc1b3cc30). It then builds a 65-byte signature and runs an OpenZeppelin-style ECDSA recovery (precompile 0x01 at offset 11441, all gas forwarded, offset 10932 wrapper called from 2655). A failed recovery reverts; the recovered address is compared with slot 0x0a (offsets 2668-2682) and a mismatch reverts. The USDT transfer (selector 0xa9059cbb, offset 10148, the only CALL in the code) is reached only from this function. The signer is replaced by selector 0xc60fedf0 (offsets 1747-1824): it requires the default admin role (role-0 mapping, check at offset 9326), rejects the zero address and writes slot 0x0a. The default admin is the Safe 0xa8c0a76c...52bc, threshold 1.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code, and its only STATICCALLs are two USDT reads (offsets 3111, 7198) and the recovery.
- Ruled out: a fixed gas amount for the recovery: the call forwards all gas (PUSH1 01, GAS, STATICCALL), so no gas finding.
- Ruled out: a direct payout path without a signature: the only CALL in the code is the token transfer, reached from the signed order function alone; no other function pays out.
- Ruled out: a signature held by another party and checked later: the signer is the contract's own stored key, not a counterparty's voucher.
- Ruled out: the signer already holds real code: it has no code and has never sent a transaction (nonce 0), so its key is presumed live.
- Ruled out: the order caller role (map at slot hash 0x8e7d5950...) is held by whom is not read: the event logs would show it; not needed for this notice.
- Ruled out: two other addresses run the same code (study count); each is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
