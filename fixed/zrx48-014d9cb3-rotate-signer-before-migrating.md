---
id: zrx48-014d9cb3-rotate-signer-before-migrating
format: 2
title: Mint voucher signer must be rotated before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Voucher checks stop accepting a signer whose account takes real code; the owner can add another signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x014d9cb39c5ff9c26c034fb1d7baab1398707093'
  name: ZRX48
  code: verified
  code_url: https://etherscan.io/address/0x014d9cb39c5ff9c26c034fb1d7baab1398707093#code
  copies: 1
  upgradeable: 'no'
  admin: '0x49dffa8e1740def812d41a037df49c979a2cb143'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Add a new voucher signer with addSigner before the current signer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x014d9cb39c5ff9c26c034fb1d7baab1398707093'
  file: contracts/zrx48prdu/ZRX48.sol
  line: 338
  has: return ECDSA.recover(_hash, voucher.signature) == voucher.signer;
  says: the voucher signer is matched by ECDSA recovery
  for:
  - evidence-1
  - justification
  - what
- id: verify
  source: '0x014d9cb39c5ff9c26c034fb1d7baab1398707093'
  file: contracts/zrx48prdu/ZRX48.sol
  lines:
  - 344
  - 345
  has: require(isExist , "The signer is invalid");
  says: the signer must be in the stored list
  for:
  - what
- id: add
  source: '0x014d9cb39c5ff9c26c034fb1d7baab1398707093'
  file: contracts/zrx48prdu/ZRX48.sol
  line: 300
  has: function addSigner(address _address) external onlyOwner {
  says: the owner can add a signer
  for:
  - action
  - justification
- id: owner
  call: '0x014d9cb39c5ff9c26c034fb1d7baab1398707093'
  fn: owner()(address)
  is: '0x49dffa8e1740def812d41a037df49c979a2cb143'
  says: the owner address
  for:
  - action
- id: s0
  call: '0x014d9cb39c5ff9c26c034fb1d7baab1398707093'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0x49dffa8e1740def812d41a037df49c979a2cb143'
  says: the first listed signer is the owner address
  for:
  - notes
- id: s1
  call: '0x014d9cb39c5ff9c26c034fb1d7baab1398707093'
  fn: signers(uint256)(address)
  args:
  - 1
  reverts: true
  says: the list has no second entry
  for:
  - notes
- id: code
  code: '0x49dffa8e1740def812d41a037df49c979a2cb143'
  is: empty
  says: the signer account has no code
  for:
  - justification
- id: nonce
  nonce: '0x49dffa8e1740def812d41a037df49c979a2cb143'
  min: 69
  says: the signer account has sent transactions
  for:
  - notes
- id: stage
  call: '0x014d9cb39c5ff9c26c034fb1d7baab1398707093'
  fn: saleStage()(uint256)
  is: 2
  says: the sale stage is 2
  for:
  - what
- id: stagesrc
  source: '0x014d9cb39c5ff9c26c034fb1d7baab1398707093'
  file: contracts/zrx48prdu/ZRX48.sol
  lines:
  - 185
  - 190
  has: if(saleStage == 2)
  says: stage 2 skips the voucher check in mint
  for:
  - what
- id: setstage
  source: '0x014d9cb39c5ff9c26c034fb1d7baab1398707093'
  file: contracts/zrx48prdu/ZRX48.sol
  line: 263
  has: function setSaleStage(uint256 stage) public onlyOwner{
  says: the owner sets the sale stage
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x014d9cb3, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-86, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL (re-patterned by the author from PQ-19: the voucher signer is a stored key,
    not the minter); the sale is at the public stage, which skips the voucher check, so the signed path is dormant
    and the owner can reopen it; refuter agreed, no objections.'
- who: "reader-86"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ZRX48.sol:338 isMintVoucher uses ECDSA.recover only; addSigner (line 300) is onlyOwner; stage 2 (read) skips vouchers (line 185) and the card states this state."
  claims: "b27a888b5f4ef813b95bf577f22d1f42ba92f359be8e9015ed65a06998a199dc"
related: []
---

## What happens

Mint vouchers are accepted only when ECDSA recovers a signer from the stored list. A signer whose account takes real code stops being recovered. The public sale stage (2, now) does not ask for a voucher.

## Evidence

- [isMintVoucher](https://etherscan.io/address/0x014d9cb39c5ff9c26c034fb1d7baab1398707093#code) compares the ECDSA-recovered address with the voucher's signer.

## Reviewer notes

### Mechanism

ecdsa: the recovered address must equal the voucher's signer. verify: that signer must be in the stored list. add: the owner can add a signer. owner, s0, s1: the owner is the one signer read, and its account has no code (code) and has sent transactions (nonce). stagesrc, stage, setstage: vouchers are asked outside stage 2, and the owner sets the stage.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: ecdsa shows ECDSA recovery only.
- Ruled out: a user shortcut with a direct-call twin: the voucher signer is a stored key, not the minter.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
