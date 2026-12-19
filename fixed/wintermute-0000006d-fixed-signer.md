---
id: wintermute-0000006d-fixed-signer
format: 2
title: Wintermute's order signers and approvers are fixed in code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a signer or approver moves to real code; the drainer still moves funds.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0000006daea1723962647b7e189d311d757fb793'
  name: Wintermute
  label: Wintermute 1
  code: verified
  code_url: https://etherscan.io/address/0x0000006daea1723962647b7e189d311d757fb793#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 1137
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before moving any signer or approver account to real code, empty this executor with drain and drainETH from
  the drainer.
evidence_level: source
checks:
- id: sigcheck
  source: '0x0000006daea1723962647b7e189d311d757fb793'
  file: Wintermute.sol
  lines:
  - 101
  - 107
  has: require(signers[signer], "2");
  says: isValidSignature accepts only a recovered address in the signers set
  for:
  - evidence-1
  - justification
  - what
- id: rec
  source: '0x0000006daea1723962647b7e189d311d757fb793'
  file: Wintermute.sol
  line: 200
  has: return ecrecover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", hash)), v, r, s);
  says: the signer is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: approvers-src
  source: '0x0000006daea1723962647b7e189d311d757fb793'
  file: Wintermute.sol
  lines:
  - 218
  - 235
  has: address signer2 = ecrecover(message, v2, r2, s2);
  says: approvals need two distinct recovered approvers
  for:
  - justification
  - what
- id: ctor
  source: '0x0000006daea1723962647b7e189d311d757fb793'
  file: Wintermute.sol
  lines:
  - 54
  - 77
  has: signers[0x00000768676582CBA32fC98aF30fDFB6e945f9a3] = true;
  says: signers, approvers and the drainer are set in the constructor
  for:
  - evidence-1
  - justification
  - what
- id: noupgrade
  storage: '0x0000006daea1723962647b7e189d311d757fb793'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - what
- id: signer-set
  storage: '0x0000006daea1723962647b7e189d311d757fb793'
  slot: '0xfe551c74d787799e3e9bf0b391238671ec1088bad7e5697ddd5291bd5e5249c2'
  is: 1
  says: 0x0000...f9a3 is a signer at the block
  for:
  - what
- id: approver-set
  storage: '0x0000006daea1723962647b7e189d311d757fb793'
  slot: '0xa5e5e53a85983b698a9a2534585d524a28d94d7b8c8cb6d497ca77333548fe45'
  is: 1
  says: 0x0000...46e7 is an approver at the block
  for:
  - what
- id: drainer-set
  storage: '0x0000006daea1723962647b7e189d311d757fb793'
  slot: '0x2536961994306c1a65e22d567e779a60b052dbb441f0c5e90c005e0dfc3d9bf3'
  is: 1
  says: 0x0000...b2b2 is the drainer at the block
  for:
  - action
  - whose
- id: signer-code
  code: '0x00000768676582cba32fc98af30fdfb6e945f9a3'
  is: empty
  says: the signer has no code today
  for:
  - what
- id: approver-code
  code: '0x0000160ce56b16f258803cb1c2a3c8ce3af046e7'
  is: empty
  says: the approver has no code today
  for:
  - what
- id: drainer-code
  code: '0x000089d643eda1f3e45a945017e5eb1d09f9b2b2'
  is: empty
  says: the drainer is an account with no code
  for:
  - action
- id: drain-src
  source: '0x0000006daea1723962647b7e189d311d757fb793'
  file: Wintermute.sol
  lines:
  - 125
  - 128
  has: function drain(IERC20[] memory tokens, uint256[] memory values) public onlyDrainer {
  says: the drainer moves tokens to the fixed recipient with no signature
  for:
  - action
  - evidence-2
  - justification
  - whose
- id: recipient
  source: '0x0000006daea1723962647b7e189d311d757fb793'
  file: Wintermute.sol
  line: 47
  has: address payable private constant RECIPIENT = 0x0000f079e68BbCC79AB9600ace786B0a4dB1c83c;
  says: drained funds go to a fixed Wintermute address
  for:
  - whose
- id: draineth-works
  call: '0x0000006daea1723962647b7e189d311d757fb793'
  fn: drainETH()()
  from: '0x000089d643eda1f3e45a945017e5eb1d09f9b2b2'
  is: ''
  says: a simulated drainETH from the drainer succeeds
  for:
  - action
  - evidence-2
  - justification
- id: draineth-other
  call: '0x0000006daea1723962647b7e189d311d757fb793'
  fn: drainETH()()
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: anyone else is refused
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Wintermute executor: ERC-1271 order checks and token approvals recover ECDSA keys of signers
    and approvers set in the constructor, with no setter; the live drainer empties tokens and ETH with no signature:
    liveness. Re-rated MEDIUM to INFORMATIONAL, PQ-17. The refuter was unsure of the counts (three more constructor
    flags whose keys it could not identify); the reader removed the counts from the card; the rating does not depend
    on them.'
related: []
---

## What happens

Wintermute's executor answers ERC-1271 order checks only for its listed signers, and sets token approvals only with ECDSA signatures of its listed approvers. All are set in the constructor with no setter; a key that moves to real code stops counting. It saw no calls in the 90 days to the block.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x0000006daea1723962647b7e189d311d757fb793#code) recovers the signer with ecrecover and requires it in the constructor-set signers.
- [drainETH](https://etherscan.io/address/0x0000006daea1723962647b7e189d311d757fb793#code) sends the whole ETH balance to a fixed recipient when the drainer calls, with no signature.

## Reviewer notes

### Mechanism

isValidSignature (lines 101-107) recovers an ECDSA signer (recover, line 200, or recoverWithFee, line 188) and requires signers[signer] (line 105). f_000223acc3dc (0xad0b5105, lines 142-154) calls authorizeApproval (218-224), which recovers two signatures with ecrecover and requires two distinct approvers (231-235). The constructor (54-77) is the only writer of signers, approvers, executors and drainers; no function changes them and the code is not a proxy. drain (125-128) and drainETH (166, 171) need only msg.sender to be a drainer and pay the fixed RECIPIENT with a full-gas call; executors trade through allow-listed targets by direct call. So a signer or approver that moves its account to real code loses only its signed actions here; funds stay reachable through the drainer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: funds locked: the drainer 0x0000...b2b2 (no code, nonce 81,131) can call drainETH, confirmed by a simulated call; drain moves tokens the same way.
- Ruled out: a direct path for the signed acts: order validation and approvals have no caller-based alternative in the code.
- Ruled out: an ERC-1271 route for signers with code: isValidSignature recovers with ecrecover only.

### Questions

- The constructor also sets three mapping flags whose address keys the verified source does not recover (lines 39-44, 70-72); they may be extra signers, approvers or drainers. Which addresses and roles are they?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
