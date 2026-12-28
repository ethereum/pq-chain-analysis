---
id: halo2verifier-9f66505c-scroll-plonk-verifier-bn254
format: 2
title: Retired Scroll BN254 verifier the Scroll Safe could route batches to again
status: candidate
severity: LOW
justification: "No live batch version routes proofs here; only the Scroll Safe can, with updateVerifier through its timelock."
category: classical-exposure
pattern: PQ-7
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9f66505cb1626d06b50ef2597f41de6686e8f79a'
  name:
  project: scroll
  code: bytecode
  code_url: https://etherscan.io/address/0x9f66505cb1626d06b50ef2597f41de6686e8f79a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
action: 'Keep wrapper 0x33996cc9 out of MultipleVersionRollupVerifier: have the Scroll Safe register only non-BN254
  verifiers through updateVerifier.'
evidence_level: bytecode
checks:
- id: sc-ver
  call: '0xa13baf47339d63b743e7da8741db5456dac1e556'
  fn: verifier()(address)
  is: '0x4cea3e866e7c57fd75cb0ca3e9f5f1151d4ead3f'
  says: ScrollChain checks bundle proofs through MultipleVersionRollupVerifier 0x4cea3e86
  for:
  - notes
- id: s-ver
  source: '0x0a20703878e68e587c59204cc0ea86098b8c3ba7'
  file: src/L1/rollup/ScrollChain.sol
  lines:
  - 605
  - 607
  has: if (version < 7) {
  says: any batch version from 7 up is accepted
  for:
  - evidence-2
  - what
- id: s-proof
  source: '0x0a20703878e68e587c59204cc0ea86098b8c3ba7'
  file: src/L1/rollup/ScrollChain.sol
  line: 686
  has: IRollupVerifier(verifier).verifyBundleProof(version, batchIndex, aggrProof, publicInputs);
  says: finalizing checks the bundle proof for the batch's version
  for:
  - evidence-2
  - what
- id: s-root
  source: '0x0a20703878e68e587c59204cc0ea86098b8c3ba7'
  file: src/L1/rollup/ScrollChain.sol
  line: 577
  has: withdrawRoots[batchIndex] = withdrawRoot;
  says: a finalized bundle stores its withdraw root
  for:
  - evidence-2
  - what
- id: s-fin
  source: '0x0a20703878e68e587c59204cc0ea86098b8c3ba7'
  file: src/L1/rollup/ScrollChain.sol
  lines:
  - 374
  - 380
  has: external override OnlyProver whenNotPaused whenEnforcedBatchNotEnabled
  says: the prover finalizes bundles
  for:
  - what
- id: s-enf
  source: '0x0a20703878e68e587c59204cc0ea86098b8c3ba7'
  file: src/L1/rollup/ScrollChain.sol
  lines:
  - 398
  - 402
  has: external OnlyTopLevelCall
  says: in enforced batch mode any account can commit and finalize a batch
  for:
  - what
- id: s-pause
  source: '0x0a20703878e68e587c59204cc0ea86098b8c3ba7'
  file: src/L1/rollup/ScrollChain.sol
  line: 497
  has: function setPause(bool _status) external onlyOwner {
  says: the owner can pause ScrollChain
  for:
  - justification
- id: fin-idx
  call: '0xa13baf47339d63b743e7da8741db5456dac1e556'
  fn: lastFinalizedBatchIndex()(uint256)
  is: 520996
  says: the last finalized batch is 520,996
  for:
  - notes
- id: paused
  call: '0xa13baf47339d63b743e7da8741db5456dac1e556'
  fn: paused()(bool)
  is: false
  says: ScrollChain is not paused
  for:
  - notes
- id: m-owner
  call: '0x4cea3e866e7c57fd75cb0ca3e9f5f1151d4ead3f'
  fn: owner()(address)
  is: '0x798576400f7d662961ba15c6b3f3d813447a26a6'
  says: ScrollOwner 0x79857640 owns the verifier registry
  for:
  - justification
- id: so-role
  call: '0x798576400f7d662961ba15c6b3f3d813447a26a6'
  fn: callableRoles(address,bytes4)(bytes32[])
  args:
  - '0x4cea3e866e7c57fd75cb0ca3e9f5f1151d4ead3f'
  - '0x95512306'
  is:
  - '0xa35737ada2a80e3013b3b2c3a23e5f55c43393a64348742b3518ec0eff3de8e6'
  says: one role may call updateVerifier through ScrollOwner
  for:
  - justification
- id: so-n
  call: '0x798576400f7d662961ba15c6b3f3d813447a26a6'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xa35737ada2a80e3013b3b2c3a23e5f55c43393a64348742b3518ec0eff3de8e6'
  is: 1
  says: one account holds it
  for:
  - justification
- id: so-m
  call: '0x798576400f7d662961ba15c6b3f3d813447a26a6'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xa35737ada2a80e3013b3b2c3a23e5f55c43393a64348742b3518ec0eff3de8e6'
  - 0
  is: '0x0cd4c0f24a0a9f3e2fe80ed385d8ad5a2ffeca44'
  says: the timelock 0x0cd4c0f2 holds it
  for:
  - action
  - justification
  - what
- id: t-delay
  call: '0x0cd4c0f24a0a9f3e2fe80ed385d8ad5a2ffeca44'
  fn: getMinDelay()(uint256)
  is: 0
  says: that timelock has no delay
  for:
  - justification
- id: t-prop
  call: '0x0cd4c0f24a0a9f3e2fe80ed385d8ad5a2ffeca44'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1'
  - '0xcca54b0916cee2186b47e9709bedcb7041a8f761'
  is: true
  says: Safe 0xcca54b09 is a proposer of the timelock
  for:
  - action
  - justification
  - what
- id: t-exec
  call: '0x0cd4c0f24a0a9f3e2fe80ed385d8ad5a2ffeca44'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63'
  - '0xcca54b0916cee2186b47e9709bedcb7041a8f761'
  is: true
  says: and an executor
  for:
  - action
  - justification
- id: safe-thr
  call: '0xcca54b0916cee2186b47e9709bedcb7041a8f761'
  fn: getThreshold()(uint256)
  is: 3
  says: the Safe needs 3 signatures
  for:
  - justification
- id: msg-rollup
  call: '0x6774bcbd5cecef1336b5300fb5186a12ddd8b367'
  fn: rollup()(address)
  is: '0xa13baf47339d63b743e7da8741db5456dac1e556'
  says: the L1 messenger reads ScrollChain
  for:
  - what
  - whose
- id: msg-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6774bcbd5cecef1336b5300fb5186a12ddd8b367'
  is: '9534059722096410311309'
  says: the L1 messenger holds 9,534 ETH of bridged deposits
  for:
  - whose
- id: upd-x
  call: '0x4cea3e866e7c57fd75cb0ca3e9f5f1151d4ead3f'
  data: '0x95512306000000000000000000000000000000000000000000000000000000000000000700000000000000000000000000000000000000000000000000000000000927c000000000000000000000000033996cc9eee2dc20b10b8e57d313d0facc7a0828'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'Ownable: caller is not the owner'
  says: a plain account cannot
  for:
  - justification
- id: s-commit
  source: '0x0a20703878e68e587c59204cc0ea86098b8c3ba7'
  file: src/L1/rollup/ScrollChain.sol
  line: 347
  has: _commitBatchesFromV7(version, parentBatchHash, lastBatchHash, false);
  says: the sequencer commits batches only through the version-7-and-up path
  for:
  - evidence-2
  - what
- id: s-enfc
  source: '0x0a20703878e68e587c59204cc0ea86098b8c3ba7'
  file: src/L1/rollup/ScrollChain.sol
  line: 440
  has: _commitBatchesFromV7(version, parentBatchHash, batchHash, true);
  says: enforced-mode commits use the same path
  for:
  - what
- id: s-done
  source: '0x0a20703878e68e587c59204cc0ea86098b8c3ba7'
  file: src/L1/rollup/ScrollChain.sol
  line: 557
  has: if (batchIndex <= prevBatchIndex) revert ErrorBatchIsAlreadyVerified();
  says: a finalized batch cannot be finalized again
  for:
  - notes
- id: misc
  call: '0xa13baf47339d63b743e7da8741db5456dac1e556'
  fn: miscData()(uint64,uint64,uint32,uint8)
  is:
  - 520996
  - 520996
  - 1794966239
  - 1
  says: 'the last committed and last finalized batch are both 520,996: nothing waits for a proof'
  for:
  - what
- id: get7
  call: '0x4cea3e866e7c57fd75cb0ca3e9f5f1151d4ead3f'
  fn: getVerifier(uint256,uint256)(address)
  args:
  - 7
  - 520997
  is: '0xc084a6de8b0f2742396572d6f110ec87ca9329ba'
  says: version 7 routes the next batch to 0xc084a6de
  for:
  - evidence-1
  - what
- id: get8
  call: '0x4cea3e866e7c57fd75cb0ca3e9f5f1151d4ead3f'
  fn: getVerifier(uint256,uint256)(address)
  args:
  - 8
  - 520997
  is: '0xa8d4702aa5c09af5dd1323e1842a43789021f485'
  says: version 8 routes the next batch to 0xa8d4702a
  for:
  - evidence-1
  - what
- id: get9
  call: '0x4cea3e866e7c57fd75cb0ca3e9f5f1151d4ead3f'
  fn: getVerifier(uint256,uint256)(address)
  args:
  - 9
  - 520997
  is: '0x4af7f3abd780fbd319c4356a219100a45f85ddb5'
  says: version 9 routes the next batch to 0x4af7f3ab
  for:
  - evidence-1
  - what
- id: get10
  call: '0x4cea3e866e7c57fd75cb0ca3e9f5f1151d4ead3f'
  fn: getVerifier(uint256,uint256)(address)
  args:
  - 10
  - 520997
  is: '0xb15417122fb6e853d84e498517268d33d7301e74'
  says: version 10 routes the next batch to 0xb1541712
  for:
  - evidence-1
  - what
- id: get11
  call: '0x4cea3e866e7c57fd75cb0ca3e9f5f1151d4ead3f'
  fn: getVerifier(uint256,uint256)(address)
  args:
  - 11
  - 520997
  is: '0x0000000000000000000000000000000000000000'
  says: version 11 has no verifier
  for:
  - what
- id: p7
  call: '0xc084a6de8b0f2742396572d6f110ec87ca9329ba'
  fn: plonkVerifier()(address)
  is: '0x39854df30b3482ef546f68b8981fae5a2c426ea4'
  says: 0xc084a6de uses verifier 0x39854df3
  for:
  - evidence-1
  - what
- id: p8
  call: '0xa8d4702aa5c09af5dd1323e1842a43789021f485'
  fn: plonkVerifier()(address)
  is: '0x39854df30b3482ef546f68b8981fae5a2c426ea4'
  says: 0xa8d4702a uses verifier 0x39854df3
  for:
  - evidence-1
  - what
- id: p9
  call: '0x4af7f3abd780fbd319c4356a219100a45f85ddb5'
  fn: plonkVerifier()(address)
  is: '0x749fc77a1a131632a8b88e8703e489557660c75e'
  says: 0x4af7f3ab uses verifier 0x749fc77a
  for:
  - evidence-1
  - what
- id: p10
  call: '0xb15417122fb6e853d84e498517268d33d7301e74'
  fn: plonkVerifier()(address)
  is: '0x0d2a59fd7060460f07c30c2817b4e79576da01c6'
  says: 0xb1541712 uses verifier 0x0d2a59fd
  for:
  - evidence-1
  - what
- id: l7
  call: '0x4cea3e866e7c57fd75cb0ca3e9f5f1151d4ead3f'
  fn: legacyVerifiersLength(uint256)(uint256)
  args:
  - 7
  is: 1
  says: version 7 has one legacy entry
  for:
  - what
- id: leg7
  call: '0x4cea3e866e7c57fd75cb0ca3e9f5f1151d4ead3f'
  fn: getVerifier(uint256,uint256)(address)
  args:
  - 7
  - 364587
  is: '0xbb08c87a2e871fcf3d86c4f7ed03dec8b66297ba'
  says: that legacy entry is 0xbb08c87a, for batches up to 364,587
  for:
  - what
- id: l8
  call: '0x4cea3e866e7c57fd75cb0ca3e9f5f1151d4ead3f'
  fn: legacyVerifiersLength(uint256)(uint256)
  args:
  - 8
  is: 0
  says: version 8 has no legacy entry
  for:
  - what
- id: l9
  call: '0x4cea3e866e7c57fd75cb0ca3e9f5f1151d4ead3f'
  fn: legacyVerifiersLength(uint256)(uint256)
  args:
  - 9
  is: 0
  says: version 9 has no legacy entry
  for:
  - what
- id: l10
  call: '0x4cea3e866e7c57fd75cb0ca3e9f5f1151d4ead3f'
  fn: legacyVerifiersLength(uint256)(uint256)
  args:
  - 10
  is: 0
  says: version 10 has no legacy entry
  for:
  - what
- id: plonkw
  call: '0x33996cc9eee2dc20b10b8e57d313d0facc7a0828'
  fn: plonkVerifier()(address)
  is: '0x9f66505cb1626d06b50ef2597f41de6686e8f79a'
  says: wrapper 0x33996cc9 hands proofs to this contract
  for:
  - justification
  - what
- id: reuse
  call: '0x4cea3e866e7c57fd75cb0ca3e9f5f1151d4ead3f'
  data: '0x95512306000000000000000000000000000000000000000000000000000000000000000700000000000000000000000000000000000000000000000000000000000927c000000000000000000000000033996cc9eee2dc20b10b8e57d313d0facc7a0828'
  from: '0x798576400f7d662961ba15c6b3f3d813447a26a6'
  is: 0x
  says: ScrollOwner can register wrapper 0x33996cc9 again for version 7 from batch 600,000
  for:
  - action
  - justification
  - what
- id: pair
  bytecode: '0x9f66505cb1626d06b50ef2597f41de6686e8f79a'
  has: 60085afa
  says: the code calls the BN254 pairing precompile
  for:
  - evidence-3
  - what
- id: mul
  bytecode: '0x9f66505cb1626d06b50ef2597f41de6686e8f79a'
  has: 60075afa
  says: the code calls the BN254 multiplication precompile
  for:
  - evidence-3
- id: code
  code: '0x9f66505cb1626d06b50ef2597f41de6686e8f79a'
  is: contract
  bytes: 18498
  says: the address holds 18,498 bytes of code
  for:
  - evidence-3
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode), for 0x9f66505c
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review13 (0x9f66505c deployer, wrapper and caller trace; Scroll verifier registry reads)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: LOW
- study: top-callers-classification
  who: Review14 (verified source of the current verifier, verifier registry and bridge reads)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode), for 0x39854df3
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review01 (0x39854df3 creator, last caller trace, bytecode constants, verifier registry reads)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
reviews:
- who: r-9f66505c-d, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: Quantum exposure (PQ-7): a retired Scroll Halo2Verifier (BN254 PLONK; verified on Sourcify, name
    and verification refreshed by the reader from the tool) that no batch reaches at the block; ScrollOwner, through
    the Safe 0xcca54b09''s zero-delay timelock, could register its wrapper again with one updateVerifier call, so
    it is dormant (AUTHOR.md lines 163-166): LOW (candidate). Re-rated MEDIUM to LOW. Refuter agreed on the facts
    before the refresh.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Code facts corrected: this address has no verified source of its own and the card quotes none; the issue, rating and other claims hold as the checks show."
  claims: "7d76d74b61c24ab555a08b57b540bcee279cc93d310b046c8a71c75f7a84d30e"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: No live batch version is routed to this verifier; only the Scroll Safe can route one here, and other verifiers finalize batches, so nobody waits for it."
  claims: "d878b166b2b6a68e0c9a785b699b0ee0d5a25375f2c80facb693499f4638b671"
