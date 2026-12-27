---
id: proxy-584725bb-proof-signatures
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
  address: "0x584725bb23e76da3567c0c80eadae892cf910a1b"
  name: "Proxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x584725bb23e76da3567c0c80eadae892cf910a1b#code
  proxy_of: "0x8c43c9bec15d82d153c52518030e0a9590abd35d"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x0e20f75cd9893a5724f24f6b565c011cec7ae118"
value:
  usd: 4455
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
  call: '0x584725bb23e76da3567c0c80eadae892cf910a1b'
  fn: 'implementation()(address)'
  is: '0x8c43c9bec15d82d153c52518030e0a9590abd35d'
  says: 'the proxy runs the implementation 0x8c43c9be'
  for: [proxy_of, notes]
- id: 'state-subcontract'
  call: '0x584725bb23e76da3567c0c80eadae892cf910a1b'
  fn: 'getSubContract(bytes4)(address)'
  args: ['0x538f9406']
  is: '0x45de249eea8f9cdb70943b17ccedeb42f5ba0175'
  says: 'the dispatcher sends updateState (0x538f9406) to the subcontract 0x45de249e'
  for: [what, evidence-1, notes]
- id: 'update-operator'
  source: '0x45de249eea8f9cdb70943b17ccedeb42f5ba0175'
  file: 'src/perpetual/components/UpdatePerpetualState.sol'
  lines: [78, 81]
  has: 'onlyOperator'
  says: 'updateState takes a batch only from an operator'
  for: [what, evidence-1, notes]
- id: 'update-not-frozen'
  source: '0x45de249eea8f9cdb70943b17ccedeb42f5ba0175'
  file: 'src/perpetual/components/UpdatePerpetualState.sol'
  line: 80
  has: 'notFrozen'
  says: 'and only while the exchange is not frozen'
  for: [what, notes]
- id: 'fact-check'
  source: '0x45de249eea8f9cdb70943b17ccedeb42f5ba0175'
  file: 'src/components/VerifyFactChain.sol'
  line: 35
  has: 'isValid(fact)'
  says: 'a batch passes when every registered verifier says its fact is valid'
  for: [what, evidence-1]
- id: 'verifiers'
  call: '0x584725bb23e76da3567c0c80eadae892cf910a1b'
  fn: 'getRegisteredVerifiers()(address[])'
  is: ['0x267720bfd93700a1d8abae5a87b4f64155a35fc4']
  says: 'the one registered verifier is the adapter 0x267720bf'
  for: [what, evidence-1, evidence-2]
- id: 'adapter-fact'
  source: '0x267720bfd93700a1d8abae5a87b4f64155a35fc4'
  file: 'starkware/solidity/components/GpsFactRegistryAdapter.sol'
  line: 48
  has: 'gpsContract.isValid(keccak256(abi.encode(programHash, fact)));'
  says: 'the adapter accepts a fact only as proven for its program hash'
  for: [what, evidence-1, evidence-2]
- id: 'program-hash'
  call: '0x267720bfd93700a1d8abae5a87b4f64155a35fc4'
  fn: 'programHash()(uint256)'
  is: 770346231394331402493200980986217737662224545740427952627288191358999988146
  says: 'the adapter pins program hash 0x1b40021c...07b2'
  for: [what, evidence-2]
- id: 'program-published'
  ref: 'https://github.com/starkware-libs/stark-perpetual/blob/40f02826f783aa18a7401099c70afb29a8a8bbb1/src/services/perpetual/cairo/program_hash.json'
  says: 'StarkEx perpetual''s published program hash is the same value'
  for: [what, evidence-2]
- id: 'program-sig-1'
  ref: 'https://github.com/starkware-libs/stark-perpetual/blob/40f02826f783aa18a7401099c70afb29a8a8bbb1/src/services/perpetual/cairo/order/order.cairo#L144'
  says: 'that program checks the Stark-curve ECDSA signature of the user''s key on every signed order'
  for: [what, evidence-2, justification]
- id: 'program-sig-2'
  ref: 'https://github.com/starkware-libs/stark-perpetual/blob/40f02826f783aa18a7401099c70afb29a8a8bbb1/src/services/perpetual/cairo/transactions/transfer.cairo#L105'
  says: 'transfers go through that same signature check'
  for: [what, evidence-2]
- id: 'gps'
  call: '0x267720bfd93700a1d8abae5a87b4f64155a35fc4'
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
  source: '0x1bc9c618b7fa6b5efaad31dc801eb55c608b9310'
  file: 'src/interactions/Deposits.sol'
  line: 73
  has: 'uint256 starkKey,'
  says: 'a deposit''s log carries the depositor''s Stark key'
  for: [what, justification, notes]
