---
id: eternalstorageproxy-695d84e2-signer-quorum
format: 2
title: "Token bridge releases deposits on two validators' ECDSA keys"
status: confirmed
severity: MEDIUM
justification: "Two forged validator keys release the tokens held; an owner account can upgrade the proxy."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x695d84e20613f30dcd2ce5c9428c9ed37a0137d2"
  name: "EternalStorageProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x695d84e20613f30dcd2ce5c9428c9ed37a0137d2#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0x2096b96e51c839182df8ca0a5c88033390de1fb9"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check post-quantum validator signatures."
evidence_level: source
checks:
- id: "recover"
  source: "0x17cbe2c71859125a61df4daf0bc9c161e91c398d"
  file: "ForeignBridgeErcToErcV2.sol"
  line: 153
  has: "address recoveredAddress = ecrecover(hash, _vs[i], _rs[i], _ss[i]);"
  says: "each signature is recovered with ecrecover"
  for:
  - evidence-1
  - what
- id: "isvalidator"
  source: "0x17cbe2c71859125a61df4daf0bc9c161e91c398d"
  file: "ForeignBridgeErcToErcV2.sol"
  line: 154
  has: "require(_validatorContract.isValidator(recoveredAddress));"
  says: "each recovered address must be a validator"
  for:
  - evidence-1
  - what
- id: "enough"
  source: "0x17cbe2c71859125a61df4daf0bc9c161e91c398d"
  file: "ForeignBridgeErcToErcV2.sol"
  lines: [140, 149]
  has: "uint256 requiredSignatures = _validatorContract.requiredSignatures();"
  says: "the message needs the required number of signatures"
  for:
  - evidence-2
  - what
- id: "required"
  call: "0x695d84e20613f30dcd2ce5c9428c9ed37a0137d2"
  fn: "requiredSignatures()(uint256)"
  is: "2"
  says: "two signatures are required at this block"
  for:
  - what
- id: "impl-ptr"
  call: "0x695d84e20613f30dcd2ce5c9428c9ed37a0137d2"
  fn: "implementation()(address)"
  is: "0x17cbe2c71859125a61df4daf0bc9c161e91c398d"
  says: "the proxy's implementation() returns the bridge code read here"
  for:
  - justification
  - action
- id: "proxy-owner"
  call: "0x695d84e20613f30dcd2ce5c9428c9ed37a0137d2"
  fn: "proxyOwner()(address)"
  is: "0x2096b96e51c839182df8ca0a5c88033390de1fb9"
  says: "the account that can upgrade the proxy"
  for:
  - justification
  - action
- id: "owner-now"
  call: "0x695d84e20613f30dcd2ce5c9428c9ed37a0137d2"
  fn: "owner()(address)"
  is: "0x2096b96e51c839182df8ca0a5c88033390de1fb9"
  says: "the owner at the block, one account"
  for:
  - justification
  - notes
- id: "wbtc-held"
  call: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  fn: "balanceOf(address)(uint256)"
  args: ["0x695d84e20613f30dcd2ce5c9428c9ed37a0137d2"]
  is: 0
  says: "the bridge holds no WBTC at the block"
  for:
  - what
  - notes
- id: "token"
  call: "0x695d84e20613f30dcd2ce5c9428c9ed37a0137d2"
  fn: "erc20token()(address)"
  is: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  says: "the bridged token is WBTC"
  for:
  - what
  - notes
- id: "owner-eoa"
  code: "0x2096b96e51c839182df8ca0a5c88033390de1fb9"
  is: empty
  says: "the proxy owner has no code at the block"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa5f-6fa3-74cf-a037-3964981392cc, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: hasEnoughValidSignatures recovers with ecrecover (153) and requires validators (154) to requiredSignatures 2; WBTC is the token, balance 0; proxyOwner is one account"
  claims: "4dff3bc046f74b9983e3a95c4651174e8291ad275f31a5751e7c41e22436cbba"
related:
- eternalstorageproxy-695d84e2-rotate-signer-before-migrating
---

## What happens

This bridge pays tokens to a user when two validators have signed the transfer from the other chain with ECDSA. A quantum attacker who derives two keys can release the WBTC the bridge holds; it holds none at the block.

## Evidence

- [executeSignatures](https://etherscan.io/address/0x17cbe2c71859125a61df4daf0bc9c161e91c398d#code) recovers each signature with ecrecover and requires every signer to be a validator.
- [hasEnoughValidSignatures](https://etherscan.io/address/0x17cbe2c71859125a61df4daf0bc9c161e91c398d#code) counts the recovered validators against requiredSignatures.

## Reviewer notes

### Mechanism

executeSignatures (ForeignBridgeErcToErcV2.sol line 468) calls Message.hasEnoughValidSignatures (lines 140-160), which requires at least requiredSignatures signatures, recovers each with ecrecover (line 153) and requires isValidator(recoveredAddress) (line 154) with no duplicates. The validator contract is read through validatorContract(), which is set at this proxy and requires two signatures at this block. The bridged token is WBTC, and the bridge holds none at the block. The proxy owner is one plain account. Rated MEDIUM (exposure rubric, step 3): a contract upgrade; the proxy has an upgrade owner.

### Checks

- eth_getCode at block 26,700,000: 1,137 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,700,000: 0x2096b96e51c839182df8ca0a5c88033390de1fb9
- Sourcify for 0x695d84e20613f30dcd2ce5c9428c9ed37a0137d2: verified, name EternalStorageProxy
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader; the bridged token and its empty balance read.
