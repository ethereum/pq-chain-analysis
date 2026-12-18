---
id: supperclub-ae2086b1-rotate-signer-before-migrating
format: 2
title: Mint signer must rotate its key before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The stored signer is an account without code and the owner can replace it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xae2086b1c5a9e38acff4c5e8f475fcf5152948ef'
  name: SupperClub
  code: verified
  code_url: https://etherscan.io/address/0xae7ad9aa4beca285d74d73d723717fb93ed54994#code
  proxy_of: '0xae7ad9aa4beca285d74d73d723717fb93ed54994'
  copies: 2
  family: 37327d4b47205879f6ae6e04a0efe85f
  upgradeable: 'yes'
  admin: '0x41b4afb13cfce3bfe4aec17014cb4a95be2597a0'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setDesignatedSigner before the signer's account takes real code.
evidence_level: source
checks:
- id: name
  source: '0xae7ad9aa4beca285d74d73d723717fb93ed54994'
  file: contracts/SupperClubMint.sol
  line: 10
  has: contract SupperClub is
  says: the contract's name
  for:
  - name
- id: compare
  source: '0xae7ad9aa4beca285d74d73d723717fb93ed54994'
  file: contracts/SupperClubMint.sol
  line: 86
  has: require(getSigner(_whitelist) == designatedSigner, "!Signer");
  says: whitelistMint compares the recovered address with designatedSigner
  for:
  - evidence-1
  - what
- id: recover
  source: '0xae7ad9aa4beca285d74d73d723717fb93ed54994'
  file: contracts/utils/SupperClubWhitelist.sol
  line: 43
  has: return ECDSAUpgradeable.recover(digest, supper.signature);
  says: the address comes from an ECDSA recovery
  for:
  - evidence-1
  - what
- id: signer
  call: '0xae2086b1c5a9e38acff4c5e8f475fcf5152948ef'
  fn: designatedSigner()(address)
  is: '0x2141fc90f4d8114e8778447d7c19b5992f6a0611'
  says: the stored signer
  for:
  - justification
  - what
- id: signer-code
  code: '0x2141fc90f4d8114e8778447d7c19b5992f6a0611'
  is: empty
  says: the signer holds no code
  for:
  - justification
  - what
