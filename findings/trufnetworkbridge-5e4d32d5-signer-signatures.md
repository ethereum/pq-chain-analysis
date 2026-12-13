---
id: trufnetworkbridge-5e4d32d5-signer-signatures
format: 2
title: TRUF Network bridge pays out TRUF on one signer's ECDSA-signed withdrawal root
status: confirmed
severity: MEDIUM
justification: One forged signer key signs a root that pays out the bridged TRUF; the owner Safe can upgrade the bridge.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x5e4d32d5072a2cf94e4a20cd715e1aa76cd52e43"
  name: "TrufNetworkBridge"
  project: truf-network
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5e4d32d5072a2cf94e4a20cd715e1aa76cd52e43#code
  proxy_of: "0xc6e82d96d2b0204e6467b67752817939ec6162e9"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xae9946fb686bb2e8c448066a8339d0d204e868a3"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade the bridge to check post-quantum signatures on withdrawal roots.
evidence_level: source
checks:
- id: recover
  source: '0xc6e82d96d2b0204e6467b67752817939ec6162e9'
  file: src/TrufNetworkBridge.sol
  line: 92
  has: address signer = messageHash.recover(s.v, s.r, s.s);
  says: each withdrawal signature is recovered with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: member
  source: '0xc6e82d96d2b0204e6467b67752817939ec6162e9'
  file: src/TrufNetworkBridge.sol
  line: 94
  has: if (!$._isSigner[signer]) revert InvalidSignatures();
  says: the recovered address must be a stored signer
  for:
  - what
  - evidence-1
- id: count
  source: '0xc6e82d96d2b0204e6467b67752817939ec6162e9'
  file: src/TrufNetworkBridge.sol
  line: 85
  has: if (signatures.length != _requiredSigners) revert InvalidSignatures();
  says: a withdrawal carries exactly the required number of signatures
  for:
  - what
  - evidence-1
- id: payout
  source: '0xc6e82d96d2b0204e6467b67752817939ec6162e9'
  file: src/TrufNetworkBridge.sol
  line: 109
  has: $._bridgedToken.safeTransfer(recipient, amount);
  says: a signed withdrawal transfers the bridged token
  for:
  - what
  - evidence-2
  - justification
- id: deposit
  source: '0xc6e82d96d2b0204e6467b67752817939ec6162e9'
  file: src/TrufNetworkBridge.sol
  line: 67
  has: safeTransferFrom(msg.sender, address(this), amount);
  says: users deposit the tokens the bridge holds
  for:
  - whose
  - evidence-2
- id: setter
  source: '0xc6e82d96d2b0204e6467b67752817939ec6162e9'
  file: src/TrufNetworkBridge.sol
  lines:
  - 135
  - 138
  has: function setSigner(address signer, bool isSigner) external onlyOwner
  says: the owner adds or removes a signer
  for:
  - notes
- id: team
  source: '0xc6e82d96d2b0204e6467b67752817939ec6162e9'
  file: src/TrufNetworkBridge.sol
  line: 18
  has: contract TrufNetworkBridge is
  says: the verified contract names TRUF Network
  for:
  - project
- id: required
  call: '0x5e4d32d5072a2cf94e4a20cd715e1aa76cd52e43'
  fn: getRequiredSigners()(uint256)
  is: '1'
  says: one signature is required per withdrawal
  for:
  - what
  - evidence-1
- id: owner
  call: '0x5e4d32d5072a2cf94e4a20cd715e1aa76cd52e43'
  fn: owner()(address)
  is: '0xae9946fb686bb2e8c448066a8339d0d204e868a3'
  says: the owner that can call setSigner
  for:
  - evidence-3
  - justification
  - action
- id: threshold
  call: '0xae9946fb686bb2e8c448066a8339d0d204e868a3'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner is a Safe that needs 2 owner approvals
  for:
  - evidence-3
- id: owners
  call: '0xae9946fb686bb2e8c448066a8339d0d204e868a3'
  fn: getOwners()(address[])
  is:
  - '0xcdcc880f5e15ad9be0bcce9ac4d2a3163fef1beb'
  - '0x1e03594ed4f55411eb5b7d87b79d157ab878b1f9'
  - '0xd09595413a85584fd2c8310d8bbfbf7804540c6a'
  - '0x277fabcfd2f5f229e925b6a1c5b970172ed43749'
  says: the Safe has four owners
  for:
  - evidence-3
