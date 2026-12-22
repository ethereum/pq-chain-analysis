---
id: contract-fc9a43d4-rotate-signer-before-migrating
format: 2
title: Voucher payouts stop if a listed signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: A listed signer whose account takes real code is refused; the owner can swap it first, so this is
  a notice.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfc9a43d423eb91e2c99a75974a8e1eff07ebdc6c'
  name: "BlinkFeeManager"
  code: verified
  code_url: https://etherscan.io/address/0xfc9a43d423eb91e2c99a75974a8e1eff07ebdc6c#code
  copies: 2
  family: a25ffcee33f0c3a4fbf6a1f61952e873
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Before the signer's account takes real code, list a new signer with setVoucherSigner and remove the old
  one.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0xfc9a43d423eb91e2c99a75974a8e1eff07ebdc6c'
  has: 60808f928b9360445f948c51938452606481013560f81c8785015260248101358d850152013560608301528380525afa1561
  says: the voucher path builds the four ecrecover words (digest, v, r, s) and makes a static call with all gas,
    then reads the result as the signer
  for:
  - evidence-1
  - justification
  - what
- id: signer-lookup
  bytecode: '0xfc9a43d423eb91e2c99a75974a8e1eff07ebdc6c'
  has: 5f51168015610509575f52865260ff845f205416156104fb57
  says: a zero result is rejected, and the recovered address must be marked in a mapping, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: pay-eth
  bytecode: '0xfc9a43d423eb91e2c99a75974a8e1eff07ebdc6c'
  has: 5f80809381935af1
  says: the code sends ETH with a call that gives the recipient all gas
  for:
  - what
- id: pay-token
  bytecode: '0xfc9a43d423eb91e2c99a75974a8e1eff07ebdc6c'
  has: 63a9059cbb60e01b
  says: the code calls an ERC-20 transfer
  for:
  - what
- id: no-1271
  bytecode: '0xfc9a43d423eb91e2c99a75974a8e1eff07ebdc6c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-shift
  bytecode: '0xfc9a43d423eb91e2c99a75974a8e1eff07ebdc6c'
  has: 630b135d3f60e11b
  absent: true
  says: nor is that selector built by a shift
  for:
  - what
- id: no-1271-alt
  bytecode: '0xfc9a43d423eb91e2c99a75974a8e1eff07ebdc6c'
  has: 20c13b0b
  absent: true
  says: the draft isValidSignature(bytes,bytes) selector is absent too
  for:
  - what
- id: owner-gate
  bytecode: '0xfc9a43d423eb91e2c99a75974a8e1eff07ebdc6c'
  has: 5b50163303610690577f4c75ea28b1b9a17f6f054daf86214638889648414f516eec6225d2ee34f274bb9495505f545f5260038452815f20951694855f528352805f2060ff1981541660ff841617905551908152a200
  says: the signer setter requires the caller to equal owner() of the fixed access contract, then writes the signer
    mark
  for:
  - action
  - justification
  - what
- id: setter-selector
  selector: '0xfc9a43d423eb91e2c99a75974a8e1eff07ebdc6c'
  fn: setVoucherSigner(address,bool)
  absent: false
  says: the contract has setVoucherSigner
  for:
  - action
- id: owner
  call: '0x60331ba0c6aed38041aff15e4ccf034fc7c10fd9'
  fn: owner()(address)
  is: '0xFb3E0e2eA3a18750302995E7354C0E8f3AB52b8c'
  says: the access contract named in the code reports this owner
  for:
  - evidence-3
  - justification
  - what
- id: owner-code
  code: '0xfb3e0e2ea3a18750302995e7354c0e8f3ab52b8c'
  is: empty
  says: the owner is an account with no code
  for:
  - evidence-3
  - what
- id: owner-nonce
  nonce: '0xfb3e0e2ea3a18750302995e7354c0e8f3ab52b8c'
  is: 38
  says: the owner has sent 38 transactions at the block
  for:
  - evidence-3
- id: signer-on
  call: '0xfc9a43d423eb91e2c99a75974a8e1eff07ebdc6c'
  fn: isVoucherSigner(address)(bool)
  args:
  - '0x6f9c440de1bca84c85fddc1af5121121ffe2b675'
  is: true
  says: 0x6f9c...b675 is a listed signer
  for:
  - evidence-2
- id: signer-code
  code: '0x6f9c440de1bca84c85fddc1af5121121ffe2b675'
  is: empty
  says: the listed signer is an account with no code
  for:
  - evidence-2
- id: signer-nonce
  nonce: '0x6f9c440de1bca84c85fddc1af5121121ffe2b675'
  is: 0
  says: the listed signer has sent no transaction
  for:
  - evidence-2
- id: owner-tx
  tx: '0x8225df9d094e6fcb9f1331d891003d8b230ffa969b3dad55c8853eb52a4efdfa'
  to: '0xfc9a43d423eb91e2c99a75974a8e1eff07ebdc6c'
  ok: true
  says: the owner's call to this contract at block 26,375,551 succeeded
  for:
  - notes
