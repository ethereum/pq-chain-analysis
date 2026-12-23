---
id: contract-5856cb63-7702-own-key-only
format: 2
title: Account's own-key signatures stop if it takes this unverified logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x5856cb6349651b364e8916fe326d56b2a6cfcf41"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x5856cb6349651b364e8916fe326d56b2a6cfcf41#code
  proxy_of:
  copies: 11
  family: '0x502704fab4c7a787bb26e34be178ef1611bf3daf2ba56d20c16246b889a334f7'
  upgradeable:
  admin:
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: onchain
checks:
- id: deleg
  code: '0x5856cb6349651b364e8916fe326d56b2a6cfcf41'
  is: delegation
  target: '0x50bca3779d798bef201f244d69ac93f6eb60d1d2'
  says: the account's code is an EIP-7702 delegation to 0x50bca377
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0x5856cb6349651b364e8916fe326d56b2a6cfcf41'
  is: 3
  says: the account's nonce is 3
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5856cb6349651b364e8916fe326d56b2a6cfcf41'
  is: '939312301362328'
  says: the account holds 0.0009 ETH
  for:
  - evidence-3
- id: own1271
  call: '0x5856cb6349651b364e8916fe326d56b2a6cfcf41'
  data: '0x1626ba7ec24ba73c4b4b0424d3de8ece22dfc52573f9232c82eccf6964ce2fcc7cbb07cc000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000418f78821fc20edd8f66d728bcb9693bdb4f48d09fa93d8ff83ca0c0cf586c64ec1dd000f3f79f1e43903e1618a42c578ecbce1cb1f2c49a6029fa49ed9c84763b1c00000000000000000000000000000000000000000000000000000000000000'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: the account's ERC-1271 check accepts its own key's signature (that of its EIP-7702 authorization)
  for:
  - what
  - evidence-1
  - justification
  - action
- id: other1271
  call: '0x5856cb6349651b364e8916fe326d56b2a6cfcf41'
  data: '0x1626ba7ec24ba73c4b4b0424d3de8ece22dfc52573f9232c82eccf6964ce2fcc7cbb07cc00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041a2185ab66d4716e8f015af75904f6ec22444d6990224adc9b8b5698e8c6539ed2b163de1b3fb949da3c9d10e0e66e7c67a49c8ddacdbf5b4d18b262e8940edfd1b00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: the same hash signed by another key is refused
  for:
  - what
  - evidence-1
- id: authtx
  tx: '0xa005d6be18eaf507626424c98b6f65a36145bc04b020d45ed5a0742087679fc1'
  ok: true
  says: the transaction that carried the account's authorization
  for:
  - evidence-1
  - notes

- id: ctrl
  bytecode: '0x50bca3779d798bef201f244d69ac93f6eb60d1d2'
  has: 5961cd68ca4571e0ac248c0f62a1e953c5d3b7b3
  says: execute names one fixed caller beside the account
  for:
  - evidence-2
  - notes

- id: ctrlcode
  code: '0x5961cd68ca4571e0ac248c0f62a1e953c5d3b7b3'
  is: contract
  says: the fixed caller is a contract
  for:
  - notes

- id: exe3owner
  call: '0x5961cd68ca4571e0ac248c0f62a1e953c5d3b7b3'
  data: '0x8da5cb5b'
  is: '0x0000000000000000000000005856cb6349651b364e8916fe326d56b2a6cfcf41'
  says: the executor's owner is the account itself
  for:
  - notes
- id: exe3guardian
  call: '0x5961cd68ca4571e0ac248c0f62a1e953c5d3b7b3'
  data: '0x452a9320'
  is: '0x0000000000000000000000005856cb6349651b364e8916fe326d56b2a6cfcf41'
  says: the executor's guardian is the account itself
  for:
  - notes
- id: exe3operator
  call: '0x5961cd68ca4571e0ac248c0f62a1e953c5d3b7b3'
  data: '0x570ca735'
  is: '0x000000000000000000000000e87d4f8fbebad47d21288414f8f4118c880897b5'
  says: the executor's operator is 0xe87d4f8fbebad47d21288414f8f4118c880897b5
  for:
  - notes
- id: exe3paused
  call: '0x5961cd68ca4571e0ac248c0f62a1e953c5d3b7b3'
  data: '0x5c975abb'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the executor is not paused
  for:
  - notes
- id: exe3no1271
  selector: '0x5961cd68ca4571e0ac248c0f62a1e953c5d3b7b3'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the executor has no ERC-1271 check, so it verifies no signature of the account
  for:
  - notes
- id: exe3oplive
  nonce: '0xe87d4f8fbebad47d21288414f8f4118c880897b5'
  min: 1
  says: the operator's key has sent transactions, so it is live
  for:
  - notes

- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
  - justification
  - action
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
  - notes
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: deleg shows the delegation; own1271 and other1271 show the ERC-1271 check accepts the account own key only; the bytecode checks name the other caller the card describes"
  claims: "972d14c95738ac93e7f479e041409eff8e17677b1d39537275cbc28b2803540a"
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran ok at the block: the delegation, the own-key ERC-1271 accept and other-key refuse, and the executor's owner and guardian as the account, its operator 0xe87d4f8f live, not paused, with no ERC-1271 selector."
  claims: "d801ac2dfc830e5e20a3b5f8e4775a5da4e81ec02bc39c14ed9d01f257500086"
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran ok at the block: the delegation, the own-key ERC-1271 accept and other-key refuse, and the executor's owner and guardian as the account, its operator 0xe87d4f8f live, not paused, with no ERC-1271 selector."
  claims: "395196c54b2d58127589424d99b3dcfacfce67610e5588c1078a0723cae91dd8"
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran ok at the block: the delegation, the own-key ERC-1271 accept and other-key refuse, and the executor's owner and guardian as the account, its operator 0xe87d4f8f live, not paused, with no ERC-1271 selector."
  claims: "b02d522cacb2b0e2b9d84aa4a2de8b6da51fe05be0cc7ab23cc021c6852678e3"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The account's ERC-1271 check accepts the signature of its own EIP-7702 authorization and refuses the same hash signed by another key. All 16 checks re-ran ok on the node at block 26,590,000."
  claims: "395196c54b2d58127589424d99b3dcfacfce67610e5588c1078a0723cae91dd8"
related: []
---

## What happens

This account runs unverified code through an EIP-7702 delegation, which keeps working. Its ERC-1271 check accepts only its own key, and a fixed executor contract may run calls that acts for it without a signature. As real code its own key would recover nothing and it could not send transactions.

## Evidence

- The [account](https://etherscan.io/address/0x5856cb6349651b364e8916fe326d56b2a6cfcf41)'s ERC-1271 check accepts the signature of its own [EIP-7702 authorization](https://etherscan.io/tx/0xa005d6be18eaf507626424c98b6f65a36145bc04b020d45ed5a0742087679fc1) and refuses the same hash signed by another key.
- Its [delegate](https://etherscan.io/address/0x50bca3779d798bef201f244d69ac93f6eb60d1d2#code) is unverified bytecode whose execute answers the account itself or one fixed executor contract.
- The [account](https://etherscan.io/address/0x5856cb6349651b364e8916fe326d56b2a6cfcf41) delegates to this code, has nonce 3 and holds 0.0009 ETH.

## Reviewer notes

### Mechanism

The address is an EOA delegating to unverified 0x50bca3779d798bef201f244d69ac93f6eb60d1d2. From the decompiled code: the ERC-7821 execute (0xe9ae5c53) runs only for the account itself or the fixed caller 0x5961cd68ca4571e0ac248c0f62a1e953c5d3b7b3, an unverified executor with owner, guardian and operator roles and a refund ledger; isValidSignature recovers a 65-byte signature with ecrecover and requires the account's address. The rest are token-receiver hooks and supportsInterface. Called on the account with the hash and signature of its own EIP-7702 authorization, isValidSignature returns 0x1626ba7e; with the same hash signed by another key it returns 0xffffffff. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending.

The executor 0x5961cd68 verifies no signature of the account: no isValidSignature selector and no ecrecover call in its decompiled body. Its owner() and guardian() are the account itself, its operator() is 0xe87d4f8fbebad47d21288414f8f4118c880897b5 (an EOA, 17 transactions at the block), and it is not paused — its paths act on its own roles' say.

### Checks

- eth_getCode at block 26,590,000: 23 bytes (an EIP-7702 delegation to 0x50bca3779d798bef201f244d69ac93f6eb60d1d2)
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x5856cb6349651b364e8916fe326d56b2a6cfcf41: not verified
- Sourcify/Blockscout for 0x50bca3779d798bef201f244d69ac93f6eb60d1d2: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $1
- Delegated accounts: 11 accounts delegate to 0x50bca377 at block 26,590,000 (XATU code diffs from block 26,438,999, each account's latest delegation); this one holds the most ETH (XATU balance diffs). Value at block 26,590,000: 0.00 ETH + 0 priced tokens = $1.
- The own-key call uses the authorization in transaction 0xa005d6be18eaf507626424c98b6f65a36145bc04b020d45ed5a0742087679fc1: the hash keccak256(0x05 || rlp([1, delegate, nonce])) and its (r, s, 27 + y_parity), which the ecrecover precompile returns as the account at the block.
- Ruled out: the delegate's own address as the row's subject: a contract nothing uses as an account.
- The executor's roles were read by its getters at the block; its decompiled body holds 4 CALLs and no STATICCALL, so no ecrecover call.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-14: answered the open question (parithosh:01a25f3a-cd7a, Zhipu GLM): the executor 0x5961cd68 checks no signature of the account (no ERC-1271 selector, no ecrecover call in its decompiled body); its owner and guardian are the account itself, its operator is 0xe87d4f8fbebad47d21288414f8f4118c880897b5, and it is not paused, so it acts on its own roles' say. Candidate: the finder's own check cannot confirm (another participant must).
