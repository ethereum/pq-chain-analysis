---
id: treasuryadaptor-fa8c35fd-rotate-signer-before-migrating
format: 2
title: Treasury payouts need operators to rotate keys before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless operators move to real code, and the admin can add new operators first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfa8c35fd71c9d95ff717b94d75cd3a620f43f440'
  name: TreasuryAdaptor
  code: verified
  code_url: https://etherscan.io/address/0xfa8c35fd71c9d95ff717b94d75cd3a620f43f440#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3139e326236093b725228804b26ea044db1d3ba1'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new operator with addOperator 7 days before an operator moves its account to real code, then remove
  the old one.
evidence_level: source
checks:
- id: ecdsa
  source: '0xfa8c35fd71c9d95ff717b94d75cd3a620f43f440'
  file: src/TreasuryAdaptor.sol
  line: 212
  has: address recoveredSigner = ECDSA.recover(digest, signatures[i]);
  says: withdraw recovers each operator signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: active
  source: '0xfa8c35fd71c9d95ff717b94d75cd3a620f43f440'
  file: src/TreasuryAdaptor.sol
  lines:
  - 214
  - 219
  has: operators[recoveredSigner],
  says: each recovered signer must be an active operator, or withdraw reverts
  for:
  - evidence-1
  - what
- id: thrsrc
  source: '0xfa8c35fd71c9d95ff717b94d75cd3a620f43f440'
  file: src/TreasuryAdaptor.sol
  line: 195
  has: if (signatures.length < operatorThreshold) revert NotEnoughSigners();
  says: withdraw needs at least operatorThreshold signatures
  for:
  - evidence-1
  - what
- id: threshold
  call: '0xfa8c35fd71c9d95ff717b94d75cd3a620f43f440'
  fn: operatorThreshold()(uint256)
  is: 2
  says: two operator signatures are needed
  for:
  - evidence-1
  - what
- id: dest
  source: '0xfa8c35fd71c9d95ff717b94d75cd3a620f43f440'
  file: src/TreasuryAdaptor.sol
  lines:
  - 196
  - 201
  has: withdrawalAddresses[destination],
  says: withdraw pays only to an active withdrawal address
  for:
  - what
  - whose
