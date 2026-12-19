---
id: contract-d96ce560-rotate-signer-before-migrating
format: 2
title: Etherwaifu Chibi whitelist signer must be replaced before taking real code
status: candidate
severity: INFORMATIONAL
justification: Whitelist mints stop if the signer moves to real code; the admin can grant the role to a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd96ce560fe8f63295c679187775b2e503a2d8e5b'
  code: bytecode
  code_url: https://etherscan.io/address/0xd96ce560fe8f63295c679187775b2e503a2d8e5b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4574ca86141ca75f725cd99d07dab120b9cca5d2'
value:
  usd: 135
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Grant the whitelist signer role to a new key and revoke the old one before the signer's account takes real
  code.
evidence_level: bytecode
checks:
- id: mint
  selector: '0xd96ce560fe8f63295c679187775b2e503a2d8e5b'
  fn: mint(uint256,uint256,uint8,bytes32,bytes32)
  says: the signed mint(uint256,uint256,uint8,bytes32,bytes32) is in the code
  for:
  - evidence-1
  - what
- id: revert
  bytecode: '0xd96ce560fe8f63295c679187775b2e503a2d8e5b'
  has: 6d696e743a2077686974656c697374207369676e6174757265207665726966
  says: the code carries the revert for a recovered signer without the whitelist signer role
  for:
  - evidence-1
  - justification
  - what
- id: count
  call: '0xd96ce560fe8f63295c679187775b2e503a2d8e5b'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: 1
  says: one account holds the whitelist signer role
  for:
  - evidence-2
- id: signer
  call: '0xd96ce560fe8f63295c679187775b2e503a2d8e5b'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - 0
  is: '0x5ff24fab8e639f0f3c33d53b4f5cf5991219801e'
  says: the whitelist signer
  for:
  - evidence-2
  - justification
  - what
- id: signercode
  code: '0x5ff24fab8e639f0f3c33d53b4f5cf5991219801e'
  is: empty
  says: the signer is a plain account
  for:
  - notes
- id: admin
  call: '0xd96ce560fe8f63295c679187775b2e503a2d8e5b'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x4574ca86141ca75f725cd99d07dab120b9cca5d2'
  is: true
  says: the admin holds the default admin role
  for:
  - action
  - justification
  - what
- id: roleadmin
  call: '0xd96ce560fe8f63295c679187775b2e503a2d8e5b'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the default admin role administers the whitelist signer role
  for:
  - notes
- id: grant
  selector: '0xd96ce560fe8f63295c679187775b2e503a2d8e5b'
  fn: grantRole(bytes32,address)
  says: grantRole is in the code
  for:
  - action
  - justification
- id: revoke
  selector: '0xd96ce560fe8f63295c679187775b2e503a2d8e5b'
  fn: revokeRole(bytes32,address)
  says: revokeRole is in the code
  for:
  - action
- id: state
  call: '0xd96ce560fe8f63295c679187775b2e503a2d8e5b'
  fn: saleState()(uint8)
  is: 0
  says: the sale is in state 0, where mint reverts
  for:
  - what
- id: setstate
  bytecode: '0xd96ce560fe8f63295c679187775b2e503a2d8e5b'
  has: 73657453616c6553746174653a206e6f207065726d697373696f6e
  says: setSaleState is gated to the admin role
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d96ce560-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified code, read from a decompilation. mint(uint256,uint256,uint8,bytes32,bytes32), in sale
    state 1 (private auction), recovers an address with ecrecover and requires it to hold role 0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6,
    else reverts ''mint: whitelist signature verification fail''. The role''s admin is role 0 (DEFAULT_ADMIN_ROLE),
    held by one EOA, which can grantRole/revokeRole and setSaleState. saleState() is 0 at the block, so mint reverts
    ''not in sale state'' until the admin sets a state again. INFORMATIONAL PQ-17 (was LOW); a candidate on bytecode
    evidence, as the author found and the refuter agrees.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a passing check (signed mint and its role-check revert in the code, one plain-account signer, default admin able to grant and revoke the role, sale state 0), and the name is name() on chain; an INFORMATIONAL PQ-17 migration notice with liveness impact and an admin rotation as the action follows the rules."
  claims: "2eb79453b0b7dc852a9a3113f3c5637ad822eab5091f28a0e61f10e115da5b09"
related: []
---

## What happens

Etherwaifu Chibi's whitelist mint accepts an ECDSA signature from a key that holds its whitelist signer role. If that key's account takes real code, the signature stops counting; an EIP-7702 delegation keeps working. The sale is closed at the block; the admin can reopen it.

## Evidence

- The [contract's code](https://etherscan.io/address/0xd96ce560fe8f63295c679187775b2e503a2d8e5b#code) rejects a mint whose recovered signer lacks the whitelist signer role.
- One [account](https://etherscan.io/address/0x5ff24fab8e639f0f3c33d53b4f5cf5991219801e) holds the whitelist signer role at the block.

## Reviewer notes

### Mechanism

Unverified code, read from a decompilation. mint(uint256,uint256,uint8,bytes32,bytes32), in sale state 1 (private auction), recovers an address with ecrecover and requires it to hold role 0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6, else reverts 'mint: whitelist signature verification fail'. The role's admin is role 0 (DEFAULT_ADMIN_ROLE), held by one EOA, which can grantRole/revokeRole and setSaleState. saleState() is 0 at the block, so mint reverts 'not in sale state' until the admin sets a state again.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas for the recovery: the decompiled ecrecover call forwards gas() and the scan found no constant gas
- Ruled out: an ERC-1271 path for the signer: the role check is on the recovered address only
- Ruled out: an unset signer: one EOA holds the role at the block

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
