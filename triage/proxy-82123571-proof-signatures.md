---
id: proxy-82123571-proof-signatures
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
  address: "0x82123571c8a5e0910280c066bc634c4945ffcbc8"
  name: "Proxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x82123571c8a5e0910280c066bc634c4945ffcbc8#code
  proxy_of: "0x4edd62189732e9ff476aba880b48c29432a7ac9b"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x1e153596bceb29c6eae88ddb290ebecc3fe9735e"
value:
  usd: 922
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
  call: '0x82123571c8a5e0910280c066bc634c4945ffcbc8'
  fn: 'implementation()(address)'
  is: '0x4edd62189732e9ff476aba880b48c29432a7ac9b'
  says: 'the proxy runs the implementation 0x4edd6218'
  for: [proxy_of, notes]
- id: 'state-subcontract'
  logs: '0x82123571c8a5e0910280c066bc634c4945ffcbc8'
  topic: '0x723a7080d63c133cf338e44e00705cc1b7b2bde7e88d6218a8d62710a329ce1b'
  from: 14652611
  to: 14652611
  has: '1c3a4eff75a287fe6249cab49606fa25659929a2'
  says: 'the implementation was added with 0x1c3a4eff, a StarkExState subcontract, in its initializer'
  for: [what, evidence-1, notes]
- id: 'update-operator'
  source: '0x1c3a4eff75a287fe6249cab49606fa25659929a2'
  file: 'UpdateState.sol'
  lines: [123, 127]
  has: 'onlyOperator'
  says: 'updateState takes a batch only from an operator'
  for: [what, evidence-1, notes]
- id: 'update-not-frozen'
  source: '0x1c3a4eff75a287fe6249cab49606fa25659929a2'
  file: 'UpdateState.sol'
  line: 126
  has: 'notFrozen'
  says: 'and only while the exchange is not frozen'
  for: [what, notes]
- id: 'fact-check'
  source: '0x1c3a4eff75a287fe6249cab49606fa25659929a2'
  file: 'VerifyFactChain.sol'
  line: 35
  has: 'isValid(fact)'
  says: 'a batch passes when every registered verifier says its fact is valid'
  for: [what, evidence-1]
- id: 'verifiers'
  call: '0x82123571c8a5e0910280c066bc634c4945ffcbc8'
  fn: 'getRegisteredVerifiers()(address[])'
  is: ['0x6e3abce72a3cd5edc05e59283c733fd4bf8b3bae']
  says: 'the one registered verifier is the adapter 0x6e3abce7'
  for: [what, evidence-1, evidence-2]
- id: 'adapter-fact'
  source: '0x6e3abce72a3cd5edc05e59283c733fd4bf8b3bae'
  file: 'GpsFactRegistryAdapter.sol'
  line: 48
  has: 'gpsContract.isValid(keccak256(abi.encode(programHash, fact)));'
  says: 'the adapter accepts a fact only as proven for its program hash'
  for: [what, evidence-1, evidence-2]
- id: 'program-hash'
  call: '0x6e3abce72a3cd5edc05e59283c733fd4bf8b3bae'
  fn: 'programHash()(uint256)'
  is: 3485280386001712778192330279103973322645241679001461923469191557000342180556
  says: 'the adapter pins program hash 0x7b4994a7...92cc'
  for: [what, evidence-2]
- id: 'program-published'
  ref: 'https://github.com/starkware-libs/starkex-for-spot-trading/blob/bf49fb5a7411b71bf7b24ebcb13cd1b2282bfb48/src/starkware/cairo/dex/program_hash.json'
  says: 'StarkEx v3.0 update 1 spot''s published program hash is the same value'
  for: [what, evidence-2]
- id: 'program-sig-1'
  ref: 'https://github.com/starkware-libs/starkex-for-spot-trading/blob/bf49fb5a7411b71bf7b24ebcb13cd1b2282bfb48/src/starkware/cairo/dex/execute_limit_order.cairo#L146'
  says: 'that program checks the Stark-curve ECDSA signature of the user''s key on limit orders'
  for: [what, evidence-2, justification]
- id: 'program-sig-2'
  ref: 'https://github.com/starkware-libs/starkex-for-spot-trading/blob/bf49fb5a7411b71bf7b24ebcb13cd1b2282bfb48/src/starkware/cairo/dex/execute_transfer.cairo#L198'
  says: 'and on transfers'
  for: [what, evidence-2]