- id: 'deposits-made'
  logs: '0x584725bb23e76da3567c0c80eadae892cf910a1b'
  topic: '0x06724742ccc8c330a39a641ef02a0b419bd09248360680bb38159b0a8c2635d6'
  from: 20382090
  to: 20382090
  min: 1
  says: 'users have deposited here, the first at block 20,382,090'
  for: [what, notes]
- id: 'not-frozen'
  call: '0x584725bb23e76da3567c0c80eadae892cf910a1b'
  fn: 'isFrozen()(bool)'
  is: false
  says: 'the exchange is not frozen'
  for: [what, evidence-3, notes]
- id: 'sequence'
  call: '0x584725bb23e76da3567c0c80eadae892cf910a1b'
  fn: 'getSequenceNumber()(uint256)'
  is: 3685
  says: 'its batch sequence number at the block'
  for: [evidence-3, notes]
- id: 'sequence-90d'
  call: '0x584725bb23e76da3567c0c80eadae892cf910a1b'
  fn: 'getSequenceNumber()(uint256)'
  at: 26075000
  is: 3685
  says: 'the same at block 26,075,000: no batch since'
  for: [evidence-3, notes]
- id: 'last-batch'
  tx: '0xef3ea767982a22224f52544f151827eeb7795b973d4fe0d061973dbead757385'
  to: '0x584725bb23e76da3567c0c80eadae892cf910a1b'
  ok: true
  says: 'its last accepted batch, from the operator, at block 22,374,035'
  for: [evidence-3, notes]
- id: 'operator'
  call: '0x584725bb23e76da3567c0c80eadae892cf910a1b'
  fn: 'isOperator(address)(bool)'
  args: ['0x2c60de84ee7f90f417c067c14e4b3a5ca3b2e604']
  is: true
  says: '0x2c60de84 is an operator at the block'
  for: [what, evidence-3, notes]
- id: 'operator-code'
  code: '0x2c60de84ee7f90f417c067c14e4b3a5ca3b2e604'
  is: 'empty'
  says: 'the operator is an account with no code'
  for: [what, notes]
- id: 'operator-signed'
  nonce: '0x2c60de84ee7f90f417c067c14e4b3a5ca3b2e604'
  min: 1
  says: 'it has sent transactions, so its public key is known'
  for: [what, notes]
- id: 'availability'
  call: '0x584725bb23e76da3567c0c80eadae892cf910a1b'
  fn: 'getRegisteredAvailabilityVerifiers()(address[])'
  is: ['0xeb134bdd701464b306eac73ae3e0cb92941c05f9']
  says: 'the data availability committee 0xeb134bdd must also sign a validium batch'
  for: [notes]
- id: 'availability-quorum'
  call: '0xeb134bdd701464b306eac73ae3e0cb92941c05f9'
  fn: 'signaturesRequired()(uint256)'
  is: 1
  says: 'it needs 1 signature'
  for: [notes]
- id: 'governor'
  call: '0x584725bb23e76da3567c0c80eadae892cf910a1b'
  fn: 'isUpgradeGovernor(address)(bool)'
  args: ['0x0e20f75cd9893a5724f24f6b565c011cec7ae118']
  is: true
  says: '0x0e20f75c can upgrade this proxy'
  for: [admin, upgradeable, justification, action, evidence-3]
- id: 'governor-code'
  code: '0x0e20f75cd9893a5724f24f6b565c011cec7ae118'
  is: 'empty'
  says: 'the governor is an account with no code'
  for: [justification, action, notes]
- id: 'governor-signed'
  nonce: '0x0e20f75cd9893a5724f24f6b565c011cec7ae118'
  min: 1
  says: 'it has sent transactions'
  for: [notes]
- id: 'upgrade-delay'
  call: '0x584725bb23e76da3567c0c80eadae892cf910a1b'
  fn: 'getUpgradeActivationDelay()(uint256)'
  is: 0
  says: 'an upgrade takes effect as soon as it is announced'
  for: [justification, evidence-3, notes]
- id: 'adapter-admin'
  call: '0x267720bfd93700a1d8abae5a87b4f64155a35fc4'
  fn: 'isAdmin(address)(bool)'
  args: ['0x0e20f75cd9893a5724f24f6b565c011cec7ae118']
  is: true
  says: 'the governor is also the adapter''s admin'
  for: [justification, action, notes]
- id: 'adapter-open'
  call: '0x267720bfd93700a1d8abae5a87b4f64155a35fc4'
  fn: 'isFinalized()(bool)'
  is: false
  says: 'the adapter is not finalized'
  for: [justification, notes]
