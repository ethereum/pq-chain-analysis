---
id: energybridge-5dded30f-sender-gas-limits
format: 2
title: Bridge author calls sent with tight gas limits run out of gas under EIP-8151
status: candidate
severity: LOW
justification: Author calls left about 2,500 gas spare, below one recovery's extra cost; authors fix it by raising
  their limit.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5dded30f8cd557257ccdc4a530cb77ac45f0259d'
  name: EnergyBridge
  code: verified
  code_url: https://etherscan.io/address/0xa9d38ccaadefeac4cea38d00c411254cdda59386#code
  proxy_of: '0xa9d38ccaadefeac4cea38d00c411254cdda59386'
  copies: 1
  upgradeable: 'yes'
  admin: '0xfcf8a271d96b8e09e840d025feb33fd0b4e5d37a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Raise the gas limit that author nodes set for publishRoot and triggerGrowth, re-estimated under EIP-8151
  rules.
evidence_level: onchain
checks:
- id: impl
  storage: '0x5dded30f8cd557257ccdc4a530cb77ac45f0259d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000a9d38ccaadefeac4cea38d00c411254cdda59386'
  says: the proxy runs the EnergyBridge code at 0xa9d3...9386
  for:
  - evidence-1
- id: comment
  source: '0xa9d38ccaadefeac4cea38d00c411254cdda59386'
  file: contracts/EnergyBridge.sol
  line: 5
  has: Bridging contract between EWX and Ethereum.
  says: the code is a bridge between EWX and Ethereum
  for:
  - what
