---
id: proxy-b9c81a39-proof-signatures
format: 2
title: "A quantum attacker can move StarkEx users' funds by forging their Stark keys"
status: confirmed
severity: MEDIUM
justification: "Deposits publish users' Stark keys; a forged transfer proves honestly, and only an upgrade with new user keys fixes it."
category: quantum-exposure
pattern: PQ-27
study:
as_of: 2026-12-27
block: 26721100
contract:
  address: "0xb9c81a3963be0da23bbc9bc82a14e1f3fe487a0d"
  name: "Proxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb9c81a3963be0da23bbc9bc82a14e1f3fe487a0d#code
  proxy_of: "0x8c43c9bec15d82d153c52518030e0a9590abd35d"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x0e20f75cd9893a5724f24f6b565c011cec7ae118"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade to a program whose orders and transfers use post-quantum keys, have users move to them, and move the governor to such an account."
evidence_level: source
checks:
- id: 'implementation'
  call: '0xb9c81a3963be0da23bbc9bc82a14e1f3fe487a0d'
  fn: 'implementation()(address)'
  is: '0x8c43c9bec15d82d153c52518030e0a9590abd35d'
  says: 'the proxy runs the implementation 0x8c43c9be'
  for: [proxy_of, notes]
- id: 'state-subcontract'
  call: '0xb9c81a3963be0da23bbc9bc82a14e1f3fe487a0d'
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
  call: '0xb9c81a3963be0da23bbc9bc82a14e1f3fe487a0d'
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
- id: 'not-frozen'
  call: '0xb9c81a3963be0da23bbc9bc82a14e1f3fe487a0d'
  fn: 'isFrozen()(bool)'
  is: false
  says: 'the exchange is not frozen'
  for: [what, evidence-3, notes]
- id: 'sequence'
  call: '0xb9c81a3963be0da23bbc9bc82a14e1f3fe487a0d'
  fn: 'getSequenceNumber()(uint256)'
  is: 115792089237316195423570985008687907853269984665640564039457584007913129639935
  says: 'its batch sequence number at the block'
  for: [evidence-3, notes]
- id: 'sequence-90d'
  call: '0xb9c81a3963be0da23bbc9bc82a14e1f3fe487a0d'
  fn: 'getSequenceNumber()(uint256)'
  at: 26075000
  is: 115792089237316195423570985008687907853269984665640564039457584007913129639935
  says: 'the same at block 26,075,000: no batch since'
  for: [evidence-3, notes]
- id: 'operator'
  call: '0xb9c81a3963be0da23bbc9bc82a14e1f3fe487a0d'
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
  call: '0xb9c81a3963be0da23bbc9bc82a14e1f3fe487a0d'
  fn: 'getRegisteredAvailabilityVerifiers()(address[])'
  is: []
  says: 'no data availability committee is registered'
  for: [notes]
- id: 'governor'
  call: '0xb9c81a3963be0da23bbc9bc82a14e1f3fe487a0d'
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
  call: '0xb9c81a3963be0da23bbc9bc82a14e1f3fe487a0d'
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
- id: sharp-target
  call: "0x47312450b3ac8b5b8e247a6bb6d523e7605bdb60"
  fn: callProxyImplementation()(address)
  is: "0x91c57b64738b80f4494d83b485ad3f9c0f95e2a3"
  says: "the registry passes its calls to the verifier 0x91c57b64"
  for: [notes]
- id: upgrade-runs
  call: "0x0e20f75cd9893a5724f24f6b565c011cec7ae118"
  data: "0x000000000000000000000000b9c81a3963be0da23bbc9bc82a14e1f3fe487a0d00000000000000000000000000000000000000000000000000000000000000845e3a97e70000000000000000000000005e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000847147855d0000000000000000000000005e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000045c60da1b"
  from: "0x1111111111111111111111111111111111111111"
  override:
    "0x0e20f75cd9893a5724f24f6b565c011cec7ae118":
      code: "0x60205b36811015602d57803580826020016000376020600082600060006000355af115603357016020016002565b60206000f35b3d600060003e3d6000fd"
    "0x5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e":
      code: "0x60206000f3"
  is: "0x0000000000000000000000005e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e"
  says: "run from the governor, addImplementation and upgradeTo switch the proxy to a stub in one call"
  for: [upgradeable, justification, action, evidence-3, notes]
