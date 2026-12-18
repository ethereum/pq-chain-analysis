---
id: gravity-a4108aa1-sender-gas-limits
format: 2
title: Gravity batches relayed with tight gas limits run out of gas under EIP-8151
status: candidate
severity: LOW
justification: A real batch had 1,208 gas spare for ten signature checks; the relayer sets the limit, and the code
  fixes no gas amount.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa4108aa1ec4967f8b52220a4f7e94a8201f2d906'
  name: Gravity
  code: verified
  code_url: https://etherscan.io/address/0xa4108aa1ec4967f8b52220a4f7e94a8201f2d906#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 10838
  whose: users
  basis: held
activity:
  txs_90d: 578
impact: liveness
action: Re-estimate relayers' gas limits for batches, valset updates and logic calls under EIP-8151 before it activates.
evidence_level: executed
checks:
- id: tx
  tx: '0x3c0b6e6b83f3108e272f8bb68af7fe7300138519d9911cf3dc22157ee5c7bb2c'
  to: '0xa4108aa1ec4967f8b52220a4f7e94a8201f2d906'
  ok: true
  says: a direct submitBatch with gas limit 198,997; it succeeded
  for:
  - evidence-1
  - justification
  - what
- id: rp-today
  replay: '0x3c0b6e6b83f3108e272f8bb68af7fe7300138519d9911cf3dc22157ee5c7bb2c'
  run: today
  ok: true
  says: it passes as sent on the fork engine
  for:
  - evidence-1
  - justification
  - what
- id: rp-8151
  replay: '0x3c0b6e6b83f3108e272f8bb68af7fe7300138519d9911cf3dc22157ee5c7bb2c'
  run: eip8151
  ok: false
  says: under EIP-8151 alone it runs out of gas at its limit
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sendcode
  code: '0x7baa546a8af98076e0ff868730f1c30a50a0a7f2'
  is: empty
  says: the relayer is a plain account that sets its own gas limit
  for:
  - action
  - justification
- id: sendnonce
  nonce: '0x7baa546a8af98076e0ff868730f1c30a50a0a7f2'
  is: 1225
  says: the relayer has nonce 1225 at the block
  for:
  - notes
