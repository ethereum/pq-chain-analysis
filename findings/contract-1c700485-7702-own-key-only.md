---
id: contract-1c700485-7702-own-key-only
format: 2
title: This EIP-7702 account's ETH locks if it takes its rescue logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes its logic as real code; its EIP-7702 delegation keeps working.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1c70048513352ebef7c3127c15e66075b3ca0adb'
  code: decompiled
  code_url: code/0xf2c863abe37498eaa84460f87cbf2aa191c26040adaa57914d83f5f22c790872.sol
  copies: 4
  family: '0xc0383e3b121a35b848d6a1625c666c882f042da5cee86b5523c5833dc424fa70'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the EIP-7702 delegation, or move the account's funds out, before this account takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x1c70048513352ebef7c3127c15e66075b3ca0adb'
  is: delegation
  target: '0x292650c20352f72056b135493f5406e94075372d'
  says: the account's code is an EIP-7702 delegation to 0x292650c20352f72056b135493f5406e94075372d
  for:
  - action
  - evidence-2
  - justification
  - what
- id: nonce
  nonce: '0x1c70048513352ebef7c3127c15e66075b3ca0adb'
  is: 1
  says: the account's nonce is 1
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1c70048513352ebef7c3127c15e66075b3ca0adb'
  is: '100000000000000'
  says: the account holds 0.0001 ETH
  for:
  - evidence-2
  - what
- id: name
  call: '0x1c70048513352ebef7c3127c15e66075b3ca0adb'
  fn: NAME()(string)
  is: DrainOmnibusRescue
  says: the account's logic returns the name DrainOmnibusRescue
  for:
  - what
- id: cmp
  bytecode: '0x292650c20352f72056b135493f5406e94075372d'
  has: 308888610689565b90506001600160a01b038116301461032057
  says: the logic's code compares a computed address with ADDRESS, the account's own address, and jumps on equality
  for:
  - action
  - evidence-1
  - justification
  - what
- id: badsig
  bytecode: '0x292650c20352f72056b135493f5406e94075372d'
  has: 447261696e4578656375746f723a20626164207369676e6174757265
  says: 'the logic''s code holds the revert text ''DrainExecutor: bad signature'''
  for:
  - evidence-1
  - what
- id: ecr
  bytecode: '0x292650c20352f72056b135493f5406e94075372d'
  has: 60019060a0016020604051602081039080840390855afa
  says: the logic's code makes a STATICCALL to address 0x01 with all remaining gas
  for:
  - what
- id: disp
  bytecode: '0x292650c20352f72056b135493f5406e94075372d'
  has: 5f3560e01c8063abec840c1161004c578063abec840c14610122578063ceeb8f2614610143578063f698da2514610162578063ffa1ad7414610176575f5ffd5b806315b077d91461007c57806357bb624b146100b0578063a3f4df7e146100d8575f5ffd5b3661007857005b5f5ffd
  says: the logic's dispatcher lists seven selectors, stops on empty calldata and reverts on any other
  for:
  - what
- id: no1271
  bytecode: '0x292650c20352f72056b135493f5406e94075372d'
  has: 1626ba7e
  absent: true
  says: the logic's code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no1271legacy
  bytecode: '0x292650c20352f72056b135493f5406e94075372d'
  has: 20c13b0b
  absent: true
  says: the logic's code holds no legacy isValidSignature selector
  for:
  - evidence-1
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
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1c700485, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL (PQ-20) candidate on bytecode: 7702 account delegated to a rescue logic whose sweep
    needs the account''s own ECDSA signature, no ERC-1271; funds-locked as it holds ETH. The refuter agrees.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "c05dc43afcd39494d2d437906f6ddbe71f3879eaa2df1afe894e1661730a21f7"
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-run ok: sweep recovers to ADDRESS only, dispatcher fully enumerated (no 1271, no CALLER path), delegation and 0.0001 ETH match; no duplicate."
  claims: "48d10d435f6bdf925e53a2904da2e27362e4c82f4029b38035556795c18ad570"
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-run ok: sweep recovers to ADDRESS only, dispatcher fully enumerated (no 1271, no CALLER path), delegation and 0.0001 ETH match; no duplicate."
  claims: "2296c46015b018453922cc052ba6299f63cd4c8f1a7110febd40f2c5f835c813"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (10 ok, 2 written records); the only change is impact: value.usd is 0 and no check shows an unpriced asset, so the lead's #3785 ruling makes it liveness."
  claims: "4e0d26d17bafe6830c91a5e560e3b4a8dd6352fa2135a47c7a131a530e23f036"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 4, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "b381ed94b3c35696929563830b7e34ae26b8cb0f69b7e59aadca9966c342711e"
