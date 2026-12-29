---
id: daimop256verifier-78337799-dcap-p256-collateral
format: 2
title: Jovay's old P-256 verifier checks Intel collateral a quantum attacker forges
status: confirmed
severity: LOW
justification: "Jovay's rollup no longer uses it, and its owner can make a post-quantum account the only one that submits proofs."
category: classical-exposure
pattern: PQ-9
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x783377992fca09009ead952d4fba6519e25726b4'
  name: DaimoP256Verifier
  project: jovay
  code: verified
  code_url: https://etherscan.io/address/0x783377992fca09009ead952d4fba6519e25726b4#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
action: "Add a post-quantum relayer to the rollup and remove both present ones (addRelayer, removeRelayer); setMode(1) does not help."
evidence_level: source
checks:
- id: fallback-verify
  source: '0x783377992fca09009ead952d4fba6519e25726b4'
  file: script/utils/DaimoP256Verifier.sol
  has: 'uint256 ret = ecdsa_verify(hash, r, s, [x, y]) ? 1 : 0;'
  line: 37
  says: The fallback returns the result of ECDSA verification against the caller-supplied key.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: return-check
  source: '0x783377992fca09009ead952d4fba6519e25726b4'
  file: script/utils/DaimoP256Verifier.sol
  has: return r_x % n == r;
  line: 83
  says: A signature is accepted when the recomputed x coordinate equals r.
  for:
  - evidence-2
  - what
- id: curve-n
  source: '0x783377992fca09009ead952d4fba6519e25726b4'
  file: script/utils/DaimoP256Verifier.sol
  has: uint256 constant n = 0xFFFFFFFF00000000FFFFFFFFFFFFFFFFBCE6FAADA7179E84F3B9CAC2FC632551;
  line: 54
  says: The curve order constant is that of P-256.
  for:
  - evidence-2
  - justification
  - what
- id: rollup-reads
  call: "0xe0a28b8918a62edb825055221a1df12c7c81bac1"
  fn: "tee_verifier()(address)"
  is: "0xa7aded125cb4663c0ddb1a563d03df158b191c0b"
  says: "Jovay's rollup takes its TEE proofs from 0xa7aded12"
  for: [what, justification, notes]
- id: rollup-code
  storage: "0xe0a28b8918a62edb825055221a1df12c7c81bac1"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000bf55506bcd75fc54e4a73d761f9efec064e22c1a"
  says: "the implementation behind the rollup"
  for: [notes]
- id: rollup-mode
  call: "0xe0a28b8918a62edb825055221a1df12c7c81bac1"
  fn: "mode()(uint32)"
  is: 0
  says: "in mode 0 a TEE proof alone finalizes a batch"
  for: [what, notes]
- id: gate-source
  source: "0xbf55506bcd75fc54e4a73d761f9efec064e22c1a"
  file: "Rollup.sol"
  lines: [312, 318]
  has: ") external override OnlyRelayer whenNotPaused whenActive {"
  says: "verifyBatch, the only function that takes a proof, admits relayers only"
  for: [what, justification, action, notes]
- id: gate-rule
  source: "0xbf55506bcd75fc54e4a73d761f9efec064e22c1a"
  file: "Rollup.sol"
  line: 127
  has: "require(isRelayer[_msgSender()]"
  says: "that modifier refuses every caller not on the relayer list"
  for: [justification, notes]
- id: gate-refuses
  call: "0xe0a28b8918a62edb825055221a1df12c7c81bac1"
  data: "0x7256b753000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x2222222222222222222222222222222222222222"
  reverts_with: "sender is not relayer"
  says: "verifyBatch from an account that is not a relayer is refused"
  for: [what, justification, notes]
- id: relayer
  call: "0xe0a28b8918a62edb825055221a1df12c7c81bac1"
  fn: "isRelayer(address)(bool)"
  args: ["0xa217ee134cb95b1ab56ef83a33956e5a979bf6e7"]
  is: true
  says: "this account is a relayer"
  for: [what, notes]
- id: relayer-plain
  code: "0xa217ee134cb95b1ab56ef83a33956e5a979bf6e7"
  is: "empty"
  says: "it has no code"
  for: [what, notes]
- id: relayer-key
  nonce: "0xa217ee134cb95b1ab56ef83a33956e5a979bf6e7"
  min: 10137
  says: "it has sent transactions, so its public key is known"
  for: [what, notes]
- id: relayer-2
  call: "0xe0a28b8918a62edb825055221a1df12c7c81bac1"
  fn: "isRelayer(address)(bool)"
  args: ["0xae13ce4cd416cb4598865aa5ac8d13532bd3cd99"]
  is: true
  says: "a second account is a relayer too"
  for: [what, notes]
- id: relayer-2-plain
  code: "0xae13ce4cd416cb4598865aa5ac8d13532bd3cd99"
  is: "empty"
  says: "it has no code either"
  for: [what, notes]
- id: relayer-2-key
  nonce: "0xae13ce4cd416cb4598865aa5ac8d13532bd3cd99"
  min: 10130
  says: "it has sent transactions, so its public key is known"
  for: [what, notes]
- id: remove-2
  call: "0xe0a28b8918a62edb825055221a1df12c7c81bac1"
  data: "0x60f0a5ac000000000000000000000000ae13ce4cd416cb4598865aa5ac8d13532bd3cd99"
  from: "0xa1e7758a84b40ba7aa1a80b3d3096e918a7950bb"
  is: "0x"
  says: "the owner can take the second relayer off the list as well"
  for: [justification, action, notes]
