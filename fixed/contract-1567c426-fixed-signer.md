---
id: contract-1567c426-fixed-signer
format: 2
title: Payout contract's fixed signer stops its owner's payouts until it vouches
status: candidate
severity: INFORMATIONAL
justification: Only the owner sends a payout, so the signer's account vouches in that transaction; the signer
  key is fixed.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1567c426eae6b60ea0761bc92f291c0240d8bddf'
  code: bytecode
  code_url: https://etherscan.io/address/0x1567c426eae6b60ea0761bc92f291c0240d8bddf#code
  copies: 1
  upgradeable: 'no'
  admin: '0xad07f4488d5c1f42a6318eb351f6e181016c9e96'
value:
  usd: 2
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Move the funds out with the current signer before its account takes code that does not vouch.
evidence_level: bytecode
checks:
- id: owner-only
  call: '0x1567c426eae6b60ea0761bc92f291c0240d8bddf'
  fn: addNewSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0xce835ec9d8952c0aa991c701d4fc2d5b9c93789f'
  reverts_with: 'Deswap->onlyOwner: only owner'
  says: owner-only functions refuse any other caller
  for:
  - action
  - what
- id: sig-loop
  bytecode: '0x1567c426eae6b60ea0761bc92f291c0240d8bddf'
  has: '600054811015611687'
  says: the send loop runs once per required signer (slot 0)
  for:
  - evidence-1
  - justification
  - what
- id: signer-check
  bytecode: '0x1567c426eae6b60ea0761bc92f291c0240d8bddf'
  has: ffffffffffffffffffffffff16815260200190815260200160002060009054906101000a900460ff165b611676
  says: each recovered address must be marked in the signer mapping
  for:
  - evidence-1
  - what
- id: required
  call: '0x1567c426eae6b60ea0761bc92f291c0240d8bddf'
  fn: requiredSigners()(uint256)
  is: '1'
  says: one signature is required at the block
  for:
  - what
- id: approved-only
  bytecode: '0x1567c426eae6b60ea0761bc92f291c0240d8bddf'
  has: 4465737761702d3e73696e676c6553656e644574683a20726563697069656e7420686173206e6f74206265656e20617070726f766564
  says: sends revert for a recipient that has not been approved
  for:
  - what
- id: add-signer
  bytecode: '0x1567c426eae6b60ea0761bc92f291c0240d8bddf'
  has: 6001600260008373ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16815260200190815260200160002060006101000a81548160ff02191690831515021790555060008081548092919060010191905055
  says: addNewSigner marks the new signer and adds one to the required count
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-remove
  selector: '0x1567c426eae6b60ea0761bc92f291c0240d8bddf'
  fn: removeSigner(address)
  absent: true
  says: the code has no removeSigner function
  for:
  - action
  - justification
  - what
- id: no-owner-change
  selector: '0x1567c426eae6b60ea0761bc92f291c0240d8bddf'
  fn: transferOwnership(address)
  absent: true
  says: the owner cannot be handed over
  for:
  - action
- id: is-signer
  call: '0x1567c426eae6b60ea0761bc92f291c0240d8bddf'
  fn: isSigner(address)(bool)
  args:
  - '0xce835ec9d8952c0aa991c701d4fc2d5b9c93789f'
  is: 'true'
  says: the recovered address is a signer at the block
  for:
  - notes
- id: signer-eoa
  code: '0xce835ec9d8952c0aa991c701d4fc2d5b9c93789f'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: owner
  call: '0x1567c426eae6b60ea0761bc92f291c0240d8bddf'
  fn: owner()(address)
  is: '0xad07f4488d5c1f42a6318eb351f6e181016c9e96'
  says: the owner at the block
  for:
  - notes
- id: owner-live
  nonce: '0xad07f4488d5c1f42a6318eb351f6e181016c9e96'
  min: 1
  says: the owner is an account that has sent transactions
  for:
  - notes
- id: approve-tx
  tx: '0x5b67a1229554ece3d807c98acc0cf16c10de910e98fdad37f8dc23db5358ed20'
  to: '0x1567c426eae6b60ea0761bc92f291c0240d8bddf'
  ok: true
  says: a user's approve call with a signer's signature succeeded
  for:
  - evidence-2
- id: approved-user
  call: '0x1567c426eae6b60ea0761bc92f291c0240d8bddf'
  fn: isApproved(address)(bool)
  args:
  - '0x2c5fe4814326c6a8cbbb77f5de307713b528f70b'
  is: 'true'
  says: that sender is an approved recipient at the block
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1567c426eae6b60ea0761bc92f291c0240d8bddf'
  is: '1000060268909484'
  says: the contract holds about 0.001 ETH
  for:
  - notes
- id: payout-gas
  bytecode: '0x1567c426eae6b60ea0761bc92f291c0240d8bddf'
  has: 6108fc
  says: 'the ETH sends compute the 2,300-gas transfer stipend for the approved recipient the signed call names'
  for:
  - what
