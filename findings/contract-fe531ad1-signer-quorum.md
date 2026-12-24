---
id: contract-fe531ad1-signer-quorum
format: 2
title: "Deposit contract pays withdrawals on five of eight forgeable validator keys"
status: confirmed
severity: MEDIUM
justification: "Five forged keys pay out the contract; its code is fixed, so funds must move to a new one."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xfe531ad1b3f4a2fb971eebec315e9da3512485b1"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xfe531ad1b3f4a2fb971eebec315e9da3512485b1#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 231
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a contract that checks post-quantum validator signatures and sign the funds over to it."
evidence_level: executed
checks:
- id: "ecrecover"
  bytecode: "0xfe531ad1b3f4a2fb971eebec315e9da3512485b1"
  has: "60015afa156113ee57"
  says: "the signature recovery staticcalls the ecrecover precompile with all remaining gas and rejects a failed call"
  for:
  - action
  - what
  - evidence-1
  - justification
- id: "verifier"
  bytecode: "0xfe531ad1b3f4a2fb971eebec315e9da3512485b1"
  has: "5b919060025482106115ba57"
  says: "the shared verifier reverts when the signature list is shorter than the stored threshold"
  for:
  - what
  - evidence-1
- id: "walk"
  bytecode: "0xfe531ad1b3f4a2fb971eebec315e9da3512485b1"
  has: "5b916001600160a01b0380841692168211156115a8576001915f5252604060ff815f20541615611598575060019092019161151456"
  says: "each recovered signer must be above the previous one and flagged in the validator mapping to be counted"
  for:
  - evidence-1
- id: "withdraw"
  bytecode: "0xfe531ad1b3f4a2fb971eebec315e9da3512485b1"
  has: "9161025e8f94889796958d8b819c9b611445565b5f526005602052855f2060"
  says: "the withdrawal path sends its signatures to the shared verifier and then marks the withdrawal used"
  for:
  - what
  - evidence-1
- id: "rotate"
  bytecode: "0xfe531ad1b3f4a2fb971eebec315e9da3512485b1"
  has: "6102639161025e8b896003968d60035460481c169261124a565b611505565b5f54845f5b828110610477575050505f545f805580610434575b505f9993995b848110610347575050505081600255"
  says: "the set update sends its signatures to the shared verifier, then resets the validator count and writes the threshold"
  for:
  - what
  - evidence-3
- id: "no1271"
  selector: "0xfe531ad1b3f4a2fb971eebec315e9da3512485b1"
  fn: "isValidSignature(bytes32,bytes)(bytes4)"
  absent: true
  says: "the code has no ERC-1271 isValidSignature"
  for:
  - notes
- id: "threshold"
  call: "0xfe531ad1b3f4a2fb971eebec315e9da3512485b1"
  fn: "threshold()(uint256)"
  is: 5
  says: "the stored threshold is 5"
  for:
  - what
  - evidence-3
  - justification
- id: "count"
  call: "0xfe531ad1b3f4a2fb971eebec315e9da3512485b1"
  fn: "validatorCount()(uint256)"
  is: 8
  says: "the stored validator set has 8 members"
  for:
  - what
  - evidence-3
  - justification
- id: "tx"
  tx: "0x1ff5f0ec7432c9a10c09a7adb980a2a08518ddb25080727731842066da6ff98b"
  to: "0xfe531ad1b3f4a2fb971eebec315e9da3512485b1"
  ok: true
  says: "a real withdrawal sent to this contract succeeded"
  for:
  - whose
  - evidence-2
- id: "signs-now"
  tx: "0x53438b42274965c618b5bf0f9ffdcac2bd81c36878c093fcf45f056bf19f6a4a"
  to: "0xfe531ad1b3f4a2fb971eebec315e9da3512485b1"
  ok: true
  says: "the validators signed a withdrawal days before the block"
  for:
  - justification
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a9d6-d585-73dd-b8ea-0941e25e8cda, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: the shared verifier recovers at address 1 and needs the stored threshold of five of eight flagged, ascending signers, for withdrawals and set updates, and the validators signed a withdrawal days before the block"
  claims: "f72db162c2c02baff3269acd1de19cdf4d49a6bfe61d452209f897e5de9b1307"
- who: "skylenet:T-01a2a9d6-d585-73dd-b8ea-0941e25e8cda, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: the shared verifier recovers at address 1 and needs the stored threshold of five of eight flagged, ascending signers, for withdrawals and set updates, and the validators signed a withdrawal days before the block"
  claims: "541d9c6f22ec2ef5230d758738c4cd0bc1c0f663ed24e6a154a63a8550f67b12"
related:
- contract-fe531ad1-rotate-signer-before-migrating
---

## What happens

This contract pays withdrawals that five of its eight stored validators sign with ECDSA. A quantum attacker who derives five keys can sign withdrawals of what it holds to any address, and can also replace the whole validator set.

## Evidence

- [The code](https://etherscan.io/address/0xfe531ad1b3f4a2fb971eebec315e9da3512485b1#code) recovers each signature with ecrecover and refuses fewer than the stored threshold.
- [A withdrawal](https://etherscan.io/tx/0x1ff5f0ec7432c9a10c09a7adb980a2a08518ddb25080727731842066da6ff98b) succeeded on validator signatures.
- The [threshold](https://etherscan.io/address/0xfe531ad1b3f4a2fb971eebec315e9da3512485b1) is five of eight validators, and only their signatures change the set.

## Reviewer notes

### Mechanism

Unverified. One verifier takes a list of 65-byte signatures, reverts below the threshold in slot 2, recovers each by STATICCALL to address 1 and requires ascending signers flagged in slot 1. The withdrawal (0x372f2c1f) and the set update (0xddefb3a0) both use it. The contract isn't a proxy and no owner path was found. Rated MEDIUM (exposure rubric, step 3): a new contract must be deployed and the validators must sign the funds over; they still sign, last in December 2026.

### Checks

- eth_getCode at block 26,700,000: 5,849 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify and Etherscan for 0xfe531ad1b3f4a2fb971eebec315e9da3512485b1: not verified
- value at block 26,700,000: 0.04 ETH + 5 priced tokens = $231
- Ruled out: a contract signer: no isValidSignature selector.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader at block 26,700,000; whose set to users (its withdrawals pay its users); MEDIUM kept (exposure rubric, step 3: a new contract that the validators sign the funds over to).
