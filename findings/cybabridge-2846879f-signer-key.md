---
id: cybabridge-2846879f-signer-key
format: 2
title: "CYBA bridge pays claims on one forgeable ECDSA signer key"
status: confirmed
severity: MEDIUM
justification: "One forged key claims the bridge's tokens; the owner can upgrade the contract."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x2846879fed22bb77ec715e4749cd99c45a6b3198"
  name: "CybaBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2846879fed22bb77ec715e4749cd99c45a6b3198#code
  proxy_of: "0x88324b59b1369f14050abd5f37886dffc83dae77"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xf0c6d3040e16b38de0c161e714a7efd99bd1c269"
value:
  usd: 85
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check a post-quantum signature on claims."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0x88324b59b1369f14050abd5f37886dffc83dae77"
  file: "contracts/Bridge.sol"
  lines: [296, 299]
  has: "hash.toEthSignedMessageHash().recover(signature) == signer,"
  says: "claim recovers the signature with ECDSA and requires the stored signer"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "ecdsa-lib"
  source: "0x88324b59b1369f14050abd5f37886dffc83dae77"
  file: "@openzeppelin/contracts/utils/cryptography/ECDSA.sol"
  line: 139
  has: "address signer = ecrecover(hash, v, r, s);"
  says: "the ECDSA library recovers with ecrecover and asks no ERC-1271"
  for:
  - evidence-1
- id: "setsig"
  source: "0x88324b59b1369f14050abd5f37886dffc83dae77"
  file: "contracts/Bridge.sol"
  lines: [118, 120]
  has: "function setSigner(address _signer) external onlyOwner {"
  says: "the owner can replace the signer"
  for:
  - notes
- id: "upgrade"
  source: "0x88324b59b1369f14050abd5f37886dffc83dae77"
  file: "contracts/Bridge.sol"
  line: 345
  has: "function _authorizeUpgrade(address) internal override onlyOwner {}"
  says: "the owner can upgrade the code"
  for:
  - evidence-3
  - justification
  - upgradeable
  - action
- id: "deposit"
  source: "0x88324b59b1369f14050abd5f37886dffc83dae77"
  file: "contracts/Bridge.sol"
  lines: [201, 205]
  has: "address(this),"
  says: "convert takes users' tokens into the bridge"
  for:
  - what
  - whose
- id: "signer"
  call: "0x2846879fed22bb77ec715e4749cd99c45a6b3198"
  fn: "signer()(address)"
  is: "0xf0c6d3040e16b38de0c161e714a7efd99bd1c269"
  says: "the stored signer"
  for:
  - what
  - evidence-3
- id: "owner"
  call: "0x2846879fed22bb77ec715e4749cd99c45a6b3198"
  fn: "owner()(address)"
  is: "0xf0c6d3040e16b38de0c161e714a7efd99bd1c269"
  says: "the owner is the same account as the signer"
  for:
  - evidence-3
  - justification
  - admin
- id: "network"
  call: "0x2846879fed22bb77ec715e4749cd99c45a6b3198"
  fn: "isValidNetwork(string,uint256)(bool)"
  args: ["CYBA", 6661]
  is: true
  says: "the claim network CYBA, chain 6661, is valid, so claim is open"
  for:
  - notes
- id: "usdt"
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x2846879fed22bb77ec715e4749cd99c45a6b3198"]
  is: 85101801
  says: "the bridge holds 85.101801 USDT"
  for:
  - what
  - whose
- id: "claimtx"
  tx: "0x9a6febe0ec772f44d7d4734ebb0770835c3f7d11e81ca815457d06760bcd0956"
  to: "0x2846879fed22bb77ec715e4749cd99c45a6b3198"
  ok: true
  says: "a claim on this bridge succeeded at block 18,860,252"
  for:
  - evidence-2
- id: "signer-key"
  code: "0xf0c6d3040e16b38de0c161e714a7efd99bd1c269"
  is: empty
  says: "the signer and owner is one key account"
  for:
  - notes
  - justification
- id: "signer-sent"
  nonce: "0xf0c6d3040e16b38de0c161e714a7efd99bd1c269"
  min: 1
  says: "its key has sent transactions, so its public key is on chain"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa0c-fe38-727a-b2a4-cbbf3fbd287f, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim recovers with ECDSA against the stored signer (Bridge.sol:296-299) on a valid network and unspent hash; the signer-owner is one key that can upgrade"
  claims: "bd122f49c31d20c683635f62ed5f80810f5f0708fe32b75b6ee1533b967f42f2"
related:
- cybabridge-2846879f-rotate-signer-before-migrating
---

## What happens

This bridge takes users' tokens for another chain and pays claims signed with ECDSA by one stored key. A quantum attacker who derives that key can sign claims that pay out its USDT, or mint its tokens, to any address.

## Evidence

- [claim](https://etherscan.io/address/0x88324b59b1369f14050abd5f37886dffc83dae77#code) recovers the signature with ECDSA and requires the stored signer.
- [A claim](https://etherscan.io/tx/0x9a6febe0ec772f44d7d4734ebb0770835c3f7d11e81ca815457d06760bcd0956) succeeded on this signature.
- The signer is also the [owner](https://etherscan.io/address/0xf0c6d3040e16b38de0c161e714a7efd99bd1c269), who can upgrade the bridge.

## Reviewer notes

### Mechanism

claim (Bridge.sol 274-319) needs a valid network, an unspent hash and the signature, then pays ETH, mints, or transfers from the bridge. setSigner and _authorizeUpgrade are the owner's, one account that is also the signer. Rated MEDIUM (exposure rubric, step 3): the scheme is in the proxy's code, so the fix is an upgrade.

### Checks

- eth_getCode at block 26,700,000: 855 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x88324b59b1369f14050abd5f37886dffc83dae77
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: 0xf0c6d3040e16b38de0c161e714a7efd99bd1c269
- the verified source of 0x88324b59b1369f14050abd5f37886dffc83dae77 can upgrade: _authorizeUpgrade in CybaBridge does not always revert
- Sourcify for 0x2846879fed22bb77ec715e4749cd99c45a6b3198: verified, name ERC1967Proxy
- Sourcify for 0x88324b59b1369f14050abd5f37886dffc83dae77: verified, name CybaBridge
- value at block 26,700,000: 0.00 ETH + 1 priced token = $85
- Ruled out: a sweep by the owner: no withdraw function in the code.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.
- Guards on claim at the block: a valid network (CYBA, chain 6661, is), an unspent hash and the signer's signature; no pause exists. The path is live.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: second reading: guards and the signer key read; MEDIUM kept (step 3: the owner's upgrade).
