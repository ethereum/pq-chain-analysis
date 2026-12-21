---
id: buyhandler-56f13c51-rotate-signer-before-migrating
format: 2
title: BuyHandler signer must rotate before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: The stored signer is compared with an ecrecover result; its owner-guarded setter can replace it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x56f13c518bc2653e206f19c70e57a072dd77af6f'
  name: BuyHandler
  code: verified
  code_url: https://etherscan.io/address/0x56f13c518bc2653e206f19c70e57a072dd77af6f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignerAddress before moving the signer's account to real code.
evidence_level: source
checks:
- id: name
  source: '0x56f13c518bc2653e206f19c70e57a072dd77af6f'
  file: contracts/BuyHandler.sol
  line: 8
  has: contract BuyHandler is
  says: the contract declaration
  for:
  - name
- id: buy-fn
  source: '0x56f13c518bc2653e206f19c70e57a072dd77af6f'
  file: contracts/BuyHandler.sol
  line: 169
  has: function buy(
  says: buy is the signed purchase function
  for:
  - what
- id: verify-call
  source: '0x56f13c518bc2653e206f19c70e57a072dd77af6f'
  file: contracts/BuyHandler.sol
  lines:
  - 179
  - 190
  has: verifyBuySignature(
  says: buy requires verifyBuySignature over the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x56f13c518bc2653e206f19c70e57a072dd77af6f'
  file: contracts/utils/BuySignatureUtils.sol
  line: 34
  has: return ecrecover(ethSignedMessageHash, v, r, s) == _signer;
  says: the recovered address is compared with the signer argument
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x56f13c518bc2653e206f19c70e57a072dd77af6f'
  file: contracts/BuyHandler.sol
  line: 76
  has: function setSignerAddress(address _signer) public {
  says: the signer setter
  for:
  - action
  - justification
  - what
- id: guard-line
  source: '0x56f13c518bc2653e206f19c70e57a072dd77af6f'
  file: contracts/BuyHandler.sol
  lines:
  - 77
  - 80
  has: msg.sender == IAviumNFT(PROXY).owner()
  says: the setter requires the caller to be the owner read from PROXY
  for:
  - action
  - justification
  - what
- id: signer
  call: '0x56f13c518bc2653e206f19c70e57a072dd77af6f'
  fn: signer()(address)
  is: '0x564c6ef30101c68eda4d799300ea80abc3f13e2e'
  says: the stored signer at the block
  for:
  - what
- id: signer-code
  code: '0x564c6ef30101c68eda4d799300ea80abc3f13e2e'
  is: empty
  says: the signer account holds no code
  for:
  - what
- id: signer-nonce
  nonce: '0x564c6ef30101c68eda4d799300ea80abc3f13e2e'
  is: 0
  says: the signer account has sent no transaction
  for:
  - what
- id: pubend
  call: '0x56f13c518bc2653e206f19c70e57a072dd77af6f'
  fn: publicEndTime()(uint256)
  is: 1659891599
  says: the public end time reads 1659891599
  for:
  - what
- id: now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1794969479
  says: the block time reads 1794969479
  for:
  - what
- id: proxy
  call: '0x56f13c518bc2653e206f19c70e57a072dd77af6f'
  fn: PROXY()(address)
  is: '0x00b218b99e563c6608f1021ca201ccd5b4f96d1d'
  says: PROXY reads this address
  for:
  - notes
- id: owner
  call: '0x00b218b99e563c6608f1021ca201ccd5b4f96d1d'
  fn: owner()(address)
  is: '0xe7ae4ed3ec6bc147d54ff54b369c13981353a169'
  says: the owner read from PROXY
  for:
  - notes
- id: owner-code
  code: '0xe7ae4ed3ec6bc147d54ff54b369c13981353a169'
  is: empty
  says: the owner account holds no code
  for:
  - notes
- id: owner-nonce
  nonce: '0xe7ae4ed3ec6bc147d54ff54b369c13981353a169'
  is: 0
  says: the owner account has sent no transaction
  for:
  - notes
- id: guard-deny
  call: '0x56f13c518bc2653e206f19c70e57a072dd77af6f'
  fn: setSignerAddress(address)
  args:
  - '0x0000000000000000000000000000000000000002'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'BuyHandler: only AviumNFT''s owner'
  says: setSignerAddress reverts for a caller that is not the owner
  for:
  - action
  - what
- id: guard-ok
  call: '0x56f13c518bc2653e206f19c70e57a072dd77af6f'
  from: '0xe7ae4ed3ec6bc147d54ff54b369c13981353a169'
  reverts: false
  says: the same call from the owner does not revert
  data: '0x046dc1660000000000000000000000000000000000000000000000000000000000000002'
  for:
  - action
  - what
- id: buy-window
  source: '0x56f13c518bc2653e206f19c70e57a072dd77af6f'
  file: contracts/BuyHandler.sol
  line: 205
  has: block.timestamp > privateEndTime && block.timestamp <= publicEndTime
  says: the branch for times up to the public end time
  for:
  - what
- id: buy-revert
  source: '0x56f13c518bc2653e206f19c70e57a072dd77af6f'
  file: contracts/BuyHandler.sol
  line: 217
  has: '} else revert("BuyHandler: you can not buy nft at this time");'
  says: any other time reverts
  for:
  - what
- id: pe-setter
  source: '0x56f13c518bc2653e206f19c70e57a072dd77af6f'
  file: contracts/BuyHandler.sol
  line: 149
  has: function setPublicEndTime(uint256 _publicEndTime) public {
  says: the end time setter
  for:
  - what
- id: pe-guard
  source: '0x56f13c518bc2653e206f19c70e57a072dd77af6f'
  file: contracts/BuyHandler.sol
  lines:
  - 150
  - 153
  has: msg.sender == IAviumNFT(PROXY).owner()
  says: it requires the caller to be the owner read from PROXY
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x56f13c51, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-127, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The stored signer is compared with an ecrecover result; its owner-guarded
    setter can replace it.; the refuter was agree, with no objections.'
- who: "reader-127"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: BuySignatureUtils.sol:34 ecrecover==_signer, BuyHandler.sol:205/217 revert after publicEndTime (read 1659891599 < block time 1794969479), owner setters at 76-80 and 149-153."
  claims: "1bf12ff5f6e0a7f4fcbba3c4b97b35968ee069488680a9408f8e1c3f204e34b2"
related: []
---

## What happens

buy compares an ecrecover result with the stored signer. The signer account holds no code and has sent no transaction. buy reverts if block time exceeds the public end time; it reads 1659891599, block time 1794969479. The owner read from PROXY can call setSignerAddress and setPublicEndTime.

## Evidence

- [buy](https://etherscan.io/address/0x56f13c518bc2653e206f19c70e57a072dd77af6f#code) compares an ecrecover result with the stored signer.

## Reviewer notes

### Mechanism

buy-fn, verify-call and recover show the signed path; signer, signer-code and signer-nonce read the stored signer; setter, guard-line, guard-deny and guard-ok show the setter and its guard; pubend and now are read values.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the owner read from PROXY holds no code and has nonce 0 (owner, owner-code, owner-nonce); how it reaches the setter is not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