- id: upgrade-refused
  call: "0x7777777777777777777777777777777777777777"
  data: "0x000000000000000000000000b9c81a3963be0da23bbc9bc82a14e1f3fe487a0d00000000000000000000000000000000000000000000000000000000000000845e3a97e70000000000000000000000005e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000847147855d0000000000000000000000005e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000045c60da1b"
  from: "0x1111111111111111111111111111111111111111"
  override:
    "0x7777777777777777777777777777777777777777":
      code: "0x60205b36811015602d57803580826020016000376020600082600060006000355af115603357016020016002565b60206000f35b3d600060003e3d6000fd"
    "0x5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e":
      code: "0x60206000f3"
  reverts_with: "ONLY_UPGRADE_GOVERNOR"
  says: "the same calls from another account are refused"
  for: [notes]
- id: upgrade-sent
  tx: "0xcae8fa8149b0175f357628b8ebdda35d5dcbf68c32e554fefd624f9a1431cda9"
  to: "0xb9c81a3963be0da23bbc9bc82a14e1f3fe487a0d"
  ok: true
  says: "the governor itself sent the upgrade of block 20,082,559"
  for: [notes]
- id: not-configured
  call: "0xb9c81a3963be0da23bbc9bc82a14e1f3fe487a0d"
  data: "0x538f9406000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000003e0000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008052ddcbdd431a044cf838a71d194248640210b316d7b1a568997ecad9dec9626000000000000000000000000000000000000000000000000000000000000004007ced9b79b31453a1d939ac7fc159188f369ee677d20385864c767fc391fa61b000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008052ddcbdd431a044cf838a71d194248640210b316d7b1a568997ecad9dec9626000000000000000000000000000000000000000000000000000000000000004007ced9b79b31453a1d939ac7fc159188f369ee677d20385864c767fc391fa61b0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b30e9c70000000000000000000000000000000000000000000000000000000000079fbe0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x2c60de84ee7f90f417c067c14e4b3a5ca3b2e604"
  reverts_with: "GLOBAL_CONFIGURATION_NOT_SET"
  says: "an operator's batch is refused: no configuration is set"
  for: [what, evidence-3, notes]
- id: configurable
  call: "0x0e20f75cd9893a5724f24f6b565c011cec7ae118"
  data: "0x000000000000000000000000b9c81a3963be0da23bbc9bc82a14e1f3fe487a0d00000000000000000000000000000000000000000000000000000000000000249f8a50440000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002480f235b000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000004adac3e15"
  from: "0x1111111111111111111111111111111111111111"
  override:
    "0x0e20f75cd9893a5724f24f6b565c011cec7ae118":
      code: "0x60205b36811015602d57803580826020016000376020600082600060006000355af115603357016020016002565b60206000f35b3d600060003e3d6000fd"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "run from the governor, a configuration is registered and applied in one call"
  for: [what, evidence-3, notes]
sources:
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Program hash equals the published one; the governor's upgrade runs in simulation; batches are refused only until that governor sets a configuration, which also runs. MEDIUM holds."
  claims: "2067fa8c621a40eabe3e57923866a4398460b00c3ed0c1828602a5c25118afd7"
related:
- proxy-b9c81a39-stark-key-link
---

## What happens

This StarkEx exchange moves balances only on a proof that its program ran, which checks each transfer's Stark-key signature. Deposits publish users' keys: with one, and the operator's, a quantum attacker proves a transfer out of that vault. It takes no batch until its governor configures it.

## Evidence

