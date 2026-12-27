---
id: proxy-1390f521-proof-signatures
format: 2
title: "A quantum attacker can move StarkEx users' funds by forging their Stark keys"
status: candidate
severity: MEDIUM
justification: "Deposits publish users' Stark keys; a forged transfer proves honestly, and only an upgrade with new user keys fixes it."
category: quantum-exposure
pattern: PQ-27
study:
as_of: 2026-12-27
block: 26721100
contract:
  address: "0x1390f521a79babe99b69b37154d63d431da27a07"
  name: "Proxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1390f521a79babe99b69b37154d63d431da27a07#code
  proxy_of: "0xdf2f24751f7e84ccdcd39e7b49904fab0fb0f583"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x303775491494a08b07365938787274f742a81f63"
value:
  usd: 240837
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade to a program whose orders and transfers use post-quantum keys, have users move to them, and move the governor to such an account."
evidence_level: source
checks:
- id: 'implementation'
  call: '0x1390f521a79babe99b69b37154d63d431da27a07'
  fn: 'implementation()(address)'
  is: '0xdf2f24751f7e84ccdcd39e7b49904fab0fb0f583'
  says: 'the proxy runs the implementation 0xdf2f2475'
  for: [proxy_of, notes]
- id: 'state-subcontract'
  call: '0x1390f521a79babe99b69b37154d63d431da27a07'
  fn: 'getSubContract(bytes4)(address)'
  args: ['0x538f9406']
  is: '0x67e198743bc19fa4757720edd0e769f8291e1f1d'
  says: 'the dispatcher sends updateState (0x538f9406) to the subcontract 0x67e19874'
  for: [what, evidence-1, notes]
- id: 'update-operator'
  source: '0x67e198743bc19fa4757720edd0e769f8291e1f1d'
  file: 'UpdateState.sol'
  lines: [124, 128]
  has: 'onlyOperator'
  says: 'updateState takes a batch only from an operator'
  for: [what, evidence-1, notes]
- id: 'update-not-frozen'
  source: '0x67e198743bc19fa4757720edd0e769f8291e1f1d'
  file: 'UpdateState.sol'
  line: 127
  has: 'notFrozen'
  says: 'and only while the exchange is not frozen'
  for: [what, notes]
- id: 'fact-check'
  source: '0x67e198743bc19fa4757720edd0e769f8291e1f1d'
  file: 'VerifyFactChain.sol'
  line: 35
  has: 'isValid(fact)'
  says: 'a batch passes when every registered verifier says its fact is valid'
  for: [what, evidence-1]
- id: 'verifiers'
  call: '0x1390f521a79babe99b69b37154d63d431da27a07'
  fn: 'getRegisteredVerifiers()(address[])'
  is: ['0x5339ab7557b3152b91a57d10b0caf5da88db5143']
  says: 'the one registered verifier is the adapter 0x5339ab75'
  for: [what, evidence-1, evidence-2]
- id: 'adapter-fact'
  source: '0x5339ab7557b3152b91a57d10b0caf5da88db5143'
  file: 'GpsFactRegistryAdapter.sol'
  line: 48
  has: 'gpsContract.isValid(keccak256(abi.encode(programHash, fact)));'
  says: 'the adapter accepts a fact only as proven for its program hash'
  for: [what, evidence-1, evidence-2]
- id: 'program-hash'
  call: '0x5339ab7557b3152b91a57d10b0caf5da88db5143'
  fn: 'programHash()(uint256)'
  is: 16830627573509542901909952446321116535677491650708854009406762893086223513
  says: 'the adapter pins program hash 0x9869aac5...ec99'
  for: [what, evidence-2]
- id: 'program-published'
  ref: 'https://github.com/starkware-libs/starkex-for-spot-trading/blob/607f0b4ce507e1d95cd018d206a2797f6ba4aab4/src/starkware/cairo/dex/program_hash.json'
  says: 'StarkEx v4.5 spot''s published program hash is the same value'
  for: [what, evidence-2]
- id: 'program-sig-1'
  ref: 'https://github.com/starkware-libs/starkex-for-spot-trading/blob/607f0b4ce507e1d95cd018d206a2797f6ba4aab4/src/starkware/cairo/dex/execute_limit_order.cairo#L178'
  says: 'that program checks the Stark-curve ECDSA signature of the user''s key on limit orders'
  for: [what, evidence-2, justification]
- id: 'program-sig-2'
  ref: 'https://github.com/starkware-libs/starkex-for-spot-trading/blob/607f0b4ce507e1d95cd018d206a2797f6ba4aab4/src/starkware/cairo/dex/execute_transfer.cairo#L224'
  says: 'and on transfers'
  for: [what, evidence-2]
