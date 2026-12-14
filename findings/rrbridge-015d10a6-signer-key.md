---
id: rrbridge-015d10a6-signer-key
format: 2
title: RRBridge releases locked NFTs on one signer's ECDSA signature
status: confirmed
severity: MEDIUM
justification: One forged signer key releases NFTs users locked; no upgrade, so the owner must move them and redeploy.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x015d10a623d9bd044b57c534ab7822f59c82eb1e"
  name: "RRBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x015d10a623d9bd044b57c534ab7822f59c82eb1e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xe71e46a8dd85bb3818fbbdaf8179da50a12d7166"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Withdraw the locked NFTs with the owner's emergency withdrawal, return them, and deploy a bridge with post-quantum signatures.
evidence_level: source
checks:
- id: recover
  source: '0x015d10a623d9bd044b57c534ab7822f59c82eb1e'
  file: contracts/4_RR_bridge.sol
  line: 206
  has: signer = ecrecover(hash, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - what
  - evidence-1
  - justification
- id: match
  source: '0x015d10a623d9bd044b57c534ab7822f59c82eb1e'
  file: contracts/4_RR_bridge.sol
  line: 208
  has: return secret == signer;
  says: the recovered address must be the stored signer
  for:
  - what
  - evidence-1
- id: handle
  source: '0x015d10a623d9bd044b57c534ab7822f59c82eb1e'
  file: contracts/4_RR_bridge.sol
  line: 100
  has: _handleSignature(hash, signature);
  says: finishBridge requires that signature check
  for:
  - what
  - evidence-1
- id: release
  source: '0x015d10a623d9bd044b57c534ab7822f59c82eb1e'
  file: contracts/4_RR_bridge.sol
  line: 112
  has: contractInstance.safeTransferFrom(address(this), recipient, tokenId);
  says: a signed finishBridge sends the named NFTs from the bridge to the recipient
  for:
  - what
  - evidence-2
  - justification
- id: lock
  source: '0x015d10a623d9bd044b57c534ab7822f59c82eb1e'
  file: contracts/4_RR_bridge.sol
  line: 67
  has: contractInstance.safeTransferFrom(msg.sender, address(this), tokenId);
  says: users lock their NFTs in the bridge with startBridge
  for:
  - whose
  - evidence-2
- id: setter
  source: '0x015d10a623d9bd044b57c534ab7822f59c82eb1e'
  file: contracts/4_RR_bridge.sol
  line: 169
  has: function setSigner(address _signer) external onlyOwner {
  says: the owner replaces the signer, with another ECDSA key
  for:
  - evidence-3
  - notes
- id: emergency
  source: '0x015d10a623d9bd044b57c534ab7822f59c82eb1e'
  file: contracts/4_RR_bridge.sol
  line: 162
  has: function emergencyWithdrawNFT(
  says: the owner can withdraw NFTs without a signature
  for:
  - evidence-3
  - action
- id: noupgrade
  source: '0x015d10a623d9bd044b57c534ab7822f59c82eb1e'
  file: contracts/4_RR_bridge.sol
  line: 9
  has: contract RRBridge is
  says: the bridge inherits no upgrade mechanism
  for:
  - evidence-3
  - justification
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a262dd-75f5-7758-8658-351f94a2aa31, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checks pass at block 26600000: ecrecover (206) must equal stored secret (208), finishBridge releases bridge-held NFTs (112), startBridge locks them (67), no upgrade, owner-only exit"
  claims: "23cd57233a01a0ccaad3c0e54af093a40cb3d78d29ce51a885396ad0cfd1aa79"
related: []
---

## What happens

Users lock NFTs in this bridge with startBridge, and finishBridge sends locked NFTs to a recipient when one stored signer signs the token ids and recipient with ECDSA. A quantum attacker who derives the signer key can sign releases of every locked NFT to itself.

## Evidence

- [_verifyHashSignature](https://etherscan.io/address/0x015d10a623d9bd044b57c534ab7822f59c82eb1e#code) recovers the signature with ecrecover and compares it with the stored signer.
- [finishBridge](https://etherscan.io/address/0x015d10a623d9bd044b57c534ab7822f59c82eb1e#code) then sends the named NFTs to the recipient; startBridge locks users' NFTs here.
- The [bridge](https://etherscan.io/address/0x015d10a623d9bd044b57c534ab7822f59c82eb1e#code) has no upgrade; setSigner installs only another ECDSA key.

## Reviewer notes

### Mechanism

finishBridge (4_RR_bridge.sol 81-116, any caller, before the signed expiry) hashes token, ids, recipient and check id, calls _handleSignature (119-131), which requires _verifyHashSignature (178-209: ecrecover over the eth-signed hash, equal to secret) and an unused signature, then transfers each id the bridge holds to recipient (112). startBridge (53-) locks users' NFTs. setSigner (169) and the emergency withdrawals (136-167), which send to the owner, are onlyOwner; the contract inherits only IERC721Receiver and Ownable. Rated MEDIUM (exposure rubric, step 3): no upgrade; the fix is the owner returning the NFTs and a new contract.

### Checks

- eth_getCode at block 26,600,000: 7,991 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,600,000: 0xe71e46a8dd85bb3818fbbdaf8179da50a12d7166
- Sourcify/Blockscout for 0x015d10a623d9bd044b57c534ab7822f59c82eb1e: verified, name RRBridge
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0
- Project left empty: no check names the team.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-11: checked by a second reader (task #1578): action worded for the owner-bound emergency withdrawal; MEDIUM kept, confirmed.
