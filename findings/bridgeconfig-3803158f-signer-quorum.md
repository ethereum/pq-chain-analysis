---
id: bridgeconfig-3803158f-signer-quorum
format: 2
title: MgoBridge's config approves token claims on two of three ECDSA signers
status: confirmed
severity: MEDIUM
justification: Forging two signer keys approves claims that MgoBridge pays out; the fix is an upgrade by the owner Safe.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x3803158fcb1022e2623d6627fd0423c6a79f6be1"
  name: "BridgeConfig"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3803158fcb1022e2623d6627fd0423c6a79f6be1#code
  proxy_of: "0xfb34690e520b3121ef457ba7f04110be9589a615"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x9d0866418d668b09324fd42f190dfe85d25186f3"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade the config to check post-quantum signatures for claims.
evidence_level: source
checks:
- id: recover
  source: '0xfb34690e520b3121ef457ba7f04110be9589a615'
  file: BridgeConfig.sol
  line: 1201
  has: (address signer, , ) = ECDSA.tryRecover(
  says: each claim signature is recovered with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: contains
  source: '0xfb34690e520b3121ef457ba7f04110be9589a615'
  file: BridgeConfig.sol
  line: 1706
  has: if (!signers.contains(signer)) {
  says: a recovered address outside the stored set makes the whole check return an error
  for:
  - what
  - evidence-1
- id: quorum
  source: '0xfb34690e520b3121ef457ba7f04110be9589a615'
  file: BridgeConfig.sol
  lines:
  - 1675
  - 1678
  has: 'return len >= 3 ? (len * 2 + 2) / 3 : 2;'
  says: with three signers two signatures are needed
  for:
  - what
  - evidence-1
- id: signers
  call: '0x3803158fcb1022e2623d6627fd0423c6a79f6be1'
  fn: minSignerCount()(uint256)
  is: 2
  says: two signatures are needed at the block
  for:
  - what
  - evidence-1
- id: bridge
  call: '0xced5c763f9f845893aa7b2a28fdb0e2495547dbd'
  fn: bridgeConfig()(address)
  is: '0x3803158fcb1022e2623d6627fd0423c6a79f6be1'
  says: a bridge contract holds this config as its signature checker
  for:
  - what
  - evidence-2
- id: owner
  call: '0x3803158fcb1022e2623d6627fd0423c6a79f6be1'
  fn: owner()(address)
  is: '0x9d0866418d668b09324fd42f190dfe85d25186f3'
  says: the owner is the Safe
  for:
  - evidence-3
  - justification
- id: threshold
  call: '0x9d0866418d668b09324fd42f190dfe85d25186f3'
  fn: getThreshold()(uint256)
  is: 3
  says: the Safe needs three owner signatures
  for:
  - evidence-3
  - notes
- id: claim-validate
  source: '0x16634660dc9301c9bd1f09069e58e5ce9beae499'
  file: MgoBridge.sol
  line: 1896
  has: uint8 validate = bc.validateMessage(signatures, message);
  says: MgoBridge's claimToken accepts a claim only if this config validates its signatures
  for:
  - what
  - evidence-2
- id: claim-pay
  source: '0x16634660dc9301c9bd1f09069e58e5ce9beae499'
  file: MgoBridge.sol
  lines:
  - 1904
  - 1908
  has: message.destination,
  says: a validated claim pays the amount in the message to its destination
  for:
  - what
  - evidence-2
  - justification
- id: upgrade-auth
  source: '0xfb34690e520b3121ef457ba7f04110be9589a615'
  file: BridgeConfig.sol
  line: 1652
  has: function _authorizeUpgrade(address) internal override onlyOwner {}
  says: the owner can upgrade the config
  for:
  - evidence-3
  - justification
  - action
- id: signer-count
  storage: '0x3803158fcb1022e2623d6627fd0423c6a79f6be1'
  slot: '0xca'
  is: 3
  says: the private signer set holds three addresses (its length is at slot 202, per the verified storage layout)
  for:
  - what
  - evidence-1
- id: no-pause
  source: '0x16634660dc9301c9bd1f09069e58e5ce9beae499'
  file: MgoBridge.sol
  lines:
  - 1889
  - 1893
  has: 'require(bridgeConfig != address(0), "no config");'
  says: claimToken has no pause or caller check; it needs only a config, then its validation
  for:
  - notes
sources:
- who: "skylenet:T-01a261e8-8d20-7160-bd8c-beb54c5406ad"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a2617d-053f-7132-a702-957a7ced904a, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateMessage needs two distinct of the three stored signers (set length at slot 0xca); MgoBridge claimToken pays with no other guard; owner Safe can upgrade"
  claims: "f4f4415e288b008e35c80297bba7fc2d68935148dd96834919b22565303c2623"
related: []
---

## What happens

MgoBridge pays a token claim only when this config validates it: signatures of two of its three stored signers, each recovered with ECDSA. A quantum attacker who derives two signer keys can approve forged claims, and MgoBridge pays them from what it holds or mints.

## Evidence

- [validateMessage](https://etherscan.io/address/0xfb34690e520b3121ef457ba7f04110be9589a615#code) recovers each signature with ECDSA and needs two of the three stored signers.
- [claimToken](https://etherscan.io/address/0x16634660dc9301c9bd1f09069e58e5ce9beae499#code) in MgoBridge pays the destination named in a claim this config validates.
- The [config](https://etherscan.io/address/0x3803158fcb1022e2623d6627fd0423c6a79f6be1) is a proxy its owner, a 3-of-5 Safe, can upgrade.

## Reviewer notes

### Mechanism

validateMessage (BridgeConfig.sol 1692-1722) needs at least three stored signers, recovers each signature with ECDSA.tryRecover (1201), fails at the first address outside the set, and passes once minSignerCount distinct signers (2 at the block) match. MgoBridge 0xced5c763 (implementation 0x16634660) holds this address as bridgeConfig; claimToken (MgoBridge.sol 1889-1935) is open to anyone, requires validateMessage to return 0 and an unclaimed sequence, then pays ETH or a token, minting first for burn-and-mint tokens. The config's owner Safe can change the signers (opSigners) and upgrade (_authorizeUpgrade, 1652). Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade by a live owner.

### Checks

- eth_getCode at block 26,600,000: 170 bytes
- EIP-1967 implementation slot at block 26,600,000: 0xfb34690e520b3121ef457ba7f04110be9589a615
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,600,000: 0x9d0866418d668b09324fd42f190dfe85d25186f3
- the verified source of 0xfb34690e520b3121ef457ba7f04110be9589a615 can upgrade: _authorizeUpgrade in BridgeConfig does not always revert
- Sourcify/Blockscout for 0x3803158fcb1022e2623d6627fd0423c6a79f6be1: verified, name ERC1967Proxy
- Sourcify/Blockscout for 0xfb34690e520b3121ef457ba7f04110be9589a615: verified, name BridgeConfig
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0
- MgoBridge, which holds the funds, held 0.0064 ETH at block 26,600,000; its tokens and the burn-and-mint list were not read. It has its own owner, the same Safe.
- Project left empty: no check names the team.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-11: checked for #1576 against verified source; read the signer set's size from storage and confirmed claimToken has no other guard.
