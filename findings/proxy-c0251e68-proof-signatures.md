---
id: proxy-c0251e68-proof-signatures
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
  address: "0xc0251e680269d602e0524591ad3f644ff4ba491a"
  name: "Proxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc0251e680269d602e0524591ad3f644ff4ba491a#code
  proxy_of: "0xdf2f24751f7e84ccdcd39e7b49904fab0fb0f583"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xe031a6fbbdd721b4232847962c4989aba01c81d7"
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
  call: '0xc0251e680269d602e0524591ad3f644ff4ba491a'
  fn: 'implementation()(address)'
  is: '0xdf2f24751f7e84ccdcd39e7b49904fab0fb0f583'
  says: 'the proxy runs the implementation 0xdf2f2475'
  for: [proxy_of, notes]
- id: 'state-subcontract'
  call: '0xc0251e680269d602e0524591ad3f644ff4ba491a'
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
  call: '0xc0251e680269d602e0524591ad3f644ff4ba491a'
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
- id: 'not-frozen'
  call: '0xc0251e680269d602e0524591ad3f644ff4ba491a'
  fn: 'isFrozen()(bool)'
  is: false
  says: 'the exchange is not frozen'
  for: [what, evidence-3, notes]
- id: 'sequence'
  call: '0xc0251e680269d602e0524591ad3f644ff4ba491a'
  fn: 'getSequenceNumber()(uint256)'
  is: 30
  says: 'its batch sequence number at the block'
  for: [evidence-3, notes]
- id: 'sequence-90d'
  call: '0xc0251e680269d602e0524591ad3f644ff4ba491a'
  fn: 'getSequenceNumber()(uint256)'
  at: 26075000
  is: 30
  says: 'the same at block 26,075,000: no batch since'
  for: [evidence-3, notes]
- id: 'last-batch'
  tx: '0x757ff833b40ddc70ed422efa913f22ae13f63f031119d9c44220caed18e31260'
  to: '0xc0251e680269d602e0524591ad3f644ff4ba491a'
  ok: true
  says: 'its last accepted batch, from the operator, at block 15,576,100'
  for: [evidence-3, notes]
- id: 'operator'
  call: '0xc0251e680269d602e0524591ad3f644ff4ba491a'
  fn: 'isOperator(address)(bool)'
  args: ['0x16de31da39d6d485bcfe8df9c807cdf272380f25']
  is: true
  says: '0x16de31da is an operator at the block'
  for: [what, evidence-3, notes]
- id: 'operator-code'
  code: '0x16de31da39d6d485bcfe8df9c807cdf272380f25'
  is: 'empty'
  says: 'the operator is an account with no code'
  for: [what, notes]
- id: 'operator-signed'
  nonce: '0x16de31da39d6d485bcfe8df9c807cdf272380f25'
  min: 1
  says: 'it has sent transactions, so its public key is known'
  for: [what, notes]
- id: 'availability'
  call: '0xc0251e680269d602e0524591ad3f644ff4ba491a'
  fn: 'getRegisteredAvailabilityVerifiers()(address[])'
  is: ['0x89472921f016bf024aab1696a3c0d2dc2f7a32c0']
  says: 'the data availability committee 0x89472921 must also sign a validium batch'
  for: [notes]
- id: 'availability-quorum'
  call: '0x89472921f016bf024aab1696a3c0d2dc2f7a32c0'
  fn: 'signaturesRequired()(uint256)'
  is: 2
  says: 'it needs 2 signatures'
  for: [notes]
- id: 'governor'
  call: '0xc0251e680269d602e0524591ad3f644ff4ba491a'
  fn: 'proxyIsGovernor(address)(bool)'
  args: ['0xe031a6fbbdd721b4232847962c4989aba01c81d7']
  is: true
  says: '0xe031a6fb can upgrade this proxy'
  for: [admin, upgradeable, justification, action, evidence-3]
- id: 'governor-code'
  code: '0xe031a6fbbdd721b4232847962c4989aba01c81d7'
  is: 'empty'
  says: 'the governor is an account with no code'
  for: [justification, action, notes]
- id: 'governor-signed'
  nonce: '0xe031a6fbbdd721b4232847962c4989aba01c81d7'
  min: 1
  says: 'it has sent transactions'
  for: [notes]
- id: 'upgrade-delay'
  call: '0xc0251e680269d602e0524591ad3f644ff4ba491a'
  fn: 'getUpgradeActivationDelay()(uint256)'
  is: 0
  says: 'an upgrade takes effect as soon as it is announced'
  for: [justification, evidence-3, notes]
- id: sharp-target
  call: "0x47312450b3ac8b5b8e247a6bb6d523e7605bdb60"
  fn: callProxyImplementation()(address)
  is: "0x91c57b64738b80f4494d83b485ad3f9c0f95e2a3"
  says: "the registry passes its calls to the verifier 0x91c57b64"
  for: [notes]
