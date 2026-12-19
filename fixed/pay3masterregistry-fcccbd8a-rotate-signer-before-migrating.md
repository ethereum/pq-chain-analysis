---
id: pay3masterregistry-fcccbd8a-rotate-signer-before-migrating
format: 2
title: Pay3 merchants lose payout wallet changes once that wallet takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless a merchant's master wallet moves to real code, and it can request a change
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfcccbd8a4ceeba10676d2c67db6aa26b0d448249'
  name: Pay3MasterRegistry
  project: pay3
  code: verified
  code_url: https://etherscan.io/address/0xfcccbd8a4ceeba10676d2c67db6aa26b0d448249#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5d545ad024d3f9e6e4f8378d7c2e2dff46ac3894'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Tell merchants to make any payout wallet change before their master wallet takes real code; after that it
  cannot sign one.
evidence_level: source
checks:
- id: ecdsa
  source: '0xfcccbd8a4ceeba10676d2c67db6aa26b0d448249'
  file: contracts/Pay3MasterRegistry.sol
  line: 527
  has: address signer = ECDSA.recover(_hashTypedDataV4(structHash), signature);
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xfcccbd8a4ceeba10676d2c67db6aa26b0d448249'
  file: contracts/Pay3MasterRegistry.sol
  line: 528
  has: if (signer != expected) revert InvalidSignature();
  says: the recovered address must equal the expected wallet
  for:
  - evidence-1
  - justification
  - what
- id: request
  source: '0xfcccbd8a4ceeba10676d2c67db6aa26b0d448249'
  file: contracts/Pay3MasterRegistry.sol
  lines:
  - 278
  - 302
  has: address current = masterOf[merchantKey];
  says: requestMasterChange is relayer-only and checks the signature against the stored current master
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cancel
  source: '0xfcccbd8a4ceeba10676d2c67db6aa26b0d448249'
  file: contracts/Pay3MasterRegistry.sol
  lines:
  - 339
  - 355
  has: address current = masterOf[merchantKey];
  says: cancelMasterChange checks the signature against the stored current master
  for:
  - what
- id: sweep
  source: '0xfcccbd8a4ceeba10676d2c67db6aa26b0d448249'
  file: contracts/Pay3MasterRegistry.sol
  line: 59
  has: the wallet all of that merchant's deposits sweep to
  says: masterOf is where a merchant's deposits are swept, the merchants' money
  for:
  - what
- id: team
  source: '0xfcccbd8a4ceeba10676d2c67db6aa26b0d448249'
  file: contracts/Pay3MasterRegistry.sol
  line: 23
  has: Only Pay3's relayer can submit that signature.
  says: the verified source names Pay3 as the team
  for:
  - project
- id: no1271
  selector: '0xfcccbd8a4ceeba10676d2c67db6aa26b0d448249'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: relayer
  call: '0xfcccbd8a4ceeba10676d2c67db6aa26b0d448249'
  fn: relayer()(address)
  is: '0x970cfdccdffe6d2ed31c1cba07664f05747140f5'
  says: a relayer is set at the block, so changes can be submitted
  for:
  - action
  - evidence-2
  - what
- id: regtx
  tx: '0x5bcad0c97dffcc1ab42d9d1c7fa600072cc1d24434dc54938b29d585bf785517'
  to: '0xfcccbd8a4ceeba10676d2c67db6aa26b0d448249'
  ok: true
  says: a register call by the relayer succeeded
  for:
  - evidence-2
- id: masterof
  call: '0xfcccbd8a4ceeba10676d2c67db6aa26b0d448249'
  fn: masterOf(bytes32)(address)
  args:
  - '0x0aad1c3cc2213b4f768aec045dfc5a4353dcaa10b6ab94c5ddac1278974e9db1'
  is: '0x2d1533c3e76d41d19bfd96d9a927a42f9164a296'
  says: the merchant registered in that transaction has master 0x2d15...a296
  for:
  - evidence-2
- id: mastercode
  code: '0x2d1533c3e76d41d19bfd96d9a927a42f9164a296'
  is: empty
  says: that master wallet has no code at the block
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fcccbd8a, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Pay3MasterRegistry: requestMasterChange and cancelMasterChange accept only an ECDSA signature
    from the merchant''s stored master wallet, sent by the relayer, no ERC-1271 path; a wallet that takes real code
    can no longer change its payout destination (the old note blamed setRelayer, which only submits). A migration
    notice: re-rated from the study''s LOW to INFORMATIONAL (PQ-17). Refuter agreed. Reader''s correction before
    the refuter: whose rested only on a source comment, so I left it empty with an open question and the card stays
    a candidate.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "2b29348849e09c3519adf6f3be5c4e79d78240983cb057ba612e793cd4d78d3e"
related: []
---

## What happens

Pay3's registry records the wallet each merchant's deposits sweep to. Changing it, or cancelling a change, needs an ECDSA signature from the current wallet, sent by Pay3's relayer. If that wallet moves to real code, it can no longer sign a change; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0xfcccbd8a4ceeba10676d2c67db6aa26b0d448249#code) recovers each signature with ECDSA and requires the merchant's stored wallet; it has no ERC-1271 path.
- [A registration](https://etherscan.io/tx/0x5bcad0c97dffcc1ab42d9d1c7fa600072cc1d24434dc54938b29d585bf785517) by Pay3's relayer set a master wallet that has no code.

## Reviewer notes

### Mechanism

_verify (lines 526-529) recovers the EIP-712 digest with OpenZeppelin ECDSA.recover and reverts unless it equals the expected address. requestMasterChange (lines 278-312) and cancelMasterChange (lines 339-362) are onlyRelayer and pass masterOf[merchantKey], the stored current master, as expected; register (lines 248-270) passes the master named in the call. A change waits 24 hours and applyMasterChange (line 321) then applies it without a signature, so a change requested before migrating still completes. Payouts keep going to the registered wallet after it takes code; what the merchant loses is the ability to request or cancel a change. The owner functions set fees, treasury, fee admin and relayer only; masterOf is written only in register and applyMasterChange.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a master with code: _verify has none (lines 526-529) and the isValidSignature(bytes32,bytes) selector is absent from the runtime code.
- Ruled out: a direct path: requestMasterChange and cancelMasterChange are onlyRelayer, so the master cannot act by calling itself; the owner cannot write masterOf.
- Ruled out: the old note's setRelayer: the relayer only submits; it is never the recovered signer, so rotating it changes nothing here.
- Ruled out: a rated issue: ECDSA.recover uses staticcall with all gas, no fixed gas amount; the signature is checked in the same call that uses it.
- Ruled out: the contract holds no ETH at the block (Multicall3 getEthBalance is 0); it is a registry and not a holder by design.

### Questions

- Whose money is at stake? The registry holds no ETH; that deposits sweep to masterOf rests on a source comment, and no deposit contract was read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
