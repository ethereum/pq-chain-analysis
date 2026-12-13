---
id: gorillabitsbridgeeth-8f4cd811-signer-key
format: 2
title: GorillaBits bridge mints migrated NFTs on one signer's ECDSA signature
status: confirmed
severity: MEDIUM
justification: One forged signer key mints up to 894 new Gorilla Bits ids to itself; no upgrade, so a new bridge is the fix.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x8f4cd811c12dfdb088480b0e694212c8e4394921"
  name: "GorillaBitsBridgeEth"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8f4cd811c12dfdb088480b0e694212c8e4394921#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x79d54fb1fc0b3390af65ec4f9ec791100ebf67e4"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Turn bridging off and deploy a bridge that checks post-quantum signatures for claims.
evidence_level: source
checks:
- id: recover
  source: '0x8f4cd811c12dfdb088480b0e694212c8e4394921'
  file: contracts/bridge/eth/GorillaBitsBridgeEth.sol
  line: 198
  has: return signer == keccak256(abi.encodePacked(_oldId, _newId, _owner, _network)).toEthSignedMessageHash().recover(_signature);
  says: the claim signature is recovered with ECDSA and compared with the stored signer
  for:
  - what
  - evidence-1
  - justification
- id: verifyuse
  source: '0x8f4cd811c12dfdb088480b0e694212c8e4394921'
  file: contracts/bridge/eth/GorillaBitsBridgeEth.sol
  line: 105
  has: require(verify(_oldId, _newId, _account, _network, _signature), "Not approved");
  says: claim requires that signature check
  for:
  - what
  - evidence-1
- id: self
  source: '0x8f4cd811c12dfdb088480b0e694212c8e4394921'
  file: contracts/bridge/eth/GorillaBitsBridgeEth.sol
  line: 104
  has: require(_account == msg.sender, "Not the owner");
  says: the claimant must be the caller
  for:
  - what
  - notes
- id: mint
  source: '0x8f4cd811c12dfdb088480b0e694212c8e4394921'
  file: contracts/bridge/eth/GorillaBitsBridgeEth.sol
  line: 159
  has: gbContract.mint(_sender, _tokenId);
  says: a claim mints the new id to the caller
  for:
  - what
  - evidence-2
  - justification
- id: exists
  source: '0x8f4cd811c12dfdb088480b0e694212c8e4394921'
  file: contracts/bridge/eth/GorillaBitsBridgeEth.sol
  line: 157
  has: require(!gbContract.exists(_tokenId), "Token already minted");
  says: only an id not yet minted can be claimed
  for:
  - whose
  - what
  - evidence-2
- id: enabled
  call: '0x8f4cd811c12dfdb088480b0e694212c8e4394921'
  fn: enabled()(bool)
  is: 'true'
  says: bridging is on at the block
  for:
  - what
  - evidence-2
