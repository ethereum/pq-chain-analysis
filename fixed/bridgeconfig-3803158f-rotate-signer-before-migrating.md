---
id: bridgeconfig-3803158f-rotate-signer-before-migrating
format: 2
title: Bridge claim signers must rotate their keys before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a signer moves to real code; the owner Safe can then replace that key with opSigners.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3803158fcb1022e2623d6627fd0423c6a79f6be1'
  name: BridgeConfig
  code: verified
  code_url: https://etherscan.io/address/0xfb34690e520b3121ef457ba7f04110be9589a615#code
  proxy_of: '0xfb34690e520b3121ef457ba7f04110be9589a615'
  copies: 1
  upgradeable: 'yes'
  admin: '0x9d0866418d668b09324fd42f190dfe85d25186f3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace any signer key with opSigners before moving that signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xfb34690e520b3121ef457ba7f04110be9589a615'
  file: BridgeConfig.sol
  line: 1201
  has: (address signer, , ) = ECDSA.tryRecover(
  says: each claim signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: zero
  source: '0xfb34690e520b3121ef457ba7f04110be9589a615'
  file: BridgeConfig.sol
  lines:
  - 1077
  - 1079
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovered address is taken from the ecrecover precompile; address zero is returned as invalid
  for:
  - what
- id: contains
  source: '0xfb34690e520b3121ef457ba7f04110be9589a615'
  file: BridgeConfig.sol
  line: 1706
  has: if (!signers.contains(signer)) {
  says: a recovered address outside the stored set makes the whole check return an error
  for:
  - evidence-1
  - justification
  - what
- id: quorum
  source: '0xfb34690e520b3121ef457ba7f04110be9589a615'
  file: BridgeConfig.sol
  lines:
  - 1675
  - 1678
  has: 'return len >= 3 ? (len * 2 + 2) / 3 : 2;'
  says: with three signers two signatures are needed
  for:
  - notes
- id: setter
  source: '0xfb34690e520b3121ef457ba7f04110be9589a615'
  file: BridgeConfig.sol
  lines:
  - 1680
  - 1690
  has: function opSigners(address[] memory addrs, bool add) external onlyOwner {
  says: the owner adds or removes signers
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signers
  call: '0x3803158fcb1022e2623d6627fd0423c6a79f6be1'
  fn: minSignerCount()(uint256)
  is: 2
  says: two signatures are needed at the block
  for:
  - what
- id: owner
  call: '0x3803158fcb1022e2623d6627fd0423c6a79f6be1'
  fn: owner()(address)
  is: '0x9d0866418d668b09324fd42f190dfe85d25186f3'
  says: the owner is the Safe
  for:
  - action
  - evidence-2
  - justification
  - what
- id: threshold
  call: '0x9d0866418d668b09324fd42f190dfe85d25186f3'
  fn: getThreshold()(uint256)
  is: 3
  says: the Safe needs three owner signatures
  for:
  - justification
  - what
- id: safe-owners
  call: '0x9d0866418d668b09324fd42f190dfe85d25186f3'
  fn: getOwners()(address[])
  is:
  - '0xd72bD1C02b17ebd5d409EEa8B20f940bcc8740A8'
  - '0xe986763bDd576a08a34fE89699838B12deb06AfF'
  - '0x5B8AFBF2aEAFba2130a9f8237e5183d998e8279E'
  - '0xaC54Adc50bB74dA03Ce317725135C0b1DB76B8A7'
  - '0xf50A725e337784bb69c8901fE309806D36dD5580'
  says: the Safe has five owners
  for:
  - what
- id: bridge
  call: '0xced5c763f9f845893aa7b2a28fdb0e2495547dbd'
  fn: bridgeConfig()(address)
  is: '0x3803158fcb1022e2623d6627fd0423c6a79f6be1'
  says: a bridge contract holds this config as its signature checker
  for:
  - what
- id: signers-list
  call: '0x3803158fcb1022e2623d6627fd0423c6a79f6be1'
  fn: listSigners()(address[])
  is:
  - '0xE4aAB4Fb31a8A63EfCad0995a5876e57a6f2688a'
  - '0xf57846AADDFBfAF0191989d9a406B9D3e102e599'
  - '0x455D0eCA9F1F3eE6FC031B03A07B6338dD923979'
  says: three signers are stored
  for:
  - what
- id: nocode0
  code: '0xe4aab4fb31a8a63efcad0995a5876e57a6f2688a'
  is: empty
  says: this signer's account has no code at the block
  for:
  - notes
- id: nocode1
  code: '0xf57846aaddfbfaf0191989d9a406b9d3e102e599'
  is: empty
  says: this signer's account has no code at the block
  for:
  - notes
- id: nocode2
  code: '0x455d0eca9f1f3ee6fc031b03a07b6338dd923979'
  is: empty
  says: this signer's account has no code at the block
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
- who: r-3803158f, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Bridge claim signers must rotate their keys before moving to real code. A bridge reads this config
    to check claims: signatures from two of its three stored signers. A signer whose account takes real code stops
    counting, and including its signature makes the check fail. An EIP-7702 delegation keeps working. The owner,
    a 3-of-5 Safe, can replace the signers. Replace any signer key with opSigners before moving that signer''s account
    to real code. INFORMATIONAL PQ-17 (confirmed), moved from the old entry. Refuter agree.'
related: []
---

## What happens

A bridge reads this config to check claims: signatures from two of its three stored signers. A signer whose account takes real code stops counting, and including its signature makes the check fail. An EIP-7702 delegation keeps working. The owner, a 3-of-5 Safe, can replace the signers.

## Evidence

- [BridgeConfig](https://etherscan.io/address/0xfb34690e520b3121ef457ba7f04110be9589a615#code) recovers each signature and rejects any signer not in the stored set.
- [opSigners](https://etherscan.io/address/0xfb34690e520b3121ef457ba7f04110be9589a615#code) lets the owner, a [Safe](https://etherscan.io/address/0x9d0866418d668b09324fd42f190dfe85d25186f3), add or remove signers.

## Reviewer notes

### Mechanism

validateMessage (BridgeConfig.sol, lines 1692-1722) needs at least 3 stored signers, recovers each signature with ECDSA.tryRecover (line 1201), returns error 2 at the first recovered address not in the stored set (line 1706), and returns 0 once the count of distinct signers reaches minSignerCount, which is 2 for 3 signers (lines 1675-1678, 1717). A recovery with no result gives address 0 (lines 1077-1079), which is not in the set. opSigners (line 1680, onlyOwner) adds or removes set members. The proxy's owner at the block is a Safe 1.4.1 with threshold 3.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: validateMessage has none (lines 1692-1722).
- Ruled out: a signer that cannot be replaced: opSigners is onlyOwner and the owner is a live Safe (threshold 3), so the key is not upgrade-only as the old row said.
- Ruled out: a failure with nobody migrating: all three signers' accounts have no code at the block (checks nocode0 to nocode2).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
