---
id: contract-d2ab97f9-rotate-signer-before-migrating
format: 2
title: Trading contract's ERC-1271 answer trusts one fixed signer key
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the fixed signer takes real code; an upgrade of the proxy can replace it.
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0xd2ab97f952e380cae3c0840f44f06d17a803eb37'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0xd2ab97f952e380cae3c0840f44f06d17a803eb37#code
  proxy_of: '0xefa57de28184917378fe209a541b326fb3cd17d2'
  copies: 1
  family: null
  upgradeable: 'yes'
  admin: '0xd280a52c657eea4ce70cce79acfd9f50bcaecc72'
value:
  usd: 3
  whose: operator
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Before signer 0xd3ff...2a63 takes real code, upgrade the proxy to code with another signer.
evidence_level: bytecode
checks:
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd2ab97f952e380cae3c0840f44f06d17a803eb37'
  is: '0'
  says: the contract holds 0 ETH
  for: &id001
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd2ab97f952e380cae3c0840f44f06d17a803eb37'
  is: '1753606'
  says: the contract holds 1.75 USDT
  for: *id001
- id: impl
  storage: '0xd2ab97f952e380cae3c0840f44f06d17a803eb37'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000efa57de28184917378fe209a541b326fb3cd17d2'
  says: the ERC-1967 slot holds the implementation
  for:
  - evidence-3
  - notes
- id: admin
  storage: '0xd2ab97f952e380cae3c0840f44f06d17a803eb37'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000d280a52c657eea4ce70cce79acfd9f50bcaecc72'
  says: the proxy has an admin
  for:
  - evidence-3
  - justification
  - action
- id: ec
  bytecode: '0xefa57de28184917378fe209a541b326fb3cd17d2'
  has: 60015afa1561038b575f5190565b
  says: the implementation calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
- id: cmp
  bytecode: '0xefa57de28184917378fe209a541b326fb3cd17d2'
  has: 7f000000000000000000000000d3ff34fbe635e294eb29810a9edbef0bbae52a6316145f611c25565b
  says: the recovered signer is compared with the constant
  for:
  - what
  - evidence-1
  - justification
  - action
- id: other-key
  call: '0xd2ab97f952e380cae3c0840f44f06d17a803eb37'
  data: '0x1626ba7eabababababababababababababababababababababababababababababababab0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004043570731e0f9a639291f9a156d8e1399109df78824e8e560ced0e73de1beef73af943b789189f6c2d79eaee15bf5a832bb7ac53da4cf0a71442a2c8ec376251f'
  says: isValidSignature refuses a signature from another key
  for:
  - evidence-2
  reverts_with: '0xc6cc12ee'
- id: signer-code
  code: '0xd3ff34fbe635e294eb29810a9edbef0bbae52a63'
  is: empty
  says: the signer has no code
  for:
  - evidence-2
- id: signer-nonce
  nonce: '0xd3ff34fbe635e294eb29810a9edbef0bbae52a63'
  is: 60681
  says: the signer has sent 60,681 transactions
  for:
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
  - justification
  - action
sources:
- who: skylenet:T-01a25beb-24ce-715d-b647-980772a81fba (Claude)
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: 'CPerezz:01a257fe (post-snapshot scan, #524)'
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature recovers a compact signature and compares it with the constant signer; a state-override probe showed the expected key accepted and another refused. Claims match checks."
  claims: "46b1bf17cd42cbf74e66c046557bbc3f1d243a7a8bf565b197de820bd246e51d"
related: []
---

## What happens

This upgradeable trading contract answers ERC-1271 for its orders (CoW, 1inch and Uniswap callbacks) only when a signature recovers to one key fixed in its code. If that key's account takes real code, its order signatures stop counting until the proxy is upgraded.

## Evidence

- The [implementation's bytecode](https://etherscan.io/address/0xefa57de28184917378fe209a541b326fb3cd17d2#code) recovers a compact signature in isValidSignature and compares it with the constant 0xd3ff...2a63.
- The [signer](https://etherscan.io/address/0xd3ff34fbe635e294eb29810a9edbef0bbae52a63) has no code and has sent 60,681 transactions; another key's signature is refused.
- The [proxy](https://etherscan.io/address/0xd2ab97f952e380cae3c0840f44f06d17a803eb37) is an ERC-1967 proxy whose admin can replace the implementation.

## Reviewer notes

### Mechanism

An ERC-1967 proxy (admin 0xd280a52c657eea4ce70cce79acfd9f50bcaecc72, a contract) of 0xefa57de28184917378fe209a541b326fb3cd17d2 (unverified, 21,446 bytes). isValidSignature (0x1626ba7e) and a signed allowSigned path decode a 64-byte compact signature, reject a high s, recover with all remaining gas (0x4feb) and compare the signer with the constant 0xd3ff34fbe635e294eb29810a9edbef0bbae52a63; the same constant is also its trusted caller. With the constant replaced by a test key through a state override, the test key's signature returned 0x1626ba7e and another key's reverted.

### Checks

- Header facts: this address alone, at block 26,590,000.
- Ruled out: a stored signer: the comparison is with a constant in the code; only an upgrade replaces it.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the bytecode and on-chain calls (task #557, row 100 of the post-snapshot proxy rows of #524).
