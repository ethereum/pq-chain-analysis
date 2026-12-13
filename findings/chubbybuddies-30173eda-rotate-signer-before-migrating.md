---
id: chubbybuddies-30173eda-rotate-signer-before-migrating
format: 2
title: Presale mint signer must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signer account takes real code; the owner can then replace the signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x30173edaa9727217028517c1f5d4190d9bf68f00'
  name: ChubbyBuddies
  code: verified
  code_url: https://etherscan.io/address/0xadda85f5373852dee63da7594836f605d91f5d13#code
  proxy_of: '0xadda85f5373852dee63da7594836f605d91f5d13'
  copies: 2
  family: 18051b80a68384ef13286716f2c841e3
  upgradeable: 'yes'
  admin: '0x97bc2be9e1389c32bb5eae8ce62dfba1cfa8d059'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Replace the designated signer with setDesignatedSigner before moving the signer's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xadda85f5373852dee63da7594836f605d91f5d13'
  file: contracts/utils/ChubbyBuddiesWhitelist.sol
  line: 54
  has: return ECDSAUpgradeable.recover(digest, _whitelist.signature);
  says: the signature is recovered with plain ECDSA
  for:
  - justification
  - what
- id: cmp
  source: '0xadda85f5373852dee63da7594836f605d91f5d13'
  file: contracts/ChubbyBuddies.sol
  line: 139
  has: require(getSigner(_whitelist) == designatedSigner, "!Signer");
  says: presaleMint requires the recovered address to equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xadda85f5373852dee63da7594836f605d91f5d13'
  file: contracts/ChubbyBuddies.sol
  lines:
  - 196
  - 199
  has: function setDesignatedSigner(address _signer) external onlyOwner {
  says: only the owner can replace the signer
  for:
  - action
  - justification
  - what
- id: endset
  source: '0xadda85f5373852dee63da7594836f605d91f5d13'
  file: contracts/ChubbyBuddies.sol
  lines:
  - 234
  - 236
  has: function setPresaleEndTime(uint256 _endTime) external onlyOwner {
  says: only the owner can change the presale end time
  for:
  - what
- id: signer
  call: '0x30173edaa9727217028517c1f5d4190d9bf68f00'
  fn: designatedSigner()(address)
  is: '0x2141fc90F4d8114e8778447d7c19b5992F6A0611'
  says: the stored signer
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x30173edaa9727217028517c1f5d4190d9bf68f00'
  fn: owner()(address)
  is: '0x2141fc90F4d8114e8778447d7c19b5992F6A0611'
  says: the owner is the same address as the signer
  for:
  - action
  - justification
  - what
- id: paused
  call: '0x30173edaa9727217028517c1f5d4190d9bf68f00'
  fn: paused()(bool)
  is: false
  says: minting is not paused
  for:
  - notes
- id: end
  call: '0x30173edaa9727217028517c1f5d4190d9bf68f00'
  fn: presale()(uint256,uint256,uint256,uint256)
  is:
  - '1661855400'
  - '1693409400'
  - '4'
  - '4869'
  says: the presale window ran from 1661855400 to 1693409400
  for:
  - what
- id: now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: '1794969479'
  says: the block time is after the presale end time
  for:
  - what
- id: nocode
  code: '0x2141fc90f4d8114e8778447d7c19b5992f6a0611'
  is: empty
  says: the signer account has no code
  for:
  - notes
- id: nonce
  nonce: '0x2141fc90f4d8114e8778447d7c19b5992f6a0611'
  is: 9
  says: the signer account has sent 9 transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x30173eda, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-92, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: a stored signer checked by bare ecrecover (no ERC-1271 branch) that its
    owner can replace; the signer''s account state and the live/dormant/closed state are stated from checks; refuter
    agreed, no objections.'
- who: "reader-92"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleMint (ChubbyBuddies.sol:139) needs ECDSA recovery == designatedSigner; guards read: window 1693409400 < now 1794969479 (line 142), so dormant; owner-only setters replace signer/end time"
  claims: "16b3296a52154b06f99887739ee5b15dd91774f68a3fba092f6349158656ffcf"
related: []
---

## What happens

Presale mints need a signature that recovers by ECDSA to the stored designated signer. If the signer account takes real code, its signatures stop counting. The owner can replace the signer. The presale end time is long past at the block, so the path is dormant; the owner can set a new end time.

## Evidence

- [presaleMint](https://etherscan.io/address/0xadda85f5373852dee63da7594836f605d91f5d13#code) requires the recovered address to equal the designated signer.

## Reviewer notes

### Mechanism

ecdsa: the signature is recovered with ECDSA and no ERC-1271 call. cmp: the recovered address must equal the stored signer. setter: setDesignatedSigner is owner-only. signer, owner: both read the same address, which has no code (nocode) and a nonce (nonce).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with real code: the recovery in ecdsa is plain ECDSA.
- Ruled out: other guards on presaleMint read: paused (paused), presale window (end, now, endset).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
