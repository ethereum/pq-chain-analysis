---
id: parallandswayfarers-51559a8f-rotate-signer-before-migrating
format: 2
title: Mint signer key must be rotated before its account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Signed mints stop only if the signer moves to real code; the owner can set a new signer, and the
  sales are over.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x51559a8fa6fd962040953fa92703dc91cfa20341'
  name: ParalLandsWayfarers
  code: verified
  code_url: https://etherscan.io/address/0xb08bb770b20493bbf3e6361ffae82d9cf7c049a9#code
  proxy_of: '0xb08bb770b20493bbf3e6361ffae82d9cf7c049a9'
  copies: 2
  family: 29e376c97ff290e21252a1026d6f48b7
  upgradeable: 'yes'
  admin: '0xf1f0add2f50e28784abfd5e048e32e99d40e26f1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Call setDesignatedSigner with a new key before the current signer's account moves to real code, if sales
  are reopened.
evidence_level: source
checks:
- id: verify
  source: '0xb08bb770b20493bbf3e6361ffae82d9cf7c049a9'
  file: contracts/utils/parallabsWhitelist.sol
  line: 43
  has: return ECDSAUpgradeable.recover(digest, parallabs.signature);
  says: the signature is recovered with ECDSA
  for:
  - justification
  - what
- id: gate
  source: '0xb08bb770b20493bbf3e6361ffae82d9cf7c049a9'
  file: contracts/ParalLandsWayfarers.sol
  line: 125
  has: require(getSigner(_whitelist) == designatedSigner, "!Signer");
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - what
- id: setter
  source: '0xb08bb770b20493bbf3e6361ffae82d9cf7c049a9'
  file: contracts/ParalLandsWayfarers.sol
  lines:
  - 275
  - 278
  has: function setDesignatedSigner(address _signer) external onlyOwner
  says: the owner replaces the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x51559a8fa6fd962040953fa92703dc91cfa20341'
  fn: owner()(address)
  is: '0x11a20cf0bc0d1134f80705c995f9a1c93306c94b'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x11a20cf0bc0d1134f80705c995f9a1c93306c94b'
  is: empty
  says: the owner account has no code
  for:
  - notes
- id: signer
  call: '0x51559a8fa6fd962040953fa92703dc91cfa20341'
  fn: designatedSigner()(address)
  is: '0x2141fc90f4d8114e8778447d7c19b5992f6a0611'
  says: the stored signer
  for:
  - justification
  - what
- id: signercode
  code: '0x2141fc90f4d8114e8778447d7c19b5992f6a0611'
  is: empty
  says: the signer account has no code
  for:
  - what
- id: signernonce
  nonce: '0x2141fc90f4d8114e8778447d7c19b5992f6a0611'
  is: 9
  says: the signer has sent 9 transactions
  for:
  - notes
- id: paused
  call: '0x51559a8fa6fd962040953fa92703dc91cfa20341'
  fn: paused()(bool)
  is: false
  says: mints are not paused
  for:
  - notes
- id: now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1794969479
  says: the block time
  for:
  - what
- id: ends
  call: '0x51559a8fa6fd962040953fa92703dc91cfa20341'
  fn: wlList()(uint256,uint256,uint256,uint256,uint256)
  is:
  - 1663678800
  - 1663711200
  - 3924
  - 1
  - 19000000000000000
  says: the whitelist sale ends at 1663711200, before the block time
  for:
  - what
- id: og1
  call: '0x51559a8fa6fd962040953fa92703dc91cfa20341'
  fn: ogList1()(uint256,uint256,uint256,uint256,uint256)
  is:
  - 1661691600
  - 1661864400
  - 553
  - 2
  - 100000000000000000
  says: the first OG sale ends at 1661864400, before the block time
  for:
  - what
- id: og2
  call: '0x51559a8fa6fd962040953fa92703dc91cfa20341'
  fn: ogList2()(uint256,uint256,uint256,uint256,uint256)
  is:
  - 1661864400
  - 1662013800
  - 426
  - 600
  - 50000000000000000
  says: the second OG sale ends at 1662013800, before the block time
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x51559a8f, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-86, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-settled after the lead''s correction (#2282): whose describes value.usd by its basis; this
    address holds nothing, so whose is empty and the supply read no longer backs it; the text and the other checks
    are as the earlier accepted draft; a new reviewer verdict is recorded.'
- who: "reader-86"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ECDSA recover (parallabsWhitelist.sol:43) must equal designatedSigner (ParalLandsWayfarers.sol:125,160,193); onlyOwner setDesignatedSigner (275); three sale ends precede block time"
  claims: "a5fbcb31b83fbb2c7d32aa0a47c630bceb0247801975a1593ee3a7401f89e849"
related: []
---

## What happens

Each signed mint recovers the signature with ECDSA and requires it to equal the stored signer. A signer account that moves to real code stops being recovered; the owner can replace the signer. The signer has no code, and the three signed sales ended before the block time.

## Evidence

- [ogList1Mint](https://etherscan.io/address/0xb08bb770b20493bbf3e6361ffae82d9cf7c049a9#code) requires the recovered signer to equal the stored signer.
- [setDesignatedSigner](https://etherscan.io/address/0xb08bb770b20493bbf3e6361ffae82d9cf7c049a9#code) replaces the stored signer and is owner-only.

## Reviewer notes

### Mechanism

gate and verify show the recovery and the compare with the stored signer; setter shows the owner-only replacement; owner reads the owner, whose account has no code (ownercode); signer and signernonce read the signer; og1, og2, ends and now show the sale end times against the block time; paused shows the mints are not paused.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: verify recovers with ECDSA only and gate compares the result to the stored signer.
- Ruled out: a closed path: the setter and the owner-only setters in the same contract can change the sale times, so the path is dormant, not closed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