- id: sb
  source: '0xa4108aa1ec4967f8b52220a4f7e94a8201f2d906'
  file: contracts/Gravity.sol
  line: 398
  has: checkValidatorSignatures(
  says: submitBatch checks the validators' signatures
  for:
  - action
  - what
- id: uv
  source: '0xa4108aa1ec4967f8b52220a4f7e94a8201f2d906'
  file: contracts/Gravity.sol
  line: 311
  has: checkValidatorSignatures(_currentValset, _sigs, newCheckpoint, constant_powerThreshold);
  says: updateValset checks the validators' signatures
  for:
  - action
- id: lc
  source: '0xa4108aa1ec4967f8b52220a4f7e94a8201f2d906'
  file: contracts/Gravity.sol
  line: 513
  has: checkValidatorSignatures(
  says: submitLogicCall checks the validators' signatures
  for:
  - action
- id: sig
  source: '0xa4108aa1ec4967f8b52220a4f7e94a8201f2d906'
  file: contracts/Gravity.sol
  line: 161
  has: return _signer == ECDSA.recover(messageDigest, _sig.v, _sig.r, _sig.s);
  says: each signature is recovered with ECDSA and matched to its validator
  for:
  - evidence-2
  - what
- id: loop
  source: '0xa4108aa1ec4967f8b52220a4f7e94a8201f2d906'
  file: contracts/Gravity.sol
  lines:
  - 220
  - 222
  has: if (!verifySig(_currentValset.validators[i], _theHash, _sigs[i])) {
  says: every supplied signature is checked in turn
  for:
  - evidence-2
  - what
- id: brk
  source: '0xa4108aa1ec4967f8b52220a4f7e94a8201f2d906'
  file: contracts/Gravity.sol
  lines:
  - 230
  - 231
  has: if (cumulativePower > _powerThreshold) {
  says: the loop stops once the signed power passes the threshold
  for:
  - evidence-2
  - what
- id: thresh
  source: '0xa4108aa1ec4967f8b52220a4f7e94a8201f2d906'
  file: contracts/Gravity.sol
  line: 71
  has: uint256 constant constant_powerThreshold = 2863311530;
  says: the threshold is two thirds of 2^32
  for:
  - evidence-2
  - what
- id: ecdsa
  source: '0xa4108aa1ec4967f8b52220a4f7e94a8201f2d906'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 170
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - evidence-2
  - what
- id: allgas
  bytecode: '0xa4108aa1ec4967f8b52220a4f7e94a8201f2d906'
  has: 90526080810185905260019060a0016020604051602081039080840390855afa
  says: the recovery is a STATICCALL to address 1 with no fixed gas amount
  for:
  - evidence-2
  - justification
  - what
- id: fee
  source: '0xa4108aa1ec4967f8b52220a4f7e94a8201f2d906'
  file: contracts/Gravity.sol
  line: 432
  has: IERC20(_tokenContract).safeTransfer(msg.sender, totalFee);
  says: a batch pays its fees to the relayer that submits it
  for:
  - notes
- id: dep
  source: '0xa4108aa1ec4967f8b52220a4f7e94a8201f2d906'
  file: contracts/Gravity.sol
  line: 564
  has: IERC20(_tokenContract).safeTransferFrom(msg.sender, address(this), _amount);
  says: the tokens held come from users bridging with sendToCosmos
  for:
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for real code; a successful recovery costs 3,100 more cold, 200 warm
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
- who: r-a4108aa1, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2, evidence-1, justification: the margin is not 1,208. The receipt''s gasUsed is 192,817
    (after refunds) and 197,789 is only peak consumption; because the token transfers are CALLs that keep 1/64,
    the least limit that works is 197,872 (eth_call bisect from 0x7baa546a8af98076e0ff868730f1c30a50a0a7f2 at block
    26,416,019 with the tx''s calldata: 197,871 out of gas, 197,872 succeeds). Fix evidence-1 to ''A real batch
    succeeded with 198,997 gas limit, 1,125 above the least that works, and runs out  (the card was edited after
    this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Gravity bridge: submitBatch recovers validator signatures until two thirds of power with no fixed
    gas; batch 0x3c0b6e6b (ten signatures, nine cold: +28,100) has a 198,997 limit vs a smallest passing 197,789
    (1,208 spare; author''s bisect, re-measured by the reader; the refuter''s 197,872 did not reproduce) and runs
    out of gas in the EIP-8151 replay. The relayer sets the limit. LOW PQ-18, liveness, candidate (no more-gas run).
    Refuter objected to the margin and ''can raise it''; the reader kept the re-measured margin, reworded ''needed''
    and the justification, and resubmitted ACCEPTED.'
related: [gravity-a4108aa1-rotate-signer-before-migrating]
---

## What happens

Gravity pays out bridged tokens in a batch once validators holding over two thirds of the power sign; it recovers each signature with ECDSA and no fixed gas amount. A real batch recovered ten signatures (nine cold) with a limit just 1,208 above the least that passes; under EIP-8151 it runs out.

## Evidence

- [A real batch](https://etherscan.io/tx/0x3c0b6e6b83f3108e272f8bb68af7fe7300138519d9911cf3dc22157ee5c7bb2c) passes with no less than 197,789 of its 198,997 gas limit and runs out of gas when replayed under EIP-8151.
- [Gravity](https://etherscan.io/address/0xa4108aa1ec4967f8b52220a4f7e94a8201f2d906#code) recovers validator signatures with ECDSA until the signed power passes two thirds; no gas amount is fixed in code.

## Reviewer notes

### Mechanism

submitBatch (Gravity.sol lines 344-441), updateValset (line 311) and submitLogicCall (line 513) call checkValidatorSignatures (lines 206-241), which walks the validator set, skips v = 0, recovers each other signature through verifySig (line 161, OpenZeppelin ECDSA.recover, ecrecover at ECDSA.sol line 170) and stops once the summed power passes constant_powerThreshold (2,863,311,530, two thirds of 2^32). The recovery compiles to a STATICCALL to address 1 with GAS. Replay 0x3c0b6e6b83f3108e272f8bb68af7fe7300138519d9911cf3dc22157ee5c7bb2c (block 26,416,020) is a direct submitBatch from 0x7baa546a8af98076e0ff868730f1c30a50a0a7f2 (no code, nonce 1225), limit 198,997, 192,817 used, empty access list. Its calldata signs with the first ten validators before passing the threshold; the first is the sender itself (warm), the other nine are untouched (cold), so EIP-8151 adds about 9 x 3,100 + 200 on top. Smallest passing limit by eth_call bisect at block 26,416,019 (not re-runnable): 197,789, so 1,208 spare. The study's eip8151 run ends OutOfGasError at the limit. No eip8151_more_gas run is in the dossier, so that more gas fixes it rests on the code fixing no gas amount. The batch pays the fees to the relayer (line 432), which sets the gas limit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in code: the recovery's STATICCALL forwards all but 1/64 of the remaining gas, so this is not a fixed-gas card.
- Ruled out: the family's other replay 0x038c4721...7806 passes under EIP-8151 alone and fails only with code at a signer, which is the validator key notice gravity-a4108aa1-rotate-signer-before-migrating; the reader links the two.
- Ruled out: other signed steps in the tight transaction: it is sent to Gravity itself, and its receipt's logs come only from Gravity and the batch's token 0x70edf1c215d0ce69e7f16fd4e6276ba0d99d4de7.

### Questions

- No eip8151_more_gas run of 0x3c0b6e6b83f3108e272f8bb68af7fe7300138519d9911cf3dc22157ee5c7bb2c is in the dossier; if the study has one, please add it so that more gas fixing it rests on a run, not on the code fixing no gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
