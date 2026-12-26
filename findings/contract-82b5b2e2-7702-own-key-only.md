---
id: contract-82b5b2e2-7702-own-key-only
format: 2
title: Account's funds lock if it takes its EIP-7702 wallet logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its EIP-7702 delegation keeps working.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x82b5b2e26268166bfa9106cc43ed9b283d89bf8e'
  code: decompiled
  code_url: code/0x1a6a18670d1bc1749ef55b0e78c09ef5ac93277d0aede05a994f41da9ac4d1ae.sol
  copies: 496
  family: '0x30f573f76cd42d3e913b711684a9ad918cf5a5fc7664922a591b2c9e9d3b9cbb'
value:
  usd: 4049
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x82b5b2e26268166bfa9106cc43ed9b283d89bf8e'
  is: delegation
  target: '0x6640c1cccaf07dbe765ec05e294fe427cc92831c'
  says: the account's code is an EIP-7702 delegation to logic 0x6640...831c
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x82b5b2e26268166bfa9106cc43ed9b283d89bf8e'
  is: 49
  says: 'the account has sent 49 transactions: an EOA in use'
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x82b5b2e26268166bfa9106cc43ed9b283d89bf8e'
  is: '34613980599028329'
  says: the account holds 0.0346 ETH
  for:
  - evidence-3
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x82b5b2e26268166bfa9106cc43ed9b283d89bf8e'
  is: '2017844005'
  says: the account holds 2,017.84 USDC
  for:
  - evidence-3
- id: self
  bytecode: '0x6640c1cccaf07dbe765ec05e294fe427cc92831c'
  has: 163014610f38
  says: the recovered address is masked and compared with ADDRESS, the account the code runs at (AND ADDRESS EQ)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: allgas
  bytecode: '0x6640c1cccaf07dbe765ec05e294fe427cc92831c'
  has: 60015afa
  says: the recovery calls precompile 1 with all remaining gas (PUSH1 1 GAS STATICCALL)
  for:
  - notes
- id: v06
  selector: '0x6640c1cccaf07dbe765ec05e294fe427cc92831c'
  fn: validateUserOp((address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes),bytes32,uint256)
  says: the logic validates ERC-4337 v0.6 user operations
  for:
  - what
- id: ep
  call: '0x82b5b2e26268166bfa9106cc43ed9b283d89bf8e'
  data: '0xb0d691fe'
  is: '0x0000000000000000000000005ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: the account's entry point is the ERC-4337 v0.6 EntryPoint
  for:
  - what
- id: r1271
  call: '0x82b5b2e26268166bfa9106cc43ed9b283d89bf8e'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0xe7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c'
  is: '0xffffffff'
  says: a valid signature by another key (private key 1) is refused
  for:
  - evidence-2
  - what
- id: noexec
  call: '0x82b5b2e26268166bfa9106cc43ed9b283d89bf8e'
  data: '0xb61d27f60000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x82b5b2e26268166bfa9106cc43ed9b283d89bf8e'
  reverts_with: '0xe6fce6a500000000000000000000000082b5b2e26268166bfa9106cc43ed9b283d89bf8e'
  says: execute reverts for a caller other than the entry point, even the account itself
  for:
  - action
  - evidence-1
- id: epnonce
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  fn: getNonce(address,uint192)(uint256)
  args:
  - '0x82b5b2e26268166bfa9106cc43ed9b283d89bf8e'
  - '0'
  is: '0'
  says: the account has run no user operation through the entry point
  for:
  - evidence-3
- id: verif
  call: '0x82b5b2e26268166bfa9106cc43ed9b283d89bf8e'
  data: '0xa600845b'
  is: '0x00000000000000000000000082eace5d23ef8fc5e825a05e8eacd908289ee4dc'
  says: the logic's fixed co-signature verifier is 0x82ea...e4dc
  for:
  - notes
- id: vsigner
  call: '0x82eace5d23ef8fc5e825a05e8eacd908289ee4dc'
  fn: getVerifyingSigner()(address)
  is: '0x5E028B8Ce6397e8A81F94d80931EE02a8A854cDD'
  says: the verifier's signer is 0x5e02...4cdd
  for:
  - notes