- id: 'gps'
  call: '0x5339ab7557b3152b91a57d10b0caf5da88db5143'
  fn: 'gpsContract()(address)'
  is: '0x47312450b3ac8b5b8e247a6bb6d523e7605bdb60'
  says: 'the adapter asks SHARP''s fact registry 0x47312450'
  for: [notes]
- id: 'gps-register'
  source: '0x91c57b64738b80f4494d83b485ad3f9c0f95e2a3'
  file: 'starkware/solidity/verifier/gps/GpsStatementVerifier.sol'
  lines: [84, 90]
  has: ') external {'
  says: 'the registry''s verifyProofAndRegister carries no role modifier: a valid proof registers its fact'
  for: [notes]
- id: 'key-in-deposit'
  source: '0x2dbc18a3ac126abe1ff90a83bbc3947ff7912afb'
  file: 'Deposits.sol'
  line: 73
  has: 'uint256 starkKey,'
  says: 'a deposit''s log carries the depositor''s Stark key'
  for: [what, justification, notes]
- id: 'deposits-made'
  logs: '0x1390f521a79babe99b69b37154d63d431da27a07'
  topic: '0x06724742ccc8c330a39a641ef02a0b419bd09248360680bb38159b0a8c2635d6'
  from: 15218696
  to: 15218696
  min: 1
  says: 'users have deposited here, the first at block 15,218,696'
  for: [what, notes]
- id: 'not-frozen'
  call: '0x1390f521a79babe99b69b37154d63d431da27a07'
  fn: 'isFrozen()(bool)'
  is: false
  says: 'the exchange is not frozen'
  for: [what, evidence-3, notes]
- id: 'sequence'
  call: '0x1390f521a79babe99b69b37154d63d431da27a07'
  fn: 'getSequenceNumber()(uint256)'
  is: 12651
  says: 'its batch sequence number at the block'
  for: [evidence-3, notes]
- id: 'sequence-90d'
  call: '0x1390f521a79babe99b69b37154d63d431da27a07'
  fn: 'getSequenceNumber()(uint256)'
  at: 26075000
  is: 12651
  says: 'the same at block 26,075,000: no batch since'
  for: [evidence-3, notes]
- id: 'last-batch'
  tx: '0x6252e2028c16344bb3e048f61fe801b23add140b45ab8af4ddc9090049bafad1'
  to: '0x1390f521a79babe99b69b37154d63d431da27a07'
  ok: true
  says: 'its last accepted batch, from the operator, at block 24,330,540'
  for: [evidence-3, notes]
- id: 'operator'
  call: '0x1390f521a79babe99b69b37154d63d431da27a07'
  fn: 'isOperator(address)(bool)'
  args: ['0xc3a27f45015e2c36ce3cc78c662c5f259c26cf25']
  is: true
  says: '0xc3a27f45 is an operator at the block'
  for: [what, evidence-3, notes]
- id: 'operator-code'
  code: '0xc3a27f45015e2c36ce3cc78c662c5f259c26cf25'
  is: 'empty'
  says: 'the operator is an account with no code'
  for: [what, notes]
- id: 'operator-signed'
  nonce: '0xc3a27f45015e2c36ce3cc78c662c5f259c26cf25'
  min: 1
  says: 'it has sent transactions, so its public key is known'
  for: [what, notes]
- id: 'availability'
  call: '0x1390f521a79babe99b69b37154d63d431da27a07'
  fn: 'getRegisteredAvailabilityVerifiers()(address[])'
  is: ['0x4f8b2dd49d958b6ac3e5f4705bf1a9ada5bc4446']
  says: 'the data availability committee 0x4f8b2dd4 must also sign a validium batch'
  for: [notes]
- id: 'availability-quorum'
  call: '0x4f8b2dd49d958b6ac3e5f4705bf1a9ada5bc4446'
  fn: 'signaturesRequired()(uint256)'
  is: 2
  says: 'it needs 2 signatures'
  for: [notes]
- id: 'governor'
  call: '0x1390f521a79babe99b69b37154d63d431da27a07'
  fn: 'proxyIsGovernor(address)(bool)'
  args: ['0x303775491494a08b07365938787274f742a81f63']
  is: true
  says: '0x30377549 can upgrade this proxy'
  for: [admin, upgradeable, justification, action, evidence-3]
- id: 'governor-code'
  code: '0x303775491494a08b07365938787274f742a81f63'
  is: 'empty'
  says: 'the governor is an account with no code'
  for: [justification, action, notes]
- id: 'governor-signed'
  nonce: '0x303775491494a08b07365938787274f742a81f63'
  min: 1
  says: 'it has sent transactions'
  for: [notes]
