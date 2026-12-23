---
id: coinsparrow-be059d34-signed-shortcut-lost
format: 2
title: CoinSparrow job parties lose the signed split once accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed split is lost; parties still refund, release or dispute by direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbe059d34d4c9bc3c5ee67d4e5c92f381412e92f2'
  name: CoinSparrow
  project: coinsparrow
  code: verified
  code_url: https://etherscan.io/address/0xbe059d34d4c9bc3c5ee67d4e5c92f381412e92f2#code
  copies: 1
  upgradeable: 'no'
  admin: '0x46802bdfa19f3d777d4ab1abfc1aa4dedc3a01a5'
value:
  usd: 516
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell hirers and contractors to settle an agreed split before moving their accounts to real code, or to raise
  a dispute.
evidence_level: source
checks:
- id: recover
  source: '0xbe059d34d4c9bc3c5ee67d4e5c92f381412e92f2'
  file: CoinSparrow.sol
  line: 1552
  has: address addr = ECRecovery.recover(msgHash,_sigMsg);
  says: the split signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0xbe059d34d4c9bc3c5ee67d4e5c92f381412e92f2'
  file: CoinSparrow.sol
  line: 1553
  has: return addr == _signer;
  says: the recovered address must equal the named party
  for:
  - evidence-1
  - what
- id: mutual-sigs
  source: '0xbe059d34d4c9bc3c5ee67d4e5c92f381412e92f2'
  file: CoinSparrow.sol
  lines:
  - 1084
  - 1086
  has: checkRefundSignature(_contractorPercent,_contractorMsgSig,_contractor));
  says: the mutual cancellation requires both the hirer's and the contractor's signatures on the split
  for:
  - action
  - evidence-1
  - justification
  - what
- id: refund
  source: '0xbe059d34d4c9bc3c5ee67d4e5c92f381412e92f2'
  file: CoinSparrow.sol
  lines:
  - 909
  - 915
  has: function contractorCancel(
  says: the contractor can cancel by direct call and refund the hirer in full
  for:
  - evidence-2
  - justification
- id: release
  source: '0xbe059d34d4c9bc3c5ee67d4e5c92f381412e92f2'
  file: CoinSparrow.sol
  lines:
  - 628
  - 634
  has: function hirerReleaseFunds(
  says: the hirer can release the funds to the contractor by direct call
  for:
  - evidence-2
  - justification
- id: dispute
  source: '0xbe059d34d4c9bc3c5ee67d4e5c92f381412e92f2'
  file: CoinSparrow.sol
  lines:
  - 1141
  - 1147
  has: ) external onlyHirerOrContractor(_hirer, _contractor)
  says: either party can raise a dispute by direct call
  for:
  - action
  - evidence-2
  - justification
- id: resolve
  source: '0xbe059d34d4c9bc3c5ee67d4e5c92f381412e92f2'
  file: CoinSparrow.sol
  lines:
  - 1181
  - 1189
  has: ) external onlyArbitrator
  says: an arbitrator resolves a dispute with a chosen split
  for:
  - action
- id: arbiter
  call: '0xbe059d34d4c9bc3c5ee67d4e5c92f381412e92f2'
  fn: isArbitrator(address)(bool)
  args:
  - '0x46802bdfa19f3d777d4ab1abfc1aa4dedc3a01a5'
  is: true
  says: the owner account is an arbitrator at the block
  for:
  - action
- id: arbiter-eoa
  code: '0x46802bdfa19f3d777d4ab1abfc1aa4dedc3a01a5'
  is: empty
  says: the arbitrator account has no code
  for:
  - action
- id: escrow0
  call: '0xbe059d34d4c9bc3c5ee67d4e5c92f381412e92f2'
  fn: howMuchInEscrow()(uint256)
  is: 0
  says: no job funds are held in escrow at the block
  for:
  - what
  - whose
- id: fees
  call: '0xbe059d34d4c9bc3c5ee67d4e5c92f381412e92f2'
  fn: howManyFees()(uint256)
  is: 285998800000000000
  says: the fee pool holds 0.2859988 ETH
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbe059d34d4c9bc3c5ee67d4e5c92f381412e92f2'
  is: 285998800000000000
  says: the contract's whole ETH balance equals the fee pool
  for:
  - whose
- id: team
  source: '0xbe059d34d4c9bc3c5ee67d4e5c92f381412e92f2'
  file: CoinSparrow.sol
  line: 677
  has: //add to CoinSparrow's fee pool
  says: the verified source names CoinSparrow as the operator that collects the fees
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-be059d34, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-35, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CoinSparrow escrow: a mutually signed split needs ECDSA signatures from hirer and contractor;
    cancel, release and dispute stay direct calls. PQ-19, INFORMATIONAL (re-rated from LOW). Escrow empty; the 0.286
    ETH is the operator''s fee pool. Refuter agreed.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checkRefundSignature (CoinSparrow.sol:1552-1553) gates the mutual split (1084-1086); contractorCancel, hirerReleaseFunds, requestDispute/resolveDispute take no signature; escrow 0 on node"
  claims: "3c2c9c47ffeee44200978e2541a40322b2337af0c35d581b2b78cd547bf0149d"
related: []
---

## What happens

CoinSparrow, a job escrow, pays out an agreed split of a job only when both the hirer and the contractor sign that split with ECDSA. A party whose account takes real code can no longer sign it; an EIP-7702 delegation keeps working. No job holds funds at this block.

## Evidence

- [checkRefundSignature](https://etherscan.io/address/0xbe059d34d4c9bc3c5ee67d4e5c92f381412e92f2#code) recovers each party's signature on the split with ECDSA and compares it with that party's address.
- [contractorCancel, hirerReleaseFunds and requestDispute](https://etherscan.io/address/0xbe059d34d4c9bc3c5ee67d4e5c92f381412e92f2#code) end or escalate a job by a direct call, with no signature.

## Reviewer notes

### Mechanism

processMutuallyAgreedJobCancellation (lines 1057-1122) may be called by the hirer or the contractor and requires checkRefundSignature for both (lines 1084-1086). checkRefundSignature (lines 1544-1554) hashes the percentage with the eth_sign prefix, recovers it through ECRecovery.recover (ecrecover, line 172) and requires the result to equal the named party; there is no ERC-1271 path. Under EIP-8151 a party whose account has real code recovers nothing, so this split path fails for any job with that party. Other paths take no signature: contractorCancel (contractor, any time, full refund to the hirer), hirerReleaseFunds (hirer, full payment to the contractor), requestDispute (either party) followed by resolveDispute (an arbitrator chooses the split). The primary arbitrator is the owner, an account without code. All payouts use transfer (2,300 gas).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a rechecked signature (the rated case): both signatures are checked in the same call that pays out, and nobody acts on them before that call.
- Ruled out: an ERC-1271 or code-size branch for parties with code: checkRefundSignature has none (lines 1544-1554).
- Ruled out: a path closed for good: the contract is not paused and createJobEscrow stays open, so new jobs can be made; the escrow is empty at the block (howMuchInEscrow is 0) and all 0.286 ETH held is the fee pool.
- Ruled out: a fixed gas amount: the recovery is a plain ecrecover call with all gas forwarded; the dossier lists no replay that fails under EIP-8151 alone.
- Ruled out: payouts by transfer to a party whose new code needs more than 2,300 gas would fail on every path, not only this one; that is a separate effect of migrating and is not part of this notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
