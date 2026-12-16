---
id: bridge-d60247c6-snark-proof-release
format: 2
title: Taiko's bridge pays ETH on checkpoints two BN254 proofs can forge
status: confirmed
severity: MEDIUM
justification: Forged RISC Zero and SP1 proofs, no SGX leg, release ETH; the inbox's verifier is immutable, so the fix is an upgrade.
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-14
block: 26628000
contract:
  address: "0xd60247c6848b7ca29eddf63aa924e53db6ddd8ec"
  name: "Bridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd60247c6848b7ca29eddf63aa924e53db6ddd8ec#code
  proxy_of: "0xe6bf63dcc936063cad2300f32daa67d9ee5c57b6"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x75ba76403b13b26ad1bec70d6ee937314eeacd0a"
value:
  usd: 1197557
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
related:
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
  source: "0xe6bf63dcc936063cad2300f32daa67d9ee5c57b6"
  file: contracts/shared/bridge/Bridge.sol
  line: 341
  has: _proveSignalReceived(signalService, msgHash, _message.srcChainId, _proof);
  says: processMessage requires the message's signal to be proven received
  for: [what, evidence-1]
- id: bridge-quota
  source: "0xe6bf63dcc936063cad2300f32daa67d9ee5c57b6"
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
  is: ["1797241703", "250000000000000000000", "249999389220068244160"]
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
  is: "0x000000000000000000000000e6bf63dcc936063cad2300f32daa67d9ee5c57b6"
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
  is: "0x000000000000000000000000a18431d42c8df9778905fbea912acf1881b49d2e"
  says: the inbox runs the implementation whose source is cited
  for: [notes]
