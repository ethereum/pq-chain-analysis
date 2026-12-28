---
id: contract-b553c325-payy-honk-verifier
format: 2
title: Payy's retired Honk verifier can be re-enabled by the rollup's owner Safe
status: candidate
severity: LOW
justification: "The rollup removed this verifier; only its owner Safe can add it back (addZkVerifier), and another one serves users."
category: classical-exposure
pattern: PQ-7
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb553c325959c8615d9018f00906aec3799b94200'
  project: payy
  code: bytecode
  code_url: https://etherscan.io/address/0xb553c325959c8615d9018f00906aec3799b94200#code
  copies: 1
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
action: Keep this verifier disabled in RollupV1 and never re-add it with addZkVerifier from the owner Safe.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x367c1eaf14aa06b78ce76bd0243297de79d85270'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x7d8837b547f4fea0053571cb149e845fc58e9b2d'
  says: Payy's rollup proxy runs RollupV1 0x7d8837b5
  for:
  - notes
- id: key0
  call: '0x367c1eaf14aa06b78ce76bd0243297de79d85270'
  fn: zkVerifierKeys(uint256)(bytes32)
  args:
  - 0
  is: '0x0701c58cb73e870b8da74294bb1a820e346546e4d3cdca393aa84d3716d3787c'
  says: the rollup's first verifier key
  for:
  - notes
- id: key1
  call: '0x367c1eaf14aa06b78ce76bd0243297de79d85270'
  fn: zkVerifierKeys(uint256)(bytes32)
  args:
  - 1
  reverts: true
  says: one key only
  for:
  - notes
- id: ver0
  call: '0x367c1eaf14aa06b78ce76bd0243297de79d85270'
  fn: zkVerifiers(bytes32)(address,uint256,bool)
  args:
  - '0x0701c58cb73e870b8da74294bb1a820e346546e4d3cdca393aa84d3716d3787c'
  is:
  - '0x14dacd534ddc676601b27f41eb541a7951524a2f'
  - 1000
  - true
  says: the enabled key points to 0x14dacd53
  for:
  - justification
- id: now-del
  call: '0x367c1eaf14aa06b78ce76bd0243297de79d85270'
  fn: zkVerifiers(bytes32)(address,uint256,bool)
  args:
  - '0x122d2ac7542fa020cbfff0836b5d0c30898330074b19869179bba49b5db69967'
  is:
  - '0x0000000000000000000000000000000000000000'
  - 0
  - false
  says: at the block that entry is deleted
  for:
  - action
  - justification
  - what
- id: old-key
  call: '0x367c1eaf14aa06b78ce76bd0243297de79d85270'
  fn: zkVerifierKeys(uint256)(bytes32)
  args:
  - 0
  is: '0x122d2ac7542fa020cbfff0836b5d0c30898330074b19869179bba49b5db69967'
  at: 25000000
  says: at block 25,000,000 the rollup's only key was 0x122d2ac7
  for:
  - what
- id: old-ver
  call: '0x367c1eaf14aa06b78ce76bd0243297de79d85270'
  fn: zkVerifiers(bytes32)(address,uint256,bool)
  args:
  - '0x122d2ac7542fa020cbfff0836b5d0c30898330074b19869179bba49b5db69967'
  is:
  - '0xb553c325959c8615d9018f00906aec3799b94200'
  - 1000
  - true
  at: 25000000
  says: that key pointed at this verifier, enabled
  for:
  - what
- id: s-enabled
  source: '0x7d8837b547f4fea0053571cb149e845fc58e9b2d'
  file: contracts/rollup3/RollupV1.sol
  lines:
  - 322
  - 326
  has: zkVerifiers[verificationKeyHash].enabled,
  says: verifyRollup accepts only an enabled verifier key
  for:
  - evidence-1
  - what
- id: s-add
  source: '0x7d8837b547f4fea0053571cb149e845fc58e9b2d'
  file: contracts/rollup3/RollupV1.sol
  lines:
  - 186
  - 202
  has: zkVerifierKeys.push(verificationKeyHash);
  says: every key enabled by addZkVerifier is listed in zkVerifierKeys
  for:
  - notes
- id: s-init
  source: '0x7d8837b547f4fea0053571cb149e845fc58e9b2d'
  file: contracts/rollup3/RollupV1.sol
  line: 138
  has: zkVerifierKeys.push(verifierKeyHash);
  says: the initial key is listed too
  for:
  - notes
- id: s-rm
  source: '0x7d8837b547f4fea0053571cb149e845fc58e9b2d'
  file: contracts/rollup3/RollupV1.sol
  lines:
  - 215
  - 231
  has: delete zkVerifiers[verificationKeyHash];
  says: removeZkVerifier deletes the entry and its key
  for:
  - notes
- id: own
  call: '0x367c1eaf14aa06b78ce76bd0243297de79d85270'
  fn: owner()(address)
  is: '0x230dfb03f078b0d5e705f4624fcc915f3126b40f'
  says: the rollup's owner is Safe 0x230dfb03
  for:
  - action
  - justification
  - what
- id: readd
  call: '0x367c1eaf14aa06b78ce76bd0243297de79d85270'
  from: '0x230dfb03f078b0d5e705f4624fcc915f3126b40f'
  data: '0xd82cbdd9122d2ac7542fa020cbfff0836b5d0c30898330074b19869179bba49b5db69967000000000000000000000000b553c325959c8615d9018f00906aec3799b9420000000000000000000000000000000000000000000000000000000000000003e8'
  is: 0x
  says: the owner Safe can re-enable this verifier with addZkVerifier
  for:
  - action
  - justification
  - what
