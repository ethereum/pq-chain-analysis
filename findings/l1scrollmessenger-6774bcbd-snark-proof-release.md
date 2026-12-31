---
id: l1scrollmessenger-6774bcbd-snark-proof-release
format: 2
title: Scroll's messenger pays ETH withdrawals on roots a BN254 proof admits
status: confirmed
severity: MEDIUM
justification: A forged bundle proof releases the ETH; the fix needs a new proof system and verifier before the council switches.
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-14
block: 26628000
contract:
  address: "0x6774bcbd5cecef1336b5300fb5186a12ddd8b367"
  name: "L1ScrollMessenger"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6774bcbd5cecef1336b5300fb5186a12ddd8b367#code
  proxy_of: "0x79b6eabffaa958fdf2aa2bf632878bd323dcbf69"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xeb803eb3f501998126bf37bb823646ed3d59d072"
value:
  usd: 10615158
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Register a post-quantum bundle verifier with updateVerifier through ScrollOwner before a quantum threat.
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
  note: "tools/verify_card.py, another model, from --prepare: relayMessageWithProof needs a finalized batch's withdraw root (lines 188-191); ScrollChain writes it after verifyBundleProof (686), v10 routes to Halo2 0x0d2a59fd with a 0x08 call"
  claims: "d8eb0a62ba34171edd113200404f03f7cb7065e0dcf72ece78f2baa51e084731"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MEDIUM holds. Only the new line, second-* checks, related and History changed vs main; 3-of-4 Safe proposes via a 3-day timelock that administers ScrollOwner; second-power ok, stranger refused."
  claims: "787aa336ffd5ae3127a65fefde1de267801278b946a9115dca28522adeb9020e"
related:
- safe-cca54b09-admin-owner-keys
- openvmhalo2verifier-0d2a59fd-plonk-verifier-bn254
- scrollchain-a13baf47-blob-kzg
checks:
- id: second-need
  call: "0xcca54b0916cee2186b47e9709bedcb7041a8f761"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "the Safe behind the second route needs 3 of its owners"
  for: [evidence-3, notes]
- id: second-1
  call: "0x798576400f7d662961ba15c6b3f3d813447a26a6"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x3f9041350b661c74c6cbe440c8bd6bc4c168a9fd"]
  is: true
  says: "the timelock is the admin of the contract that owns the proxy admin"
  for: [evidence-3, notes]
- id: second-2
  call: "0x3f9041350b661c74c6cbe440c8bd6bc4c168a9fd"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1", "0xcca54b0916cee2186b47e9709bedcb7041a8f761"]
  is: true
  says: "the Safe orders what the timelock does"
  for: [evidence-3, notes]
- id: second-3
  call: "0x3f9041350b661c74c6cbe440c8bd6bc4c168a9fd"
  fn: "getMinDelay()(uint256)"
  is: 259200
  says: "an order waits three days, in seconds"
  for: [evidence-3, notes]
- id: second-power
  call: "0x798576400f7d662961ba15c6b3f3d813447a26a6"
  from: "0x3f9041350b661c74c6cbe440c8bd6bc4c168a9fd"
  data: "0x2f2ff15dc0d9eca0e7048721d63c8e73d83fc6ec251582dcbdfda04da2d7c5b0a44ce77d0000000000000000000000003f9041350b661c74c6cbe440c8bd6bc4c168a9fd"
  is: "0x"
  says: "the timelock can give any role there, one that replaces code included"
  for: [evidence-3, notes]
- id: second-stranger
  call: "0x798576400f7d662961ba15c6b3f3d813447a26a6"
  from: "0x9999999999999999999999999999999999999999"
  data: "0x2f2ff15dc0d9eca0e7048721d63c8e73d83fc6ec251582dcbdfda04da2d7c5b0a44ce77d0000000000000000000000003f9041350b661c74c6cbe440c8bd6bc4c168a9fd"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: second-run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/043d24eaa42e7413c58315dffa305cbf90235254/multisig-power/fork/with-wait.txt"
  says: "the run on a fork: the forged owner keys take what the contract holds"
  for: [evidence-3, notes]
