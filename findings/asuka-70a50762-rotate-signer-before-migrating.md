---
id: asuka-70a50762-rotate-signer-before-migrating
format: 2
title: Whitelist signer key must rotate before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The whitelist signer is stored and the owner can replace it; it only matters if that account takes
  real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x70a507620b3d73703f1d17ca7c63f94fb2251c4a'
  name: ASUKA
  code: verified
  code_url: https://etherscan.io/address/0x70a507620b3d73703f1d17ca7c63f94fb2251c4a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7b3a710455453cd64f3e72dfded7d3dc8e4f1128'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Replace the whitelist signer with setWhitelistSigner before that signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x70a507620b3d73703f1d17ca7c63f94fb2251c4a'
  file: ASUKA.sol
  line: 992
  has: return ECDSA.recover(getDigest(sender), signature);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0x70a507620b3d73703f1d17ca7c63f94fb2251c4a'
  file: ASUKA.sol
  line: 1004
  has: require(recoverSigner(sender, signature) == whitelistSigner
  says: the recovered address must equal the stored whitelist signer
  for:
  - evidence-1
  - what
- id: premint
  source: '0x70a507620b3d73703f1d17ca7c63f94fb2251c4a'
  file: ASUKA.sol
  line: 2289
  has: isUserWhileList(msg.sender, signature)
  says: pre_mint applies the whitelist check
  for:
  - what
- id: setter
  source: '0x70a507620b3d73703f1d17ca7c63f94fb2251c4a'
  file: ASUKA.sol
  line: 987
  has: function setWhitelistSigner(address _address) external onlyOwner {
  says: only the owner replaces the signer
  for:
  - action
  - justification
- id: owner
  call: '0x70a507620b3d73703f1d17ca7c63f94fb2251c4a'
  fn: owner()(address)
  is: '0x7b3a710455453cd64f3e72dfded7d3dc8e4f1128'
  says: the current owner
  for:
  - action
  - justification
- id: signer-eoa
  code: '0x67e01e5d0cbe2f423e79e4ce1cfad5c8bb9cbaa3'
  is: empty
  says: the stored signer has no code
  for:
  - justification
  - what
- id: signer-set
  call: '0x70a507620b3d73703f1d17ca7c63f94fb2251c4a'
  fn: whitelistSigner()(address)
  is: '0x67e01e5d0cbe2f423e79e4ce1cfad5c8bb9cbaa3'
  says: the stored signer
  for:
  - notes
- id: signer-nonce
  nonce: '0x67e01e5d0cbe2f423e79e4ce1cfad5c8bb9cbaa3'
  is: 0
  says: the stored signer has sent no transaction
  for:
  - notes
- id: paused
  call: '0x70a507620b3d73703f1d17ca7c63f94fb2251c4a'
  fn: paused()(bool)
  is: false
  says: not paused
  for:
  - notes
- id: window
  call: '0x70a507620b3d73703f1d17ca7c63f94fb2251c4a'
  fn: preSalesEndTime()(uint256)
  is: '1678647599'
  says: the pre-sale end time
  for:
  - what
- id: active
  call: '0x70a507620b3d73703f1d17ca7c63f94fb2251c4a'
  fn: isPreSalesActivated()(bool)
  is: false
  says: the pre-sale is not open
  for:
  - what
- id: minted
  call: '0x70a507620b3d73703f1d17ca7c63f94fb2251c4a'
  fn: salesMintedQty()(uint256)
  is: '117'
  says: sales minted so far
  for:
  - what
- id: cap
  call: '0x70a507620b3d73703f1d17ca7c63f94fb2251c4a'
  fn: TOTAL_MAX_QTY()(uint256)
  is: '117'
  says: the sales cap equals the minted count
  for:
  - what
- id: reopen
  source: '0x70a507620b3d73703f1d17ca7c63f94fb2251c4a'
  file: ASUKA.sol
  line: 1049
  has: function setPreSalesTime(uint256 _startTime, uint256 _endTime)
  says: the owner can set a new pre-sale window
  for:
  - what
- id: capset
  source: '0x70a507620b3d73703f1d17ca7c63f94fb2251c4a'
  file: ASUKA.sol
  line: 2414
  has: function setTotalMaxQty(uint256 _total_max_qty) external onlyOwner {
  says: the owner can change the cap
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x70a50762, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-86, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: stored signer checked with ECDSA only; refuter agreed, no objections.'
- who: "reader-86"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: pre_mint (ASUKA.sol:2289) gates on ECDSA recovery == whitelistSigner (1004); signer EOA, nonce 0, pre-sale inactive, minted 117 == cap 117; setWhitelistSigner onlyOwner"
  claims: "1027fdad32950e3a8e1a6eb285d2a9f029e107816829a1b8acbee124aa7278e7"
related: []
---

## What happens

Pre-sale minting needs a signature that ECDSA recovers to the stored whitelist signer. If that signer takes real code, its signatures stop recovering. The pre-sale has ended and the cap is reached, so it is dormant; the owner can reopen it.

## Evidence

- [Whitelist check](https://etherscan.io/address/0x70a507620b3d73703f1d17ca7c63f94fb2251c4a#code) compares the ECDSA-recovered address with the stored signer.

## Reviewer notes

### Mechanism

recover and gate: the modifier compares the ECDSA recovery with the stored signer. premint: pre_mint uses that modifier. setter and owner: the owner replaces the signer. signer-eoa: the signer has no code and has sent no transaction. window, active, minted, cap, reopen, capset: the pre-sale is closed and capped, and the owner can reopen it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: recoverSigner uses ECDSA.recover only (recover).
- Ruled out: a paused contract: paused is read (paused).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
