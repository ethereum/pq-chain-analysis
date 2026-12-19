---
id: contract-b1a71b35-fixed-gas-recovery
format: 2
title: 'Fuel v1 rollup: a prover who leaves the signer cold voids honest blocks'
status: candidate
severity: CRITICAL
justification: The fraud prover gains from a failed recovery and leaves the signer cold, so the fixed 3,000 gas fails for
  good.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb1a71b3526a3494857c4ef873f7702a11e2e3265'
  code: bytecode
  code_url: https://etherscan.io/address/0xb1a71b3526a3494857c4ef873f7702a11e2e3265#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 26
  basis: held
activity:
  txs_90d: 8
impact: funds-loss
unfixed: third-party
action: Warn users not to commit blocks or bonds to this rollup after EIP-8151 activates; its code cannot be changed.
evidence_level: bytecode
checks:
- id: fixed-gas
  bytecode: '0xb1a71b3526a3494857c4ef873f7702a11e2e3265'
  has: 8260a052602060a0608085866001610bb8f15060a051
  says: the routine clears the output word, calls address 1 with a constant 3,000 gas (PUSH2 0bb8), pops success
    and reads the word
  for:
  - action
  - evidence-1
  - justification
  - what
- id: null-fraud
  bytecode: '0xb1a71b3526a3494857c4ef873f7702a11e2e3265'
  has: 612a00565b61489187609583151561336a56
  says: a caller of the recovery routine passes 'result is not zero' with error code 0x95 to the fraud assertion
    at 0x336a
  for:
  - action
  - what
- id: fraud-pay
  bytecode: '0xb1a71b3526a3494857c4ef873f7702a11e2e3265'
  has: 336000613426600285610b67565b611103565b505000
  says: the fraud path transfers to the caller an amount divided by 2, then stops
  for:
  - action
  - justification
  - what
- id: price
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: 'the amended EIP-8151: a recovery costs 2,800 gas, plus 200 for a warm signer (3,000) or 3,100 for a cold one (5,900)'
  for:
  - justification
  - what
- id: prove-fn
  selector: '0xb1a71b3526a3494857c4ef873f7702a11e2e3265'
  fn: proveInvalidWitness(bytes)
  says: the deployed code has the proveInvalidWitness(bytes) entry
  for:
  - what
- id: no-proxy
  storage: '0xb1a71b3526a3494857c4ef873f7702a11e2e3265'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - evidence-1
  - justification
- id: no-admin
  storage: '0xb1a71b3526a3494857c4ef873f7702a11e2e3265'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: 0
  says: the EIP-1967 admin slot is empty
  for:
  - evidence-1
  - justification
- id: no-upgrade
  selector: '0xb1a71b3526a3494857c4ef873f7702a11e2e3265'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - evidence-1
  - justification
- id: bond
  call: '0xb1a71b3526a3494857c4ef873f7702a11e2e3265'
  fn: BOND_SIZE()(uint256)
  is: '500000000000000000'
  says: a block's bond is 0.5 ETH
  for:
  - what
- id: delay
  call: '0xb1a71b3526a3494857c4ef873f7702a11e2e3265'
  fn: FINALIZATION_DELAY()(uint256)
  is: 93046
  says: a block becomes final 93,046 blocks after it is committed
  for:
  - what
- id: tip
  call: '0xb1a71b3526a3494857c4ef873f7702a11e2e3265'
  fn: blockTip()(uint256)
  is: 4
  says: the rollup's tip is block 4 at the block read
  for:
  - evidence-2
- id: tip-before
  call: '0xb1a71b3526a3494857c4ef873f7702a11e2e3265'
  fn: blockTip()(uint256)
  is: 3
  at: 26206051
  says: the tip was 3 just before block 4 was committed
  for:
  - evidence-2
- id: commit-4
  tx: '0x23e42f8cb1be3ce72501e77292b0b7838b65a3ed0b9618c75fdd0080b6fcab26'
  to: '0xb1a71b3526a3494857c4ef873f7702a11e2e3265'
  ok: true
  says: the transaction of Ethereum block 26,206,052 that committed block 4 with 0.5 ETH, sent by 0x46c6e5b2d8bc00ff84e043cf567aa31fd5c6dcea
  for:
  - evidence-2
- id: commit-time
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1792165187
  at: 26206052
  says: 'Ethereum block 26,206,052 is at 1,792,165,187: 16 October 2026'
  for:
  - evidence-2
- id: eth-before
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb1a71b3526a3494857c4ef873f7702a11e2e3265'
  is: '1550100000000000003'
  at: 26206051
  says: the contract held 1.5501 ETH before block 4
  for:
  - evidence-2
- id: eth-open
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb1a71b3526a3494857c4ef873f7702a11e2e3265'
  is: '2050100000000000003'
  at: 26206052
  says: committing block 4 added the 0.5 ETH bond
  for:
  - evidence-2
- id: eth-now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb1a71b3526a3494857c4ef873f7702a11e2e3265'
  is: '1000000000003'
  says: the contract holds 0.000001 ETH at the block read, less than one bond
  for:
  - evidence-2
- id: a-anyone
  bytecode: '0xb1a71b3526a3494857c4ef873f7702a11e2e3265'
  has: 5b54611549601b821515610b81565b8654431161155960405183610ae8565b4310161561156f5761156e601c853314610b8156
  says: commitBlock requires caller == producer only when number > penalty and number < root's block + a bound;
    otherwise any caller
  for:
  - action
