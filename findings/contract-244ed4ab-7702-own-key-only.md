---
id: contract-244ed4ab-7702-own-key-only
format: 2
title: Delegated account's own signatures stop counting if it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x244ed4ab68ee729a812fa62ddf27ba737356f4f2'
  code: bytecode
  code_url: https://etherscan.io/address/0x244ed4ab68ee729a812fa62ddf27ba737356f4f2#code
  copies: 30
  family: '0xd2835bee147e3af10e0380fe1248185bb29cfa3b824e52f2de2ac7ed33d3e61d'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x244ed4ab68ee729a812fa62ddf27ba737356f4f2'
  is: delegation
  target: '0x4a39daa326ce573ac22f820a0e54e5b439d8e9ce'
  says: the account's code is an EIP-7702 delegation to 0x4a39daa3
  for:
  - action
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x244ed4ab68ee729a812fa62ddf27ba737356f4f2'
  is: 1
  says: the account's nonce is 1
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x244ed4ab68ee729a812fa62ddf27ba737356f4f2'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-3
- id: cmp
  bytecode: '0x4a39daa326ce573ac22f820a0e54e5b439d8e9ce'
  has: 3073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614610c5f57
  says: after recovery the code compares the recovered address with ADDRESS (the account itself) and reverts otherwise
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: prefix
  bytecode: '0x4a39daa326ce573ac22f820a0e54e5b439d8e9ce'
  has: 19457468657265756d205369676e6564204d6573736167653a
  says: the signed hash uses the Ethereum Signed Message prefix
  for:
  - evidence-1
- id: no1271
  bytecode: '0x4a39daa326ce573ac22f820a0e54e5b439d8e9ce'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no1271l
  bytecode: '0x4a39daa326ce573ac22f820a0e54e5b439d8e9ce'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: nopause
  bytecode: '0x4a39daa326ce573ac22f820a0e54e5b439d8e9ce'
  has: 635459af38
  absent: true
  says: the code never pushes the registry's isEIP7702Paused selector
  for:
  - notes
- id: nopause2
  bytecode: '0x4a39daa326ce573ac22f820a0e54e5b439d8e9ce'
  has: 635c975abb
  absent: true
  says: the code never pushes the registry's paused selector
  for:
  - notes
- id: badsig
  call: '0x244ed4ab68ee729a812fa62ddf27ba737356f4f2'
  from: '0x468adfced157ff5807ff92f4fa0bec2611be4140'
  data: '0x55197395000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041f186a035b50de31ac4d913b550ae6fe2fe9e7225c635f108c71e9135de228a2a567dd55d0a4d2115d30c9226903b0feef967ae4d2daf2c07c7fb70676600c15d1b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000017800000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Invalid signature
  says: execute from a listed paymaster with a valid signature of another key reverts with Invalid signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: unauth
  call: '0x244ed4ab68ee729a812fa62ddf27ba737356f4f2'
  from: '0x0000000000000000000000000000000000000001'
  data: '0x55197395000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041f186a035b50de31ac4d913b550ae6fe2fe9e7225c635f108c71e9135de228a2a567dd55d0a4d2115d30c9226903b0feef967ae4d2daf2c07c7fb70676600c15d1b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000017800000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Unauthorized paymaster
  says: execute from an unlisted caller reverts with Unauthorized paymaster
  for:
  - what
- id: reg
  call: '0x244ed4ab68ee729a812fa62ddf27ba737356f4f2'
  fn: PAYMASTER_REGISTRY()(address)
  is: '0xbe54c64819064026e546d06505690f5863892103'
  says: the account's paymaster registry is 0xbe54c648
  for:
  - notes
- id: pm
  call: '0xbe54c64819064026e546d06505690f5863892103'
  fn: isAuthorizedPaymaster(address)(bool)
  args:
  - '0x468adfced157ff5807ff92f4fa0bec2611be4140'
  is: true
  says: the registry lists 0x468adfce as an authorised paymaster
  for:
  - what
- id: regowner
  call: '0xbe54c64819064026e546d06505690f5863892103'
  fn: owner()(address)
  is: '0xbbadaf7c29740d2474cda0a9546bf29100d361f5'
  says: the registry's owner is 0xbbadaf7c
  for:
  - notes
- id: addpm
  call: '0xbe54c64819064026e546d06505690f5863892103'
  from: '0xbbadaf7c29740d2474cda0a9546bf29100d361f5'
  data: '0x1717c3280000000000000000000000000000000000000000000000000000000000000005'
  is: ''
  says: the registry owner can add a paymaster
  for:
  - notes
- id: addpm-no
  call: '0xbe54c64819064026e546d06505690f5863892103'
  from: '0x0000000000000000000000000000000000000001'
  data: '0x1717c3280000000000000000000000000000000000000000000000000000000000000005'
  reverts_with: '0x118cdaa7'
  says: anyone else adding a paymaster reverts OwnableUnauthorizedAccount
  for:
  - notes