- [updateState](https://etherscan.io/address/0x45de249eea8f9cdb70943b17ccedeb42f5ba0175#code) takes an operator's batch once its fact is proven for the program hash [the adapter](https://etherscan.io/address/0x267720bfd93700a1d8abae5a87b4f64155a35fc4#code) pins.
- That hash is [StarkEx perpetual's](https://github.com/starkware-libs/stark-perpetual/blob/40f02826f783aa18a7401099c70afb29a8a8bbb1/src/services/perpetual/cairo/program_hash.json), whose program checks the Stark-curve signature on [every signed order](https://github.com/starkware-libs/stark-perpetual/blob/40f02826f783aa18a7401099c70afb29a8a8bbb1/src/services/perpetual/cairo/order/order.cairo#L144) and [transfers](https://github.com/starkware-libs/stark-perpetual/blob/40f02826f783aa18a7401099c70afb29a8a8bbb1/src/services/perpetual/cairo/transactions/transfer.cairo#L105).
- The [exchange](https://etherscan.io/address/0xb9c81a3963be0da23bbc9bc82a14e1f3fe487a0d#code) is not frozen but has no configuration, so it refuses every batch; [its governor](https://etherscan.io/address/0x0e20f75cd9893a5724f24f6b565c011cec7ae118) can set one, and can upgrade it with no delay.

## Reviewer notes

### Mechanism

updateState (src/perpetual/components/UpdatePerpetualState.sol line 78, in subcontract 0x45de249e) is notFrozen and onlyOperator. It computes the batch's state-transition fact and asks each registered verifier (VerifyFactChain line 35); the only one is the adapter 0x267720bf, which asks SHARP's registry 0x47312450 whether keccak256(programHash, fact) is registered (line 48). Its program hash equals the published hash of starkware-libs/stark-perpetual at 40f02826 (perpetual 3.2). That program verifies the Stark-curve ECDSA signature of the user's key on every signed transaction (every signed order, transfers), so a vault moves only on its owner's signature. A deposit's log publishes the depositor's Stark key (Deposits line 73). A quantum attacker derives a user's Stark key, signs a transfer of that vault to itself, runs the prover and registers the fact (verifyProofAndRegister takes no role, lines 84-90), then sends updateState with an operator's key (0x2c60de84, a plain account that has signed). No data availability committee is registered, so only rollup-mode batches pass. The proof is honest, so replacing the STARK verifier changes nothing. The withdrawal then pays the attacker's linked address.

Fix: the governor 0x0e20f75c, a plain account which sent the upgrade of block 20,082,559, can upgrade the proxy with no activation delay to a program whose signed transactions use post-quantum keys, or, as the adapter's admin, set another program hash; users must then move to new keys, and the governor's own key is forgeable too, so it should move to a post-quantum account. That is an upgrade plus users migrating: MEDIUM.

### Checks

- eth_getCode at block 26,721,100: 6,984 bytes
- Sourcify for 0xb9c81a3963be0da23bbc9bc82a14e1f3fe487a0d: verified, name Proxy
- isFrozen() false; getSequenceNumber() 2^256-1 at block 26,721,100 and at block 26,075,000.
- No updateState from it has succeeded (transaction index, blocks 12,000,000 to 26,721,100); operator 0x2c60de84 was registered in its setup.
- Program hash: compared with those of every commit of starkex-for-spot-trading and stark-perpetual.
- value at block 26,721,100: $0, what the proxy holds (users' deposits).
- The proxy's own Stark-key registration is a separate issue on its PQ-24 card; the committee has its own card where one is filed.
- Upgrade run: the governor adds and switches to a stub in one call; another account is refused (ONLY_UPGRADE_GOVERNOR).
- Batch run: refused, GLOBAL_CONFIGURATION_NOT_SET. The governor can register and apply a configuration in one call, so the path is unconfigured, not closed.

### History

- 2026-12-27: scaffolded by tools/new_finding.py at block 26721100; judgment written for issue #5819.
- 2026-12-27: read again and confirmed for #5843; both runs and the off-chain vault data added.
