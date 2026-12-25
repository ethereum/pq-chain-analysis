---
id: bridgecontract-1d4912b5-signer-key
format: 2
title: "Blockparty bridge moves NFTs on one hot wallet's fixed key"
status: confirmed
severity: MEDIUM
justification: "One forged key takes the 966 NFTs in the hot wallet; that wallet can cancel its approval of the bridge."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x1d4912b52f7258c559a887228ab9f65004f09333"
  name: "BridgeContract"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1d4912b52f7258c559a887228ab9f65004f09333#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Move the NFTs to a contract that checks a post-quantum signature."
evidence_level: source
checks:
- id: "const"
  source: "0x1d4912b52f7258c559a887228ab9f65004f09333"
  file: "BridgeContract.sol"
  has: "address constant hotwallet = address(0xf3F78a32B36299364aCa311aDF3b9EB91FdDABE6);"
  says: "the hot wallet is a constant in the code"
  line: 15
  for:
  - evidence-1
  - justification
  - action
- id: "recover"
  source: "0x1d4912b52f7258c559a887228ab9f65004f09333"
  file: "BridgeContract.sol"
  has: "address signer = ecrecover(_hash, _v, _r, _s);"
  says: "the signer is recovered with ecrecover, which gets all remaining gas"
  line: 43
  for:
  - evidence-1
  - what
- id: "match"
  source: "0x1d4912b52f7258c559a887228ab9f65004f09333"
  file: "BridgeContract.sol"
  has: "return hotwallet == signer;"
  says: "the recovered address must equal the hot wallet"
  line: 46
  for:
  - evidence-1
  - what
- id: "move"
  source: "0x1d4912b52f7258c559a887228ab9f65004f09333"
  file: "BridgeContract.sol"
  has: "IERC721(contr).transferFrom(hotwallet, receiver, tokenID);"
  says: "a withdrawal moves an NFT from the hot wallet to the receiver"
  line: 101
  for:
  - evidence-2
  - what
- id: "wsig"
  source: "0x1d4912b52f7258c559a887228ab9f65004f09333"
  file: "BridgeContract.sol"
  has: "require(checkSignature(timestamp, withdrawID, tokenID, _r, _s, _v), \"bad-signature\");"
  says: "withdraw accepts the call from whoever sends it and needs the hot wallet's signature"
  lines: [106, 117]
  for:
  - evidence-2
- id: "wpay"
  source: "0x1d4912b52f7258c559a887228ab9f65004f09333"
  file: "BridgeContract.sol"
  has: "_withdrawFromHotwallet(msg.sender, tokenID, withdrawID);"
  says: "withdraw sends the NFT to its caller"
  line: 116
  for:
  - evidence-2
- id: "lsig"
  source: "0x1d4912b52f7258c559a887228ab9f65004f09333"
  file: "BridgeContract.sol"
  has: "require(checkSignature(timestamp, withdrawID, 0, _r, _s, _v), \"bad-signature\");"
  says: "lazyWithdraw accepts the call from whoever sends it and needs the hot wallet's signature"
  lines: [119, 130]
  for:
  - evidence-2
- id: "held"
  call: "0x2fb704d243cfa179ffad4d87acb1d36bcf243a44"
  fn: "balanceOf(address)(uint256)"
  args: ["0xf3f78a32b36299364aca311adf3b9eb91fddabe6"]
  is: "966"
  says: "0xf3f78a32 holds 966 tokens at the block"
  for:
  - evidence-3
  - what
- id: "approved"
  call: "0x2fb704d243cfa179ffad4d87acb1d36bcf243a44"
  fn: "isApprovedForAll(address,address)(bool)"
  args: ["0xf3f78a32b36299364aca311adf3b9eb91fddabe6", "0x1d4912b52f7258c559a887228ab9f65004f09333"]
  is: "true"
  says: "the hot wallet lets this bridge move its NFTs"
  for:
  - evidence-3
  - justification
  - action
- id: "canmove"
  call: "0x2fb704d243cfa179ffad4d87acb1d36bcf243a44"
  from: "0x1d4912b52f7258c559a887228ab9f65004f09333"
  is: "0x"
  says: "the collection lets this bridge move NFT 2 out of the hot wallet"
  data: "0x23b872dd000000000000000000000000f3f78a32b36299364aca311adf3b9eb91fddabe6000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000002"
  for:
  - evidence-3
