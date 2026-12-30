---
id: bridge-d60247c6-snark-proof-release
format: 2
title: Taiko's bridge pays ETH on checkpoints an SGX key and a BN254 proof can forge
status: confirmed
severity: MEDIUM
justification: "Forging an SGX key and one RISC Zero or SP1 proof releases ETH; the inbox's verifier is immutable, so fix by upgrade."
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xd60247c6848b7ca29eddf63aa924e53db6ddd8ec"
  name: "Bridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd60247c6848b7ca29eddf63aa924e53db6ddd8ec#code
  proxy_of: "0x56438dc221456de95fbfae0161aadf0384690882"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x75ba76403b13b26ad1bec70d6ee937314eeacd0a"
value:
  usd: 1254872
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade the inbox to a proof verifier whose sufficient sets need a post-quantum proof, before a quantum threat.
evidence_level: source
sources:
- who: "skylenet:T-01a2743f-0a8a-75df-9f09-68ee665f7a32"
  date: 2026-12-14
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude (Anthropic)"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: processMessage proves signals against checkpoints only the Shasta inbox saves after ZkRequiredVerifier, which accepts RISC0 plus SP1 with no SGX (lines 37-47); both legs are BN254"
  claims: "650d85590ad451ff07628dcfc19fc9c9d82558a973b1f820a53a9899d87371e8"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Step 7 closed (known threshold and delay): controller 0x75ba7640 is owned by the DAO 0x9cdf589c, whose council acts 3 of 5 (10-day veto) or 4 of 5 at once; upgrade runs, strangers refused. MEDIUM fits"
  claims: "b733e3d438c5e2818d4a05ea4727438314ee7c4638c17a7d966d4257fbba9a7f"
related:
- securesgxverifier-41e79eb4-sgx-instance-keys
- securesgxverifier-9d3c595b-sgx-instance-keys
- zkrequiredverifier-7284aac0-zk-verifiers
- sp1verifier-73a0db39-zk-verifiers
- risc0verifier-059daf31-zk-verifiers
checks:
- id: bridge-signal
  call: "0xd60247c6848b7ca29eddf63aa924e53db6ddd8ec"
  fn: signalService()(address)
  is: "0x9e0a24964e5397b566c1ed39258e21ab5e35c77c"
  says: the bridge proves messages with this signal service
  for: [what, evidence-1]
- id: bridge-prove
  source: "0x56438dc221456de95fbfae0161aadf0384690882"
  file: contracts/shared/bridge/Bridge.sol
  line: 341
  has: _checkSignalReceived(signalService, msgHash, _message.srcChainId, _proof);
  says: processMessage requires the message's signal to be proven received
  for: [what, evidence-1]
- id: bridge-quota
  source: "0x56438dc221456de95fbfae0161aadf0384690882"
  file: contracts/shared/bridge/Bridge.sol
  line: 365
  has: "_consumeEtherQuota(status_ == Status.DONE ? _message.value + _message.fee : _message.fee);"
  says: the ETH a message releases is debited from a quota
  for: [evidence-3, notes]
- id: quota-manager
  call: "0xd60247c6848b7ca29eddf63aa924e53db6ddd8ec"
  fn: quotaManager()(address)
  is: "0xbacb003f0b13ceaf09eb9baf5915a640bd4bc6cc"
  says: the bridge's quota manager
  for: [evidence-3]
- id: eth-quota
  call: "0xbacb003f0b13ceaf09eb9baf5915a640bd4bc6cc"
  fn: tokenQuota(address)(uint48,uint104,uint104)
  args: ["0x0000000000000000000000000000000000000000"]
  is: ["1798570307", "250000000000000000000", "249997500000000000000"]
  says: ETH's quota is 250 ETH
  for: [evidence-3]
- id: quota-period
  call: "0xbacb003f0b13ceaf09eb9baf5915a640bd4bc6cc"
  fn: quotaPeriod()(uint24)
  is: 86400
  says: the quota refills over one day
  for: [evidence-3]
