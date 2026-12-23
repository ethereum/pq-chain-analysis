---
id: sanduit-3310ad01-sender-gas-limits
format: 2
title: Signed accessory claims sent with tight gas limits fail under EIP-8151
status: candidate
severity: LOW
justification: 9 of 139 direct claim transactions had limits 258 to 3,174 above the least that passes; EIP-8151
  adds more.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3310ad0117333f3b9d25857949df5a2e0856de3b'
  name: SANDUIT
  code: verified
  code_url: https://etherscan.io/address/0x45cdb53b4ecf214709eb7d6f4feeb4369260eab7#code
  proxy_of: '0x45cdb53b4ecf214709eb7d6f4feeb4369260eab7'
  copies: 2
  family: 9101ee9b1bb97a6a208200cf267a85c7
  upgradeable: 'yes'
value:
  usd: 445
  basis: held
activity:
  txs_90d: 377
impact: liveness
action: Have claimants' wallets, which set each claim's gas limit, estimate it under EIP-8151 rules once it activates.
evidence_level: executed
checks:
- id: impl
  storage: '0x3310ad0117333f3b9d25857949df5a2e0856de3b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000045cdb53b4ecf214709eb7d6f4feeb4369260eab7'
  says: the proxy runs SANDUIT implementation 0x45cdb53b
  for:
  - what
- id: claim
  source: '0x45cdb53b4ecf214709eb7d6f4feeb4369260eab7'
  file: src/SANDUIT.sol
  lines:
  - 476
  - 478
  has: _validateAndMarkClaimSignature($, items[i]);
  says: an item with a signature is a free claim checked by signature
  for:
  - action
  - what
- id: ecdsa
  source: '0x45cdb53b4ecf214709eb7d6f4feeb4369260eab7'
  file: src/SANDUIT.sol
  line: 584
  has: address recovered = ECDSA.recover(digest, item.signature);
  says: each claim signature is recovered with ECDSA
  for:
  - evidence-3
  - justification
  - what
- id: cmp
  source: '0x45cdb53b4ecf214709eb7d6f4feeb4369260eab7'
  file: src/SANDUIT.sol
  line: 585
  has: if (recovered != $.signer) revert InvalidSignature();
  says: the recovered address must be the stored signer
  for:
  - what
- id: ecr
  source: '0x45cdb53b4ecf214709eb7d6f4feeb4369260eab7'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is Solidity ecrecover, with no fixed gas amount
  for:
  - action
  - evidence-3
- id: signer
  call: '0x3310ad0117333f3b9d25857949df5a2e0856de3b'
  fn: getSigner()(address)
  is: '0xabf230df27e90be643cab1e175643818c7d0c64d'
  says: the stored claim signer
  for:
  - what
- id: signer-code
  code: '0xabf230df27e90be643cab1e175643818c7d0c64d'
  is: empty
  says: the signer has no code, so it is recovered and cold in a claim
  for:
  - what
- id: s1
  code: '0x99082c4c905de324e0cc0801a578dd0d339dfecf'
  is: empty
  says: one tight sender is a plain account that sets its own gas limit
  for:
  - action
- id: s2
  code: '0xc3e61de5121520b162aa5c35193c9a0cef69e3c8'
  is: delegation
  says: the other tight sender is an EIP-7702 delegated account that sends its own transactions
  for:
  - action
  - evidence-2
- id: r-today
  replay: '0xe8510110441b5e3931a711c2e2adb7abdf7ff95aab9a26fc68fd281ae352bf72'
  run: today
  ok: true
  says: the claim succeeds replayed as sent
  for:
  - evidence-1
  - what
- id: r-eip
  replay: '0xe8510110441b5e3931a711c2e2adb7abdf7ff95aab9a26fc68fd281ae352bf72'
  run: eip8151
  ok: false
  says: under EIP-8151 the same claim reverts at its limit of 182,302
  for:
  - evidence-1
  - justification
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: 'a successful recovery reads the recovered account''s code: 3,100 more gas when that account is cold, 200
    when warm'
  for:
  - justification
  - what
- id: t1
  tx: '0x3dadc5e9439d5807cd6d4059d91da8ed1c5c435752cd297d33b46251afb745a7'
  to: '0x3310ad0117333f3b9d25857949df5a2e0856de3b'
  ok: true
  says: claim of 6 signed item(s) from 0xc3e61de5, limit 427,268, least that passes 424,094 (eth_call bisect at
    the block before)
  for:
  - justification
  - what
