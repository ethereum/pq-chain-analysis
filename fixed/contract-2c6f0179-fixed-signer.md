---
id: contract-2c6f0179-fixed-signer
format: 2
title: Signed calls through this wallet stop if its fixed operator key takes real code
status: candidate
severity: INFORMATIONAL
justification: Only the operator's signed path stops if its account takes real code; each account can still act
  by calling itself.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2c6f01799fa9db1e7f2797e5ba892b72b865571d'
  code: bytecode
  code_url: https://etherscan.io/address/0x2c6f01799fa9db1e7f2797e5ba892b72b865571d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 101
impact: liveness
action: Keep the operator key's account free of real code, or deploy new code with another key before that key migrates.
evidence_level: bytecode
checks:
- id: code
  code: '0x2c6f01799fa9db1e7f2797e5ba892b72b865571d'
  is: contract
  bytes: 17382
  says: the address holds the full 17,382-byte code itself, not a delegation indicator
  for:
  - what
- id: deleg-1
  code: '0x04bb8a7b2e48ee7e88ddc84ced20145d1f2c34c2'
  is: delegation
  target: '0x2c6f01799fa9db1e7f2797e5ba892b72b865571d'
  says: this account's code is an EIP-7702 delegation to the code at this address
  for:
  - evidence-2
  - what
- id: deleg-2
  code: '0x2daae24682082436d09ebbc7867fb76089868fdc'
  is: delegation
  target: '0x2c6f01799fa9db1e7f2797e5ba892b72b865571d'
  says: a second account's code is an EIP-7702 delegation to this address
  for:
  - evidence-2
  - what
- id: op-getter
  call: '0x2c6f01799fa9db1e7f2797e5ba892b72b865571d'
  data: '0x40e3529d'
  is: '0x000000000000000000000000135e7a48d77953da1f973602e0af24108de56bfb'
  says: the contract reports 0x135e…6bfb as the key its signed calls must recover
  for:
  - evidence-1
- id: op-cmp
  bytecode: '0x2c6f01799fa9db1e7f2797e5ba892b72b865571d'
  has: 73135e7a48d77953da1f973602e0af24108de56bfb73ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614
  says: the recovered signer is compared with the constant 0x135e…6bfb written into the code
  for:
  - evidence-1
  - what
- id: self-guard
  bytecode: '0x2c6f01799fa9db1e7f2797e5ba892b72b865571d'
  has: 3073ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff160315611a5857
  says: the check is skipped when the caller is the address the code runs at
  for:
  - evidence-1
  - justification
  - what
- id: ecr-gas
  bytecode: '0x2c6f01799fa9db1e7f2797e5ba892b72b865571d'
  has: 6020604051602081039080840390855afa
  says: the signer is recovered by the ecrecover precompile with all remaining gas, not a fixed amount
  for:
  - evidence-1
- id: gated-token
  bytecode: '0x2c6f01799fa9db1e7f2797e5ba892b72b865571d'
  has: 61190f565b8573ffffffffffffffffffffffffffffffffffffffff166323b872dd3087876040518463ffffffff1660e01b8152600401611449
  says: a function runs the check and then transfers tokens from the account's own address
  for:
  - what
- id: gated-nft
  bytecode: '0x2c6f01799fa9db1e7f2797e5ba892b72b865571d'
  has: 61190f565b8573ffffffffffffffffffffffffffffffffffffffff166323b872dd3087876040518463ffffffff1660e01b81526004016105cc
  says: a function runs the check and then transfers an NFT from the account's own address
  for:
  - what
- id: gated-eth
  bytecode: '0x2c6f01799fa9db1e7f2797e5ba892b72b865571d'
  has: 61190f565b5f5f85146110ab57846110ad565b47
  says: a function runs the check and then sends the account's own ETH
  for:
  - what
- id: bad-sig
  call: '0x2c6f01799fa9db1e7f2797e5ba892b72b865571d'
  data: '0x833a488800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: BAD_SIG
  says: a call from another address with no valid key signature reverts BAD_SIG at the block
  for:
  - what
- id: self-call
  call: '0x2c6f01799fa9db1e7f2797e5ba892b72b865571d'
  data: '0x833a488800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000000'
  from: '0x2c6f01799fa9db1e7f2797e5ba892b72b865571d'
  is: 0x
  says: the same call from the address itself skips the signature and succeeds
  for:
  - justification
  - what
- id: op-code
  code: '0x135e7a48d77953da1f973602e0af24108de56bfb'
  is: empty
  says: the key's account holds no code, so a recovery returns it today
  for:
  - action
  - evidence-3
  - justification
  - what
