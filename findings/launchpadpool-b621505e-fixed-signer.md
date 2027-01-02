---
id: launchpadpool-b621505e-fixed-signer
format: 2
title: "Launch pool buyers can't claim or get refunds once its fixed key takes real code"
status: confirmed
severity: CRITICAL
justification: "Buyers who paid in could get neither their tokens nor a refund: both need the key, and nothing replaces it."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb621505e8ba38f2505c936be62e3bf02c40dd6a3'
  name: LaunchPadPool
  code: verified
  code_url: https://etherscan.io/address/0xb621505e8ba38f2505c936be62e3bf02c40dd6a3#code
  copies: 2
  family: 'bf89254c67fc5b7c5fb5b6a6936d703e'
  upgradeable: 'no'
  admin: '0xcfa555b048dd969ddf620443862f3a4658b3b30e'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: "Pay out or refund every open deposit, and open no new sale here, before the signing key takes real code."
evidence_level: source
checks:
- id: immutable
  source: '0xb621505e8ba38f2505c936be62e3bf02c40dd6a3'
  file: LaunchPadPool.sol
  line: 1687
  has: address public immutable cSigner;
  says: the claim signer is immutable
  for:
  - action
  - evidence-1
  - justification
  - what
- id: claim-sig
  source: '0xb621505e8ba38f2505c936be62e3bf02c40dd6a3'
  file: LaunchPadPool.sol
  line: 1797
  has: 'require(ecrecover(digest, v, r, s) == cSigner, "LaunchPadPool: Invalid signer");'
  says: claims need the fixed signer's ECDSA signature
  for:
  - evidence-1
  - justification
  - what
- id: deposit
  source: '0xb621505e8ba38f2505c936be62e3bf02c40dd6a3'
  file: LaunchPadPool.sol
  lines:
  - 1754
  - 1768
  has: TransferHelper.safeTransferFrom( address(pool.payToken), msg.sender, address(this), _amount);
  says: buyers deposit their own pay tokens
  for:
  - what
  - whose