- id: rollup
  call: "0x6774bcbd5cecef1336b5300fb5186a12ddd8b367"
  fn: rollup()(address)
  is: "0xa13baf47339d63b743e7da8741db5456dac1e556"
  says: the messenger trusts ScrollChain's finalized batches
  for: [what, evidence-1]
- id: relay-finalized
  source: "0x79b6eabffaa958fdf2aa2bf632878bd323dcbf69"
  file: src/L1/L1ScrollMessenger.sol
  line: 188
  has: require(IScrollChain(rollup).isBatchFinalized(_proof.batchIndex), "Batch is not finalized");
  says: a message is relayed only from a finalized batch
  for: [what, evidence-1]
- id: relay-root
  source: "0x79b6eabffaa958fdf2aa2bf632878bd323dcbf69"
  file: src/L1/L1ScrollMessenger.sol
  lines: [189, 191]
  has: WithdrawTrieVerifier.verifyMerkleProof(_messageRoot, _xDomainCalldataHash, _nonce, _proof.merkleProof)
  says: the message must be proven against that batch's withdraw root
  for: [what, evidence-1]
- id: relay-pay
  source: "0x79b6eabffaa958fdf2aa2bf632878bd323dcbf69"
  file: src/L1/L1ScrollMessenger.sol
  line: 208
  has: "(bool success, ) = _to.call{value: _value}(_message);"
  says: the relay pays the message's ETH from the messenger's balance
  for: [what, evidence-1]
- id: chain-impl
  storage: "0xa13baf47339d63b743e7da8741db5456dac1e556"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000000a20703878e68e587c59204cc0ea86098b8c3ba7"
  says: ScrollChain runs the implementation whose source is cited
  for: [notes]
- id: finalize-guard
  source: "0x0a20703878e68e587c59204cc0ea86098b8c3ba7"
  file: src/L1/rollup/ScrollChain.sol
  line: 380
  has: OnlyProver whenNotPaused whenEnforcedBatchNotEnabled
  says: normal finalization is for allowlisted provers only
  for: [what, justification]
- id: finalize-verify
  source: "0x0a20703878e68e587c59204cc0ea86098b8c3ba7"
  file: src/L1/rollup/ScrollChain.sol
  line: 686
  has: IRollupVerifier(verifier).verifyBundleProof(version, batchIndex, aggrProof, publicInputs);
  says: a bundle is finalized only after the verifier accepts its proof
  for: [what, evidence-2]
- id: finalize-root
  source: "0x0a20703878e68e587c59204cc0ea86098b8c3ba7"
  file: src/L1/rollup/ScrollChain.sol
  line: 577
  has: withdrawRoots[batchIndex] = withdrawRoot;
  says: finalization records the batch's withdraw root
  for: [what]
- id: enforced-open
  source: "0x0a20703878e68e587c59204cc0ea86098b8c3ba7"
  file: src/L1/rollup/ScrollChain.sol
  line: 402
  has: ") external OnlyTopLevelCall {"
  says: commitAndFinalizeBatch, the enforced-mode path, has no prover allowlist
  for: [notes]
- id: enforced-off
  call: "0xa13baf47339d63b743e7da8741db5456dac1e556"
  fn: isEnforcedModeEnabled()(bool)
  is: false
  says: enforced mode is off at the block
  for: [notes]
- id: system-config
  call: "0xa13baf47339d63b743e7da8741db5456dac1e556"
  fn: systemConfig()(address)
  is: "0x8432728a257646449245558b8b7dbe51a16c7a4d"
  says: ScrollChain reads its enforced-mode delays from SystemConfig 0x8432728a
  for: [notes, what]
- id: chain-paused
  call: "0xa13baf47339d63b743e7da8741db5456dac1e556"
  fn: paused()(bool)
  is: false
  says: ScrollChain is not paused at the block
  for: [notes]