- id: a-subdelay
  call: '0xb1a71b3526a3494857c4ef873f7702a11e2e3265'
  fn: SUBMISSION_DELAY()(uint256)
  is: 33230
  says: the producer's exclusive window for a root is 33,230 blocks
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-b1a71b35, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: every block committed from 93,046 blocks before activation onward is provable invalid,
    with no end date; and any account may commit a root older than 33,230 blocks, so the team alone cannot keep
    blocks out. The action should say so and tell holders to exit before. (the card was edited after this answer)'
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 'kept: Unverified Fuel v1 rollup (24,361 bytes, its own runtime, differs from the 0x59bd11f8 template):
    its witness recovery calls ecrecover with a constant 3,000 gas, ignores a failed call and reads a cleared word,
    and the fraud proof treats a zero signer as fraud, paying the caller half the block''s 0.5 ETH bond. Under EIP-8151
    every not-yet-final block becomes provable as fraud. PQ-14, CRITICAL: gas fixed in code, no update path. Block
    4''s bond already left; who owns the 20 USDC, 5.5 USDT and 1 DAI held is a question on the card (a candidate).
    Refuter agreed with every part but the action (''commit no block''): after the producer''s 33,230-block window
    anyone may commit. Reader replaced it with a warning not to commit blocks or bonds after activation, backed
    by the refuter''s a-anyone and a-subdelay checks.'
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: fixed-gas, null-fraud and fraud-pay show a 3,000-gas recovery whose zero result is fraud paying the caller; the prover sends and gains, the bond's producer loses"
  claims: "9b76ba14eb9d99c3ec180e5db1b270e4c024985e57090aae0bd87ffc000b36ab"
related: []
---

## What happens

This Fuel v1 rollup gives each recovery a fixed 3,000 gas and counts a zero signer as fraud. The fraud prover takes half the block's 0.5 ETH bond, so it leaves the signer cold (5,900 gas) and can prove any block not yet final invalid.

## Evidence

- The [deployed code](https://etherscan.io/address/0xb1a71b3526a3494857c4ef873f7702a11e2e3265#code) calls address 1 with a constant 3,000 gas and drops the success flag; it has no proxy slot or upgrade function.
- Block 4 was [committed on 2026-10-16](https://etherscan.io/tx/0x23e42f8cb1be3ce72501e77292b0b7838b65a3ed0b9618c75fdd0080b6fcab26) with a 0.5 ETH bond; that bond has left, and no bond is held at the block read.

## Reviewer notes

### Mechanism

Unverified code. The routine at 0x2a00 switches on the witness type; for a Signature witness it stores the transaction hash, v, r and s at memory 0-127, clears the word at 0xa0 (DUP3 of the zeroed result, MSTORE 0xa0), runs CALL(3000, 0x01, 0, 0, 128, 0xa0, 32), POPs the success flag and returns mload(0xa0). Under the amended EIP-8151 a recovery costs 5,900 gas while the signer is cold and 3,000 once the fraud prover warms it, which it does not; so the call fails and the routine returns zero. One caller (0x487f) passes the result to the fraud assertion at 0x336a with error code 0x95 and the condition result != 0, so a zero signer is fraud. That assertion, when it fails, checks the block is not yet final, moves the tip back (slot 6), clears the commitment, and transfers to CALLER half (DIV by 2 at 0x0b67) of an amount through 0x1103. The published Fuel v1 source (FuelLabs/fuel-v1-contracts: Witness.yulp ecrecover, InvalidWitness.yulp null-witness, Fraud.yulp) matches this sequence and names the amount as the block's bond; it is a lead, since this build differs from the repository's recorded deployment 0x6880f6fd (24,361 vs 24,407 bytes). The witness prover entry proveInvalidWitness(bytes) is in the dispatcher.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an update path: the EIP-1967 implementation and admin slots are empty, there is no upgradeTo selector, and the disassembly has no DELEGATECALL, CALLCODE or SELFDESTRUCT; 3,000 is a code literal.
- Ruled out: a handled failure: the success flag is popped and a zero result counts as fraud; nothing retries with more gas.
- Ruled out: an open block at the block read: block 4 (committed at Ethereum block 26,206,052) is the tip, its bond left at block 26,299,130, and the contract holds 0.000001 ETH, less than one bond.
- Ruled out: dormancy: the rollup is rarely used but not dormant; the same account 0x46c6e5b2d8bc00ff84e043cf567aa31fd5c6dcea committed block 4 and withdrew its bond in the 90 days before the block read. operator() is 0x9af7f772ef1f7dfc3af1889af02038d42a0afe94, a contract.
- Ruled out: the same card as 0x6880f6fd: that rollup runs other bytecode (different length) with its own state; this card is about this address only.
- Ruled out: a replay: none exists for this address; the effect is read from the bytecode, not executed.
- Amended EIP-8151 (3,000 gas warm, 5,900 cold): the fixed 3,000 passes only if the sender warms the signer. The fraud prover sends the proof and gains from a failed recovery, so it leaves the signer cold.

### Questions

- Whose tokens: the contract holds 20 USDC, 5.5 USDT and 1 DAI; who deposited them needs the deposit logs, so whose stays empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-30: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: re-read for the amended EIP-8151; only someone other than the loser could warm the signer.