- id: op-nonce
  nonce: '0x135e7a48d77953da1f973602e0af24108de56bfb'
  is: 0
  says: the key's account has never sent a transaction
  for:
  - evidence-3
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2c6f01799fa9db1e7f2797e5ba892b72b865571d'
  is: '0'
  says: the address holds no ETH at the block
  for:
  - notes
- id: no-1271
  selector: '0x2c6f01799fa9db1e7f2797e5ba892b72b865571d'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code holds no ERC-1271 selector, so a key with code is never asked through it
  for:
  - notes
- id: pay-tx
  tx: '0x0c8445367c3f8e9afbc6b1ee9a580c999b518749e0055fae4815aa3b8491dfbb'
  to: '0x2c6f01799fa9db1e7f2797e5ba892b72b865571d'
  ok: true
  says: a payment call to this address succeeded in block 26,071,537
  for:
  - notes
- id: eip-ref
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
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
- who: r-2c6f0179, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-67, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: 0x2c6f0179 is the EIP-7702 delegate itself (17,382 bytes): nine asset-moving arms need a signature
    from one key fixed in the code (0x135e…6bfb, a PUSH20 constant compared by the only ecrecover site), and no
    call changes it, while a self-call skips the check so each account can still act by calling itself. Kept as
    INFORMATIONAL, PQ-17 (migration notice), a candidate on bytecode evidence. Live at the block: the key has no
    code, a call with a future deadline and no signature reverts BAD_SIG, and the same call from the address itself
    succeeds. Who holds the key is not established, so the action names the key. Refuter agreed; no corrections.
    Checked with verify_card.py (accept).'
- who: "reader-67"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The address is the 7702 delegate (17,382 bytes); the operator key 0x135e is a PUSH20 constant compared by the only ecrecover site, no SSTORE or setter, and a self-call skips the check so an account can still act"
  claims: "8b0995226053c196f9b925fd9e5f6c7e0461ad572d4c06222fdca6ac753619f6"
related: []
---

## What happens

This is the code EIP-7702 accounts run. Its functions that send the account's tokens, NFTs or ETH need a signature from a key fixed in the code. That key has no real code, so the path is live. The account's own call skips the check, so nothing locks. If the key takes real code, those calls revert.

## Evidence

- The [bytecode](https://etherscan.io/address/0x2c6f01799fa9db1e7f2797e5ba892b72b865571d#code) skips the signature when the caller is the address itself, else requires a recovery equal to the key written into it.
- Accounts [0x04bb…34c2](https://etherscan.io/address/0x04bb8a7b2e48ee7e88ddc84ced20145d1f2c34c2) and [0x2daa…8fdc](https://etherscan.io/address/0x2daae24682082436d09ebbc7867fb76089868fdc) run this code as an EIP-7702 delegation.
- The fixed [key](https://etherscan.io/address/0x135e7a48d77953da1f973602e0af24108de56bfb) holds no code and has never sent a transaction.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. Nine of the thirteen selector arms call one check routine at 0x190f before they act; the other four and the fallback do not. The routine jumps past every check when CALLER equals ADDRESS (0x1910-0x1943). Otherwise it requires block.timestamp not past a deadline argument (revert EXPIRED), hashes an EIP-712 struct (domain name Executor, version 1, chainId and address(this)), recovers the signer with the ecrecover precompile given all remaining gas (0x227c-0x228c), and requires a non-zero signer equal to the constant 0x135e7a48d77953da1f973602e0af24108de56bfb (0x19d4-0x1a17), else BAD_SIG. The gated arms transfer ERC-721 (0x5a7) and ERC-20 (0x1449) tokens, ERC-1155 (0x15d8), send ETH (SELFBALANCE at 0x10ac), swap through the Uniswap routers fixed in the code, and run a batch of arbitrary calls. The code has no SLOAD and no SSTORE, so no call can change the key; its only transient slot is a reentrancy flag. The four ungated arms are two getters (0x40e3529d, 0xad7430cc), a quoter that staticcalls and makes one zero-value call, and a payment (0x96b4b82f) that forwards only the value its caller attaches.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a key with real code: selector 0x1626ba7e is absent from the code, and the one recovery is the only signer check.
- Ruled out: a fixed gas amount on the recovery: the STATICCALL to precompile 1 forwards GAS, so nothing fails with nobody migrating.
- Ruled out: a pause, an unset key or a global deadline: the code has no SLOAD, the getter answers a non-zero key, and the only deadline is the argument each call carries.
- Ruled out: the ungated payment arm as a way to take the account's funds: it has no SELFBALANCE, and with no value attached it reverts before any call.
- Ruled out: a replay of this code under the change: the dossier lists none for this family.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