related: []
---

## What happens

This account runs DrainOmnibusRescue logic through an EIP-7702 delegation, which keeps working. Its sweep moves the account's ETH or tokens only on a signature that recovers to the account itself. As real code its key would recover nothing and it could not send transactions: its 0.0001 ETH locks.

## Evidence

- The [logic's bytecode](https://etherscan.io/address/0x292650c20352f72056b135493f5406e94075372d#code) compares the recovered signer with the account's own address and has no ERC-1271 function.
- The [account](https://etherscan.io/address/0x1c70048513352ebef7c3127c15e66075b3ca0adb) delegates to that logic, has nonce 1 and holds 0.0001 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0x292650c20352f72056b135493f5406e94075372d (unverified, 3,337 bytes, code hash 0xf2c863ab... as in the dossier). Its dispatcher lists seven selectors: 0xabec840c (the sweep), 0x15b077d9 (a signature test returning a bool), 0xceeb8f26 and 0xf698da25 (EIP-712 digest and domain, which uses CHAINID and ADDRESS), 0xa3f4df7e NAME, 0xffa1ad74 VERSION and 0x57bb624b (a 0.05 ETH reserve cap); empty calldata stops, so the account accepts ETH. The sweep builds the digest, recovers the 65-byte signature with a STATICCALL to the precompile 0x01 with all remaining gas, and requires the result to equal ADDRESS (offset 0x2bf-0x2d8, 'DrainExecutor: bad signature'); it then sends the account's ETH above a reserve with a CALL of all gas, or each listed token's balanceOf to the destination with transfer. The code has no CALLER check and no SSTORE, so no stored key, no owner and no direct-call path. As a delegation the account keeps recovering under EIP-8151. As real code ecrecover would return nothing for it, and EIP-3607 stops it sending, so nothing moves what it holds. Nonce 1 with a delegation means one authorization was applied and the account itself has sent no transaction.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 accounts delegate to this code.
- Ruled out: erc1271: the logic holds neither ERC-1271 selector, and its only other external calls are balanceOf and transfer to tokens; the recovered signer is compared with ADDRESS only.
- Ruled out: direct-path: the disassembly has no CALLER opcode in code, so no function lets the account act by a direct call; an account with real code cannot send transactions anyway (EIP-3607).
- Ruled out: breaks-by-itself: the recovery STATICCALL passes GAS (all remaining gas), not a constant, and a delegated account still recovers under EIP-8151.
- Ruled out: path-closed: the code reads and writes no storage (no SLOAD/SSTORE opcodes in the disassembly), so no pause or stored key closes the sweep.
- Ruled out: unused-implementation: this address is an account delegating to the logic, not the logic itself; the family's other 4 addresses are not listed in the dossier's copies and are not judged here.
- Ruled out: old rating LOW: a loss that needs the account to take real code is a migration notice, INFORMATIONAL.
- Ruled out: recent sweep use: the study's tables count 0 calls to the account in the 90 days to the block and its nonce is 1 (its delegation transaction); the card claims nothing about earlier sweeps.
- Ruled out: further holdings: the funds-locked impact stands on the 0.0001 ETH alone; the card claims no token holding, and a held token would not change the impact or the finding's shape.

### History

- 2026-11-19: reported.
- 2026-12-14: reviewed again; checks re-run.
- 2026-12-18: confirmed; both questions settled.
- 2026-12-24: copies 5 -> 4 (#3670).
