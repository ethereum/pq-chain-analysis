---
id: contract-7e5095ea-7702-own-key-only
format: 2
title: Account's signatures stop if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x7e5095eac3cdcdac8c1a9993189fe8c103c0ae62'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0xf39016b765d81f06977f75ed28cb2cfede29ffde#code
  proxy_of: null
  copies: 6
  family: '0x4911f8ad82e68f2128c61e80a75dd0571481f13caa87998589efb8db27ef7283'
  upgradeable: null
  admin: null
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: onchain
checks:
- id: deleg
  code: '0x7e5095eac3cdcdac8c1a9993189fe8c103c0ae62'
  is: delegation
  target: '0xf39016b765d81f06977f75ed28cb2cfede29ffde'
  says: the account's code is an EIP-7702 delegation to 0xf39016b7
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0x7e5095eac3cdcdac8c1a9993189fe8c103c0ae62'
  is: 1
  says: the account's nonce is 1
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7e5095eac3cdcdac8c1a9993189fe8c103c0ae62'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-3
- id: own1271
  call: '0x7e5095eac3cdcdac8c1a9993189fe8c103c0ae62'
  data: '0x1626ba7e35395f65969ee60da4131a69c75c5dfb177dd31449d8588cb32924c840ca79e8000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000417fb82fde2fa6753be41fb53f09896ba7ae48f1e3e18fdb44ce13426e5f4a9a1f303db77f3097c73b04a862d66241a3007db9f8051624068795b1b7651dc9972c1c00000000000000000000000000000000000000000000000000000000000000'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: the account's ERC-1271 check accepts its own key's signature (that of its EIP-7702 authorization)
  for:
  - what
  - evidence-1
  - justification
  - action
- id: other1271
  call: '0x7e5095eac3cdcdac8c1a9993189fe8c103c0ae62'
  data: '0x1626ba7e35395f65969ee60da4131a69c75c5dfb177dd31449d8588cb32924c840ca79e8000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000413d5baa6e9be25f7a630f8cd9c9188de97a4c91599529f09f36573a5a72dc96bd4853c75e8d10c4505671a552fa9c1cb26ece49467430512c457ba2d0992702031b00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: the same hash signed by another key is refused
  for:
  - what
  - evidence-1
- id: authtx
  tx: '0x06253ffd75030b6b321907b89fad0e9281ae9e7284b08bbe5bd34afcb3cc5e01'
  ok: true
  says: the transaction that carried the account's authorization
  for:
  - evidence-1
  - notes
- id: ec
  bytecode: '0xf39016b765d81f06977f75ed28cb2cfede29ffde'
  has: 60019060a0016020604051602081039080840390855afa15801561
  says: the delegate calls the ecrecover precompile with all remaining gas
  for:
  - evidence-2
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
- id: garbage1
  call: '0x7e5095eac3cdcdac8c1a9993189fe8c103c0ae62'
  data: '0xf68998170000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x3b77a1fd'
  says: the signed entry point refuses a call without a usable signature before moving anything
  for:
  - notes
sources:
- who: skylenet:T-01a25b83-78fc-7777-90ad-18a9953ef12a (Claude)
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: 'CPerezz:01a257fe (post-snapshot scan, #524)'
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: own1271/other1271 accept only the account's key; the signed entry point refuses a call without a usable signature (garbage1); deleg, nonce 1, 0 ETH hold"
  claims: "4ba12f904c0412c73597b486e290db58cb403a3b61438d1a03cad90b4fb9395e"
related: []
---

## What happens

This account runs unverified code through an EIP-7702 delegation, which keeps working. Its ERC-1271 check accepts a signature by the account's own key and refuses another key's. As real code its own key would recover nothing and it could not send transactions.

## Evidence

- The [account](https://etherscan.io/address/0x7e5095eac3cdcdac8c1a9993189fe8c103c0ae62)'s ERC-1271 check accepts the signature of its own [EIP-7702 authorization](https://etherscan.io/tx/0x06253ffd75030b6b321907b89fad0e9281ae9e7284b08bbe5bd34afcb3cc5e01) and refuses the same hash signed by another key.
- Its [delegate](https://etherscan.io/address/0xf39016b765d81f06977f75ed28cb2cfede29ffde#code) is unverified bytecode that calls the ecrecover precompile.
- The [account](https://etherscan.io/address/0x7e5095eac3cdcdac8c1a9993189fe8c103c0ae62) delegates to this code, has nonce 1 and holds 0 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0xf39016b765d81f06977f75ed28cb2cfede29ffde (unverified). From the decompiled code: two signed entry points (0xf6899817, 0xba8a8a71) recover a signer, require the caller named in the signed data, and run only in a delegated account; isValidSignature recovers the signer. Called on the account with the hash and signature of its own EIP-7702 authorization, isValidSignature returns 0x1626ba7e; with the same hash signed by another key it returns 0xffffffff. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending; it holds nothing priced, so the loss is its signatures.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 1 new accounts delegating to 0xf39016b765d81f06977f75ed28cb2cfede29ffde; type-4 authorizations since 2026-10-20 show 1 accounts delegating to it at the block, and this one holds the most.
- The own-key call uses the account's authorization in transaction 0x06253ffd75030b6b321907b89fad0e9281ae9e7284b08bbe5bd34afcb3cc5e01: the hash keccak256(0x05 || rlp([1, delegate, 0])) and its (r, s, 27 + y_parity), which recover to the account.
- Ruled out: breaks-by-itself: the precompile call passes all remaining gas (GAS before STATICCALL).
- Ruled out: other entry points. Besides the two signed entry points (garbage1), the dispatcher only answers IMPLEMENTATION(), eip712Domain(), nonceUsed(uint256) and the fallback/receive: all views or plain ETH receipt. Both signed entry points share the one ecrecover call in this contract (check ec) and the OpenZeppelin ECDSA error set (ECDSAInvalidSignature, ECDSAInvalidSignatureLength); neither answers a caller the signed data does not name.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the bytecode and calls on the account (task #557, row 85 of the post-snapshot proxy rows of #524).
- 2026-12-09: confirmed on a second reading (#722): both signed entry points share the one recovery routine, and no other selector moves value.
- 2026-12-24: copies 1 -> 6, every account on the delegate at block 26,438,999 (#3670), and this one, which joined later.