- id: inbox-checkpoint
  source: "0xa18431d42c8df9778905fbea912acf1881b49d2e"
  file: contracts/layer1/core/impl/Inbox.sol
  line: 364
  has: _signalService.saveCheckpoint(
  says: prove saves the checkpoint
  for: [what]
- id: inbox-verify
  source: "0xa18431d42c8df9778905fbea912acf1881b49d2e"
  file: contracts/layer1/core/impl/Inbox.sol
  line: 394
  has: _proofVerifier.verifyProof(
  says: and the same call reverts unless the proof verifier accepts
  for: [what, evidence-2]
- id: inbox-verifier
  bytecode: "0xa18431d42c8df9778905fbea912acf1881b49d2e"
  has: "7284aac05555ae6559bdad8b4221ec9584254eec"
  says: the inbox's code fixes ZkRequiredVerifier as its proof verifier
  for: [evidence-2, justification]
- id: zk-pair
  source: "0x7284aac05555ae6559bdad8b4221ec9584254eec"
  file: contracts/layer1/verifiers/compose/ZkRequiredVerifier.sol
  line: 47
  has: return _verifiers[1] == sp1RethVerifier;
  says: RISC Zero plus SP1, with no SGX proof, is a sufficient set
  for: [what, evidence-2, justification]
- id: zk-sgx
  source: "0x7284aac05555ae6559bdad8b4221ec9584254eec"
  file: contracts/layer1/verifiers/compose/ZkRequiredVerifier.sol
  line: 45
  has: return _verifiers[1] == risc0RethVerifier || _verifiers[1] == sp1RethVerifier;
  says: an SGX proof counts only beside one ZK proof
  for: [evidence-2, notes]
- id: zk-two
  source: "0x7284aac05555ae6559bdad8b4221ec9584254eec"
  file: contracts/layer1/verifiers/compose/ZkRequiredVerifier.sol
  line: 37
  has: if (_verifiers.length != 2) return false;
  says: a release needs exactly two sub-proofs
  for: [evidence-2, notes]
- id: risc0-leg
  call: "0x7284aac05555ae6559bdad8b4221ec9584254eec"
  fn: risc0RethVerifier()(address)
  is: "0x059daf31f571da48ab4e74ae12f64f907681cd8b"
  says: the RISC Zero leg
  for: [evidence-2]
- id: sp1-leg
  call: "0x7284aac05555ae6559bdad8b4221ec9584254eec"
  fn: sp1RethVerifier()(address)
  is: "0x73a0db393ef87ce781ac7957be10d6628432100f"
  says: the SP1 leg
  for: [evidence-2]
- id: inbox-whitelist
  bytecode: "0xa18431d42c8df9778905fbea912acf1881b49d2e"
  has: "ea798547d97e345395da071a0d7ed8144cd612ae"
  says: the inbox's code fixes 0xea798547 as its prover whitelist
  for: [notes]
- id: whitelist-enforced
  source: "0xa18431d42c8df9778905fbea912acf1881b49d2e"
  file: contracts/layer1/core/impl/Inbox.sol
  line: 777
  has: require(isWhitelisted, ProverNotWhitelisted());
  says: while the whitelist lists any prover, prove reverts for anyone else
  for: [notes]
- id: deposit
  source: "0xe6bf63dcc936063cad2300f32daa67d9ee5c57b6"
  file: contracts/shared/bridge/Bridge.sol
  line: 242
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
---

## What happens

The bridge pays an L2 message's ETH once its signal is proven against a checkpoint the Shasta inbox saved. The inbox saves one only when two sub-proofs pass, and RISC Zero plus SP1, both BN254 proofs, is enough without SGX. Recovering both setup secrets releases up to 250 ETH a day.

## Evidence

- [processMessage](https://etherscan.io/address/0xe6bf63dcc936063cad2300f32daa67d9ee5c57b6#code) proves the signal against a [checkpoint](https://etherscan.io/address/0x1a06832992785766a105838c95c1e13a0045ac85#code) that only the Shasta inbox can save.
- The [inbox](https://etherscan.io/address/0xa18431d42c8df9778905fbea912acf1881b49d2e#code) fixes [ZkRequiredVerifier](https://etherscan.io/address/0x7284aac05555ae6559bdad8b4221ec9584254eec#code) in code; it takes SGX plus one ZK proof, or RISC Zero plus SP1.
- A [quota manager](https://etherscan.io/address/0xbacb003f0b13ceaf09eb9baf5915a640bd4bc6cc#code) caps ETH leaving the bridge at 250 ETH a day.

## Reviewer notes

### Mechanism

processMessage (Bridge line 341) calls proveSignalReceived on SignalService 0x9e0a2496, which checks a Merkle proof against the state root of a saved checkpoint (line 285); only its immutable syncer, the Shasta inbox 0x6f21c543, saves one (line 175). Inbox.prove saves the checkpoint (line 364) and, in the same call, requires _proofVerifier.verifyProof (line 394), immutable ZkRequiredVerifier 0x7284aac0. It takes exactly two sub-proofs (line 37): SGX (geth or reth) plus RISC Zero or SP1 (line 45), or RISC Zero plus SP1 (line 47). RISC Zero's leg is Groth16 on BN254 and SP1's is Plonk on BN254, so with both trapdoors no SGX key is needed. SGX plus one ZK proof is the other route, and the SGX instance keys are ECDSA (carded). The prover whitelist the inbox fixes in code, 0xea798547, is on with two provers, and prove reverts for anyone else (Inbox line 777), so a submitter also needs a whitelisted key. Against a classical attacker who breaks BN254 but not secp256k1, that ECDSA key remains a second barrier. The ETH here is users': sendMessage takes the message value from the sender (Bridge line 242). ETH out of the bridge is debited from QuotaManager 0xbacb003f: 250 ETH per 86,400 s. Tokens leave through the ERC20Vault on the same messages. The inbox's verifier is an immutable of its implementation, so the fix is an upgrade by the owner 0x75ba7640, who also owns the bridge: MEDIUM, as on the verifier cards.

### Checks

- Every read is at block 26,628,000: the implementation slots of bridge, signal service and inbox; the syncer and proof verifier addresses in their code; the two ZK legs; the whitelist; the ETH quota and period; the inbox's owner.
- Shasta is live: the Pacaya inbox's shastaForkTimestamp (1,775,135,700) is before the block's (1,797,245,123), and its verification no longer writes checkpoints.
- The scaffold values the bridge at $1,197,557: 823.78 ETH and one priced token.

### History

- 2026-12-14: filed at block 26,628,000 for #2599 (validity rollups' escrows); the verifiers are carded.
- 2026-12-14: confirmed on #2632: the inbox's whitelist address and its enforcement, and the deposit path, checked; MEDIUM stands under the #2599 ruling, since RISC Zero plus SP1, both BN254, release with no non-pairing proof.
