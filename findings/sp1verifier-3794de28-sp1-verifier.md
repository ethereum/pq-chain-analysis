---
id: sp1verifier-3794de28-sp1-verifier
format: 2
title: Hyperbridge SP1 Groth16 verifier accepts proofs a quantum attacker can forge
status: confirmed
severity: MEDIUM
justification: "Hyperbridge's old host relies on it. The host is frozen; reopened, only bridge governance can switch the check."
category: classical-exposure
pattern: PQ-7
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3794de2808420ba5fc5bb07d0643379b85bbb53d'
  name: SP1Verifier
  project: hyperbridge
  code: verified
  code_url: https://etherscan.io/address/0x3794de2808420ba5fc5bb07d0643379b85bbb53d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
action: "Keep the old host frozen, or reopen it only to switch its consensus client to one that checks a post-quantum proof."
evidence_level: source
checks:
- id: c1
  source: '0x3794de2808420ba5fc5bb07d0643379b85bbb53d'
  file: lib/sp1-contracts/contracts/src/v6.0.0/SP1VerifierGroth16.sol
  line: 51
  has: function verifyProof(
  says: SP1 verifyProof entry point that checks a proof for a program key and public values.
  for:
  - what
- id: c2
  source: '0x3794de2808420ba5fc5bb07d0643379b85bbb53d'
  file: lib/sp1-contracts/contracts/src/v6.0.0/SP1VerifierGroth16.sol
  line: 81
  has: this.verifyProof(proof, inputs);
  says: The proof is checked by the Groth16 verifyProof call.
  for:
  - evidence-1
  - justification
  - what
- id: c4
  source: '0x3794de2808420ba5fc5bb07d0643379b85bbb53d'
  file: lib/sp1-contracts/contracts/src/v6.0.0/Groth16Verifier.sol
  line: 517
  has: function verifyProof(uint256[8] calldata proof, uint256[5] calldata input) public view {
  says: Groth16 verifier taking an 8-word proof and 5 inputs (BN254 pairing).
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ver
  source: '0x3794de2808420ba5fc5bb07d0643379b85bbb53d'
  file: lib/sp1-contracts/contracts/src/v6.0.0/SP1VerifierGroth16.sol
  has: return "v6.0.0";
  line: 28
  says: The verifier reports version v6.0.0.
  for:
  - what
- id: digest
  source: '0x3794de2808420ba5fc5bb07d0643379b85bbb53d'
  file: lib/sp1-contracts/contracts/src/v6.0.0/SP1VerifierGroth16.sol
  has: bytes32 publicValuesDigest = hashPublicValues(publicValues);
  line: 63
  says: The public values are hashed into a proof input.
  for:
  - evidence-1
  - what
- id: host-client
  call: "0x792a6236af69787c40cf76b69b4c8c7b28c4ca20"
  fn: "consensusClient()(address)"
  is: "0xa0ad0cfd02509321aa5968cd04a8e205ce53669a"
  says: "the old host's consensus client is this router"
  for: [what, evidence-3, justification, action]
- id: router-beefy
  call: "0xa0ad0cfd02509321aa5968cd04a8e205ce53669a"
  fn: "sp1Beefy()(address)"
  is: "0xcbb110e23a5f919e5b2acda51552f78489789318"
  says: "the router sends SP1 proofs to this client"
  for: [what, evidence-3, justification]
- id: beefy-verifier
  call: "0xcbb110e23a5f919e5b2acda51552f78489789318"
  fn: "verifier()(address)"
  is: "0x3794de2808420ba5fc5bb07d0643379b85bbb53d"
  says: "which checks them with this verifier"
  for: [what, evidence-3, justification]
- id: host-frozen
  call: "0x792a6236af69787c40cf76b69b4c8c7b28c4ca20"
  fn: "frozen()(uint8)"
  is: 3
  says: "the host is frozen for all messages (state 3)"
  for: [what, evidence-3, justification, action]
- id: frozen-refuses
  call: "0x6c84edd2a018b1fe2fc93a56066b5c60da4e6d64"
  fn: "handleConsensus(address,bytes)"
  args: ["0x792a6236af69787c40cf76b69b4c8c7b28c4ca20", "0x00"]
  reverts_with: "0xe36afbb8"
  says: "while it is, a consensus update is refused with HostFrozen()"
  for: [what, action, notes]
- id: unfreeze
  call: "0x792a6236af69787c40cf76b69b4c8c7b28c4ca20"
  data: "0x6ac88bad0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xfcc527b7734176c6cb408861cbe2488d295ae008"
  is: "0x"
  says: "the host's admin can reopen it in one call"
  for: [what, justification, action, notes]
- id: unfreeze-other
  call: "0x792a6236af69787c40cf76b69b4c8c7b28c4ca20"
  data: "0x6ac88bad0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x843800fa"
  says: "another account cannot"
  for: [notes]
- id: switch
  call: "0x792a6236af69787c40cf76b69b4c8c7b28c4ca20"
  data: "0x6ad7df4700000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000e10000000000000000000000000000000000000000000000000000110d9316ec0000000000000000000000000000000000000000000000000008ac7230489e800000000000000000000000000006b175474e89094c44da98b954eedeac495271d0f000000000000000000000000fcc527b7734176c6cb408861cbe2488d295ae0080000000000000000000000006c84edd2a018b1fe2fc93a56066b5c60da4e6d64000000000000000000000000f3ad39ff7cf3902a922b0d43e35388b3c7ea66ed0000000000000000000000007a250d5630b4cf539739df2c5dacb4c659f2488d00000000000000000000000000000000000000000000000000000000001baf8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000abc00000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000022000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000d270000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000d504f4c4b41444f542d3333363700000000000000000000000000000000000000"
  from: "0xf3ad39ff7cf3902a922b0d43e35388b3c7ea66ed"
  override: {"0x0000000000000000000000000000000000000abc": {"code": "0x60015f5260205ff3"}}
  is: "0x"
  says: "called by the host manager, the host takes another consensus client; a stub that answers supportsInterface stands in for it"
  for: [justification, action, notes]
- id: switch-admin
  call: "0x792a6236af69787c40cf76b69b4c8c7b28c4ca20"
  data: "0x6ad7df4700000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000e10000000000000000000000000000000000000000000000000000110d9316ec0000000000000000000000000000000000000000000000000008ac7230489e800000000000000000000000000006b175474e89094c44da98b954eedeac495271d0f000000000000000000000000fcc527b7734176c6cb408861cbe2488d295ae0080000000000000000000000006c84edd2a018b1fe2fc93a56066b5c60da4e6d64000000000000000000000000f3ad39ff7cf3902a922b0d43e35388b3c7ea66ed0000000000000000000000007a250d5630b4cf539739df2c5dacb4c659f2488d00000000000000000000000000000000000000000000000000000000001baf8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000abc00000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000022000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000d270000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000d504f4c4b41444f542d3333363700000000000000000000000000000000000000"
  from: "0xfcc527b7734176c6cb408861cbe2488d295ae008"
  override: {"0x0000000000000000000000000000000000000abc": {"code": "0x60015f5260205ff3"}}
  reverts_with: "0x843800fa"
  says: "the same change from the admin is refused"
  for: [justification, notes]
- id: manager-gate
  source: "0xf3ad39ff7cf3902a922b0d43e35388b3c7ea66ed"
  file: "src/modules/HostManager.sol"
  line: 92
  has: "if (!request.source.equals(IIsmpHost(_params.host).hyperbridge())) revert UnauthorizedAction();"
  says: "the host manager acts only on a message from the Hyperbridge chain, which the host passes on"
  for: [justification, notes]
- id: run-version
  call: "0x3794de2808420ba5fc5bb07d0643379b85bbb53d"
  fn: "VERSION()(string)"
  is: "v6.0.0"
  says: "the contract answers that it is SP1's verifier v6.0.0"
  for: [what, notes]
- id: run-hash
  call: "0x3794de2808420ba5fc5bb07d0643379b85bbb53d"
  fn: "VERIFIER_HASH()(bytes32)"
  is: "0x0e78f4db7a6771a3a6a7d9c3b0de6fe73d58781368967a7fe84d87aefffec896"
  says: "the hash of the Groth16 key it checks with, whose first four bytes start every proof"
  for: [what, evidence-1, notes]
- id: run-pairing
  bytecode: "0x3794de2808420ba5fc5bb07d0643379b85bbb53d"
  has: "60085afa"
  says: "the code calls precompile 8, the BN254 pairing check"
  for: [what, evidence-1, evidence-2, justification, action]
- id: run-refuses
  call: "0x3794de2808420ba5fc5bb07d0643379b85bbb53d"
  data: "0x41493c601111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000001220000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001640e78f4db0000000000000000000000000000000000000000000000000000000000000000008cd56e10c2fe24795cff1e1d1f40d3a324528d315674da45d26afb376e867000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0x7fcdd1f4"
  says: "a well-formed proof of eight words that proves nothing passes the version and root checks and is refused by the Groth16 check (ProofInvalid)"
  for: [what, evidence-1, evidence-2, justification]
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review07 (registry review)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The new call and bytecode checks back what it does and evidence-1/2; the source lines could not be fetched here, which refutes nothing. Host chain and freeze re-ran clean."
  claims: "3db838cbcf3b032c3e9a0098ae66eb13e68c159ea408d37537f463a967ff5632"
related: []
---

## What happens

This contract checks SP1 proofs for Hyperbridge's older host on Ethereum with a Groth16 proof over BN254. A quantum attacker who recovers that setup's secret can forge a consensus update. The host is frozen and refuses every update; if its admin reopens it, the forged one is accepted.

## Evidence

- [verifyProof](https://etherscan.io/address/0x3794de2808420ba5fc5bb07d0643379b85bbb53d#code) hashes the public values and passes them with the proof to the Groth16 check.
- The [Groth16 verifyProof](https://etherscan.io/address/0x3794de2808420ba5fc5bb07d0643379b85bbb53d#code) takes an 8-word proof and 5 public inputs.
- The [old host](https://etherscan.io/address/0x792a6236af69787c40cf76b69b4c8c7b28c4ca20#readContract) names a consensus client that uses this verifier, and its frozen state is 3, closed for all messages.

## Reviewer notes

### Mechanism

SP1Verifier.verifyProof (SP1VerifierGroth16.sol lines 51-82) checks the 4-byte verifier selector (lines 56-60), decodes exitCode, vkRoot, nonce and the 8-word Groth16 proof (line 64-65), requires exitCode 0 and the fixed VK_ROOT, builds 5 inputs from programVKey, the SHA-256 digest of the public values (line 63, hashPublicValues line 44), exitCode, vkRoot and nonce, then calls this.verifyProof(proof, inputs) (line 81), the Groth16 BN254 pairing verifier (Groth16Verifier.sol line 517). In Hyperbridge, SP1Beefy.verifyConsensus called an SP1 verifier to accept Polkadot BEEFY consensus updates; a forged update lets forged ISMP messages mint or release bridged tokens. The old host 0x792a6236 names router 0xa0ad0cfd, whose SP1 client 0xcbb110e2 uses this v6.0.0 instance (host-client, router-beefy, beefy-verifier). The newer host 0x620128e2 uses another verifier, which has its own card. The old host's handler refuses consensus updates and messages while it is frozen; its admin 0xfcc527b7 can reopen it. updateHostParams names the consensus client, and on mainnet only the host manager may call it. That contract acts on a message from the Hyperbridge chain, which is itself proven through the consensus client, so while the host is frozen the switch can't be delivered either.

### Checks

- Header facts: this address alone, at block 26,438,999.
- The source is on Etherscan only, not on Sourcify. The checks run-version to run-refuses show the same facts by calls and bytecode, for a reader without an Etherscan key.
- Ruled out: No calls to this verifier in the 30-day window: its host is frozen, not switched to another verifier.
- Not read: whether the freeze holds anyone's message or refund, so this is rated by the fix, as if the host were open.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: corrected for #6124: the verifier belongs to the old host, which is frozen, not to the current router; no Safe can switch it. The switch and the reopening simulated. MEDIUM kept.
- 2026-12-28: calls and bytecode added beside the source checks (#6194).