- id: messenger-paused
  call: "0x6774bcbd5cecef1336b5300fb5186a12ddd8b367"
  fn: paused()(bool)
  is: false
  says: the messenger is not paused, so relays run
  for: [notes]
- id: deposit
  source: "0x79b6eabffaa958fdf2aa2bf632878bd323dcbf69"
  file: src/L1/L1ScrollMessenger.sol
  line: 299
  has: require(msg.value >= _fee + _value, "Insufficient msg.value");
  says: the ETH it holds comes from users' messages to Scroll, each paid in with the message
  for: [whose]
- id: enforced-delays
  call: "0x8432728a257646449245558b8b7dbe51a16c7a4d"
  fn: enforcedBatchParameters()(uint24,uint24)
  is: ["604800", "604800"]
  says: enforced mode opens after 7 days without finalization or with a message unfinalized
  for: [notes]
- id: chain-verifier
  call: "0xa13baf47339d63b743e7da8741db5456dac1e556"
  fn: verifier()(address)
  is: "0x4cea3e866e7c57fd75cb0ca3e9f5f1151d4ead3f"
  says: ScrollChain's verifier router
  for: [evidence-2]
- id: router-v10
  call: "0x4cea3e866e7c57fd75cb0ca3e9f5f1151d4ead3f"
  fn: latestVerifier(uint256)(uint64,address)
  args: [10]
  is: ["0", "0xb15417122fb6e853d84e498517268d33d7301e74"]
  says: version 10 bundles go to this verifier
  for: [evidence-2]
- id: v10-plonk
  call: "0xb15417122fb6e853d84e498517268d33d7301e74"
  fn: plonkVerifier()(address)
  is: "0x0d2a59fd7060460f07c30c2817b4e79576da01c6"
  says: which calls this Halo2 verifier
  for: [evidence-2]
- id: pairing
  bytecode: "0x0d2a59fd7060460f07c30c2817b4e79576da01c6"
  has: "60085afa"
  says: the Halo2 verifier calls the BN254 pairing precompile 0x08
  for: [what, evidence-2]
- id: update-src
  source: "0x4cea3e866e7c57fd75cb0ca3e9f5f1151d4ead3f"
  file: src/L1/rollup/MultipleVersionRollupVerifier.sol
  lines: [149, 153]
  has: ") external onlyOwner {"
  says: the router's owner sets a version's verifier with updateVerifier
  for: [evidence-3, justification, action]
- id: router-owner
  call: "0x4cea3e866e7c57fd75cb0ca3e9f5f1151d4ead3f"
  fn: owner()(address)
  is: "0x798576400f7d662961ba15c6b3f3d813447a26a6"
  says: ScrollOwner owns the router
  for: [evidence-3, justification, action]
- id: owner-roles
  call: "0x798576400f7d662961ba15c6b3f3d813447a26a6"
  fn: callableRoles(address,bytes4)(bytes32[])
  args: ["0x4cea3e866e7c57fd75cb0ca3e9f5f1151d4ead3f", "0x95512306"]
  is: ["0xa35737ada2a80e3013b3b2c3a23e5f55c43393a64348742b3518ec0eff3de8e6"]
  says: ScrollOwner lets one role call updateVerifier, keccak256 of SECURITY_COUNCIL_NO_DELAY_ROLE
  for: [evidence-3, justification]
- id: council-member
  call: "0x798576400f7d662961ba15c6b3f3d813447a26a6"
  fn: getRoleMember(bytes32,uint256)(address)
  args: ["0xa35737ada2a80e3013b3b2c3a23e5f55c43393a64348742b3518ec0eff3de8e6", 0]
  is: "0x0cd4c0f24a0a9f3e2fe80ed385d8ad5a2ffeca44"
  says: that role's only member is this timelock
  for: [evidence-3, justification]
- id: council-delay
  call: "0x0cd4c0f24a0a9f3e2fe80ed385d8ad5a2ffeca44"
  fn: getMinDelay()(uint256)
  is: 0
  says: the timelock has no minimum delay
  for: [evidence-3, justification]
---

## What happens