- id: token
  call: '0x5e4d32d5072a2cf94e4a20cd715e1aa76cd52e43'
  fn: getBridgedToken()(address)
  is: '0x243c9be13faba09f945ccc565547293337da0ad7'
  says: the bridged token is TRUF
  for:
  - evidence-2
  - notes
- id: held
  call: '0x243c9be13faba09f945ccc565547293337da0ad7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5e4d32d5072a2cf94e4a20cd715e1aa76cd52e43'
  is: '1646803249709667531768482'
  says: the bridge holds about 1.65 million TRUF
  for:
  - what
  - evidence-2
- id: signer
  call: '0x5e4d32d5072a2cf94e4a20cd715e1aa76cd52e43'
  fn: getSignerStatus(address)(bool)
  args:
  - '0xe89eb212c4dbce9576dec2cf079d7e4580a60a91'
  is: 'true'
  says: 0xe89eb212 is a signer at the block
  for:
  - what
  - notes
- id: signernonce
  nonce: '0xe89eb212c4dbce9576dec2cf079d7e4580a60a91'
  is: 0
  says: the signer key has sent no transaction
  for:
  - notes
- id: upgrade
  source: '0xc6e82d96d2b0204e6467b67752817939ec6162e9'
  file: src/TrufNetworkBridge.sol
  line: 176
  has: function _authorizeUpgrade(address newImplementation) internal view override onlyOwner {
  says: the owner authorises upgrades
  for:
  - evidence-3
  - justification
  - action
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a262dd-6be5-718f-954d-1f3f26e6c7e8, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim settled: withdraw recovers ECDSA sigs against stored signers (lines 92-94), needs 1 (getRequiredSigners=1), pays 1.65M held TRUF; owner 2-of-4 Safe upgrades"
  claims: "dedcab15f4fc9c8c4357641f53799135a026637a10bcdc5897c2081ab7ad0939"
related: []
---

## What happens

This bridge holds the TRUF users deposit and pays a withdrawal proven against a root that its signers sign with ECDSA; one signature is required. A quantum attacker who derives that signer's key can sign a root of its own and withdraw all the bridged TRUF.

## Evidence

- [withdraw](https://etherscan.io/address/0xc6e82d96d2b0204e6467b67752817939ec6162e9#code) recovers each signature with ECDSA, requires a stored signer, and needs one signature.
- It then sends [TRUF](https://etherscan.io/address/0x5e4d32d5072a2cf94e4a20cd715e1aa76cd52e43#readProxyContract) to the proven leaf's recipient; the bridge holds about 1.65 million TRUF.
- The [owner](https://etherscan.io/address/0x5e4d32d5072a2cf94e4a20cd715e1aa76cd52e43#readProxyContract), a 2-of-4 Safe, can upgrade the bridge and add or remove signers.

## Reviewer notes

### Mechanism

Proxy 0x5e4d32d5 runs TrufNetworkBridge 0xc6e82d96. withdraw (lines 73-112) requires exactly getRequiredSigners() signatures (1), recovers each with ECDSA over the eth-signed hash of (root, kwilBlockHash), requires each in _isSigner and ascending, checks a Merkle proof of the withdrawal leaf against that root, and transfers TRUF to the recipient. The one signer, 0xe89eb212, has sent no transaction itself. setSigner and setRequiredSigners are onlyOwner, as is _authorizeUpgrade; the owner is a Safe with threshold 2 of 4. Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade by the owner Safe.

### Checks

- eth_getCode at block 26,600,000: 163 bytes
- EIP-1967 implementation slot at block 26,600,000: 0xc6e82d96d2b0204e6467b67752817939ec6162e9
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,600,000: 0xae9946fb686bb2e8c448066a8339d0d204e868a3
- the verified source of 0xc6e82d96d2b0204e6467b67752817939ec6162e9 can upgrade: _authorizeUpgrade in TrufNetworkBridge does not always revert
- Sourcify/Blockscout for 0x5e4d32d5072a2cf94e4a20cd715e1aa76cd52e43: verified, name ERC1967Proxy
- Sourcify/Blockscout for 0xc6e82d96d2b0204e6467b67752817939ec6162e9: verified, name TrufNetworkBridge
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0
- Checks taken over from the migration notice on the same address, re-read at block 26,600,000.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-11: checked at block 26,600,000 and moved to findings.