- id: "stranger"
  call: "0x2fb704d243cfa179ffad4d87acb1d36bcf243a44"
  data: "0x23b872dd000000000000000000000000f3f78a32b36299364aca311adf3b9eb91fddabe6000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000002"
  from: "0x000000000000000000000000000000000000cafe"
  reverts: true
  says: "the collection refuses the same transfer from an address the hot wallet did not approve"
  for:
  - evidence-3
- id: "hwmove"
  call: "0x2fb704d243cfa179ffad4d87acb1d36bcf243a44"
  from: "0xf3f78a32b36299364aca311adf3b9eb91fddabe6"
  is: "0x"
  says: "the hot wallet can also send NFT 2 itself, without this bridge"
  data: "0x23b872dd000000000000000000000000f3f78a32b36299364aca311adf3b9eb91fddabe6000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000002"
  for:
  - justification
  - action
- id: "hwcode"
  code: "0xf3f78a32b36299364aca311adf3b9eb91fddabe6"
  is: "empty"
  says: "the hot wallet has no code"
  for:
  - notes
  - justification
- id: "hwnonce"
  nonce: "0xf3f78a32b36299364aca311adf3b9eb91fddabe6"
  says: "the hot wallet has sent 1,145 transactions"
  for:
  - notes
  - justification
  min: 1145
- id: "name"
  call: "0x2fb704d243cfa179ffad4d87acb1d36bcf243a44"
  fn: "name()(string)"
  is: "Blockparty"
  says: "the collection is named Blockparty"
  for:
  - notes
  - justification
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa6c-fa11-722c-9c9b-9765603d93a4, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checkSignature compares ecrecover with the constant hot wallet; it holds 966 NFTs and approves the bridge; no setter or pause"
  claims: "be06f8bc04927762c59720f725997fc6ad879fe93b7110659ed2bae92209369e"
- who: "skylenet:T-01a2aa6c-fa11-722c-9c9b-9765603d93a4, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-checked after rewording two check descriptions; facts unchanged and all checks pass at the block; rating as before."
  claims: "b36f2b1d72980b84e215828897938728d295783c1cb0e58efdbc8c9512238a1d"
related:
- bridgecontract-1d4912b5-fixed-signer
---

## What happens

This bridge hands out Blockparty NFTs from a hot wallet to anyone with that wallet's ECDSA signature. The key is fixed in the code. A quantum attacker who derives it can take every NFT the hot wallet holds.

## Evidence

- [checkSignature](https://etherscan.io/address/0x1d4912b52f7258c559a887228ab9f65004f09333#code) recovers the signer with ecrecover and compares it with the hot wallet address written in the code.
- [withdraw and lazyWithdraw](https://etherscan.io/address/0x1d4912b52f7258c559a887228ab9f65004f09333#code) each require that signature and send the NFT to the caller.
- The [hot wallet](https://etherscan.io/address/0xf3f78a32b36299364aca311adf3b9eb91fddabe6) holds 966 of these NFTs and lets this bridge move them.

## Reviewer notes

### Mechanism

checkSignature (lines 33-47) hashes the version, expiry, msg.sender, request id and token id, calls ecrecover with all remaining gas, reverts on an empty answer and compares the result with the constant hotwallet (line 15). withdraw (lines 106-117) and lazyWithdraw (lines 119-130) require it, then move an NFT from the hot wallet to msg.sender (lines 96-104); lazyWithdraw first has the collection mint that NFT to the hot wallet. Neither function has a pause or an end date. The contract has no owner, setter or upgrade path, so the key cannot be replaced here. deposit and the mint functions check no signature and do not depend on the key's code. The NFTs sit in the hot wallet, not in this contract; the hot wallet can send them itself or cancel its approval. Rated MEDIUM (exposure rubric, step 3): the hot wallet can move the NFTs or cancel its approval. The path is live at the block: the hot wallet, a key account with transactions, holds the NFTs and still approves this bridge.

### Checks

- eth_getCode at block 26,700,000: 7,319 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0x1d4912b52f7258c559a887228ab9f65004f09333: verified, name BridgeContract
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

- 2026-12-24: confirmed by a second reader: the hot wallet, its approval and its holdings read at the block; a notes sentence that called the impact liveness corrected to match funds-loss; MEDIUM kept (exposure rubric, step 3: the hot wallet moves the NFTs or cancels its approval).