- id: addwd
  source: '0xfa8c35fd71c9d95ff717b94d75cd3a620f43f440'
  file: src/TreasuryAdaptor.sol
  lines:
  - 282
  - 283
  has: function addWithdrawalAddress(address recipient) external {
  says: withdrawal addresses are listed by the admin
  for:
  - whose
- id: addop
  source: '0xfa8c35fd71c9d95ff717b94d75cd3a620f43f440'
  file: src/TreasuryAdaptor.sol
  lines:
  - 157
  - 163
  has: uint256 timestamp = block.timestamp + delay;
  says: addOperator lists a new operator, active after the delay
  for:
  - action
  - evidence-2
  - justification
- id: adminonly
  source: '0xfa8c35fd71c9d95ff717b94d75cd3a620f43f440'
  file: src/TreasuryAdaptor.sol
  line: 158
  has: if (msg.sender != admin) revert Unauthorized();
  says: only the admin can add an operator
  for:
  - action
  - evidence-2
  - justification
- id: removeop
  source: '0xfa8c35fd71c9d95ff717b94d75cd3a620f43f440'
  file: src/TreasuryAdaptor.sol
  lines:
  - 167
  - 168
  has: if (msg.sender != admin) revert Unauthorized();
  says: removeOperator lets the admin block an operator
  for:
  - action
- id: delay
  call: '0xfa8c35fd71c9d95ff717b94d75cd3a620f43f440'
  fn: delay()(uint256)
  is: 604800
  says: operator changes wait 604,800 seconds, 7 days
  for:
  - action
  - evidence-2
- id: admin
  call: '0xfa8c35fd71c9d95ff717b94d75cd3a620f43f440'
  fn: admin()(address)
  is: '0x3139e326236093b725228804b26ea044db1d3ba1'
  says: the admin that can change operators
  for:
  - evidence-2
  - justification
- id: adminsafe
  call: '0x3139e326236093b725228804b26ea044db1d3ba1'
  fn: getThreshold()(uint256)
  is: 4
  says: the admin is a live Safe with a threshold of 4
  for:
  - evidence-2
  - justification
- id: op1
  call: '0xfa8c35fd71c9d95ff717b94d75cd3a620f43f440'
  fn: isOperator(address)(bool)
  args:
  - '0x297b6086126de86984b9b0ffb79207c0f7271476'
  is: true
  says: operator 0x297b…1476 is active
  for:
  - what
- id: op2
  call: '0xfa8c35fd71c9d95ff717b94d75cd3a620f43f440'
  fn: isOperator(address)(bool)
  args:
  - '0x221bdd4febe35210780dfde6f42e684e52a1ed0b'
  is: true
  says: operator 0x221b…ed0b is active
  for:
  - what
- id: op3
  call: '0xfa8c35fd71c9d95ff717b94d75cd3a620f43f440'
  fn: isOperator(address)(bool)
  args:
  - '0x500e6109ea0e757c845a115f536833c7171626f0'
  is: true
  says: operator 0x500e…26f0 is active
  for:
  - what
- id: op4
  call: '0xfa8c35fd71c9d95ff717b94d75cd3a620f43f440'
  fn: isOperator(address)(bool)
  args:
  - '0x08e814eecd043546bee1c7bc2a86493a2f770343'
  is: true
  says: operator 0x08e8…0343 is active
  for:
  - what
- id: op1code
  code: '0x297b6086126de86984b9b0ffb79207c0f7271476'
  is: empty
  says: operator 0x297b…1476 has no code
  for:
  - what
- id: op2code
  code: '0x221bdd4febe35210780dfde6f42e684e52a1ed0b'
  is: empty
  says: operator 0x221b…ed0b has no code
  for:
  - what
- id: op3code
  code: '0x500e6109ea0e757c845a115f536833c7171626f0'
  is: empty
  says: operator 0x500e…26f0 has no code
  for:
  - what
- id: op4code
  code: '0x08e814eecd043546bee1c7bc2a86493a2f770343'
  is: empty
  says: operator 0x08e8…0343 has no code
  for:
  - what
- id: cusdc
  call: '0x39aa39c021dfbae8fac545936693ac917d5e7563'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfa8c35fd71c9d95ff717b94d75cd3a620f43f440'
  is: 4780591177
  says: the contract holds 4,780,591,177 units of cUSDC
  for:
  - evidence-3
- id: rate
  call: '0x39aa39c021dfbae8fac545936693ac917d5e7563'
  fn: exchangeRateStored()(uint256)
  is: 253233129693529
  says: cUSDC's stored exchange rate, which converts that balance to the card's USDC figure
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-fa8c35fd, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-115, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TreasuryAdaptor: pays out only with ECDSA signatures from 2 of its active operators, no ERC-1271
    path; the four added at deployment are active and none has code. PQ-17 migration notice, re-rated LOW to INFORMATIONAL:
    it breaks only if operators'' accounts take real code, and the admin Safe (4 of 6) can add a replacement operator,
    active after a 7-day delay. Holds about 1.21 USDC as cUSDC, unpriced. The refuter agreed; after verification
    I narrowed the operator count to what the checks read and reworded the rate check, with no change to the claims
    the refuter tested.'
- who: "reader-115"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw recovers 2-of-4 operator signatures with ECDSA.recover (TreasuryAdaptor.sol:212-219); admin Safe can addOperator after 604,800 s delay (157-163); all checks pass at block"
  claims: "8d030837674a916d24241c961cb75673aa277ef1cf3b7050fa0940c0e0b51de4"
related: []
---

## What happens

This treasury keeps its funds in Compound's cUSDC and pays out to an admin-listed address only when two active operators sign with ECDSA. The four operators added at deployment are active. One whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [withdraw](https://etherscan.io/address/0xfa8c35fd71c9d95ff717b94d75cd3a620f43f440#code) recovers each signature with ECDSA and needs at least two active operators.
- [addOperator](https://etherscan.io/address/0xfa8c35fd71c9d95ff717b94d75cd3a620f43f440#code) lets the admin Safe add an operator, active after 604,800 seconds (7 days).
- It holds [4,780,591,177 units of cUSDC](https://etherscan.io/token/0x39aa39c021dfbae8fac545936693ac917d5e7563?a=0xfa8c35fd71c9d95ff717b94d75cd3a620f43f440), about 1.21 USDC at Compound's stored rate.

## Reviewer notes

### Mechanism

withdraw (TreasuryAdaptor.sol, lines 186-229) checks the nonce and expiry, requires at least operatorThreshold (2) signatures and an active withdrawal address, then recovers each signature with OpenZeppelin ECDSA.recover (line 212), requires strictly increasing signers each active in operators/operatorsBlocklist (lines 213-219), redeems cUSDC and sends USDC to the destination. Under EIP-8151 a signature of an operator with real code no longer recovers and ECDSA.recover reverts, so that operator's signature cannot be used; two other operators still can sign. addOperator and removeOperator (lines 157-175) are admin-only; a new operator becomes active after delay (604,800 s). admin is immutable: the Safe 0x3139e326…3ba1 (Safe 1.3.0, threshold 4 of 6 owners). The four initial operators (constructor logs in block 15,284,489) are all active at block 26,438,999 and have no code; they are also owners of the admin Safe. Withdrawal addresses are admin-listed (lines 282-288); 0x38f0b828…538d is active. A source comment names the withdrawal wallet as Circle's (line 65); no project is set from a comment.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for operators with code: the source has no isValidSignature call; withdraw uses ECDSA.recover only (line 212).
- Ruled out: another exit for the cUSDC: withdrawComp (lines 270-276) sends only COMP to the admin and push only mints; there is no sweep, so withdraw is the only way out for cUSDC and USDC.
- Ruled out: a break with nobody migrating: recovery goes through the OpenZeppelin library with all gas, no fixed gas amount; the dossier lists no replays.
- Ruled out: operators added after deployment: only the four constructor operators were read (logs of block 15,284,489); later AddedNewOperator events were not scanned, which does not change the notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