- id: add
  call: "0xe0a28b8918a62edb825055221a1df12c7c81bac1"
  data: "0xdd39f00d0000000000000000000000002222222222222222222222222222222222222222"
  from: "0xa1e7758a84b40ba7aa1a80b3d3096e918a7950bb"
  is: "0x"
  says: "the rollup's owner can add another relayer"
  for: [justification, action, notes]
- id: remove
  call: "0xe0a28b8918a62edb825055221a1df12c7c81bac1"
  data: "0x60f0a5ac000000000000000000000000a217ee134cb95b1ab56ef83a33956e5a979bf6e7"
  from: "0xa1e7758a84b40ba7aa1a80b3d3096e918a7950bb"
  is: "0x"
  says: "and take the first relayer off the list"
  for: [action, notes]
- id: add-stranger
  call: "0xe0a28b8918a62edb825055221a1df12c7c81bac1"
  data: "0xdd39f00d0000000000000000000000002222222222222222222222222222222222222222"
  from: "0x2222222222222222222222222222222222222222"
  reverts_with: "0x118cdaa7"
  says: "another account cannot add a relayer"
  for: [justification, notes]
- id: add-rule
  source: "0xbf55506bcd75fc54e4a73d761f9efec064e22c1a"
  file: "Rollup.sol"
  line: 512
  has: "require(_account.code.length == 0"
  says: "an account must have no code at the moment it is added"
  for: [notes]
- id: rollup-owner
  call: "0xe0a28b8918a62edb825055221a1df12c7c81bac1"
  fn: "owner()(address)"
  is: "0xa1e7758a84b40ba7aa1a80b3d3096e918a7950bb"
  says: "the rollup's owner"
  for: [justification, action, notes]
- id: owner-plain
  code: "0xa1e7758a84b40ba7aa1a80b3d3096e918a7950bb"
  is: "empty"
  says: "the owner is an account without code"
  for: [notes]
- id: genesis-owner
  source: "0xbf55506bcd75fc54e4a73d761f9efec064e22c1a"
  file: "Rollup.sol"
  line: 207
  has: "external onlyOwner {"
  says: "writing a state root without a proof is the owner's"
  for: [notes]
- id: zk-verifier
  call: "0xe0a28b8918a62edb825055221a1df12c7c81bac1"
  fn: "zk_verifier()(address)"
  is: "0xb941a92539a214426e3350a61aaa9aa55c5ba2ff"
  says: "the ZK side of the rollup is the router 0xb941a925"
  for: [action, notes]
- id: zk-sp1
  source: "0xb941a92539a214426e3350a61aaa9aa55c5ba2ff"
  file: "ZKVerifierRouter.sol"
  line: 103
  has: "ISP1Verifier(zkVerifier).verifyProof(programVk, publicInputHash, proof);"
  says: "that router checks SP1 proofs, which rest on BN254 pairings"
  for: [action, notes]
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode), filed under daimo-p256-verifier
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
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only relayers submit proofs to Jovay's rollup; both are plain accounts its owner can remove and replace by a post-quantum one, in one setting each: LOW."
  claims: "284063aaf59b97e0564720585a39d9b02a7f06b9d9cf322fde5145037e163039"
related: []
---

## What happens

This contract verifies P-256 (secp256r1) ECDSA signatures behind a precompile-style fallback. It returns 1 when the signature matches the given public key. Anyone who recovers the signing private key with a quantum computer can produce signatures that pass.

## Evidence

- [fallback](https://etherscan.io/address/0x783377992fca09009ead952d4fba6519e25726b4#code) takes hash, r, s and public key and returns the ecdsa_verify result.
- [ecdsa_verify](https://etherscan.io/address/0x783377992fca09009ead952d4fba6519e25726b4#code) accepts when the recomputed x coordinate equals r on the P-256 curve.

## Reviewer notes

### Mechanism

fallback (line 26) rejects input that is not 160 bytes. Otherwise it decodes hash, r, s, x and y (lines 31-35) and calls ecdsa_verify (line 37). ecdsa_verify checks r and s against the curve order n (line 69) and checks that the key lies on the curve (line 73). It then computes uG+vQ with ecZZ_mulmuladd and accepts when r_x % n == r (line 83). Per kev's finding, this is the immutable P256_VERIFIER of Jovay's first PCCS DAOs. Those DAOs use it to check Intel-signed TCB, enclave identity and CRL collateral in their upsert functions. Those checks only hold while P-256 is unbroken. The rollup has since moved to a new router, 0xa7aded12, that uses the 0x100 precompile. The rollup's verifyBatch admits relayers only, and its owner, one account, sets that list. It holds two plain accounts, 0xa217ee13 and 0xae13ce4c: the only addRelayer calls ever made, and none was removed (traces, a reading). Both have to go. A relayer must have no code when it is added. Requiring ZK proofs too (setMode(1)) does not help: those are SP1 proofs on BN254, which a quantum computer forges as well.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The contract holds no funds itself.
- Ruled out: It is no longer on the Rollup's live verification path, according to kev's finding.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: LOW kept (#5908), for another reason: the relayer list. The old reason named ZK proofs, which are forgeable too, and low value, which is no ground for a rating.