- id: vowner
  call: '0x82eace5d23ef8fc5e825a05e8eacd908289ee4dc'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the verifier has no owner, so nobody can change its signer
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-82b5b2e2, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 account (delegate 0x6640c1cc, unverified ERC-4337 logic): a user operation needs the
    fixed verifier 0x82ea...e4dc to agree and then a signature that recovers to the account itself; ERC-1271 uses
    only the account''s own key; execution runs only from the EntryPoint; no owner, module, setter or delegatecall.
    Re-rated from LOW to INFORMATIONAL PQ-20: if it takes this logic as real code, its 0.0346 ETH and 2,017.84 USDC
    are locked. Stays a candidate (bytecode only). The refuter agreed.'
- who: "reader-29"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every node check passes and backs its claim: the account's EIP-7702 logic accepts only signatures that recover to the account, the verifier co-signature is an added condition rather than another path, and execute is limited to the entry point. PQ-20 as a migration notice rated INFORMATIONAL with impact funds-locked follows the rules for an account that holds value."
  claims: "81efbfab1d6d5d7ae6087f6f39a6d2e435cbbfb0621f5405e21f84882175300d"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The logic compares each recovered signer with the account's own address; only the entry point may run its calls. All 16 checks re-ran ok on the node at block 26,438,999."
  claims: "db9a74812fe3412439b45904cfe210faf14bdba3a2cc92edd0bc73139ef10c37"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 496, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "42bdb877aee2c13f177a47825fd2509deef290ee043ab2d4a92e8a98ab6d0851"
related: []
---

## What happens

This account runs unverified ERC-4337 wallet logic through an EIP-7702 delegation, which keeps working. Its user operations and signatures count only when the signature recovers to the account itself. As real code it could not sign, and EIP-3607 blocks it from sending: funds lock.

## Evidence

- The [logic](https://etherscan.io/address/0x6640c1cccaf07dbe765ec05e294fe427cc92831c#code) compares each recovered signer with the account's own address; only the entry point may run its calls.
- The [account](https://etherscan.io/address/0x82b5b2e26268166bfa9106cc43ed9b283d89bf8e) refuses a valid signature made by another key (ERC-1271 answer 0xffffffff).
- The [account](https://etherscan.io/address/0x82b5b2e26268166bfa9106cc43ed9b283d89bf8e) delegates to that logic, holds 0.0346 ETH and 2,017.84 USDC, and has run no user operation through it.

## Reviewer notes

### Mechanism

The address is an EOA (nonce 49) whose code is the EIP-7702 indicator to unverified logic 0x6640...831c (4,622 bytes, version 2.0.0, ERC-4337 v0.6 entry point 0x5ff1...2789). Read from its disassembly: validateUserOp (entry point only) first asks a fixed verifier contract 0x82ea...e4dc isValidSignature over the operation (a co-signature) and returns failure if it says no; then, for the user part of the signature, it recovers the signer of the eth-signed hash and of the raw hash (precompile 1, all remaining gas) and accepts only when one equals ADDRESS, the account itself. isValidSignature on the account runs the same own-address check. execute and executeBatch revert for any caller but the entry point, the account included. The logic has no SSTORE or SLOAD: it keeps no key, guardian or owner (the nonce lives in the entry point). As a delegation the account recovers as before under EIP-8151; as real code its recoveries return nothing and EIP-3607 stops it sending, so what it holds is locked.

### Checks

- Header facts: this address alone, at block 26,438,999; 496 accounts delegate to this code.
- Ruled out: fixed-gas-recovery: the recovery is PUSH1 1, GAS, STATICCALL (all remaining gas), check allgas.
- Ruled out: an alternative key or ERC-1271 path: the verifier 0x82ea...e4dc is an extra condition (AND) on user operations, not an alternative; the own-address check runs after it on every path. That verifier recovers a fixed signer 0x5e02...4cdd (no code, nonce 0, presumed live) with its owner at zero, so nobody can change it: a separate row for the verifier contract, checks verif, vsigner, vowner.
- Ruled out: direct-path: execute reverts with the entry-point error for any other caller, the account itself included (check noexec); the logic stores nothing (no SSTORE or SLOAD in the disassembly).
- Ruled out: breaks-by-itself: the family's only replay (0x90fb...619b) is another account's handleOps; it succeeds under EIP-8151 alone and reverts only with real code at that account; not cited for this address.
- Ruled out: this account's use: its entry-point nonce is 0, so it has run no user operation; its one recovery in the public table (block 24,041,795) is in its own transaction to another contract (0x89c6...f818), not this logic.
- Ruled out: unused-implementation: this address is a live EOA (nonce 49) holding value, not the logic; the 496 other accounts running this code are their own rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
- 2026-12-24: copies 497 -> 496, every account on the delegate at block 26,438,999 (#3670).
