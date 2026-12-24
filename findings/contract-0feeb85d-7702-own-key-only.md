---
id: contract-0feeb85d-7702-own-key-only
format: 2
title: Batch-executor account's funds lock if it moves to real code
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
  address: '0x0feeb85d237db3917c444fd1c14e812913781a29'
  code: bytecode
  code_url: https://etherscan.io/address/0x0feeb85d237db3917c444fd1c14e812913781a29#code
  copies: 13
  family: '0x30da4669c8f09cc4645c23d3529d148d54b51ab64c4156e05f543160b40008e9'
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
  code: '0x0feeb85d237db3917c444fd1c14e812913781a29'
  is: delegation
  target: '0x4ed1b9f4dcaeddc3cf70e16c365335cb1462cb4d'
  says: the account's code is an EIP-7702 delegation to 0x4ed1...cb4d
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: impl
  code: '0x4ed1b9f4dcaeddc3cf70e16c365335cb1462cb4d'
  is: contract
  bytes: 2170
  says: the delegate is a 2,170-byte contract
  for:
  - what
- id: nonce
  nonce: '0x0feeb85d237db3917c444fd1c14e812913781a29'
  is: 20
  says: 'the account has sent 20 transactions: an EOA in use'
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0feeb85d237db3917c444fd1c14e812913781a29'
  is: '27160937240'
  says: the account holds 0.000000027 ETH
  for:
  - evidence-3
- id: ctr
  call: '0x0feeb85d237db3917c444fd1c14e812913781a29'
  fn: nonce()(uint256)
  is: '1'
  says: 'the account''s signed-batch counter is 1: one signed batch has run'
  for:
  - evidence-1
- id: sels
  bytecode: '0x4ed1b9f4dcaeddc3cf70e16c365335cb1462cb4d'
  has: 8063582515c7146100415780636171d1c914610062578063affed0e014610075575f80fd5b3661003d57005b5f80fd
  says: the dispatcher has only sweepERC20, execute and nonce(); empty calldata is received, anything else reverts
  for:
  - action
  - evidence-1
  - evidence-2
  - what
- id: own
  bytecode: '0x4ed1b9f4dcaeddc3cf70e16c365335cb1462cb4d'
  has: 306001600160a01b031661023982868661027a565b6001600160a01b03161461026057604051635cd5d23360e01b8152
  says: execute requires the recovered signer to equal the account's own address, else it reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: prec
  bytecode: '0x4ed1b9f4dcaeddc3cf70e16c365335cb1462cb4d'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signer is recovered by a staticcall to the 0x01 precompile with all gas
  for:
  - evidence-1
  - what
- id: self
  bytecode: '0x4ed1b9f4dcaeddc3cf70e16c365335cb1462cb4d'
  has: 3330146100bb576040516314e1dbf760e11b8152
  says: sweepERC20 reverts unless the caller is the account itself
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
- who: r-0feeb85d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Live EOA (nonce 20) with an EIP-7702 delegation to unverified logic 0x4ed1…cb4d that runs batches
    only on a signature recovering the account''s own address and sweeps only on a self-call; if the account takes
    the logic as real code its holdings lock. PQ-20, INFORMATIONAL (re-rated from LOW), funds-locked, candidate
    on bytecode. Refuter agrees.'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Delegate bytecode at block 26438999: execute requires ecrecover == ADDRESS (revert 0x5cd5d233), sweepERC20 requires CALLER == ADDRESS; no stored key or ERC-1271 path; delegation confirmed."
  claims: "85b08dc48bd7a8bf6226695131ba911989e5cc23dc5d5df8acc6405f4a6e0993"
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run ok: execute recovers to ADDRESS only, sweep needs caller == account, only three selectors; delegation, nonce and balance match; no duplicate."
  claims: "cd6517d80e542deb6cf9e84cb4cae547133550960d2b2e08206a1567c15de1da"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (9 ok, 2 written records); the only change is impact: value.usd is 0 and no check shows an unpriced asset, so the lead's #3785 ruling makes it liveness."
  claims: "1bec40a9fa52a6d263155a10f6d44aae1da783618ed6ad99f7d8db0cee355e9d"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 13, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "39e98e77505c9172c62269549216599784dbd07b301337bc80b5f0c7922cfbeb"
related: []
---

## What happens

It runs unverified batch logic through an EIP-7702 delegation, which keeps working. Batches need a signature that recovers to the account itself; its token sweep needs the account to call itself. As real code its key would recover nothing and it could not send, so what it holds locks.

## Evidence

- The [delegate's bytecode](https://etherscan.io/address/0x4ed1b9f4dcaeddc3cf70e16c365335cb1462cb4d#code) runs a batch only when the recovered signer equals the account's own address; it keeps no other key.
- Its [token sweep](https://etherscan.io/address/0x4ed1b9f4dcaeddc3cf70e16c365335cb1462cb4d#code) runs only when the account calls itself; its only other entries are a nonce read and a plain ETH receive.
- The [account](https://etherscan.io/address/0x0feeb85d237db3917c444fd1c14e812913781a29) delegates to this logic, has nonce 20 and holds 0.000000027 ETH.

## Reviewer notes

### Mechanism

The address is an EOA (nonce 20) whose code is the EIP-7702 indicator to unverified logic 0x4ed1...cb4d (2,170 bytes). Its dispatcher has three selectors: sweepERC20(address,address) 0x582515c7, execute((address,uint256,bytes)[],bytes) 0x6171d1c9 and nonce() 0xaffed0e0; empty calldata is accepted as an ETH receive, anything else reverts. execute hashes (nonce, chainid, calls), wraps it as an eth_sign message, recovers the signer through the 0x01 precompile with all gas (GAS STATICCALL), and requires the result to equal ADDRESS, else reverts 0x5cd5d233; then it increments the nonce in slot 0 (1 at the block) and runs the calls. sweepERC20 requires CALLER == ADDRESS (revert 0x29c3b7ee) and transfers the whole token balance. There is no stored key, owner or self-call branch in execute. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, EIP-3607 would stop it sending, and the sweep needs the account itself as caller, which only a signed batch or its own transaction could give: what it holds locks.

### Checks

- Header facts: this address alone, at block 26,438,999; 13 accounts delegate to this code.
- Ruled out: another key, owner or module: the dispatcher has only sweepERC20, execute and nonce(); execute compares the recovered address with ADDRESS only.
- Ruled out: breaks-by-itself: the recovery staticcall forwards all gas (GAS before STATICCALL), so the higher recovery price alone breaks nothing.
- Ruled out: unused-implementation: this address is a live EOA (nonce 20, signed-batch counter 1) with a delegation, not the logic itself; 13 other addresses run the same delegation and are their own rows.
- Ruled out: ERC-1271: the logic has no isValidSignature selector and asks no signer contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-20: impact set to liveness (was funds-locked): value.usd is 0 and no check shows an unpriced asset; the lead's ruling on #3785 (#3895).
- 2026-12-24: copies 14 -> 13, every account on the delegate at block 26,438,999 (#3670).