- id: t2
  tx: '0x09a9e1f3b3d87466fa7db0b4ed18f1c28e504ca39f98452dfdb27b8e8ee33141'
  to: '0x3310ad0117333f3b9d25857949df5a2e0856de3b'
  ok: true
  says: claim of 1 signed item(s) from 0xc3e61de5, limit 150,322, least that passes 149,691 (eth_call bisect at
    the block before)
  for:
  - justification
  - what
- id: t3
  tx: '0xc61205d124cf03339b39f95e570af8db2c106853250b9eb7a62ea1a7bfb9d429'
  to: '0x3310ad0117333f3b9d25857949df5a2e0856de3b'
  ok: true
  says: claim of 5 signed item(s) from 0xc3e61de5, limit 369,238, least that passes 368,980 (eth_call bisect at
    the block before)
  for:
  - justification
  - what
- id: t4
  tx: '0xfa8849973be9fc1745a2ebdd242f07af049fb534b3dd0ab87ad6e130cf77a410'
  to: '0x3310ad0117333f3b9d25857949df5a2e0856de3b'
  ok: true
  says: claim of 1 signed item(s) from 0xc3e61de5, limit 119,934, least that passes 119,303 (eth_call bisect at
    the block before)
  for:
  - justification
  - what
- id: t5
  tx: '0x5717b70c1b04a1767735d7e32437315f5f266d9b4a8612dcfbd4a0d307b4df00'
  to: '0x3310ad0117333f3b9d25857949df5a2e0856de3b'
  ok: true
  says: claim of 2 signed item(s) from 0xc3e61de5, limit 205,048, least that passes 204,381 (eth_call bisect at
    the block before)
  for:
  - justification
  - what
- id: t6
  tx: '0x3cfc7bbbfec7f206a8365b03a9e31df5067766ca2e5ad63b3a1c7309760acb7e'
  to: '0x3310ad0117333f3b9d25857949df5a2e0856de3b'
  ok: true
  says: claim of 4 signed item(s) from 0xc3e61de5, limit 269,529, least that passes 268,790 (eth_call bisect at
    the block before)
  for:
  - justification
  - what
- id: t7
  tx: '0x9887a1422df115d75895a33630f7cf020c37559bfa1cc56f170c7eed1cdaa180'
  to: '0x3310ad0117333f3b9d25857949df5a2e0856de3b'
  ok: true
  says: claim of 2 signed item(s) from 0xc3e61de5, limit 205,048, least that passes 204,381 (eth_call bisect at
    the block before)
  for:
  - justification
  - what
- id: t8
  tx: '0x41f585421d7106c95e8ef24081a8bfd4e3a0070d06f57232d666b58211576871'
  to: '0x3310ad0117333f3b9d25857949df5a2e0856de3b'
  ok: true
  says: claim of 1 signed item(s) from 0xc3e61de5, limit 119,934, least that passes 119,303 (eth_call bisect at
    the block before)
  for:
  - evidence-2
  - justification
  - what
- id: t9
  tx: '0xe8510110441b5e3931a711c2e2adb7abdf7ff95aab9a26fc68fd281ae352bf72'
  to: '0x3310ad0117333f3b9d25857949df5a2e0856de3b'
  ok: true
  says: claim of 2 signed item(s) from 0x99082c4c, limit 182,302, least that passes 181,635 (eth_call bisect at
    the block before)
  for:
  - evidence-1
  - justification
  - what