- id: 'gps'
  call: '0x6e3abce72a3cd5edc05e59283c733fd4bf8b3bae'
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
  source: '0x8536850750956c2feebecab786d82271a5467687'
  file: 'Deposits.sol'
  line: 73
  has: 'uint256 starkKey,'
  says: 'a deposit''s log carries the depositor''s Stark key'
  for: [what, justification, notes]
- id: 'deposits-made'
  logs: '0x82123571c8a5e0910280c066bc634c4945ffcbc8'
  topic: '0x06724742ccc8c330a39a641ef02a0b419bd09248360680bb38159b0a8c2635d6'
  from: 14339834
  to: 14339834
  min: 1
  says: 'users have deposited here, the first at block 14,339,834'
  for: [what, notes]
- id: 'not-frozen'
  call: '0x82123571c8a5e0910280c066bc634c4945ffcbc8'
  fn: 'isFrozen()(bool)'
  is: false
  says: 'the exchange is not frozen'
  for: [what, evidence-3, notes]
- id: 'sequence'
  call: '0x82123571c8a5e0910280c066bc634c4945ffcbc8'
  fn: 'getSequenceNumber()(uint256)'
  is: 114
  says: 'its batch sequence number at the block'
  for: [evidence-3, notes]
- id: 'sequence-90d'
  call: '0x82123571c8a5e0910280c066bc634c4945ffcbc8'
  fn: 'getSequenceNumber()(uint256)'
  at: 26075000
  is: 114
  says: 'the same at block 26,075,000: no batch since'
  for: [evidence-3, notes]
- id: 'last-batch'
  tx: '0x785bafacb7bb38661d81e4ef7069dc20768bc9ddca511bfe875686809a91d857'
  to: '0x82123571c8a5e0910280c066bc634c4945ffcbc8'
  ok: true
  says: 'its last accepted batch, from the operator, at block 16,093,163'
  for: [evidence-3, notes]
- id: 'operator'
  call: '0x82123571c8a5e0910280c066bc634c4945ffcbc8'
  fn: 'isOperator(address)(bool)'
  args: ['0x85a732d8e21f1890bdea4edddcf4dd0e70a31ea5']
  is: true
  says: '0x85a732d8 is an operator at the block'
  for: [what, evidence-3, notes]
- id: 'operator-code'
  code: '0x85a732d8e21f1890bdea4edddcf4dd0e70a31ea5'
  is: 'empty'
  says: 'the operator is an account with no code'
  for: [what, notes]
- id: 'operator-signed'
  nonce: '0x85a732d8e21f1890bdea4edddcf4dd0e70a31ea5'
  min: 1
  says: 'it has sent transactions, so its public key is known'
  for: [what, notes]
- id: 'availability'
  call: '0x82123571c8a5e0910280c066bc634c4945ffcbc8'
  fn: 'getRegisteredAvailabilityVerifiers()(address[])'
  is: ['0xf000a3b10e1920adc6e7d829828e3357fc5128a9']
  says: 'the data availability committee 0xf000a3b1 must also sign a validium batch'
  for: [notes]
- id: 'availability-quorum'
  call: '0xf000a3b10e1920adc6e7d829828e3357fc5128a9'
  fn: 'signaturesRequired()(uint256)'
  is: 3
  says: 'it needs 3 signatures'
  for: [notes]
- id: 'governor'
  call: '0x82123571c8a5e0910280c066bc634c4945ffcbc8'
  fn: 'proxyIsGovernor(address)(bool)'
  args: ['0x1e153596bceb29c6eae88ddb290ebecc3fe9735e']
  is: true
  says: '0x1e153596 can upgrade this proxy'
  for: [admin, upgradeable, justification, action, evidence-3]
- id: 'governor-code'
  code: '0x1e153596bceb29c6eae88ddb290ebecc3fe9735e'
  is: 'empty'
  says: 'the governor is an account with no code'
  for: [justification, action, notes]
- id: 'governor-signed'
  nonce: '0x1e153596bceb29c6eae88ddb290ebecc3fe9735e'
  min: 1
  says: 'it has sent transactions'
  for: [notes]
- id: 'upgrade-delay'
  call: '0x82123571c8a5e0910280c066bc634c4945ffcbc8'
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
- proxy-82123571-stark-key-link
- committee-f000a3b1-signer-quorum
---

