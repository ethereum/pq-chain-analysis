---
id: decagontimelock-ea73a0c1-sender-gas-limits
format: 2
title: Decagon token owners' lock calls run out of gas at the limit they set
status: candidate
severity: LOW
justification: The sender's gas limit is only just above today's cost, so the lock call runs out of gas once the
  recovery costs more.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xea73a0c1fab72c3eb29494b0afec1554e8802afe'
  name: DecagonTimelock
  label: 'deployed by Decagon: Deployer'
  code: verified
  code_url: https://etherscan.io/address/0xea73a0c1fab72c3eb29494b0afec1554e8802afe#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 254
impact: liveness
action: Re-estimate the gas limit for lockToken calls under EIP-8151; 97,065 was not enough where the call used
  96,101 today.
evidence_level: executed
checks:
- id: lock-write
  source: '0xea73a0c1fab72c3eb29494b0afec1554e8802afe'
  file: DecagonTimelock.sol
  line: 902
  has: timelocks[tokenId] = expires;
  says: lockToken stores the lock's expiry for the token
  for:
  - what
- id: owner-only
  source: '0xea73a0c1fab72c3eb29494b0afec1554e8802afe'
  file: DecagonTimelock.sol
  line: 838
  has: if (decagon.ownerOf(tokenId) != msg.sender) revert NotTokenOwner();
  says: only the token's owner can call lockToken
  for:
  - what
- id: ecdsa
  source: '0xea73a0c1fab72c3eb29494b0afec1554e8802afe'
  file: DecagonTimelock.sol
  has: signer == ECDSA.recover(ECDSA.toEthSignedMessageHash(messageHash), signature);
  says: the voucher's signer is recovered with ECDSA and compared with the stored signer
  lines:
  - 912
  - 914
  for:
  - evidence-2
  - what
- id: no-gas
  source: '0xea73a0c1fab72c3eb29494b0afec1554e8802afe'
  file: DecagonTimelock.sol
  line: 313
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is called with no gas amount of its own
  for:
  - evidence-2
  - justification
  - what
- id: selector
  selector: '0xea73a0c1fab72c3eb29494b0afec1554e8802afe'
  fn: lockToken(uint256,uint256,string,uint256,bytes)
  says: the selector the failing transaction sends, 0x3b0c4a71, is lockToken's and is in this code
  for:
  - evidence-1
- id: tx-fail
  tx: '0x0d763fe2d57bca84a0bd66702581e27d733c0477cbc6427343919e4a0c7dbfe7'
  to: '0xea73a0c1fab72c3eb29494b0afec1554e8802afe'
  ok: true
  says: the transaction calls this contract directly and succeeded as sent
  for:
  - evidence-1
  - what
- id: replay-today
  replay: '0x0d763fe2d57bca84a0bd66702581e27d733c0477cbc6427343919e4a0c7dbfe7'
  run: today
  ok: true
  says: as sent today the call succeeds, using 96,101 gas of its 97,065 limit
  for:
  - action
  - evidence-1
  - justification
  - what
- id: replay-8151
  replay: '0x0d763fe2d57bca84a0bd66702581e27d733c0477cbc6427343919e4a0c7dbfe7'
  run: eip8151
  ok: false
  says: under EIP-8151 the same call runs out of gas at the 97,065 its sender gave it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: replay-other-today
  replay: '0xace8dc3f63b2683a648e564c79a28ee26b1322927b8cbea61b40af0a607d24fc'
  run: today
  ok: true
  says: the second lockToken call uses 79,037 gas today
  for:
  - evidence-3
- id: replay-other
  replay: '0xace8dc3f63b2683a648e564c79a28ee26b1322927b8cbea61b40af0a607d24fc'
  run: eip8151
  ok: true
  says: the second lockToken call succeeds under EIP-8151, using 82,137 gas
  for:
  - evidence-3
- id: signer-slot
  storage: '0xea73a0c1fab72c3eb29494b0afec1554e8802afe'
  slot: '0x1'
  is: '0x83d685a90b1aa4c02a376b290956eb384e0f2566'
  says: the signer the vouchers are checked against is 0x83d685a90b1aa4c02a376b290956eb384e0f2566
  for:
  - notes
- id: signer-code
  code: '0x83d685a90b1aa4c02a376b290956eb384e0f2566'
  is: empty
  bytes: 0
  says: the voucher signer's account holds no code at the block
  for:
  - notes
- id: signer-code-replay
  replay: '0xace8dc3f63b2683a648e564c79a28ee26b1322927b8cbea61b40af0a607d24fc'
  run: eip8151_signer_code
  ok: false
  says: the same call reverts under EIP-8151 once the signer's account takes real code
  for:
  - notes
