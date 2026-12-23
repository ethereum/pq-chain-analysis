---
id: tang-6b5935a2-rotate-signer-before-migrating
format: 2
title: 'TANG: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Mint is paused with no pyxis. The owner can reopen both; a signer with real code then breaks mints. Replace it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6b5935a2e596b3ecf601046cb311a089e1eba48b'
  name: TANG
  code: verified
  code_url: https://etherscan.io/address/0x6b5935a2e596b3ecf601046cb311a089e1eba48b#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd1d4f7bb7ddf17111b7b7ab329f7066c4a380b97'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setCouponOwner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x6b5935a2e596b3ecf601046cb311a089e1eba48b'
  file: TANG.sol
  line: 153
  has: address signer = ECDSA.recover(digest, coupon.v, coupon.r, coupon.s);
  says: _isValidCoupon recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x6b5935a2e596b3ecf601046cb311a089e1eba48b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x6b5935a2e596b3ecf601046cb311a089e1eba48b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x6b5935a2e596b3ecf601046cb311a089e1eba48b'
  file: TANG.sol
  line: 154
  has: return (signer == _couponOwner);
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x6b5935a2e596b3ecf601046cb311a089e1eba48b'
  file: TANG.sol
  line: 121
  has: function setCouponOwner
  says: setCouponOwner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: paused-condition
  source: '0x6b5935a2e596b3ecf601046cb311a089e1eba48b'
  file: TANG.sol
  line: 207
  has: require(paused == false, "Mint paused");
  says: mint's internal _mintAction requires the contract not paused, after the coupon is checked
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: pyxis-condition
  source: '0x6b5935a2e596b3ecf601046cb311a089e1eba48b'
  file: TANG.sol
  line: 249
  has: require(hasPyxis(), "No pyxis found");
  says: mint also requires hasPyxis(), which reads getToken from the configured pyxis contract
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: pyxis-zero
  storage: '0x6b5935a2e596b3ecf601046cb311a089e1eba48b'
  slot: 9
  is: '0x0000000000000000000000010000000000000000000000000000000000000000'
  says: Slot 9 (pyxis address, packed with paused and stopped) is zero for pyxis and 1 for paused at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: pyxis-setter
  source: '0x6b5935a2e596b3ecf601046cb311a089e1eba48b'
  file: TANG.sol
  lines:
  - 74
  - 76
  has: 'function connectPyxis(address _pyxis) public onlyOwner { pyxis = Pyxis(_pyxis);'
  says: The owner can connect a pyxis
  for:
  - what
  - action
  - evidence-2
  - notes
- id: pause-setter
  source: '0x6b5935a2e596b3ecf601046cb311a089e1eba48b'
  file: TANG.sol
  lines:
  - 117
  - 119
  has: 'function setMintPaused(bool status) public onlyOwner { paused = status;'
  says: The owner can unpause minting
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x6b5935a2e596b3ecf601046cb311a089e1eba48b'
  fn: owner()(address)
  is: '0xd1d4f7bb7ddf17111b7b7ab329f7066c4a380b97'
  says: The owner is an account without code that can reopen minting and replace the signer
  for:
  - what
  - action
  - evidence-2
  - evidence-3
  - notes
- id: owner-code
  code: '0xd1d4f7bb7ddf17111b7b7ab329f7066c4a380b97'
  is: empty
  says: the owner has no code
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0xd1d4f7bb7ddf17111b7b7ab329f7066c4a380b97'
  min: 1
  says: The owner has sent transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: TANG.sol:153-154 recovers with ECDSA and compares only to stored _couponOwner, with no 1271 selector; setCouponOwner (line 121) is callable by a live EOA owner."
  claims: "7a4221fa644751e6ce0fe8dd6bc79e35ae482706fee4f06e588b1b992e459f95"
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint checks ECDSA.recover==_couponOwner (TANG.sol:153-154); slot 9 paused=1, stopped=0, pyxis unset; owner EOA can setMintPaused/connectPyxis/setCouponOwner"
  claims: "f163873239e0eb35c131f4fff9df29f1690cda7e18f69551a6f085dd15cdcd42"
related: []
---

## What happens

TANG mint, its only signed function, is dormant: paused and no pyxis connected. The owner can reopen both; then mint needs the stored signer's ECDSA signature and fails if that signer takes real code. EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [mint](https://etherscan.io/address/0x6b5935a2e596b3ecf601046cb311a089e1eba48b#code) requires the contract unpaused and a connected pyxis, then recovers the signature with ECDSA against the stored signer.
- [setCouponOwner, connectPyxis and setMintPaused](https://etherscan.io/address/0x6b5935a2e596b3ecf601046cb311a089e1eba48b#code) replace the signer, connect a pyxis and unpause; only the owner can call them.
- Pyxis is unset and the contract is paused; the owner is [0xd1d4…380b97](https://etherscan.io/address/0xd1d4f7bb7ddf17111b7b7ab329f7066c4a380b97), an account without code.

## Reviewer notes

### Mechanism

_isValidCoupon (TANG.sol, line 145) recovers a signer on line 153 and tests it on line 154 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setCouponOwner (TANG.sol, line 121) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: paused is true (TANG.sol:207 requires it false) and pyxis is the zero address (slot 9), so hasPyxis() (line 249) always reverts the mint. The owner, an account without code that has sent transactions, can reopen it with connectPyxis (line 74) and setMintPaused (line 117); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the paused flag and the disconnected pyxis, and the owner's way to reopen both; migration notice and rating stand.