- id: upgrade-runs
  call: "0xe031a6fbbdd721b4232847962c4989aba01c81d7"
  data: "0x000000000000000000000000c0251e680269d602e0524591ad3f644ff4ba491a00000000000000000000000000000000000000000000000000000000000000845e3a97e70000000000000000000000005e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000847147855d0000000000000000000000005e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000045c60da1b"
  from: "0x1111111111111111111111111111111111111111"
  override:
    "0xe031a6fbbdd721b4232847962c4989aba01c81d7":
      code: "0x60205b36811015602d57803580826020016000376020600082600060006000355af115603357016020016002565b60206000f35b3d600060003e3d6000fd"
    "0x5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e":
      code: "0x60206000f3"
  is: "0x0000000000000000000000005e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e"
  says: "run from the governor, addImplementation and upgradeTo switch the proxy to a stub in one call"
  for: [upgradeable, justification, action, evidence-3, notes]
- id: upgrade-refused
  call: "0x7777777777777777777777777777777777777777"
  data: "0x000000000000000000000000c0251e680269d602e0524591ad3f644ff4ba491a00000000000000000000000000000000000000000000000000000000000000845e3a97e70000000000000000000000005e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000847147855d0000000000000000000000005e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000045c60da1b"
  from: "0x1111111111111111111111111111111111111111"
  override:
    "0x7777777777777777777777777777777777777777":
      code: "0x60205b36811015602d57803580826020016000376020600082600060006000355af115603357016020016002565b60206000f35b3d600060003e3d6000fd"
    "0x5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e5e":
      code: "0x60206000f3"
  reverts_with: "ONLY_GOVERNANCE"
  says: "the same calls from another account are refused"
  for: [notes]
- id: upgrade-sent
  tx: "0x9f2df47e301c30f8a12afb5a8f03dcd9144da6c9e2485c74c2cfafcb9186ac69"
  to: "0xc0251e680269d602e0524591ad3f644ff4ba491a"
  ok: true
  says: "the governor itself sent the upgrade of block 15,453,488"
  for: [notes]
- id: batch-needs-proof
  call: "0xc0251e680269d602e0524591ad3f644ff4ba491a"
  data: "0x538f94060000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000028000000000000000000000000000000000000000000000000000000000000000110000000000000000000000000000000000000000000000000000000000000001014b8795cefdef3e811f1743e9303d41b10f2edb36ac71407e1a4c5dcc0324d7014b8795cefdef3e811f1743e9303d41b10f2edb36ac71407e1a4c5dcc0324d70075364111a7a336756626d19fc8ec8df6328a5e63681c68ffaa312f6bf98c5c0075364111a7a336756626d19fc8ec8df6328a5e63681c68ffaa312f6bf98c5c073cf3a0333bf5532d68e2bfce764de43b0dab4ca45240eaac90b37ae8f70f8c073cf3a0333bf5532d68e2bfce764de43b0dab4ca45240eaac90b37ae8f70f8c0000000000000000000000000000000000000000000000000000000000079fbe000000000000000000000000000000000000000000000000000000000000001f000000000000000000000000000000000000000000000000000000000000001f00000000000000000000000000000000000000000000000000000000000000fb0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001f000000000000000000000000000000000000000000000000000000000000001e"
  from: "0x16de31da39d6d485bcfe8df9c807cdf272380f25"
  reverts_with: "NO_STATE_TRANSITION_PROOF"
  says: "an empty batch from the operator stops only at the missing proof"
  for: [what, evidence-3, notes]
- id: batch-runs
  call: "0xc0251e680269d602e0524591ad3f644ff4ba491a"
  data: "0x538f94060000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000028000000000000000000000000000000000000000000000000000000000000000110000000000000000000000000000000000000000000000000000000000000001014b8795cefdef3e811f1743e9303d41b10f2edb36ac71407e1a4c5dcc0324d7014b8795cefdef3e811f1743e9303d41b10f2edb36ac71407e1a4c5dcc0324d70075364111a7a336756626d19fc8ec8df6328a5e63681c68ffaa312f6bf98c5c0075364111a7a336756626d19fc8ec8df6328a5e63681c68ffaa312f6bf98c5c073cf3a0333bf5532d68e2bfce764de43b0dab4ca45240eaac90b37ae8f70f8c073cf3a0333bf5532d68e2bfce764de43b0dab4ca45240eaac90b37ae8f70f8c0000000000000000000000000000000000000000000000000000000000079fbe000000000000000000000000000000000000000000000000000000000000001f000000000000000000000000000000000000000000000000000000000000001f00000000000000000000000000000000000000000000000000000000000000fb0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001f000000000000000000000000000000000000000000000000000000000000001e"
  from: "0x16de31da39d6d485bcfe8df9c807cdf272380f25"
  override:
    "0x5339ab7557b3152b91a57d10b0caf5da88db5143":
      code: "0x600160005260206000f3"
    "0x89472921f016bf024aab1696a3c0d2dc2f7a32c0":
      code: "0x600160005260206000f3"
  is: "0x"
  says: "with the proof's and the committee's facts taken as given, the same batch is accepted"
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
  note: "tools/verify_card.py, another model, from --prepare: Program hash equals the published one; the governor's upgrade runs in simulation; an empty batch from the operator stops only at the proof, so the path is not closed. MEDIUM holds."
  claims: "9f0d14d3a663181e94068d75a8d1262f0f07af2531ce435b2007b282fff90370"