- id: unpaused
  call: '0x3310ad0117333f3b9d25857949df5a2e0856de3b'
  fn: paused()(bool)
  is: false
  says: acquire is not paused at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-3310ad01, the row's refuter
  date: 2026-12-04
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2 and justification: 141 claim transactions emitted Acquired in the 90 days, not 139: 139
    were sent to SANDUIT directly and 2 came through the ERC-4337 EntryPoint 0x5ff137d4 (0x5e4895dd, 0x8a875fe9),
    whose callGasLimit margins (38,837 and 108,403) are not tight. Fix: ''9 of the 139 claims sent directly to it
    in 90 days, from two senders, had limits 258 to 3,174 above the least that passes (2 more claims came through
    the ERC-4337 EntryPoint with ample limits)'' and in the justification ''9 of 1 (the card was edited after this
    answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-04
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: SANDUIT (2 addresses): free accessory claims recover the stored signer per item (first cold +3,100,
    later warm +200) with no fixed gas; 9 of 139 direct claims (two senders) had limits 258-3,174 above the least
    that passes, each below its added cost (author''s and refuter''s bisects); replay reverts under EIP-8151; the
    2 EntryPoint claims have room. LOW PQ-18, liveness, candidate (no more-gas run). Refuter''s count and what-1
    fixes applied by the reader; resubmitted ACCEPTED.'
related: []
---

## What happens

SANDUIT mints accessories free to a caller, or an avatar it owns, whose claim the stored signer signed (ECDSA). 9 of 139 claims sent directly in 90 days, from two senders, had limits 258 to 3,174 above the least that passes; EIP-8151 adds 3,100 for the first recovery and 200 for each later one.

## Evidence

- [A claim of two accessories on 11 Nov 2026](https://etherscan.io/tx/0xe8510110441b5e3931a711c2e2adb7abdf7ff95aab9a26fc68fd281ae352bf72) had a limit 667 above the least that passes; replayed, it succeeds today and reverts under EIP-8151.
- [A claim from a second sender on 26 Sep 2026](https://etherscan.io/tx/0x41f585421d7106c95e8ef24081a8bfd4e3a0070d06f57232d666b58211576871) had a limit 631 above the least that passes.
- The [implementation](https://etherscan.io/address/0x45cdb53b4ecf214709eb7d6f4feeb4369260eab7#code) recovers each claim with OpenZeppelin ECDSA, which calls the precompile with no fixed gas amount.

## Reviewer notes

### Mechanism

ERC-1967 proxy running SANDUIT 0x45cdb53b. acquire(avatarId, items, deadline, v, r, s): each item with a non-empty signature goes to _validateAndMarkClaimSignature (lines 572-593), which hashes Claim(msg.sender, tokenId, claimMaxAmount, deadline) under EIP-712, recovers it with OpenZeppelin ECDSA.recover (Solidity ecrecover, no gas amount given) and requires the stored signer 0xabf230df (getSigner, no code). The signer is only read from storage, so the first recovery in a transaction reads a cold account (3,100 more under EIP-8151) and each later one a warm account (200 more). Acquired logs of this proxy over blocks 25,790,999-26,438,999 (2,000-block eth_getLogs) gave 141 transactions; 139 call acquire directly, every one with at least one signed item and no USDC permit (v = 0); 2 come through the ERC-4337 EntryPoint. Bisected with eth_call at the block before each transaction, from its sender with the same calldata and value 0, the 12 direct claims whose limit minus gasUsed was smallest: 9 had a limit 258 to 3,174 above the least that passes (1 to 6 signed items each, so at least 3,100 to 4,100 more is needed); 8 are from 0xc3e61de5 (an EIP-7702 delegated account sending its own transactions, 25 Aug to 26 Sep 2026), 1 from the plain account 0x99082c4c (11 Nov 2026), the last tight claim found. The other 130 direct claims left at least 59,812 above the least that passes or 66,129 unused. The last claim found before the block is 0x26706a7c (13 Nov 2026), not tight.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: fixed-gas-recovery: OpenZeppelin ECDSA uses Solidity ecrecover, which forwards all but 1/64 of the gas; the code fixes no gas amount.
- Ruled out: a bundled signed step: the replayed claim 0xe8510110 has total cost 0 and v = 0, so no USDC permit runs; its only recoveries are this contract's two claim checks of the same signer.
- Ruled out: the replay 0x0c68e296 in the dossier succeeds under EIP-8151 with its sender's limit; it is not tight and not cited.
- Ruled out: the 2 claims sent through the ERC-4337 EntryPoint 0x5ff137d4 (0x5e4895dd, 0x8a875fe9) carry gas limits set in their user operations; not measured here, and a card for them would belong to the contract their senders call.
- Ruled out: the family's other address is the implementation 0x45cdb53b, run here behind this proxy; it gets no card of its own.
- Ruled out: the signer key's own migration notice is the separate card sanduit-3310ad01-rotate-signer-before-migrating, not folded here.

### Questions

- No eip8151_more_gas run is listed for 0xe8510110; that a higher limit lets the claim pass under EIP-8151 rests on the recovery forwarding all but 1/64 of the gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-04: reviewed again and rewritten from checks that were re-run.