- id: emergency
  source: '0xb621505e8ba38f2505c936be62e3bf02c40dd6a3'
  file: LaunchPadPool.sol
  lines:
  - 1843
  - 1845
  has: function withdrawEmergency(address tokenaddress,address to) public onlyOwner{
  says: the owner can move every token held
  for:
  - justification
  - what
- id: signer
  call: '0xb621505e8ba38f2505c936be62e3bf02c40dd6a3'
  fn: cSigner()(address)
  is: '0xb4b1fdd45cecdaf07ee6f485c105bb9da6d439fa'
  says: the claim signer at the block
  for:
  - action
- id: signer-eoa
  code: '0xb4b1fdd45cecdaf07ee6f485c105bb9da6d439fa'
  is: empty
  says: the signer has no code
  for:
  - action
  - what
- id: owner-eoa
  nonce: '0xcfa555b048dd969ddf620443862f3a4658b3b30e'
  is: 7
  says: the owner is a used plain account
  for:
  - justification
- id: gov
  call: '0xb621505e8ba38f2505c936be62e3bf02c40dd6a3'
  fn: getGovernor(uint256)(address)
  args:
  - 0
  is: '0x3c707bfb9ab3ac3e985333b3aa41150ab230c0bc'
  says: a governor is set
  for:
  - justification
- id: pool0
  call: '0xb621505e8ba38f2505c936be62e3bf02c40dd6a3'
  fn: launchPadInfo(uint256)(uint8,address,address,uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256)
  args:
  - 0
  is:
  - '1'
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  - '1645289400'
  - '1647710400'
  - '100000'
  - '1000000'
  - '20000'
  - '9223372036854775807000000'
  - '1647711000'
  - '0'
  - '15000'
  says: sale 0 ended in March 2022 with 0.015 USDT deposited
  for:
  - what
  - whose
- id: pool1
  call: '0xb621505e8ba38f2505c936be62e3bf02c40dd6a3'
  fn: launchPadInfo(uint256)(uint8,address,address,uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256)
  args:
  - 1
  is:
  - '1'
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  - '1645362300'
  - '1645362600'
  - '100000'
  - '1000000'
  - '20000'
  - '9223372036854775807000000'
  - '1645363200'
  - '0'
  - '10000'
  says: sale 1 ended in February 2022
  for:
  - what
- id: pool2
  call: '0xb621505e8ba38f2505c936be62e3bf02c40dd6a3'
  fn: launchPadInfo(uint256)(uint8,address,address,uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256)
  args:
  - 2
  is:
  - '1'
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  - '1645371300'
  - '1645371600'
  - '100000'
  - '1000000'
  - '20000'
  - '9223372036854775807000000'
  - '1645372200'
  - '0'
  - '0'
  says: sale 2 ended in February 2022
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb621505e8ba38f2505c936be62e3bf02c40dd6a3'
  is: '15000'
  says: the pool holds 0.015 USDT
  for:
  - what
- id: "who-sends"
  source: "0xb621505e8ba38f2505c936be62e3bf02c40dd6a3"
  file: "LaunchPadPool.sol"
  line: 1795
  has: "keccak256(abi.encode(LAUNCHPAD_CALL_HASH_TYPE, msg.sender, _pid, _rewardAmount, _refundAmount))"
  says: "claim acts for its sender: depositors send it with the signature"
  for:
  - what
  - justification
  - notes
- id: "way-out"
  source: "0xb621505e8ba38f2505c936be62e3bf02c40dd6a3"
  file: "LaunchPadPool.sol"
  lines: [1843, 1845]
  has: "function withdrawEmergency(address tokenaddress,address to) public onlyOwner{"
  says: "the owner can send a token's whole balance to an address it names"
  for:
  - what
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-b621505e, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LaunchPadPool: claims need the immutable cSigner; all three sales ended in 2022, but the live
    governor or owner can add new sales (dormant); the owner''s withdrawEmergency sweeps the 0.015 USDT: a migration
    notice. Re-rated MEDIUM to INFORMATIONAL, PQ-17. Refuter agreed.'
- who: "skylenet:T-01a2bd51-1456-749d-95db-52eea9b75d1c, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim requires ecrecover == immutable cSigner; sales ended 2022, owner/governor can add; withdrawEmergency onlyOwner; no ERC-1271."
  claims: "aa2f7e918c3fa84a5c608492ab79fe55fa321a410ebb68f358a206cdb31993d5"
related: []
---

## What happens

Buyers pay into this launch pool and get tokens and refunds back only by a claim that one fixed key signed with ECDSA. If its account takes real code, every claim reverts, nothing replaces the key, and buyers have no other way to their money. Its past sales ended in 2022; a governor can add another.

## Evidence

- [claim](https://etherscan.io/address/0xb621505e8ba38f2505c936be62e3bf02c40dd6a3#code) requires ecrecover of the claim quote to equal the immutable cSigner.

## Reviewer notes

### Mechanism

deposit (LaunchPadPool.sol lines 1754-1768) pulls the pay token from the buyer and adds it to userInfo and the pool total. claim (lines 1772-1820), after the sale end, builds an EIP-712 digest of the caller, pool, reward and refund, wraps it as an Ethereum signed message and requires ecrecover to equal the immutable cSigner (line 1797), set only by the constructor (lines 1686-1691). withdrawEmergency (line 1843) lets the owner move any token balance. A governor can add a new sale with add (line 1697). Amended text: depositors need the key's signature and lose the claim when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17). Money behind the signature: a buyer pays with deposit, and claim, the only function that gives a buyer tokens or a refund, needs the key. claimReward only releases what a signed claim granted before. The owner's withdrawEmergency sends a token's whole balance where the owner chooses, which buyers can't count on. No setter, no proxy: CRITICAL.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: claim compares only the ecrecover result (line 1797).
- Ruled out: a path closed for good: the owner and a governor are plain accounts with live nonces, and add opens new sales.
- Ruled out: a direct path for the signer: no function checks msg.sender against cSigner.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: INFORMATIONAL to CRITICAL: buyers pay before they get the signature, nothing replaces the key, and an owner who may sweep the money is no way out for them (the census on #6055).