related:
- proxy-c0251e68-stark-key-link
---

## What happens

This StarkEx exchange moves balances only on a proof that its program ran, which checks each transfer's Stark-key signature. Deposits publish users' keys: with one, and the operator's and committee's, a quantum attacker proves a transfer out of that vault. Dormant since block 15,576,100, not closed.

## Evidence

- [updateState](https://etherscan.io/address/0x67e198743bc19fa4757720edd0e769f8291e1f1d#code) takes an operator's batch once its fact is proven for the program hash [the adapter](https://etherscan.io/address/0x5339ab7557b3152b91a57d10b0caf5da88db5143#code) pins.
- That hash is [StarkEx v4.5 spot's](https://github.com/starkware-libs/starkex-for-spot-trading/blob/607f0b4ce507e1d95cd018d206a2797f6ba4aab4/src/starkware/cairo/dex/program_hash.json), whose program checks the Stark-curve signature on [limit orders](https://github.com/starkware-libs/starkex-for-spot-trading/blob/607f0b4ce507e1d95cd018d206a2797f6ba4aab4/src/starkware/cairo/dex/execute_limit_order.cairo#L178) and [transfers](https://github.com/starkware-libs/starkex-for-spot-trading/blob/607f0b4ce507e1d95cd018d206a2797f6ba4aab4/src/starkware/cairo/dex/execute_transfer.cairo#L224).
- The [exchange](https://etherscan.io/address/0xc0251e680269d602e0524591ad3f644ff4ba491a#code) takes no more than a new proven batch from its operator; its [last batch](https://etherscan.io/tx/0x757ff833b40ddc70ed422efa913f22ae13f63f031119d9c44220caed18e31260) came at block 15,576,100; [its governor](https://etherscan.io/address/0xe031a6fbbdd721b4232847962c4989aba01c81d7) can upgrade it with no delay.

## Reviewer notes

### Mechanism

updateState (UpdateState.sol line 124, in subcontract 0x67e19874) is notFrozen and onlyOperator. It computes the batch's state-transition fact and asks each registered verifier (VerifyFactChain line 35); the only one is the adapter 0x5339ab75, which asks SHARP's registry 0x47312450 whether keccak256(programHash, fact) is registered (line 48). Its program hash equals the published hash of starkware-libs/starkex-for-spot-trading at 607f0b4c (StarkEx v4.5). That program verifies the Stark-curve ECDSA signature of the user's key on every signed transaction (limit orders, transfers), so a vault moves only on its owner's signature. A deposit's log publishes the depositor's Stark key (Deposits line 73). A quantum attacker derives a user's Stark key, signs a transfer of that vault to itself, runs the prover and registers the fact (verifyProofAndRegister takes no role, lines 84-90), then sends updateState with an operator's key (0x16de31da, a plain account that has signed). The data availability committee 0x89472921 (2 signatures, ECDSA) must also sign a validium batch, so its keys are forged too, and the attacker needs the vault tree, which is kept off chain. The proof is honest, so replacing the STARK verifier changes nothing. The withdrawal then pays the attacker's linked address.

Fix: the governor 0xe031a6fb, a plain account which sent the upgrade of block 15,453,488, can upgrade the proxy with no activation delay to a program whose signed transactions use post-quantum keys; users must then move to new keys, and the governor's own key is forgeable too, so it should move to a post-quantum account. That is an upgrade plus users migrating: MEDIUM.

### Checks

- eth_getCode at block 26,721,100: 6,089 bytes
- Sourcify for 0xc0251e680269d602e0524591ad3f644ff4ba491a: verified, name Proxy
- isFrozen() false; getSequenceNumber() 30 at block 26,721,100 and at block 26,075,000.
- Last successful updateState: block 15,576,100, sent by 0x16de31da, which isOperator() names at the block.
- Program hash: compared with those of every commit of starkex-for-spot-trading and stark-perpetual.
- value at block 26,721,100: $0, what the proxy holds (users' deposits).
- The proxy's own Stark-key registration is a separate issue on its PQ-24 card; the committee has its own card where one is filed.
- Upgrade run: the governor adds and switches to a stub in one call; another account is refused (ONLY_GOVERNANCE).
- Batch run: an empty batch from the operator stops at NO_STATE_TRANSITION_PROOF; with the proof's and the committee's facts taken as given it is accepted. So the path is dormant, not closed.

### History

- 2026-12-27: scaffolded by tools/new_finding.py at block 26721100; judgment written for issue #5819.
- 2026-12-27: read again and confirmed for #5843; both runs and the off-chain vault data added.