- id: setter
  source: '0x8f4cd811c12dfdb088480b0e694212c8e4394921'
  file: contracts/bridge/eth/GorillaBitsBridgeEth.sol
  line: 184
  has: function setSigner(address _signer) external onlyOwner {
  says: the owner replaces the signer, with another ECDSA key
  for:
  - evidence-3
  - notes
- id: toggle
  source: '0x8f4cd811c12dfdb088480b0e694212c8e4394921'
  file: contracts/bridge/eth/GorillaBitsBridgeEth.sol
  line: 252
  has: function toggleBridging(bool _enabled) external onlyOwner {
  says: the owner can turn bridging off
  for:
  - evidence-3
  - action
- id: noupgrade
  source: '0x8f4cd811c12dfdb088480b0e694212c8e4394921'
  file: contracts/bridge/eth/GorillaBitsBridgeEth.sol
  line: 17
  has: contract GorillaBitsBridgeEth is ERC1155Holder, Ownable, ReentrancyGuard {
  says: the bridge inherits no upgrade mechanism
  for:
  - evidence-3
  - justification
- id: gbtoken
  call: '0x8f4cd811c12dfdb088480b0e694212c8e4394921'
  fn: gbContract()(address)
  is: '0x069dabbd3801501b80d387a471ba0dad2771809a'
  says: the bridge mints on Gorilla Bits 0x069dabbd3801501b80d387a471ba0dad2771809a
  for:
  - what
- id: cap
  source: '0x069dabbd3801501b80d387a471ba0dad2771809a'
  file: contracts/core/GorillaBits.sol
  line: 36
  has: require(minted <= 1000, "Max supply reached");
  says: Gorilla Bits mints only while minted is at most 1000
  for:
  - what
  - justification
- id: minted
  call: '0x069dabbd3801501b80d387a471ba0dad2771809a'
  fn: minted()(uint256)
  is: '107'
  says: 107 ids are minted at the block, so 894 more can be
  for:
  - what
  - justification
- id: minterrole
  call: '0x069dabbd3801501b80d387a471ba0dad2771809a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x8f4cd811c12dfdb088480b0e694212c8e4394921'
  is: true
  says: the bridge holds the token's minter role
  for:
  - evidence-2
  - what
- id: notstopped
  call: '0x069dabbd3801501b80d387a471ba0dad2771809a'
  fn: stoppedComponents()(uint8,uint8)
  is:
  - 0
  - 0
  says: minting is not stopped at the block
  for:
  - evidence-2
  - notes
- id: tokenadmin
  call: '0x069dabbd3801501b80d387a471ba0dad2771809a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x79d54fb1fc0b3390af65ec4f9ec791100ebf67e4'
  is: true
  says: the bridge's owner holds the token's admin role
  for:
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: every claim settled: verify (line 198) recovers ECDSA against the stored signer, claim (104-159) mints unclaimed ids, bridging on, minted 107 of cap 1000, no upgrade"
  claims: "d5c7d5a97cec8396419c05297174b785e4d823ec4527b5cadac082c5ece624b6"
related: []
---

## What happens

This bridge mints a new Gorilla Bits NFT to a caller who presents one stored signer's ECDSA signature over an old id, a new id and the caller. A quantum attacker who derives the signer key can sign claims to itself for the ids not yet claimed, up to 894 more under the token's cap.

## Evidence

- [verify](https://etherscan.io/address/0x8f4cd811c12dfdb088480b0e694212c8e4394921#code) recovers the claim signature with ECDSA and compares it with the stored signer.
- [claim](https://etherscan.io/address/0x8f4cd811c12dfdb088480b0e694212c8e4394921#code) then mints the new id to the caller if it does not exist yet; bridging is on and the token lets it mint.
- The [bridge](https://etherscan.io/address/0x8f4cd811c12dfdb088480b0e694212c8e4394921#code) has no upgrade; setSigner installs only another ECDSA key, and toggleBridging turns claims off.

## Reviewer notes

### Mechanism

claim (GorillaBitsBridgeEth.sol 96-111) requires bridging enabled, _account == msg.sender (104) and verify (191-199: ECDSA over the eth-signed hash of old id, new id, owner and network, equal to signer), then mintOnClaiming (153-161) mints the new id to the caller unless it exists, so a forged claim takes an id before its holder claims it. The old token is not taken in this call. GorillaBits 0x069dabbd mints only for MINTER_ROLE, which the bridge holds, while minting is not stopped and minted <= 1000 (GorillaBits.sol 33-37): minted is 107 at the block, so 894 more can be minted. The owner 0x79d54fb1 also holds the token's admin role, so it can revoke the bridge's role or stop minting for good (stopMinting, 53). setSigner (184) and toggleBridging (252) are onlyOwner; the contract inherits ERC1155Holder, Ownable and ReentrancyGuard, with no upgrade. What the NFTs are worth is not on chain and is left unstated. Rated MEDIUM (exposure rubric, step 3): no upgrade; the fix is a new bridge.

### Checks

- eth_getCode at block 26,600,000: 9,987 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,600,000: 0x79d54fb1fc0b3390af65ec4f9ec791100ebf67e4
- Sourcify/Blockscout for 0x8f4cd811c12dfdb088480b0e694212c8e4394921: verified, name GorillaBitsBridgeEth
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0
- Project left empty: no check names the team.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-11: checked by a second reader (task #1578): mint cap, role and admin read on the token, scale corrected to 894 ids, whose set; MEDIUM kept, confirmed.