- id: verify
  source: '0xa9d38ccaadefeac4cea38d00c411254cdda59386'
  file: contracts/EnergyBridge.sol
  line: 621
  has: function _verifyConfirmations(bool isLower, bytes32 msgHash, bytes calldata confirmations) private {
  says: author confirmations are checked in _verifyConfirmations
  for:
  - evidence-1
  - what
- id: implicit
  source: '0xa9d38ccaadefeac4cea38d00c411254cdda59386'
  file: contracts/EnergyBridge.sol
  line: 641
  has: authorId = t1AddressToId[msg.sender];
  says: an author sender counts as one confirmation without recovery; the rest are recovered
  for:
  - justification
  - what
- id: req
  source: '0xa9d38ccaadefeac4cea38d00c411254cdda59386'
  file: contracts/EnergyBridge.sol
  line: 574
  has: required = (numActiveAuthors * 2 + 2) / 3;
  says: two thirds of the active authors must confirm
  for:
  - what
- id: recover
  source: '0xa9d38ccaadefeac4cea38d00c411254cdda59386'
  file: contracts/EnergyBridge.sol
  line: 569
  has: t1AddressToId[ecrecover(msgHash, v, r, s)]
  says: each confirmation is recovered with a plain ecrecover and looked up among the authors
  for:
  - evidence-1
  - what
- id: publish
  source: '0xa9d38ccaadefeac4cea38d00c411254cdda59386'
  file: contracts/EnergyBridge.sol
  lines:
  - 268
  - 271
  has: _verifyConfirmations(false, proofHash, confirmations);
  says: publishRoot requires the authors' confirmations
  for:
  - evidence-2
  - what
- id: growth
  source: '0xa9d38ccaadefeac4cea38d00c411254cdda59386'
  file: contracts/EnergyBridge.sol
  lines:
  - 293
  - 297
  has: _verifyConfirmations(false, proofHash, confirmations);
  says: triggerGrowth requires the authors' confirmations, then mints EWT
  for:
  - evidence-3
  - what
- id: lower
  source: '0xa9d38ccaadefeac4cea38d00c411254cdda59386'
  file: contracts/EnergyBridge.sol
  line: 548
  has: _verifyConfirmations(true, proofHash, lowerProof[LOWER_DATA_LENGTH:]);
  says: withdrawals (lowers) require the authors' confirmations
  for:
  - what
- id: gasall
  bytecode: '0xa9d38ccaadefeac4cea38d00c411254cdda59386'
  has: 82805260015afa15
  says: 'the call to the recovery precompile takes GAS: no fixed gas amount'
  for:
  - action
  - evidence-1
  - justification
- id: active
  call: '0x5dded30f8cd557257ccdc4a530cb77ac45f0259d'
  fn: numActiveAuthors()(uint256)
  is: 13
  says: 13 authors are active, so 9 confirmations are needed
  for:
  - what
- id: paused
  call: '0x5dded30f8cd557257ccdc4a530cb77ac45f0259d'
  fn: paused()(bool)
  is: false
  says: the bridge is not paused
  for:
  - what
- id: tx1
  tx: '0x41596ddd34be0e29b19d1258025361983ad5195c6d53d776594dcdedbf1dceda'
  to: '0x5dded30f8cd557257ccdc4a530cb77ac45f0259d'
  ok: true
  says: 'publishRoot from 0x1041...73cd at block 26,410,190: limit 163,041, gas used 160,599, nine confirmations'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: tx2
  tx: '0xa53a365f70ef68290b03e7122bfcb93d9ddabdecfdf9ab02e7ccc011d77d4c15'
  to: '0x5dded30f8cd557257ccdc4a530cb77ac45f0259d'
  ok: true
  says: 'triggerGrowth from 0x4152...0b93 at block 26,438,251: limit 188,294, gas used 185,653, nine confirmations'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: s1
  call: '0x5dded30f8cd557257ccdc4a530cb77ac45f0259d'
  fn: t1AddressToId(address)(uint256)
  args:
  - '0x10410012ec92fe53e165b1775e01decf5e7873cd'
  is: 3
  says: the publishRoot sender is author 3
  for:
  - action
  - evidence-2
  - what
- id: s2
  call: '0x5dded30f8cd557257ccdc4a530cb77ac45f0259d'
  fn: t1AddressToId(address)(uint256)
  args:
  - '0x41521f46e88aa7f777412c5f2684945a44d90b93'
  is: 11
  says: the triggerGrowth sender is author 11
  for:
  - action
  - evidence-3
  - what
- id: c1
  code: '0x10410012ec92fe53e165b1775e01decf5e7873cd'
  is: empty
  says: the publishRoot sender has no code
  for:
  - notes
- id: c2
  code: '0x41521f46e88aa7f777412c5f2684945a44d90b93'
  is: empty
  says: the triggerGrowth sender has no code
  for:
  - notes
- id: c3
  code: '0x1705e8538fd4bf0e018365cdcc53dda249bb6f62'
  is: empty
  says: recovered author 0x1705...6f62 has no code
  for:
  - notes
- id: c4
  code: '0x1b2d4b64cb1c4c15eb51be6bd7fd779deb73d27e'
  is: empty
  says: recovered author 0x1b2d...d27e has no code
  for:
  - notes
- id: ewt
  call: '0xb66a5d30d04f076e78ffb0d045c55846fdcde928'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5dded30f8cd557257ccdc4a530cb77ac45f0259d'
  is: 67753390796054356371457813
  says: the bridge holds about 67.75 million EWT
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: a recovery costs 3,100 more for a cold address
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-5dded30f, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: EnergyBridge proxy: author transactions publishRoot 0x41596ddd and triggerGrowth 0xa53a365f left
    2,442 and 2,641 gas spare with 8 cold recoveries each, below the 3,100 extra per recovery under EIP-8151; the
    recovery gets all remaining gas, so the authors'' gas limit is the fix. LOW PQ-18, candidate (no more-gas replay
    in this dossier). Refuter agreed; no corrections.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both author txs carry 9 confirmations (8 recovered, sender implicit, line 641) and left 2,442/2,641 gas spare per node receipts, below a 3,100 recovery; staticcall forwards GAS"
  claims: "7607318f8eb216cf8a702c67ca08bc702adc7c8e7d7c5e55421902bbcc6e0f97"
related: []
---

## What happens

This EWX bridge publishes roots, mints growth and pays withdrawals once two thirds of its 13 active authors confirm; it recovers each confirmation with ecrecover. Its authors sent recent calls with about 2,500 gas spare, less than the extra cost of one recovery under EIP-8151.

## Evidence

- [The bridge code](https://etherscan.io/address/0xa9d38ccaadefeac4cea38d00c411254cdda59386#code), which this proxy runs, recovers author confirmations with ecrecover and gives the recovery all remaining gas.
- [publishRoot of 2026-11-14](https://etherscan.io/tx/0x41596ddd34be0e29b19d1258025361983ad5195c6d53d776594dcdedbf1dceda), sent by an author, had a limit of 163,041 gas, 2,442 above what it used.
- [triggerGrowth of 2026-11-18](https://etherscan.io/tx/0xa53a365f70ef68290b03e7122bfcb93d9ddabdecfdf9ab02e7ccc011d77d4c15), sent by an author, had a limit of 188,294 gas, 2,641 above what it used.

## Reviewer notes

### Mechanism

The proxy's EIP-1967 slot points to EnergyBridge 0xa9d3...9386 (verified). publishRoot (line 268), triggerGrowth (281), addAuthor and removeAuthor call _verifyConfirmations(false, ...) (621-674): the sender counts as one confirmation when it is an author (641), and each further 65-byte confirmation is recovered by _recoverAuthorId (551-570) with a plain ecrecover until (2n+2)/3 confirmations are valid (574). claimLower and revertLower recover every confirmation (548). The recovery's STATICCALL takes GAS (bytecode 82805260015afa15), so no gas amount is fixed in the code: the limit is the sender's. At the block: 13 active authors, so 9 confirmations are needed; not paused; lifting and lowering enabled. publishRoot 0x41596ddd (block 26,410,190, from author id 3) and triggerGrowth 0xa53a365f (block 26,438,251, from author id 11) each carry nine confirmations and left 2,442 and 2,641 gas unused (receipt gasUsed 160,599 and 185,653 against limits 163,041 and 188,294). Each needs at least eight recoveries of author addresses that nothing else touches in the transaction, so they are cold. The bridge holds 67,753,390.8 EWT (not priced). Owner 0xfcf8...e37a, a Safe proxy, can upgrade through _authorizeUpgrade (442-449).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A gas amount fixed in the code: the recovery's STATICCALL takes GAS (82805260015afa15), so a higher sender limit gives it more.
- Ruled out: An author with real code: the two senders and the recovered authors 0x1705...6f62 and 0x1b2d...d27e have no code at the block.
- Ruled out: Another contract's check causing the failure: both transactions call this proxy directly with no other signed step; triggerGrowth then calls EWT.mint(), which checks no signature.
- Ruled out: The study's replay of claimLower 0x3f3e9ef8 (block 26,408,190, a looser limit) passes under EIP-8151; it is not tight and is not cited.
- Ruled out: The study's replays under EIP-8151 of 0x41596ddd and 0xa53a365f revert (gas used 161,104 and 185,965); they are not in this row's dossier, so they are not cited as checks.
- Ruled out: Migration notice beside this: authors are stored keys that the authors can remove and add by confirmation (removeAuthor, addAuthor); that is its own row (rotate-signer-before-migrating) and is not folded in here.

### Questions

- No eip8151_more_gas replay of 0x41596ddd or 0xa53a365f is in the dossier: does each succeed under EIP-8151 with 300,000 more gas, and how much more gas does it use? That a higher limit fixes it rests on the recovery getting all remaining gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