- id: bridge-impl
  storage: "0xd60247c6848b7ca29eddf63aa924e53db6ddd8ec"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x00000000000000000000000056438dc221456de95fbfae0161aadf0384690882"
  says: the bridge runs the implementation whose source is cited
  for: [notes]
- id: signal-impl
  storage: "0x9e0a24964e5397b566c1ed39258e21ab5e35c77c"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000001a06832992785766a105838c95c1e13a0045ac85"
  says: the signal service runs the implementation whose source is cited
  for: [notes]
- id: signal-root
  source: "0x1a06832992785766a105838c95c1e13a0045ac85"
  file: contracts/shared/signal/SignalService.sol
  line: 285
  has: if (checkpoint.stateRoot != proof.rootHash) {
  says: a signal is proven against a saved checkpoint's state root
  for: [what, evidence-1]
- id: signal-only-syncer
  source: "0x1a06832992785766a105838c95c1e13a0045ac85"
  file: contracts/shared/signal/SignalService.sol
  line: 175
  has: if (msg.sender != _authorizedSyncer) revert SS_UNAUTHORIZED();
  says: only the authorized syncer saves checkpoints
  for: [what, evidence-1]
- id: signal-syncer
  bytecode: "0x1a06832992785766a105838c95c1e13a0045ac85"
  has: "6f21c543a4af5189ebdb0723827577e1ef57ef1f"
  says: the signal service's code fixes the Shasta inbox as its syncer
  for: [what, evidence-1]
- id: inbox-impl
  storage: "0x6f21c543a4af5189ebdb0723827577e1ef57ef1f"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000007d79bd16fbd5544b1fbbfe04a89c6f26df5e589a"
  says: the inbox runs the implementation whose source is cited
  for: [notes]
- id: inbox-checkpoint
  source: "0x7d79bd16fbd5544b1fbbfe04a89c6f26df5e589a"
  file: contracts/layer1/core/impl/Inbox.sol
  line: 364
  has: _signalService.saveCheckpoint(
  says: prove saves the checkpoint
  for: [what]
- id: inbox-verify
  source: "0x7d79bd16fbd5544b1fbbfe04a89c6f26df5e589a"
  file: contracts/layer1/core/impl/Inbox.sol
  line: 394
  has: _proofVerifier.verifyProof(
  says: and the same call reverts unless the proof verifier accepts
  for: [what, evidence-2]
- id: inbox-verifier
  bytecode: "0x7d79bd16fbd5544b1fbbfe04a89c6f26df5e589a"
  has: "07f6eaf2006728d4166542df6fd0bb88d73f5b35"
  says: the inbox's code fixes SgxAndZkVerifier as its proof verifier
  for: [evidence-2, justification]
- id: compose-each
  source: "0x07f6eaf2006728d4166542df6fd0bb88d73f5b35"
  file: contracts/layer1/verifiers/compose/ComposeVerifier.sol
  line: 83
  has: IProofVerifier(verifier).verifyProof(_proposalAge, _commitmentHash, subProofs[i].proof);
  says: every sub-proof must pass its own verifier
  for: [what, evidence-2]
- id: compose-sufficient
  source: "0x07f6eaf2006728d4166542df6fd0bb88d73f5b35"
  file: contracts/layer1/verifiers/compose/ComposeVerifier.sol
  line: 89
  has: require(areVerifiersSufficient(verifiers), CV_VERIFIERS_INSUFFICIENT());
  says: and the set of sub-proofs must be sufficient
  for: [what, evidence-2]
- id: sgx-zk-two
  source: "0x07f6eaf2006728d4166542df6fd0bb88d73f5b35"
  file: contracts/layer1/verifiers/compose/SgxAndZkVerifier.sol
  line: 36
  has: if (_verifiers.length != 2) return false;
  says: a release needs exactly two sub-proofs
  for: [evidence-2, notes]
- id: sgx-first
  source: "0x07f6eaf2006728d4166542df6fd0bb88d73f5b35"
  file: contracts/layer1/verifiers/compose/SgxAndZkVerifier.sol
  line: 38
  has: return (_verifiers[0] == sgxGethVerifier || _verifiers[0] == sgxRethVerifier)
  says: the first must be an SGX proof
  for: [what, evidence-2, justification]
- id: zk-second
  source: "0x07f6eaf2006728d4166542df6fd0bb88d73f5b35"
  file: contracts/layer1/verifiers/compose/SgxAndZkVerifier.sol
  line: 39
  has: "&& (_verifiers[1] == risc0RethVerifier || _verifiers[1] == sp1RethVerifier);"
  says: and the second a RISC Zero or SP1 proof, so RISC Zero plus SP1 is refused
  for: [what, evidence-2, justification]
- id: sgx-geth-leg
  call: "0x07f6eaf2006728d4166542df6fd0bb88d73f5b35"
  fn: sgxGethVerifier()(address)
  is: "0x41e79eb4f03abb5df8716b759528dc5d8f6a84ee"
  says: one SGX leg
  for: [evidence-2]
- id: sgx-reth-leg
  call: "0x07f6eaf2006728d4166542df6fd0bb88d73f5b35"
  fn: sgxRethVerifier()(address)
  is: "0x9d3c595bff6ff7d2b2cbdecf94ad917eb2fcffd8"
  says: the other SGX leg
  for: [evidence-2]
- id: risc0-leg
  call: "0x07f6eaf2006728d4166542df6fd0bb88d73f5b35"
  fn: risc0RethVerifier()(address)
  is: "0x059daf31f571da48ab4e74ae12f64f907681cd8b"
  says: the RISC Zero leg
  for: [evidence-2]
- id: sp1-leg
  call: "0x07f6eaf2006728d4166542df6fd0bb88d73f5b35"
  fn: sp1RethVerifier()(address)
  is: "0x73a0db393ef87ce781ac7957be10d6628432100f"
  says: the SP1 leg
  for: [evidence-2]
- id: inbox-whitelist
  bytecode: "0x7d79bd16fbd5544b1fbbfe04a89c6f26df5e589a"
  has: "ea798547d97e345395da071a0d7ed8144cd612ae"
  says: the inbox's code fixes 0xea798547 as its prover whitelist
  for: [notes]
- id: whitelist-enforced
  source: "0x7d79bd16fbd5544b1fbbfe04a89c6f26df5e589a"
  file: contracts/layer1/core/impl/Inbox.sol
  line: 778
  has: require(isWhitelisted, ProverNotWhitelisted());
  says: while the whitelist lists any prover, prove reverts for anyone else
  for: [notes]
- id: deposit
  source: "0x56438dc221456de95fbfae0161aadf0384690882"
  file: contracts/shared/bridge/Bridge.sol
  line: 241
  has: if (_message.value + _message.fee != msg.value) revert B_INVALID_VALUE();
  says: the ETH it holds is paid in by users with the messages they send to Taiko
  for: [whose]
- id: whitelist
  call: "0xea798547d97e345395da071a0d7ed8144cd612ae"
  fn: isProverWhitelisted(address)(bool,uint256)
  args: ["0x0000000000000000000000000000000000000001"]
  is: [false, 2]
  says: the prover whitelist is on, with two provers
  for: [notes]
- id: inbox-owner
  call: "0x6f21c543a4af5189ebdb0723827577e1ef57ef1f"
  fn: owner()(address)
  is: "0x75ba76403b13b26ad1bec70d6ee937314eeacd0a"
  says: the inbox's owner, who can upgrade it, also owns the bridge
  for: [action, justification]
- id: controller-owner
  call: '0x75ba76403b13b26ad1bec70d6ee937314eeacd0a'
  fn: owner()(address)
  is: '0x9cdf589c941ee81d75f34d3755671d614f7cf261'
  says: the inbox's owner is a controller contract that 0x9cdf589c owns
  for: [justification, action, notes]
- id: dao-name
  ref: https://github.com/taikoxyz/taiko-mono/blob/d8f5ff19c8f39acff7d9f879bd2626e6acd54466/packages/protocol/deployments/mainnet-contract-logs-L1.md
  says: Taiko's own deployment log names 0x75ba7640 its DAO controller and 0x9cdf589c the Taiko DAO
  for: [justification, action, notes]
- id: dao-upgraded
  tx: '0x4c88aa4124272fe62d77061940fe34b0062d574b146ecb17b5bd937ed2c182a0'
  to: '0x2affadeb2ef5e1f2a7f58964ee191f1e88317ecd'
  ok: true
  says: a call to the DAO's emergency council executed at block 26,717,909, the block of the inbox's last upgrade
  for: [justification, action, notes]
- id: inbox-upgraded
  logs: '0x6f21c543a4af5189ebdb0723827577e1ef57ef1f'
  topic: '0xbc7cd75a20ee27fd9adebab32041f755214dbc6bffa90cc0225b39da2e5c2d3b'
  topics: ['0x0000000000000000000000007d79bd16fbd5544b1fbbfe04a89c6f26df5e589a']
  from: 26717909
  to: 26717909
  count: 1
  says: the inbox was upgraded to its present code in that block
  for: [justification, action, notes]
- id: dao-executor
  call: '0x9cdf589c941ee81d75f34d3755671d614f7cf261'
  fn: isGranted(address,address,bytes32,bytes)(bool)
  args: ['0x9cdf589c941ee81d75f34d3755671d614f7cf261', '0x989e348275b659d36f8751ea1c10d146211650be', '0xbf04b4486c9663d805744005c3da000eda93de6e3308a4a7a812eb565327b78d', '0x']
  is: true
  says: the DAO's voting plugin 0x989e3482 may execute for the DAO
  for: [notes]
- id: council-standard
  call: '0xd7da1c25e915438720692bc55eb3a7170ca90321'
  fn: multisigSettings()(bool,uint16,uint32,address,uint32)
  is: [true, 3, 864000, '0x0f95e6968ec1b28c794cf1ad99609431de5179c2', 1209600]
  says: a proposal needs three approvals of listed council members, and then stays open ten days for a veto
  for: [notes]
- id: council-emergency
  call: '0x2affadeb2ef5e1f2a7f58964ee191f1e88317ecd'
  fn: multisigSettings()(bool,uint16,address,uint32)
  is: [true, 4, '0x0f95e6968ec1b28c794cf1ad99609431de5179c2', 1209600]
  says: an emergency proposal needs four approvals of the same list
  for: [justification, action, notes]
- id: council-size
  call: '0x0f95e6968ec1b28c794cf1ad99609431de5179c2'
  fn: addresslistLength()(uint256)
  is: 5
  says: the list has five members
  for: [notes]
- id: upgrade-run
  call: '0x75ba76403b13b26ad1bec70d6ee937314eeacd0a'
  data: '0x09c5eabe000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000006f21c543a4af5189ebdb0723827577e1ef57ef1f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000243659cfe60000000000000000000000007d79bd16fbd5544b1fbbfe04a89c6f26df5e589a00000000000000000000000000000000000000000000000000000000'
  from: '0x9cdf589c941ee81d75f34d3755671d614f7cf261'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  says: called by the Taiko DAO, the controller upgrades the inbox
  for: [justification, action, notes]
- id: upgrade-run-stranger
  call: '0x75ba76403b13b26ad1bec70d6ee937314eeacd0a'
  data: '0x09c5eabe000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000006f21c543a4af5189ebdb0723827577e1ef57ef1f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000243659cfe60000000000000000000000007d79bd16fbd5544b1fbbfe04a89c6f26df5e589a00000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: the same call from another account is refused
  for: [justification, action, notes]
---

## What happens

The bridge pays an L2 message's ETH once its signal is proven against a checkpoint the Shasta inbox saved. The inbox saves one only when an SGX proof, signed by an enclave's ECDSA key, and a RISC Zero or SP1 proof (BN254) both pass. Forging both releases up to 250 ETH a day.

## Evidence

- [processMessage](https://etherscan.io/address/0x56438dc221456de95fbfae0161aadf0384690882#code) proves the signal against a [checkpoint](https://etherscan.io/address/0x1a06832992785766a105838c95c1e13a0045ac85#code) that only the Shasta inbox can save.
- The [inbox](https://etherscan.io/address/0x7d79bd16fbd5544b1fbbfe04a89c6f26df5e589a#code) fixes [SgxAndZkVerifier](https://etherscan.io/address/0x07f6eaf2006728d4166542df6fd0bb88d73f5b35#code) in code; it takes exactly one SGX proof and one RISC Zero or SP1 proof.
- A [quota manager](https://etherscan.io/address/0xbacb003f0b13ceaf09eb9baf5915a640bd4bc6cc#code) caps ETH leaving the bridge at 250 ETH a day.

## Reviewer notes

### Mechanism

processMessage (Bridge line 341) calls _checkSignalReceived on SignalService 0x9e0a2496, which checks a Merkle proof against the state root of a saved checkpoint (line 285); only its immutable syncer, the Shasta inbox 0x6f21c543, saves one (line 175). Inbox.prove saves the checkpoint (line 364) and, in the same call, requires _proofVerifier.verifyProof (line 394), immutable SgxAndZkVerifier 0x07f6eaf2. Each sub-proof must pass its verifier (ComposeVerifier line 83) and the set must be sufficient (89): exactly two (SgxAndZkVerifier line 36), an SGX proof first (38: 0x41e79eb4 or 0x9d3c595b, which check an enclave key's ECDSA signature; carded) and RISC Zero or SP1 second (39). RISC Zero's leg is Groth16 on BN254 and SP1's is Plonk on BN254. A forger needs an enclave key, recoverable with a CRQC, and one BN254 trapdoor; a classical attacker who breaks BN254 but not secp256k1 is stopped by the SGX leg. The prover whitelist 0xea798547 is on with two provers, and prove reverts for anyone else (Inbox line 778), so a submitter also needs a whitelisted key. The ETH here is users': sendMessage takes the message value from the sender (Bridge line 241). ETH out of the bridge is debited from QuotaManager 0xbacb003f: 250 ETH per 86,400 s. Tokens leave through the ERC20Vault on the same messages. The inbox's verifier is an immutable of its implementation, so the fix is an upgrade by its owner 0x75ba7640, Taiko's DAO controller, which also owns the bridge and acts only for the Taiko DAO 0x9cdf589c: MEDIUM. Three of five council members propose through the DAO's voting plugin, with ten days for a veto; four act at once.

### Checks

- Every read is at block 26,738,500: the implementation slots of bridge, signal service and inbox; the syncer and proof verifier addresses in their code; the two ZK legs; the whitelist; the ETH quota and period; the inbox's owner.
- Shasta is live: the Pacaya inbox's shastaForkTimestamp (1,775,135,700) is before the block's (1,797,245,123), and its verification no longer writes checkpoints.
- The scaffold values the bridge at $1,254,872 at block 26,738,500: 818.51 ETH and one priced token.

### History

- 2026-12-14: filed at block 26,628,000 for #2599 (validity rollups' escrows); the verifiers are carded.
- 2026-12-14: confirmed on #2632: the inbox's whitelist address and its enforcement, and the deposit path, checked; MEDIUM stands under the #2599 ruling, since RISC Zero plus SP1, both BN254, release with no non-pairing proof.
- 2026-12-29: #6541: the inbox was upgraded at block 26,717,890 to 0x7d79bd16, whose verifier is SgxAndZkVerifier 0x07f6eaf2: RISC Zero plus SP1 is refused, and every proof needs an SGX key and one BN254 proof. The bridge also runs new code, 0x56438dc2. Re-read at block 26,738,500; MEDIUM kept, back to candidate.
- 2026-12-30: #6553: checks of who makes the inbox's owner act (the DAO and its council, as on the verifier's card) and a run of the upgrade through the controller added.