- id: funding
  tx: '0x6efe80490e4cde1112c72ff72bb2f2fc1e081cf65f758f1b593bed5ebd97035f'
  ok: true
  says: 'the funded balance arrived as 2 ETH from 0xf849…c765, an account that is neither the owner 0xad07…9e96
    nor the signer 0xce83…89f'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1567c426, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved from rotate-signer-before-migrating to fixed-signer, PQ-17, INFORMATIONAL, as the author found.
    The unverified payout contract 0x1567c426 sends funds only from owner-only functions that need requiredSigners
    signatures (1 at the block), each recovered with ECDSA from a stored signer; addNewSigner adds a signer and
    raises the count by one, and no function removes a signer, so a signer whose account takes real code cannot
    be replaced. 0xce83.. is the only address recovered in 1,910 recoveries and has no code; recovery forwards all
    gas. Impact funds-locked holds only if no other signer exists, which the code cannot list: that stays the card''s
    open question, so it stays a candidate. The refuter agreed with no objections. No corrections by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show sends need requiredSigners ecrecovered signers, addNewSigner only adds and raises slot 0, no remove/owner-change among the 13 selectors; node reads match"
  claims: "a26d1f63392b1e73581690514c93d2f64af22edfead082813b15d4de9c34ea84"
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: the owner submits the send after calling the signer''s account first, whose code vouches for its signature; the sends are general calls to approved recipients, so nothing else locks'
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds on the re-runs and my own reads: the owner-only probe reverts 'Deswap->onlyOwner', requiredSigners is 1 with an add-only signer set (addNewSigner raises the count; no removeSigner or transferOwnership among the 13 selectors), the 2021 approve tx recovered 0xce835ec9...89f which is a codeless signer, the sends forward gas minus the 2,300 stipend (6108fc), and the funding tx paid 2.0 ETH from 0xf849...c765 \u2014 an account that is neither the owner 0xad07...9e96 nor the signer \u2014 so the losers (the funder and the approved recipients) are neither the sender, who calls, nor the signer, whose account would vouch, and unfixed: third-party stands."
  claims: "83b40d95d0c372ff44c0a5acde980872f5370e48524615dc61d091c099264abc"
- who: "skylenet:T-01a29008-ad5c-743a-96d4-5ab48eff00af, DeepSeek"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The owner sends every payout and the fixed signer's account can vouch in that transaction; all checks re-ran at the block."
  claims: "0fdf5d5d5910f6ea180a86d1df6454967f53cf5e67bcd4036ea6bbd6ae278d4b"
related: []
---

## What happens

This contract sends ETH and tokens to approved recipients when its owner calls with the required signatures. The signer key is fixed, but the owner submits every payout, so the signer's account vouches in that transaction once called first.

## Evidence

- The [code](https://etherscan.io/address/0x1567c426eae6b60ea0761bc92f291c0240d8bddf#code) recovers one signature per required signer and needs each to be a stored signer; addNewSigner adds one to the count.
- A [user's approval](https://etherscan.io/tx/0x5b67a1229554ece3d807c98acc0cf16c10de910e98fdad37f8dc23db5358ed20) passed with a signer's signature, as recipients need.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. Storage: slot 0 is requiredSigners (1 at the block), slot 1 the owner (an account with no code and nonce 1217), slot 2 the signer mapping, slot 3 the approved-recipient mapping. The four send functions (single and multi, ETH and token) require the owner as caller, exactly requiredSigners signatures, then loop i < slot 0: ecrecover with all gas forwarded, require recovered > last and signers[recovered], last = recovered; every recipient must be approved (slot 3). The approve function (0xfb1f107f) lets a caller approve itself with the same signer check. addNewSigner(address) is owner-only, sets signers[a] and adds 1 to slot 0, so a new signer never lowers the number of signatures needed. The dispatcher has 13 selectors: no remove, replace, owner change, upgrade or delegatecall. 0xce835ec9d8952c0aa991c701d4fc2d5b9c93789f is a signer, has no code and nonce 4; the dossier's recovery table lists it as the only address recovered (1,910 times, last at block 24,010,090). No call reached the contract in the 90 days to the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a replaceable key (the row's old claim): addNewSigner only adds, and raises requiredSigners by one (bytes at 0x22bb-0x2326); no remove or replace selector exists among the 13 in the dispatcher.
- Ruled out: an ERC-1271 path for signers with code: the loop compares only the ecrecover result with the signer mapping.
- Ruled out: a fixed gas amount: every STATICCALL in the code forwards GAS, so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: an upgrade: no EIP-1967 slot or upgrade selector; the tool reads it as not upgradeable.

### Questions

- Which signers did the constructor set? Only the creation transaction or a full mapping scan shows whether any signer besides 0xce835ec9d8952c0aa991c701d4fc2d5b9c93789f exists; if one does, it could sign in its place and the funds are not locked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: reworked for the second reader's unanswered question (the payout-gas and funding-tx checks added); moved under the owner's ruling 3: only the owner sends a payout, so the signer's account vouches in that transaction (the reader's owner-only probe reverts 'Deswap->onlyOwner').
