---
id: calibur-da32e7ff-7702-own-key-only
format: 2
title: Calibur account with no registered key stops signing if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xda32e7ff2f00a7cc5ff287d997d10ad68de90fd3"
  name: "Calibur"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0909babe99b0a5f8c1fbfcd5e2510e6c15082c53#code
  proxy_of:
  copies: 5
  family: '0xbd4a997789ec9d8995311b63a8104491fcfbba8b3b08ec221b21b5f0618efc54'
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
evidence_level: source
checks:
- id: deleg
  code: '0xda32e7ff2f00a7cc5ff287d997d10ad68de90fd3'
  is: delegation
  target: '0x0909babe99b0a5f8c1fbfcd5e2510e6c15082c53'
  says: the account's code is an EIP-7702 delegation to 0x0909babe
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0xda32e7ff2f00a7cc5ff287d997d10ad68de90fd3'
  is: 1
  says: the account's nonce is 1
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xda32e7ff2f00a7cc5ff287d997d10ad68de90fd3'
  is: '0'
  says: the account holds 0.0000 ETH
  for:
  - evidence-3
- id: name
  source: '0x0909babe99b0a5f8c1fbfcd5e2510e6c15082c53'
  file: Calibur.sol
  line: 39
  has: 'contract Calibur is'
  says: the verified logic is Calibur
  for:
  - name
  - what

- id: own1
  source: '0x0909babe99b0a5f8c1fbfcd5e2510e6c15082c53'
  file: KeyLib.sol
  line: 46
  has: 'return Key({keyType: KeyType.Secp256k1, publicKey: abi.encode(address(this))});'
  says: the root key is the account's own address
  for:
  - what
  - evidence-1
  - justification

- id: own2
  source: '0x0909babe99b0a5f8c1fbfcd5e2510e6c15082c53'
  file: KeyLib.sol
  line: 61
  has: 'isValid = result == address(0) ? false : result == abi.decode(key.publicKey, (address));'
  says: a secp256k1 key is checked by ECDSA recovery against the key's address
  for:
  - what
  - evidence-1
  - action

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

- id: keys
  call: '0xda32e7ff2f00a7cc5ff287d997d10ad68de90fd3'
  fn: keyCount()(uint256)
  is: '0'
  says: the account has no registered key beside its root key
  for:
  - what
  - evidence-2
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
  note: "tools/verify_card.py, another model, from --prepare: deleg shows the delegation; the own checks show every signed path of the verified logic compares the recovered signer with the account itself; no stored key"
  claims: "8d9cdcccc9a287c94fb9fc6c774d3318b5546f6e204f612c68aa062fcc6c5c1d"
- who: "skylenet:T-01a261d8-a566-76db-87f5-0458e475661c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: keyCount() is 0 and every signed path ends in KeyLib.verify against the root key, the account's own address (KeyLib.sol:46, 61); register is onlyThis"
  claims: "a8ae6fd7e44432d9ba277f810df99898ab005cde98bd9c21ec80c27c916ffd28"
related: []
---

## What happens

This account runs Calibur through an EIP-7702 delegation, which keeps working. It has no registered key, so its signed calls and ERC-1271 replies count only if they recover to the account itself. As real code it could not sign, and EIP-3607 blocks it from sending.

## Evidence

- The [verified logic](https://etherscan.io/address/0x0909babe99b0a5f8c1fbfcd5e2510e6c15082c53#code) checks the root key, the account's own address, by ECDSA recovery; registered keys can stand beside it.
- This account has [no registered key](https://etherscan.io/address/0x0909babe99b0a5f8c1fbfcd5e2510e6c15082c53#code) at the block, so only its own key signs.
- The [account](https://etherscan.io/address/0xda32e7ff2f00a7cc5ff287d997d10ad68de90fd3) delegates to this logic, has nonce 1 and holds 0.0000 ETH.

## Reviewer notes

### Mechanism

The account's code is the EIP-7702 indicator to CaliburEntry at 0x0909babe (verified; a separate deployment from the Calibur entry already carded). Calibur has a root key, the account itself (KeyLib.toRootKey), and registered P-256, WebAuthn or secp256k1 keys added only by register (onlyThis). keyCount() is 0 at the block. Every signed path ends in KeyLib.verify; a secp256k1 key is checked by ECDSA recovery against its address. execute(BatchedCall) accepts only the account itself or a registered key as caller. As real code the root key could not sign, no key is registered, and EIP-3607 stops the account sending.

### Checks

- eth_getCode at block 26,590,000: 23 bytes (an EIP-7702 delegation to 0x0909babe99b0a5f8c1fbfcd5e2510e6c15082c53)
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0xda32e7ff2f00a7cc5ff287d997d10ad68de90fd3: not verified
- Sourcify/Blockscout for 0x0909babe99b0a5f8c1fbfcd5e2510e6c15082c53: verified, name CaliburEntry
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Delegated accounts: 5 accounts delegated to 0x0909babe at block 26,590,000 (XATU code diffs from block 26,438,999, each account's latest delegation); this is the one holding the most ETH (XATU balance diffs), value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0.
- Ruled out: the delegate's own address as the row's subject: it is a contract nothing uses as an account; the delegated accounts are the addresses in use.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: confirmed for #1426 after re-reading at the block.
- 2026-12-24: copies stay 5, every account on the delegate at block 26,590,000 (#3670).
