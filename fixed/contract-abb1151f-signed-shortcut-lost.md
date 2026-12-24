---
id: contract-abb1151f-signed-shortcut-lost
format: 2
title: Smart account owner with real code loses signed operations, keeps direct execute
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xabb1151f65d2145e81640181579eaf7e5eae7834'
  code: bytecode
  code_url: https://etherscan.io/address/0xabb1151f65d2145e81640181579eaf7e5eae7834#code
  proxy_of: '0x741213ab93eff47f6c26fc5ddfda9d56a66d04e8'
  copies: 24
  family: dc4d14ac34c359b496272e6b86e1c26f
  upgradeable: 'yes'
  admin: '0x2e8ebe9d5ee819c08a3c4c36faba2f32ebe59707'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Owner 0x2e8ebe9d should call execute directly, or upgrade the account, before moving its own account to
  real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0xabb1151f65d2145e81640181579eaf7e5eae7834'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000741213ab93eff47f6c26fc5ddfda9d56a66d04e8'
  says: the account runs this implementation
  for:
  - notes
- id: owner
  call: '0xabb1151f65d2145e81640181579eaf7e5eae7834'
  fn: owner()(address)
  is: '0x2e8ebe9d5ee819c08a3c4c36faba2f32ebe59707'
  says: the account's single owner key
  for:
  - action
  - what
- id: owner-code
  code: '0x2e8ebe9d5ee819c08a3c4c36faba2f32ebe59707'
  is: empty
  says: the owner has no code at the block
  for:
  - notes
- id: owner-nonce
  nonce: '0x2e8ebe9d5ee819c08a3c4c36faba2f32ebe59707'
  is: 79
  says: the owner account has sent 79 transactions
  for:
  - notes
- id: ep
  call: '0xabb1151f65d2145e81640181579eaf7e5eae7834'
  fn: entryPoint()(address)
  is: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: the ERC-4337 EntryPoint that relays signed operations
  for:
  - what
- id: opnonce
  call: '0xabb1151f65d2145e81640181579eaf7e5eae7834'
  fn: getNonce()(uint256)
  is: '8'
  says: 'the account''s EntryPoint nonce: 8 user operations ran'
  for:
  - notes
- id: validate
  selector: '0x741213ab93eff47f6c26fc5ddfda9d56a66d04e8'
  fn: validateUserOp((address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes),bytes32,uint256)
  says: the implementation validates signed user operations
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0x741213ab93eff47f6c26fc5ddfda9d56a66d04e8'
  has: 60019060a0016020604051602081039080840390855afa
  says: a signature is recovered by a STATICCALL to the ecrecover precompile (address 1) with all remaining gas
  for:
  - what
- id: no1271
  bytecode: '0x741213ab93eff47f6c26fc5ddfda9d56a66d04e8'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the implementation
  for:
  - what
- id: direct
  call: '0xabb1151f65d2145e81640181579eaf7e5eae7834'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x2e8ebe9d5ee819c08a3c4c36faba2f32ebe59707'
  is: 0x
  says: the owner calls execute directly with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: others
  call: '0xabb1151f65d2145e81640181579eaf7e5eae7834'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'account: not Owner or EntryPoint'
  says: anyone else is refused
  for:
  - evidence-1
  - what
- id: upgrade-owner
  call: '0xabb1151f65d2145e81640181579eaf7e5eae7834'
  data: '0x3659cfe6000000000000000000000000741213ab93eff47f6c26fc5ddfda9d56a66d04e8'
  from: '0x2e8ebe9d5ee819c08a3c4c36faba2f32ebe59707'
  is: 0x
  says: the owner can call upgradeTo directly
  for:
  - action
  - justification
- id: upgrade-others
  call: '0xabb1151f65d2145e81640181579eaf7e5eae7834'
  data: '0x3659cfe6000000000000000000000000741213ab93eff47f6c26fc5ddfda9d56a66d04e8'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: only owner
  says: upgradeTo is owner-gated
  for:
  - notes
- id: inited
  call: '0xabb1151f65d2145e81640181579eaf7e5eae7834'
  fn: initialize(address)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'Initializable: contract is already initialized'
  says: the account is initialized
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xabb1151f65d2145e81640181579eaf7e5eae7834'
  is: '0'
  says: the account holds no ETH at the block
  for:
  - notes
- id: validate-sel
  bytecode: '0x741213ab93eff47f6c26fc5ddfda9d56a66d04e8'
  has: '3a871cdd'
  says: the runtime code has the validateUserOp selector
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: handleops-open
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  data: '0x1fad948c0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "EntryPoint v0.6 runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
  for: [what, justification]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-abb1151f, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-11, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: In-use EIP-1967 proxy to an unverified SimpleAccount-style ERC-4337 wallet (EntryPoint v0.6): signed
    operations check the stored owner 0x2e8ebe9d with ECDSA, but the owner (no code, 79 transactions) can call execute
    and upgradeTo directly, so only the signed path stops: signed-shortcut-lost, INFORMATIONAL PQ-19, not signer-upgrade-only
    HIGH. Holds 0 ETH. 23 other copies were not read. Refuter agrees.'
- who: "reader-11"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 15 checks pass: an EIP-1967 proxy to a SimpleAccount-style implementation; validateUserOp recovers the owner with ECDSA, with no ERC-1271; the owner's direct execute and upgrade succeed and others are refused. No other card covers this address."
  claims: "0f91aed8618133e556b0be580ba804ab485494a82c646d1f678897835eaffef7"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; the direct execute path is the card's own PQ-19 point."
  claims: "cbdf1311220bdb0c31655a033d9565c7ebe01188f53cec20fc7759311c0bbbff"
related: []
---

## What happens

This ERC-4337 smart account runs a user operation when owner 0x2e8ebe9d signs it with ECDSA, or when the owner calls execute itself. If the owner's account takes real code, it can send its own operation to EntryPoint v0.6: its wallet runs first and vouches, so the signature still counts.

## Evidence

- The [implementation](https://etherscan.io/address/0x741213ab93eff47f6c26fc5ddfda9d56a66d04e8#code) validates user operations, and an execute call from the owner succeeds at the block while others are refused.

## Reviewer notes

### Mechanism

The EIP-1967 proxy delegates to an unverified implementation whose selectors and revert strings match eth-infinitism SimpleAccount for EntryPoint v0.6 (0x5ff137d4). validateUserOp, called by the EntryPoint, recovers the user operation's signer with the ecrecover precompile (a STATICCALL to address 1 forwarding all gas) and accepts it only if it equals the stored owner. execute and executeBatch accept a call from the EntryPoint or from the owner directly ('account: not Owner or EntryPoint' otherwise), and upgradeTo is owner-gated ('only owner'). There is no ERC-1271 isValidSignature. An owner whose account takes real code loses relayed operations but can still call execute and upgradeTo itself. The account is initialized (initialize reverts), its stored owner is an EOA without code with nonce 79, the EntryPoint nonce is 8, and it holds no ETH at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 24 addresses run this code.
- Ruled out: a key that only an upgrade replaces locking the account (the old claim): the owner itself can call execute and upgradeTo directly; both eth_calls from the owner return success at the block.
- Ruled out: an ERC-1271 path: selector 0x1626ba7e is absent from the implementation.
- Ruled out: breaks by itself: the recovery forwards all remaining gas (GAS before STATICCALL), not a fixed amount.
- Ruled out: unused implementation: this address is an initialized proxy with its own owner and 8 executed user operations.
- Ruled out: other copies of this code (23 more addresses per the old row) are not read here; each is its own row.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5003: re-judged by the self-bundling ruling: covered.
