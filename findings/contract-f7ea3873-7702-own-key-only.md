---
id: contract-f7ea3873-7702-own-key-only
format: 2
title: Account's own-key-only batch logic stops working if it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0xf7ea3873161ac5b46b85516a7cd38429df2759fc"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xf7ea3873161ac5b46b85516a7cd38429df2759fc#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0xf7ea3873161ac5b46b85516a7cd38429df2759fc'
  is: delegation
  target: '0x3f85ad38404fdf859540a9a94942fe799fe2da97'
  says: the account's code is an EIP-7702 delegation to unverified batch logic
  for:
  - evidence-3
  - justification
  - what
- id: nonce
  nonce: '0xf7ea3873161ac5b46b85516a7cd38429df2759fc'
  is: 8
  says: 'the account''s transaction nonce is 8: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf7ea3873161ac5b46b85516a7cd38429df2759fc'
  is: '19141500000000'
  says: the account holds 0.0000191 ETH
  for:
  - evidence-3
- id: sel-signed
  bytecode: '0x3f85ad38404fdf859540a9a94942fe799fe2da97'
  has: 63d570ea2f14
  says: the dispatcher compares the call's selector with 0xd570ea2f, the signed batch
  for:
  - what
- id: sel-digest
  selector: '0x3f85ad38404fdf859540a9a94942fe799fe2da97'
  fn: digestFor((address,uint256,bytes)[],uint256)
  says: the logic exposes the digest a signed batch must sign
  for:
  - what
- id: sel-exec
  selector: '0x3f85ad38404fdf859540a9a94942fe799fe2da97'
  fn: execute(address,uint256,bytes)
  says: the logic has an unsigned execute entry
  for:
  - evidence-2
- id: own
  bytecode: '0x3f85ad38404fdf859540a9a94942fe799fe2da97'
  has: 5b905073ffffffffffffffffffffffffffffffffffffffff81163014610278576040517f8baa579f
  says: a returned address, masked to 20 bytes, is compared (EQ) with ADDRESS; otherwise the call reverts with InvalidSignature()
    (0x8baa579f)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: self
  bytecode: '0x3f85ad38404fdf859540a9a94942fe799fe2da97'
  has: 5b333014610144576040517f82b42900
  says: CALLER is compared (EQ) with ADDRESS; otherwise the call reverts with Unauthorized() (0x82b42900)
  for:
  - evidence-2
  - what
- id: no-1271
  selector: '0x3f85ad38404fdf859540a9a94942fe799fe2da97'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic offers no ERC-1271 path
  for:
  - what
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
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every path that moves value or changes the account's state needs a signature recovering ADDRESS (the account) or CALLER == ADDRESS; checks ok at 26650000"
  claims: "85f0ec2f1fefda7fc37b311efb731177af6368b2c939c4ce44a4c6cfc3803e5b"
related: []
---

## What happens

This account delegates to batch logic that runs a relayed batch only on a signature recovering the account itself, and other entries only on its own call. A delegation keeps working. As real code its key would recover nothing and it could not send transactions; it holds almost nothing.

## Evidence

- The [logic](https://etherscan.io/address/0x3f85ad38404fdf859540a9a94942fe799fe2da97#code) (unverified) compares the recovered signer with the address the code runs at, and reverts with InvalidSignature otherwise.
- Its execute and executeBatch run only when the [account](https://etherscan.io/address/0xf7ea3873161ac5b46b85516a7cd38429df2759fc) calls itself.
- The [account](https://etherscan.io/address/0xf7ea3873161ac5b46b85516a7cd38429df2759fc) delegates to this logic, has nonce 8 and holds 0.0000191 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0x3f85ad38 (unverified, 3,377 bytes). The signed batch 0xd570ea2f builds an EIP-712 digest (digestFor) with nonces[ADDRESS], recovers the signer (routine at pc 0x0574) and requires it to equal ADDRESS (EQ at pc 0x0242), else InvalidSignature (0x8baa579f); its only SSTORE bumps the nonce. execute(address,uint256,bytes) and executeBatch require CALLER == ADDRESS (EQ at pc 0x010e, 0x016b), else Unauthorized (0x82b42900). No stored key, owner or ERC-1271 path. As a delegation the account keeps recovering under EIP-8151; as real code ecrecover would return nothing for it and EIP-3607 would stop it sending. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x3f85ad38404fdf859540a9a94942fe799fe2da97)
- the delegate 0x3f85ad38404fdf859540a9a94942fe799fe2da97 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0xf7ea3873161ac5b46b85516a7cd38429df2759fc: not verified
- Sourcify/Blockscout/Routescan for 0x3f85ad38404fdf859540a9a94942fe799fe2da97: not verified
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Read: the disassembly of the delegate's runtime code at block 26,650,000; selectors: digestFor, execute(address,uint256,bytes), 0xd570ea2f, executeBatch, nonces(address).
- Ruled out: an ERC-1271 path: selector 0x1626ba7e is absent.
- Second reading (#3551): every bytecode path to SSTORE, CALL, DELEGATECALL or CREATE that moves value or changes the account's state, listed per selector with its comparisons, needs a signature recovering ADDRESS (the account) or CALLER == ADDRESS. As real code the account recovers nothing and cannot send, so none can run; this settles the replay question.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: confirmed on a second reading (#3551) from the bytecode paths and, where verified, the source.