## What happens

This StarkEx exchange moves balances only on a proof that its program ran, which checks each order's and transfer's Stark-key signature. A deposit publishes the user's key: with it and an operator's, a quantum attacker proves a transfer out of that vault. Not frozen; last batch at block 16,093,163.

## Evidence

- [updateState](https://etherscan.io/address/0x1c3a4eff75a287fe6249cab49606fa25659929a2#code) takes an operator's batch once its fact is proven for the program hash [the adapter](https://etherscan.io/address/0x6e3abce72a3cd5edc05e59283c733fd4bf8b3bae#code) pins.
- That hash is [StarkEx v3.0 update 1 spot's](https://github.com/starkware-libs/starkex-for-spot-trading/blob/bf49fb5a7411b71bf7b24ebcb13cd1b2282bfb48/src/starkware/cairo/dex/program_hash.json), whose program checks the Stark-curve signature on [limit orders](https://github.com/starkware-libs/starkex-for-spot-trading/blob/bf49fb5a7411b71bf7b24ebcb13cd1b2282bfb48/src/starkware/cairo/dex/execute_limit_order.cairo#L146) and [transfers](https://github.com/starkware-libs/starkex-for-spot-trading/blob/bf49fb5a7411b71bf7b24ebcb13cd1b2282bfb48/src/starkware/cairo/dex/execute_transfer.cairo#L198).
- The [exchange](https://etherscan.io/address/0x82123571c8a5e0910280c066bc634c4945ffcbc8#code) is not frozen; its [last batch](https://etherscan.io/tx/0x785bafacb7bb38661d81e4ef7069dc20768bc9ddca511bfe875686809a91d857) came at block 16,093,163, and [its governor](https://etherscan.io/address/0x1e153596bceb29c6eae88ddb290ebecc3fe9735e) can upgrade it with no delay.

## Reviewer notes

### Mechanism

updateState (UpdateState.sol line 123, in subcontract 0x1c3a4eff) is notFrozen and onlyOperator. It computes the batch's state-transition fact and asks each registered verifier (VerifyFactChain line 35); the only one is the adapter 0x6e3abce7, which asks SHARP's registry 0x47312450 whether keccak256(programHash, fact) is registered (line 48). Its program hash equals the published hash of starkware-libs/starkex-for-spot-trading at bf49fb5a (StarkEx v3.0 update 1). That program verifies the Stark-curve ECDSA signature of the user's key on every signed transaction (limit orders, transfers), so a vault moves only on its owner's signature. A deposit's log publishes the depositor's Stark key (Deposits line 73). A quantum attacker derives a user's Stark key, signs a transfer of that vault to itself, runs the prover and registers the fact (verifyProofAndRegister takes no role, lines 84-90), then sends updateState with an operator's key (0x85a732d8, a plain account that has signed). The data availability committee 0xf000a3b1 (3 signatures, ECDSA) must also sign a validium batch, so its keys are forged too. The proof is honest, so replacing the STARK verifier changes nothing. The withdrawal then pays the attacker's linked address.

Fix: the governor 0x1e153596, a plain account presumed live, can upgrade the proxy with no activation delay to a program whose signed transactions use post-quantum keys; users must then move to new keys, and the governor's own key is forgeable too, so it should move to a post-quantum account. That is an upgrade plus users migrating: MEDIUM.

### Checks

- eth_getCode at block 26,721,100: 6,236 bytes
- Sourcify for 0x82123571c8a5e0910280c066bc634c4945ffcbc8: verified, name Proxy
- isFrozen() false; getSequenceNumber() 114 at block 26,721,100 and at block 26,075,000.
- Last successful updateState: block 16,093,163, sent by 0x85a732d8, which isOperator() names at the block.
- Governor 0x1e153596: proxyIsGovernor() true, no code; getUpgradeActivationDelay() 0.
- Program hashes of every commit of starkex-for-spot-trading and stark-perpetual were listed; this one matches the commit named above.
- value at block 26,721,100: $922, what the proxy holds (users' deposits).
- The proxy's own Stark-key registration is a separate issue on its PQ-24 card; the committee has its own card where one is filed.

### History

- 2026-12-27: scaffolded by tools/new_finding.py at block 26721100; judgment written for issue #5819.