The messenger pays ETH withdrawals proven against finalized batches. A batch is finalized only once a BN254 Halo2 proof verifies. With the setup secret a quantum computer recovers, a false withdraw root releases the ETH here: through an allowlisted prover's key, or by anyone after a 7-day stall.

## Evidence

- [relayMessageWithProof](https://etherscan.io/address/0x79b6eabffaa958fdf2aa2bf632878bd323dcbf69#code) needs a finalized batch and a Merkle proof against its withdraw root, then sends the ETH.
- [ScrollChain](https://etherscan.io/address/0x0a20703878e68e587c59204cc0ea86098b8c3ba7#code) finalizes after its verifier router accepts; version 10 ends in a [Halo2 verifier](https://etherscan.io/address/0x0d2a59fd7060460f07c30c2817b4e79576da01c6#code) with a BN254 pairing call.
- [ScrollOwner](https://etherscan.io/address/0x798576400f7d662961ba15c6b3f3d813447a26a6#code) lets only the security council's timelock, with no delay, call the router's updateVerifier. A second route: three forged keys of the Safe behind upgrades replace the code after three days.

## Reviewer notes

### Mechanism

relayMessageWithProof (L1ScrollMessenger lines 176-208) requires ScrollChain.isBatchFinalized (line 188), proves the message against withdrawRoots[batchIndex] (lines 189-191), and calls the target with the value (line 208); the gateways' tokens move through the same relays. ScrollChain (proxy 0xa13baf47, implementation 0x0a207038) finalizes in finalizeBundlePostEuclidV2 (line 380, OnlyProver) or, in enforced mode, in commitAndFinalizeBatch (line 402, no allowlist). Both reach _finalizeBundlePostEuclidV2, which calls verifyBundleProof on the router 0x4cea3e86 (line 686) before writing the withdraw root (line 577). The router sends version 10 to 0xb1541712, which calls the OpenVM Halo2 verifier 0x0d2a59fd; that verifier ends in one call to precompile 0x08. Enforced mode opens when nothing is finalized for 7 days or a queued message waits 7 days (enforcedBatchParameters), so a forged proof needs no prover key once the chain stalls; it is off at the block, and neither ScrollChain nor the messenger is paused. The delays come from SystemConfig 0x8432728a, ScrollChain's systemConfig. The ETH here is users': sendMessage takes the value from the sender (line 299). Against a classical attacker who breaks BN254 but not secp256k1, an allowlisted prover's ECDSA key is a second barrier only until enforced mode opens. Fix path: updateVerifier (onlyOwner) on the router, owner ScrollOwner, which allows it only to SECURITY_COUNCIL_NO_DELAY_ROLE, held by timelock 0x0cd4c0f2 with no delay. The switch is a setting, but the fix is a new proof system, prover and verifier deployment that do not exist yet, so it rates MEDIUM by the fix, as on the Halo2 verifier's card.

### Checks

- Every read is at block 26,628,000: rollup(), ScrollChain's implementation slot, verifier(), latestVerifier(10), plonkVerifier(), the 0x08 pairing call bytes, isEnforcedModeEnabled, enforcedBatchParameters, owner(), callableRoles for updateVerifier (0x95512306), the role's member and its delay.
- The scaffold values the messenger at $10,615,158: 7,302.01 ETH and one priced token.
- Not read: the signers behind the council timelock's proposer.

### History

- 2026-12-14: filed at block 26,628,000 for #2599 (validity rollups' escrows); the Halo2 verifier and ScrollChain's blob check are carded.
- 2026-12-14: re-rated LOW to MEDIUM by the lead's ruling on #2599 (comment 7698819590): rate by the fix; the setter only switches to a verifier that needs a new proof system, prover and deployment first (step 3).
- 2026-12-14: confirmed on #2632: ScrollChain's systemConfig, both paused flags and the deposit path read; rating MEDIUM as the lead ruled on #2599.
- 2026-12-30: a second route added (#209): the forged owners of Safe 0xcca54b09 reach the same money. Rating unchanged: the owners can swap their keys.