- id: 'upgrade-delay'
  call: '0x1390f521a79babe99b69b37154d63d431da27a07'
  fn: 'getUpgradeActivationDelay()(uint256)'
  is: 0
  says: 'an upgrade takes effect as soon as it is announced'
  for: [justification, evidence-3, notes]
sources:
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: reported
reviews: []
related:
- proxy-1390f521-stark-key-link
- finalizablecommittee-4f8b2dd4-starkex-dac-signers
---

## What happens

This StarkEx exchange moves balances only on a proof that its program ran, which checks each order's and transfer's Stark-key signature. A deposit publishes the user's key: with it and an operator's, a quantum attacker proves a transfer out of that vault. Not frozen; last batch at block 24,330,540.

## Evidence

- [updateState](https://etherscan.io/address/0x67e198743bc19fa4757720edd0e769f8291e1f1d#code) takes an operator's batch once its fact is proven for the program hash [the adapter](https://etherscan.io/address/0x5339ab7557b3152b91a57d10b0caf5da88db5143#code) pins.
- That hash is [StarkEx v4.5 spot's](https://github.com/starkware-libs/starkex-for-spot-trading/blob/607f0b4ce507e1d95cd018d206a2797f6ba4aab4/src/starkware/cairo/dex/program_hash.json), whose program checks the Stark-curve signature on [limit orders](https://github.com/starkware-libs/starkex-for-spot-trading/blob/607f0b4ce507e1d95cd018d206a2797f6ba4aab4/src/starkware/cairo/dex/execute_limit_order.cairo#L178) and [transfers](https://github.com/starkware-libs/starkex-for-spot-trading/blob/607f0b4ce507e1d95cd018d206a2797f6ba4aab4/src/starkware/cairo/dex/execute_transfer.cairo#L224).
- The [exchange](https://etherscan.io/address/0x1390f521a79babe99b69b37154d63d431da27a07#code) is not frozen; its [last batch](https://etherscan.io/tx/0x6252e2028c16344bb3e048f61fe801b23add140b45ab8af4ddc9090049bafad1) came at block 24,330,540, and [its governor](https://etherscan.io/address/0x303775491494a08b07365938787274f742a81f63) can upgrade it with no delay.

## Reviewer notes

### Mechanism

updateState (UpdateState.sol line 124, in subcontract 0x67e19874) is notFrozen and onlyOperator. It computes the batch's state-transition fact and asks each registered verifier (VerifyFactChain line 35); the only one is the adapter 0x5339ab75, which asks SHARP's registry 0x47312450 whether keccak256(programHash, fact) is registered (line 48). Its program hash equals the published hash of starkware-libs/starkex-for-spot-trading at 607f0b4c (StarkEx v4.5). That program verifies the Stark-curve ECDSA signature of the user's key on every signed transaction (limit orders, transfers), so a vault moves only on its owner's signature. A deposit's log publishes the depositor's Stark key (Deposits line 73). A quantum attacker derives a user's Stark key, signs a transfer of that vault to itself, runs the prover and registers the fact (verifyProofAndRegister takes no role, lines 84-90), then sends updateState with an operator's key (0xc3a27f45, a plain account that has signed). The data availability committee 0x4f8b2dd4 (2 signatures, ECDSA) must also sign a validium batch, so its keys are forged too. The proof is honest, so replacing the STARK verifier changes nothing. The withdrawal then pays the attacker's linked address.

Fix: the governor 0x30377549, a plain account presumed live, can upgrade the proxy with no activation delay to a program whose signed transactions use post-quantum keys; users must then move to new keys, and the governor's own key is forgeable too, so it should move to a post-quantum account. That is an upgrade plus users migrating: MEDIUM.

### Checks

- eth_getCode at block 26,721,100: 6,089 bytes
- Sourcify for 0x1390f521a79babe99b69b37154d63d431da27a07: verified, name Proxy
- isFrozen() false; getSequenceNumber() 12,651 at block 26,721,100 and at block 26,075,000.
- Last successful updateState: block 24,330,540, sent by 0xc3a27f45, which isOperator() names at the block.
- Governor 0x30377549: proxyIsGovernor() true, no code; getUpgradeActivationDelay() 0.
- Program hashes of every commit of starkex-for-spot-trading and stark-perpetual were listed; this one matches the commit named above.
- value at block 26,721,100: $240,837, what the proxy holds (users' deposits).
- The proxy's own Stark-key registration is a separate issue on its PQ-24 card; the committee has its own card where one is filed.

### History

- 2026-12-27: scaffolded by tools/new_finding.py at block 26721100; judgment written for issue #5819.