- id: own-code
  code: '0xea73a0c1fab72c3eb29494b0afec1554e8802afe'
  is: contract
  bytes: 8974
  says: this address runs its own code, 8,974 bytes
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ea73a0c1, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-63, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: PQ-18, LOW, a candidate because no eip8151_more_gas run is on record. DecagonTimelock''s lockToken
    fails only on its sender''s gas limit: the real transaction 0x0d763fe2... is a single direct call to this contract
    (selector 0x3b0c4a71, a 97,065 limit, one TokenLocked log) that used 96,101 today and runs out of gas under
    EIP-8151, and the only recovery in it is this contract''s own ecrecover (line 313, no gas operand), so the sender
    re-estimates. A second lockToken call went 79,037 to 82,137 under the change at a 119,901 limit, which is where
    the numbers come from; no flat per-signature figure is given. The signed path is live: signer slot 1 is 0x83d6...
    with no code and nonce 0, and a lockToken succeeded 7,870 blocks before the block with token 8681 still owned
    by its sender. The refuter agreed with no objection and re-read the call, the numbers and the liveness itself.
    The signer''s own migration notice is the separate rotate-signer-before-migrating row for this address and is
    only named in ruled-out here.'
- who: "reader-63"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The lockToken transaction used 96,101 of its 97,065 limit and its own ecrecover is given no gas amount (DecagonTimelock.sol 313), so the call runs out of gas under EIP-8151 at that limit."
  claims: "daed51d378cac8bc855ecf1e956644c09f82cf36d5bec1cb0c8be0b3767ad24c"
related: []
---

## What happens

DecagonTimelock records a lock for weeks on an NFT when its owner calls lockToken with a signed voucher. The voucher's signer is recovered with ECDSA, which is given no gas amount. A lock call that used 96,101 gas of the 97,065 its sender gave it runs out of gas under EIP-8151.

## Evidence

- [Transaction 0x0d763fe2…](https://etherscan.io/tx/0x0d763fe2d57bca84a0bd66702581e27d733c0477cbc6427343919e4a0c7dbfe7) called lockToken directly and used 96,101 gas of its 97,065 limit; replayed under EIP-8151 it runs out of gas.
- [lockToken](https://etherscan.io/address/0xea73a0c1fab72c3eb29494b0afec1554e8802afe#code) checks the voucher with ECDSA.recover and passes the recovery no gas amount of its own.
- A second lockToken call succeeds under EIP-8151 with 82,137 gas against 79,037 today ([transaction](https://etherscan.io/tx/0xace8dc3f63b2683a648e564c79a28ee26b1322927b8cbea61b40af0a607d24fc)).

## Reviewer notes

### Mechanism

lockToken (DecagonTimelock.sol, lines 873-905) requires msg.sender to be the token's owner (line 838), rejects a used nonce and an expired block, then calls verify (lines 907-915), which recovers the voucher's signer with ECDSA.recover (line 914) and compares it with the stored signer (line 811). ECDSA.recover is an internal library call whose ecrecover (line 313) is given no gas amount, so the recovery uses the gas the sender's transaction carries. Transaction 0x0d763fe2d57bca84a0bd66702581e27d733c0477cbc6427343919e4a0c7dbfe7 calls lockToken directly with a 97,065 gas limit; it used 96,101 today and runs out of gas under EIP-8151 at that limit. A second lockToken call, 0xace8dc3f63b2683a648e564c79a28ee26b1322927b8cbea61b40af0a607d24fc, succeeds under EIP-8151 with 82,137 gas against 79,037 today.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The failing transaction is a single direct call to this contract (a tx check: to this address, succeeded as sent); no other step in it checks the same signer, so the replay is about this contract's own recovery.
- Ruled out: The address runs its own code, 8,974 bytes, with no proxy and no upgrade (the tool's facts), so nothing here can change what a recovery costs.
- Ruled out: The voucher signer's account holds no code at the block (slot 1 is 0x83d6…, its code is empty), so the change's code rule does not bite here; the same call does revert under EIP-8151 once the signer takes real code (replay eip8151_signer_code), which is that signer's migration notice, a separate issue.
- Ruled out: The dossier's runs of the failing transaction are today and eip8151; it holds no eip8151_more_gas run, so the higher limit rests on the code giving the recovery no gas amount and the card stays a candidate.
- Ruled out: The other replay (0xace8…, a lockToken call with a bigger limit) passes under EIP-8151, so the failure is the limit, not the contract.

### Questions

- How much gas does 0x0d763fe2d57bca84a0bd66702581e27d733c0477cbc6427343919e4a0c7dbfe7 need under EIP-8151, and does it pass with that limit? The dossier holds no eip8151_more_gas run of it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