- id: 'adapter-setter'
  source: '0x267720bfd93700a1d8abae5a87b4f64155a35fc4'
  file: 'starkware/solidity/components/FinalizableGpsFactAdapter.sol'
  line: 33
  has: 'function setProgramHash(uint256 newProgramHash) external notFinalized onlyAdmin {'
  says: 'so its admin can set another program hash'
  for: [justification, action, notes]
sources:
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: reported
reviews: []
related:
- proxy-584725bb-stark-key-link
---

## What happens

This StarkEx exchange moves balances only on a proof that its program ran, which checks each order's and transfer's Stark-key signature. A deposit publishes the user's key: with it and an operator's, a quantum attacker proves a transfer out of that vault. Not frozen; last batch at block 22,374,035.

## Evidence

- [updateState](https://etherscan.io/address/0x45de249eea8f9cdb70943b17ccedeb42f5ba0175#code) takes an operator's batch once its fact is proven for the program hash [the adapter](https://etherscan.io/address/0x267720bfd93700a1d8abae5a87b4f64155a35fc4#code) pins.
- That hash is [StarkEx perpetual's](https://github.com/starkware-libs/stark-perpetual/blob/40f02826f783aa18a7401099c70afb29a8a8bbb1/src/services/perpetual/cairo/program_hash.json), whose program checks the Stark-curve signature on [every signed order](https://github.com/starkware-libs/stark-perpetual/blob/40f02826f783aa18a7401099c70afb29a8a8bbb1/src/services/perpetual/cairo/order/order.cairo#L144) and [transfers](https://github.com/starkware-libs/stark-perpetual/blob/40f02826f783aa18a7401099c70afb29a8a8bbb1/src/services/perpetual/cairo/transactions/transfer.cairo#L105).
- The [exchange](https://etherscan.io/address/0x584725bb23e76da3567c0c80eadae892cf910a1b#code) is not frozen; its [last batch](https://etherscan.io/tx/0xef3ea767982a22224f52544f151827eeb7795b973d4fe0d061973dbead757385) came at block 22,374,035, and [its governor](https://etherscan.io/address/0x0e20f75cd9893a5724f24f6b565c011cec7ae118) can upgrade it with no delay.

## Reviewer notes

### Mechanism

updateState (src/perpetual/components/UpdatePerpetualState.sol line 78, in subcontract 0x45de249e) is notFrozen and onlyOperator. It computes the batch's state-transition fact and asks each registered verifier (VerifyFactChain line 35); the only one is the adapter 0x267720bf, which asks SHARP's registry 0x47312450 whether keccak256(programHash, fact) is registered (line 48). Its program hash equals the published hash of starkware-libs/stark-perpetual at 40f02826 (perpetual 3.2). That program verifies the Stark-curve ECDSA signature of the user's key on every signed transaction (every signed order, transfers), so a vault moves only on its owner's signature. A deposit's log publishes the depositor's Stark key (Deposits line 73). A quantum attacker derives a user's Stark key, signs a transfer of that vault to itself, runs the prover and registers the fact (verifyProofAndRegister takes no role, lines 84-90), then sends updateState with an operator's key (0x2c60de84, a plain account that has signed). The data availability committee 0xeb134bdd (1 signature, ECDSA) must also sign a validium batch, so its keys are forged too; in rollup mode it is not asked. The proof is honest, so replacing the STARK verifier changes nothing. The withdrawal then pays the attacker's linked address.

Fix: the governor 0x0e20f75c, a plain account presumed live, can upgrade the proxy with no activation delay to a program whose signed transactions use post-quantum keys, or, as the adapter's admin, set another program hash; users must then move to new keys, and the governor's own key is forgeable too, so it should move to a post-quantum account. That is an upgrade plus users migrating: MEDIUM.

### Checks

- eth_getCode at block 26,721,100: 6,984 bytes
- Sourcify for 0x584725bb23e76da3567c0c80eadae892cf910a1b: verified, name Proxy
- isFrozen() false; getSequenceNumber() 3,685 at block 26,721,100 and at block 26,075,000.
- Last successful updateState: block 22,374,035, sent by 0x2c60de84, which isOperator() names at the block.
- Governor 0x0e20f75c: isUpgradeGovernor() true, no code; getUpgradeActivationDelay() 0.
- Program hashes of every commit of starkex-for-spot-trading and stark-perpetual were listed; this one matches the commit named above.
- value at block 26,721,100: $4,455, what the proxy holds (users' deposits).
- The proxy's own Stark-key registration is a separate issue on its PQ-24 card; the committee has its own card where one is filed.

### History

- 2026-12-27: scaffolded by tools/new_finding.py at block 26721100; judgment written for issue #5819.