- id: rotate-src
  source: '0xae7ad9aa4beca285d74d73d723717fb93ed54994'
  file: contracts/SupperClubMint.sol
  line: 139
  has: function setDesignatedSigner(address _signer) external onlyOwner {
  says: the setter is onlyOwner
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xae2086b1c5a9e38acff4c5e8f475fcf5152948ef'
  fn: owner()(address)
  is: '0xb9c470a28b7500a32f604b365155539153a0f57b'
  says: the owner
  for:
  - evidence-2
  - what
- id: owner-code
  code: '0xb9c470a28b7500a32f604b365155539153a0f57b'
  is: empty
  says: the owner holds no code
  for:
  - evidence-2
  - what
- id: rotate-guard
  call: '0xae2086b1c5a9e38acff4c5e8f475fcf5152948ef'
  fn: setDesignatedSigner(address)
  args:
  - '0x2141fc90f4d8114e8778447d7c19b5992f6a0611'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: a non-owner is refused
  for:
  - action
  - evidence-2
  - justification
- id: rotate-ok
  call: '0xae2086b1c5a9e38acff4c5e8f475fcf5152948ef'
  from: '0xb9c470a28b7500a32f604b365155539153a0f57b'
  reverts: false
  says: the owner's call passes
  data: '0xa83e52b40000000000000000000000002141fc90f4d8114e8778447d7c19b5992f6a0611'
  for:
  - action
  - justification
- id: paused-src
  source: '0xae7ad9aa4beca285d74d73d723717fb93ed54994'
  file: contracts/SupperClubMint.sol
  line: 83
  has: whenNotPaused
  says: whitelistMint requires not paused
  for:
  - what
- id: paused
  call: '0xae2086b1c5a9e38acff4c5e8f475fcf5152948ef'
  fn: paused()(bool)
  is: false
  says: paused reads false
  for:
  - what
- id: supply-src
  source: '0xae7ad9aa4beca285d74d73d723717fb93ed54994'
  file: contracts/SupperClubMint.sol
  line: 40
  has: require(_amount + totalSupply() <= maxSupply - ownerCap, "Exceeding Max Supply");
  says: supply guard
  for:
  - what
- id: supply
  call: '0xae2086b1c5a9e38acff4c5e8f475fcf5152948ef'
  fn: totalSupply()(uint256)
  is: 3
  says: totalSupply reads 3
  for:
  - what
- id: maxsupply
  call: '0xae2086b1c5a9e38acff4c5e8f475fcf5152948ef'
  fn: maxSupply()(uint256)
  is: 333
  says: maxSupply reads 333
  for:
  - what
- id: ownercap
  call: '0xae2086b1c5a9e38acff4c5e8f475fcf5152948ef'
  fn: ownerCap()(uint256)
  is: 20
  says: ownerCap reads 20
  for:
  - notes
- id: og-src
  source: '0xae7ad9aa4beca285d74d73d723717fb93ed54994'
  file: contracts/SupperClubMint.sol
  line: 91
  has: block.timestamp > ogList.startTime && block.timestamp <= ogList.endTime,
  says: OG window guard
  for:
  - what
- id: og
  call: '0xae2086b1c5a9e38acff4c5e8f475fcf5152948ef'
  fn: ogList()(uint256,uint256,uint256,uint256,uint256)
  is:
  - 1660122000
  - 1660269600
  - 1
  - 25
  - 2
  says: OG list values
  for:
  - what
- id: wl-src
  source: '0xae7ad9aa4beca285d74d73d723717fb93ed54994'
  file: contracts/SupperClubMint.sol
  line: 106
  has: block.timestamp > wlList.startTime && block.timestamp <= wlList.endTime,
  says: WL window guard
  for:
  - what
- id: wl
  call: '0xae2086b1c5a9e38acff4c5e8f475fcf5152948ef'
  fn: wlList()(uint256,uint256,uint256,uint256,uint256)
  is:
  - 1660136400
  - 1660395600
  - 1
  - 313
  - 1
  says: WL list values
  for:
  - what
- id: blocktime
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1794969479
  says: the block time at the pinned block
  for:
  - what
- id: og-set
  source: '0xae7ad9aa4beca285d74d73d723717fb93ed54994'
  file: contracts/SupperClubMint.sol
  line: 157
  has: function setOGEndTime(uint _time) external onlyOwner {
  says: setOGEndTime is onlyOwner
  for:
  - what
- id: wl-set
  source: '0xae7ad9aa4beca285d74d73d723717fb93ed54994'
  file: contracts/SupperClubMint.sol
  line: 174
  has: function setWLEndTime(uint _time) external onlyOwner {
  says: setWLEndTime is onlyOwner
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0xae2086b1, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: the card must state the dormancy: both sale windows ended in 2022 (block time 1794969479
    is after 1660395600) and only the owner can reopen them (the card was edited after this answer)'
- who: reader-114, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL card for a proxy: the owner can replace the stored signer with setDesignatedSigner;
    the refuter objected only to wording on the sale windows, which the author fixed with read values (end times
    against the block time) and checks.'
- who: "reader-114"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every sentence is backed: whitelistMint:86 compares getSigner to designatedSigner (empty code); setDesignatedSigner:139 onlyOwner with refusal/pass reads; window ends 1660269600/1660395600 < block time."
  claims: "030e7f4e082f698881519176801cb7626340923d987678a4a71d455eba81af3a"
related: []
---

## What happens

whitelistMint requires the address recovered from the signature to equal the stored designatedSigner, which is an account without code. Read: not paused, supply 3 of 333; end times 1660269600 and 1660395600 precede block time 1794969479; setOGEndTime and setWLEndTime are onlyOwner.

## Evidence

- [whitelistMint](https://etherscan.io/address/0xae7ad9aa4beca285d74d73d723717fb93ed54994#code) compares the recovered address with designatedSigner.
- [setDesignatedSigner](https://etherscan.io/address/0xae7ad9aa4beca285d74d73d723717fb93ed54994#code) is onlyOwner; owner() reads an account without code.

## Reviewer notes

### Mechanism

compare and recover show whitelistMint matching the ECDSA-recovered address to designatedSigner. rotate-src, rotate-guard and rotate-ok show setDesignatedSigner is owner-only. paused, supply, og and wl read the other guards of whitelistMint.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: Whether the owner could be changed or the sale windows reopened is not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
