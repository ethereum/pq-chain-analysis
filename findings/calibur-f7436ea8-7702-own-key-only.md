---
id: calibur-f7436ea8-7702-own-key-only
format: 2
title: Calibur account's signatures stop if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0xf7436ea8d1b74d9ad4ec2f73d03387537e7cc427'
  name: Calibur
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x00000000557a0daf2659cbb6a45f2beb6081e6ae#code
  proxy_of: null
  copies: 120
  family: '0xe655fcf34c126db0d140dd37ce7c959d06342576fde47609ffd7a81ee28bd481'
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
evidence_level: source
checks:
- id: deleg
  code: '0xf7436ea8d1b74d9ad4ec2f73d03387537e7cc427'
  is: delegation
  target: '0x00000000557a0daf2659cbb6a45f2beb6081e6ae'
  says: the account's code is an EIP-7702 delegation to 0x00000000
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0xf7436ea8d1b74d9ad4ec2f73d03387537e7cc427'
  is: 1
  says: the account's nonce is 1
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf7436ea8d1b74d9ad4ec2f73d03387537e7cc427'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-3
- id: name
  source: '0x00000000557a0daf2659cbb6a45f2beb6081e6ae'
  file: src/Calibur.sol
  has: contract Calibur is
  says: the verified logic is Calibur
  for:
  - name
  - what
  line: 39
- id: root
  source: '0x00000000557a0daf2659cbb6a45f2beb6081e6ae'
  file: src/libraries/KeyLib.sol
  has: 'return Key({keyType: KeyType.Secp256k1, publicKey: abi.encode(address(this))});'
  says: the root key is the account's own address
  for:
  - evidence-1
  - what
  line: 46
- id: own
  source: '0x00000000557a0daf2659cbb6a45f2beb6081e6ae'
  file: src/libraries/KeyLib.sol
  has: address result = ECDSA.tryRecoverCalldata(_hash, signature);
  says: a secp256k1 key is checked with ECDSA recovery
  for:
  - what
  - evidence-1
  - justification
  - action
  line: 60
- id: uop
  source: '0x00000000557a0daf2659cbb6a45f2beb6081e6ae'
  file: src/Calibur.sol
  has: bool isValid = key.verify(userOpHash, signature);
  says: user operations are verified against the chosen key
  for:
  - evidence-1
  - what
  line: 119
- id: erc1271
  source: '0x00000000557a0daf2659cbb6a45f2beb6081e6ae'
  file: src/Calibur.sol
  has: if (KeyLib.toRootKey().verify(digest, wrappedSignature)) {
  says: a raw ERC-1271 signature is checked against the root key
  for:
  - evidence-2
  - what
  line: 147
- id: keys
  call: '0xf7436ea8d1b74d9ad4ec2f73d03387537e7cc427'
  fn: keyCount()(uint256)
  is: '0'
  says: the account has registered no key beside its root key
  for:
  - evidence-2
  - what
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
- id: nonce90
  nonce: '0xf7436ea8d1b74d9ad4ec2f73d03387537e7cc427'
  is: 0
  at: 25942000
  says: the account's nonce was 0 at the start of the 90 days to the block
  for:
  - notes
- id: nonce90b
  nonce: '0xf7436ea8d1b74d9ad4ec2f73d03387537e7cc427'
  is: 1
  says: its nonce is 1 at the block, so it sent in the 90 days
  for:
  - notes
- id: ep
  call: '0xf7436ea8d1b74d9ad4ec2f73d03387537e7cc427'
  fn: ENTRY_POINT()(address)
  is: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  says: user operations come only from the standard EntryPoint v0.8, which asks the account to validate them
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
  note: "tools/verify_card.py, another model, from --prepare: keyCount 0, so only the root key address(this) (KeyLib.sol:46) verifies; key management onlyThis; holds 0 ETH as stated"
  claims: "c33bc8953847ceb62807994acfd8cf8f76bbf0096bd984e6ca7c50f05ec00669"
related: []
---

## What happens

This account runs Calibur through an EIP-7702 delegation, which keeps working. It has registered no other key, so its signed calls and ERC-1271 answers count only for its own key. As real code its own key would recover nothing and it could not send transactions.

## Evidence

- The [verified logic](https://etherscan.io/address/0x00000000557a0daf2659cbb6a45f2beb6081e6ae#code) treats the account's own address as its root key, checked by ECDSA.
- The account has [registered no other key](https://etherscan.io/address/0x00000000557a0daf2659cbb6a45f2beb6081e6ae#code); only the account itself can register one.
- The [account](https://etherscan.io/address/0xf7436ea8d1b74d9ad4ec2f73d03387537e7cc427) delegates to this logic, has nonce 1 and holds 0 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to Calibur 0x00000000557a0daf2659cbb6a45f2beb6081e6ae (verified). With no registered key (keyCount 0), the only key is the root key, the account's own address (KeyLib line 46), checked by ECDSA recovery (KeyLib line 60). User operations (line 119), signed batches and ERC-1271 answers (line 147) verify against it; register, update and revoke run only for the account itself. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending; it holds nothing priced, so the loss is its signatures.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 2 new accounts delegating to 0x00000000557a0daf2659cbb6a45f2beb6081e6ae; type-4 authorizations since 2026-10-20 show 3 accounts delegating to it at the block, and this one holds the most.
- Ruled out: another key, owner or module: every signed path compares the recovered address with address(this) only.
- Ruled out: a registered key (P-256, WebAuthn or another secp256k1): keyCount() is 0 at the block.
- Ruled out (#722): another entry point or native spender: the entry point is EntryPoint v0.8 at the block, and updateEntryPoint, approveNative and register run only for the account itself. Not idle: its nonce went from 0 at block 25,942,000 to 1 at the block.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #557, row 36 of the post-snapshot proxy rows of #524).
- 2026-12-09: confirmed on a second reading (#722): keyCount is 0 and the entry point is EntryPoint v0.8, so only the root key acts; nonce 0 to 1 in the 90 days.
- 2026-12-24: copies 2 -> 120, every account on the delegate at block 26,590,000 (#3670).
