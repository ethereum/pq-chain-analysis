---
id: contract-0000002b-7702-own-key-only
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
  address: "0x0000002bfa4dac0fdcf5cd9d47259241ce92459b"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x0000002bfa4dac0fdcf5cd9d47259241ce92459b#code
  proxy_of:
  copies: 1
  family: '0x58993d207897c2c954719f841206228b7ef1bfeac0e564ad6a443001848902b9'
  upgradeable:
  admin:
value:
  usd: 0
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
  code: '0x0000002bfa4dac0fdcf5cd9d47259241ce92459b'
  is: delegation
  target: '0x7702c85e586c57b6a4be494d5d53b79a7679cdf9'
  says: the account's code is an EIP-7702 delegation to 0x7702c85e
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0x0000002bfa4dac0fdcf5cd9d47259241ce92459b'
  is: 134
  says: the account's nonce is 134
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0000002bfa4dac0fdcf5cd9d47259241ce92459b'
  is: '0'
  says: the account holds 0.0000 ETH
  for:
  - evidence-3
- id: own1271
  call: '0x0000002bfa4dac0fdcf5cd9d47259241ce92459b'
  data: '0x1626ba7efe119799af6ac6988ceee36c853cbbc6a5a2b641356e41d7f75a6d2f855fb30400000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041f1a8f83da56cfdb18434688aca8ca81b627d9d2adc81d2c6c3b8e3deefd2ac815ad48ad997d934c1db71c0291856c61a8a556b40a49376e05cc9f7e6a58b37ae1b00000000000000000000000000000000000000000000000000000000000000'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: the account's ERC-1271 check accepts its own key's signature (that of its EIP-7702 authorization)
  for:
  - what
  - evidence-1
  - justification
  - action
- id: other1271
  call: '0x0000002bfa4dac0fdcf5cd9d47259241ce92459b'
  data: '0x1626ba7efe119799af6ac6988ceee36c853cbbc6a5a2b641356e41d7f75a6d2f855fb3040000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004105913d21728de35a1005b3e7dbff7f718e4afb0c39eac7f22c7083e88f6b0e8c02aad6a131454201e983889f9d3f519aa027bf51c4a235ca5c8b833f634cf76d1b00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: the same hash signed by another key is refused
  for:
  - what
  - evidence-1
- id: authtx
  tx: '0xcc67d4ad73030d080f9e3eef931486a75cbdaee025396eee14b941c6b3142302'
  ok: true
  says: the transaction that carried the account's authorization
  for:
  - evidence-1
  - notes

- id: ctrl
  bytecode: '0x7702c85e586c57b6a4be494d5d53b79a7679cdf9'
  has: cdf98a5fe05946d57d683349577e5dbfa6d010bd
  says: the delegate names one fixed new wallet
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
  claims: "705044279c7e9fbb7708d92dac99f2f453c85403d0d4c20d4e8eb971c6633bb1"
- who: "skylenet:T-01a261d8-a566-76db-87f5-0458e475661c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: own1271/other1271 calls on the node accept only the account's key; a local trace shows ecrecover returning the account; NEW_WALLET named in the bytecode"
  claims: "652d8a1c9f9eede738e5952fad95312fa8158c75bf412e5d88862dc15a40e0f8"
related: []
---

## What happens

This account runs unverified code through an EIP-7702 delegation, which keeps working. Its ERC-1271 check accepts only its own key, and one fixed new wallet acts for it without a signature. As real code its own key would recover nothing and it could not send transactions.

## Evidence

- The [account](https://etherscan.io/address/0x0000002bfa4dac0fdcf5cd9d47259241ce92459b)'s ERC-1271 check accepts the signature of its own [EIP-7702 authorization](https://etherscan.io/tx/0xcc67d4ad73030d080f9e3eef931486a75cbdaee025396eee14b941c6b3142302) and refuses the same hash signed by another key.
- Its [delegate](https://etherscan.io/address/0x7702c85e586c57b6a4be494d5d53b79a7679cdf9#code) is unverified bytecode that sends the account's assets to one fixed new wallet, which may also run calls for it.
- The [account](https://etherscan.io/address/0x0000002bfa4dac0fdcf5cd9d47259241ce92459b) delegates to this code, has nonce 134 and holds 0.0000 ETH.

## Reviewer notes

### Mechanism

The address is an EOA delegating to unverified 0x7702c85e586c57b6a4be494d5d53b79a7679cdf9. From the decompiled code: the delegate keeps two constants, its own address (IMPLEMENTATION) and NEW_WALLET 0xcdf98a5fe05946d57d683349577e5dbfa6d010bd. Its sweep functions send the account's ETH, tokens and NFTs to NEW_WALLET, and its execute functions run only for the account itself or NEW_WALLET; each also compares the running address with IMPLEMENTATION. isValidSignature recovers the signature first over an EIP-712 wrapping of the hash, then over the hash itself, and compares the result with the account; a local trace of the own-key call below shows the second recovery giving the account. Called on the account with the hash and signature of its own EIP-7702 authorization, isValidSignature returns 0x1626ba7e; with the same hash signed by another key it returns 0xffffffff. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending.

### Checks

- eth_getCode at block 26,590,000: 23 bytes (an EIP-7702 delegation to 0x7702c85e586c57b6a4be494d5d53b79a7679cdf9)
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x0000002bfa4dac0fdcf5cd9d47259241ce92459b: not verified
- Sourcify/Blockscout for 0x7702c85e586c57b6a4be494d5d53b79a7679cdf9: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Delegated accounts: 1 accounts delegate to 0x7702c85e at block 26,590,000 (XATU code diffs from block 26,438,999, each account's latest delegation); this one holds the most ETH (XATU balance diffs). Value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0.
- The own-key call uses the authorization in transaction 0xcc67d4ad73030d080f9e3eef931486a75cbdaee025396eee14b941c6b3142302: the hash keccak256(0x05 || rlp([1, delegate, nonce])) and its (r, s, 27 + y_parity), which the ecrecover precompile returns as the account at the block.
- Ruled out: the delegate's own address as the row's subject: a contract nothing uses as an account.
- Impact liveness: the new wallet can still run calls for the account and receive its sweeps after a migration.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: confirmed for #1426 after re-reading at the block.