- id: readd-x
  call: '0x367c1eaf14aa06b78ce76bd0243297de79d85270'
  from: '0x1111111111111111111111111111111111111111'
  data: '0xd82cbdd9122d2ac7542fa020cbfff0836b5d0c30898330074b19869179bba49b5db69967000000000000000000000000b553c325959c8615d9018f00906aec3799b9420000000000000000000000000000000000000000000000000000000000000003e8'
  reverts_with: '0x118cdaa70000000000000000000000001111111111111111111111111111111111111111'
  says: a plain account cannot
  for:
  - justification
  - what
- id: safe-thr
  call: '0x230dfb03f078b0d5e705f4624fcc915f3126b40f'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner Safe needs 2 signatures
  for:
  - justification
- id: code
  code: '0xb553c325959c8615d9018f00906aec3799b94200'
  is: contract
  bytes: 23661
  says: the address holds a 23,661-byte verifier
  for:
  - evidence-2
- id: sel
  selector: '0xb553c325959c8615d9018f00906aec3799b94200'
  fn: verify(bytes,bytes32[])
  says: its entry point is the Honk verify function
  for:
  - evidence-2
  - what
- id: s-prover
  source: '0x7d8837b547f4fea0053571cb149e845fc58e9b2d'
  file: contracts/rollup3/RollupV1.sol
  line: 153
  has: require(provers[msg.sender] == 1, "You are not a prover");
  says: only a registered prover may post a root
  for:
  - evidence-1
  - what
- id: s-vals
  source: '0x7d8837b547f4fea0053571cb149e845fc58e9b2d'
  file: contracts/rollup3/RollupV1.sol
  lines:
  - 342
  - 347
  has: verifyValidatorSignatures(
  says: validator signatures on the new root are checked before the proof
  for:
  - evidence-1
  - what
- id: s-root2
  source: '0x7d8837b547f4fea0053571cb149e845fc58e9b2d'
  file: contracts/rollup3/RollupV1.sol
  line: 364
  has: rootHash = newRoot;
  says: a passing proof sets the new root
  for:
  - what
- id: s-burn
  source: '0x7d8837b547f4fea0053571cb149e845fc58e9b2d'
  file: contracts/rollup3/RollupV1.sol
  lines:
  - 516
  - 523
  has: abi.encodeCall(IERC20.transfer, (recipient, value))
  says: burns in a root pay tokens out of the rollup
  for:
  - what
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x367c1eaf14aa06b78ce76bd0243297de79d85270'
  is: 710762302
  says: the rollup holds 710.76 USDC of its users
  for:
  - what
  - whose
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: review (Review22)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: LOW
reviews:
- who: r-b553c325-r, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: Re-settled after a requeue (as the Hyperlane clones): a Honk verifier whose key is deleted from
    Payy''s rollup 0x367c1eaf; the owner Safe 0x230dfb03 can re-add it with one addZkVerifier call, so it is dormant,
    not closed (AUTHOR.md lines 163-166); a forger also needs the prover''s and validators'' keys; the rollup holds
    710.76 USDC: LOW PQ-7 (candidate). Re-rated MEDIUM to LOW. A refuter agreed again.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The rollup refuses this verifier because it isn't listed; only its owner Safe can list one, and another verifier proves its blocks."
  claims: "71869bb30b9c72ccc1847f1000ad8b3237755306e399f2972785798895e3da5c"
related: []
---

## What happens

Payy's rollup 0x367c1eaf used this BN254 Honk verifier until it was removed; its owner Safe can re-enable it with one addZkVerifier call. Re-enabled, a forged proof plus prover and validator ECDSA keys sets a false root whose burns pay out the rollup's 710.76 USDC.

## Evidence

- [RollupV1](https://etherscan.io/address/0x7d8837b547f4fea0053571cb149e845fc58e9b2d#code) accepts a root only through an enabled verifier key, after prover and validator checks.
- [The verifier](https://etherscan.io/address/0xb553c325959c8615d9018f00906aec3799b94200#code) exposes the Honk verify(bytes,bytes32[]) entry point.

## Reviewer notes

### Mechanism

RollupV1 (proxy 0x367c1eaf, implementation 0x7d8837b5) verifyRollup is onlyProver, requires zkVerifiers[key].enabled, checks validator ECDSA signatures on the new root, then calls verifier.verify(aggrProof, publicInputs) and sets rootHash; burns in a root transfer tokens out (executeBurnToAddress). At block 25,000,000 key 0x122d2ac7 pointed to this verifier; at the block that entry is deleted and the only key 0x0701c58c points to HonkVerifier 0x14dacd53. addZkVerifier is onlyOwner; a call from owner Safe 0x230dfb03 (2 of 4) re-enabling this verifier succeeds, a plain account is refused. Gates before the proof: a registered prover and the validators' signatures, ECDSA keys a quantum attacker can also recover. The Safe owners' own ECDSA keys could reopen the path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Not enabled at the block: the only key points to 0x14dacd53, which has its own card.
- Ruled out: No call reached this address in the 90 days to the block (dossier use).

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: LOW kept under the closed-path ruling (#5908): the rollup refuses a verifier it does not list, only its owner Safe can list one, and 0x14dacd53 proves its blocks, so nobody is stranded. Reason line reworded.