- id: bad-sig
  call: '0xfc9a43d423eb91e2c99a75974a8e1eff07ebdc6c'
  data: '0x989bbe6000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xc9d4e063'
  says: a 65-byte signature that recovers no listed signer is rejected
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfc9a43d423eb91e2c99a75974a8e1eff07ebdc6c'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
- id: paused
  call: '0x60331ba0c6aed38041aff15e4ccf034fc7c10fd9'
  fn: paused()(bool)
  is: false
  says: the access contract the voucher path asks is not paused at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-fc9a43d4, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose/what: the card must say the contract is idle: it holds $0 and its only 2 calls in 90 days
    were the owner''s epoch reset and signer listing, not a voucher claim; whose money would be paid is not stated'
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Voucher payouts stop if a listed signer''s account takes real code. The contract sends ETH or an
    ERC-20 token against a voucher signed by a listed key. It recovers the signer with ecrecover, with no ERC-1271
    path, so a listed key whose account takes real code is refused; an EIP-7702 delegation keeps working. A separate
    owner account can list and remove signers. Before the signer''s account takes real code, list a new signer with
    setVoucherSigner and remove the old INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter disagree,
    objections kept as the reader''s notes, none a failing part: whose/what: the card must say the contract is idle:
    it holds $0 and its only 2 calls in 90 days were the owner''s epoch reset and signer listing, not a voucher
    claim; whose money would be paid is not stated.'
- who: "skylenet:T-01a2633e-06a3-75ad-983c-ed17f7faef1c, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the voucher path recovers with ecrecover and requires a listed signer, the bytecode holds no ERC-1271 selector in any form, and the owner can re-list signers, so it stands as a notice"
  claims: "c640ac10b78a677ed3b66dcc3a0e1560bb62b96093f591ddb95a048ca47bdf07"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the voucher's all-gas ECDSA recovery with its listed code-less signer, the owner-gated setter through the access contract and the rejected bad signature are checked"
  claims: "b93b4c37a03d0a150cce1a18ade19f4d196dff3aa4d5f3d91cc9eee32ac7abfc"
related: []
---

## What happens

The contract sends ETH or an ERC-20 token against a voucher signed by a listed key. It recovers the signer with ecrecover, with no ERC-1271 path, so a listed key whose account takes real code is refused; an EIP-7702 delegation keeps working. A separate owner account can list and remove signers.

## Evidence

- [The contract's bytecode](https://etherscan.io/address/0xfc9a43d423eb91e2c99a75974a8e1eff07ebdc6c#code) recovers the voucher signer with ecrecover and rejects an address that is not on the list.
- [The listed signer](https://etherscan.io/address/0x6f9c440de1bca84c85fddc1af5121121ffe2b675) is an account with no code and no sent transactions at the block.
- [The owner](https://etherscan.io/address/0xFb3E0e2eA3a18750302995E7354C0E8f3AB52b8c) is an account with no code that has sent 38 transactions at the block.

## Reviewer notes

### Mechanism

The code was read from bytecode. The voucher function (selector 0x989bbe60) takes an id, two addresses, an amount and a 65-byte signature, builds an EIP-712 digest (domain name BlinkFeeManager, version 1), calls ecrecover with all gas, rejects a zero result, and requires the recovered address to be marked in a mapping keyed by (epoch in slot 0, address). It then marks the id used and sends ETH or an ERC-20 transfer. setVoucherSigner (0x83ee6c73) writes that mapping; both it and 0x7db75a60 (epoch + 1, which unlists every signer) require msg.sender to equal owner() of the fixed contract 0x60331ba0...0fd9. At the block that owner is 0xFb3E...2b8c, which called both in the last 90 days (blocks 26,371,583 and 26,375,551). Under EIP-8151 ecrecover returns nothing for an account with real code, so the result is zero and the call reverts. A local run of the deployed code with a bad signature reached ecrecover at address 1 and reverted with 0xc9d4e063.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code, literal or built by a shift, so a signer with real code is never asked.
- Ruled out: Fixed gas (PQ-14): ecrecover is called with all remaining gas, not a constant.
- Ruled out: A second path: an owner-gated function (selector 0xd9caed12) sends ETH or an ERC-20 token to any address without a signature, so a refused signer does not lock funds the contract holds.
- Ruled out: Reliance (PQ-15): the code pays and checks in one call; whether holders deliver something against a voucher first is not shown (see questions).
- Ruled out: Use: the two calls in the 90 days to the block were the owner's setVoucherSigner and epoch reset; neither paid a voucher. ETH balance at the block is 0; token holdings were not listed.
- Ruled out: One more address runs the same code (study data); not read here.
- Ruled out: State: the voucher path asks the access contract whether it is paused (the code reverts if so); it is not paused at the block, and the signer is listed in the current epoch.

### Questions

- Who holds the signer key 0x6f9c440d...b675, and do voucher holders deliver anything against a voucher before redeeming it? The code shows no such step; if they do, the row is signature-rechecked (PQ-15).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
- 2026-12-11: added shifted-form and draft-selector absence checks beside the no-1271 selector check; all re-ran clean
  at the block (task #1649).