- id: selfonly
  call: '0x244ed4ab68ee729a812fa62ddf27ba737356f4f2'
  from: '0x468adfced157ff5807ff92f4fa0bec2611be4140'
  fn: transferWithFee(address,address,address,uint256,uint256)()
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x244ed4ab68ee729a812fa62ddf27ba737356f4f2'
  - '0x0000000000000000000000000000000000000002'
  - 0
  - 0
  reverts_with: Only self-call allowed
  says: transferWithFee from another caller reverts with Only self-call allowed
  for:
  - evidence-2
  - what
- id: selfok
  call: '0x244ed4ab68ee729a812fa62ddf27ba737356f4f2'
  from: '0x244ed4ab68ee729a812fa62ddf27ba737356f4f2'
  fn: transferWithFee(address,address,address,uint256,uint256)()
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x244ed4ab68ee729a812fa62ddf27ba737356f4f2'
  - '0x0000000000000000000000000000000000000002'
  - 0
  - 0
  reverts_with: Invalid amount
  says: from the account itself transferWithFee passes the self-call check and stops only at the zero amount
  for:
  - evidence-2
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
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-244ed4ab, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: EOA delegated (EIP-7702) to unverified logic 0x4a39daa3: execute runs only when the signature recovers
    the account itself, called by a listed paymaster (registry owner can add more); smartSwap and transferWithFee
    are self-call only. Works while delegated; stops if the account takes this logic as real code. Candidate (bytecode).
    PQ-20, INFORMATIONAL. Refuter agreed.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: EOA delegated (EIP-7702) to unverified logic 0x4a39daa3: execute runs only when the signature recovers the account itself, called by a listed paymaster (registry owner can add more); smartSwap and ..."
  claims: "9a5eaedaa219fc2439626fb76076cd62be0a0bc15acbf8d5e3aeb5dd37d54896"
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Executed at block: paymaster execute refuses other-key and unlisted callers, self-call functions enforced, registry owner and paymaster list read; no 1271; no duplicate."
  claims: "b9be19885e555f097e1f6b093721022a5f8fddb14cebd707407cf49a8b8b8278"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 30, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "56cc7543ee28dab21e5f1cc87341637055c56da71e55f097a00ef72c3144ea99"
related: []
---

## What happens

This account runs unverified logic through an EIP-7702 delegation, which keeps working. A listed paymaster runs a call for it only if the signature recovers the account itself; other functions take only its own calls. As real code its own key would recover nothing and it could not send transactions.

## Evidence

- The [account's logic](https://etherscan.io/address/0x4a39daa326ce573ac22f820a0e54e5b439d8e9ce#code) reverts with "Invalid signature" unless the recovered address is the account itself.
- Its [transfer and swap functions](https://etherscan.io/address/0x4a39daa326ce573ac22f820a0e54e5b439d8e9ce#code) revert with "Only self-call allowed" for any caller but the account.
- The [account](https://etherscan.io/address/0x244ed4ab68ee729a812fa62ddf27ba737356f4f2) delegates to this logic, has nonce 1 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0x4a39daa326ce573ac22f820a0e54e5b439d8e9ce (unverified, 12,989 bytes). Selectors: execute(bytes,bytes,string,uint256), transferWithFee, smartSwap, usedOrderIndex, PAYMASTER_REGISTRY, WRAPPED_NATIVE. execute first asks the fixed registry 0xbe54c648...2103 isAuthorizedPaymaster(msg.sender) ('Unauthorized paymaster'), then checks the deadline and that the order index is unused, hashes the call with address(this) and chainid under the 'Ethereum Signed Message' prefix, recovers with OpenZeppelin ECDSA (all gas forwarded to the precompile, malformed signatures revert ECDSAInvalidSignature) and requires the result to equal ADDRESS (bytecode at 0xbf2), else 'Invalid signature'; then it calls itself with the data. transferWithFee and smartSwap require msg.sender == address(this). The registry owner 0xbbadaf7c...61f5 (an EOA, nonce 4) can add or remove paymasters; six are listed at the block. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it and EIP-3607 would stop it sending, so no path of this logic would act for it.

### Checks

- Header facts: this address alone, at block 26,438,999; 30 accounts delegate to this code.
- Ruled out: an ERC-1271 or second key: the code holds neither isValidSignature selector, and the only comparison after recovery is with ADDRESS.
- Ruled out: a pause that closes the path: the account's code never calls the registry's paused() or isEIP7702Paused() (both selectors absent), and both read false at the block anyway.
- Ruled out: a closed path: execute reaches the signature check from a listed paymaster today (an unrelated signature reverts with 'Invalid signature'), and the registry owner can add paymasters.
- Ruled out: funds-locked: the account holds no ETH at the block, and the scaffold read no priced tokens.
- Ruled out: the 30 other accounts delegating to the same logic are separate accounts with their own keys and holdings; this card is about this account only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 31 -> 30, every account on the delegate at block 26,438,999 (#3670).