related: []
---

## What happens

Dormant: no batch reaches it at the block. No router entry names its wrapper 0x33996cc9 any more. If the Scroll Safe re-registers 0x33996cc9, the setup trapdoor lets a prover finalize a false withdraw root the L1 messenger pays against.

## Evidence

- [MultipleVersionRollupVerifier](https://etherscan.io/address/0x4cea3e866e7c57fd75cb0ca3e9f5f1151d4ead3f#code) sends the next batch of versions 7 to 10 to wrappers using other verifiers.
- [ScrollChain](https://etherscan.io/address/0x0a20703878e68e587c59204cc0ea86098b8c3ba7#code) commits only versions 7 and up and checks the bundle proof before storing the withdraw root.
- [The code](https://etherscan.io/address/0x9f66505cb1626d06b50ef2597f41de6686e8f79a#code) calls the BN254 multiplication and pairing precompiles.

## Reviewer notes

### Mechanism

ScrollChain (proxy 0xa13baf47, implementation 0x0a207038) checks bundle proofs through MultipleVersionRollupVerifier 0x4cea3e86 (verifyBundleProof, line 686) and then stores the withdraw root (line 577) that the L1 messenger 0x6774bcbd pays against. Wrapper 0x33996cc9 hands proofs to this Halo2 KZG verifier on BN254. No router entry names wrapper 0x33996cc9: versions 7 to 10 resolve to other wrappers for the next batch, version 11 has none, and the only legacy entry (version 7) is 0xbb08c87a. At the block the last committed and last finalized batch are both 520,996, so nothing waits on this verifier. Path to reopen: ScrollOwner 0x79857640 owns the router; updateVerifier reaches it only through one role held by timelock 0x0cd4c0f2 (zero delay), whose proposer and executor is Safe 0xcca54b09 (3 of 4). A call from ScrollOwner registering 0x33996cc9 for version 7 from batch 600,000 succeeds; a plain account reverts. Gates before the proof once rerouted: the prover allow-list in normal mode, or any top-level caller in enforced batch mode. The Safe's owners' own ECDSA keys could reopen the path.

### Checks

- Etherscan shows source for 0x9f66505cb1626d06b50ef2597f41de6686e8f79a only as a Similar Match of 0xd1638c0c7bd6bf49d655d855d353ac8b4f949582 (Halo2Verifier), so this address has no verified source of its own.
- Header facts: this address alone, at block 26,438,999.
- Ruled out: Not-affected (no batch reaches it): rejected because the Scroll Safe could register this wrapper again with one updateVerifier call (reuse).
- Ruled out: Other timelock proposers may exist: the role is not enumerable, and only the Scroll Safes named in public lists were tested.
- Ruled out: Existing candidate card contract-9f66505c-plonk-verifier-bn254 covers this address.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-27: code facts corrected (#5760): this address has no verified source of its own. Nothing else changes.
- 2026-12-28: LOW kept under the closed-path ruling (#5908): the router sends live versions elsewhere, only the Scroll Safe can change that (updateVerifier), and other verifiers finalize every batch, so nobody is stranded. Reason line reworded.
