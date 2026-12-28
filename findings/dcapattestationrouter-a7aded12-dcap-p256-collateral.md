---
id: dcapattestationrouter-a7aded12-dcap-p256-collateral
format: 2
title: Jovay TEE router trusts P-256 quote signatures a quantum attacker could forge
status: confirmed
severity: LOW
justification: "Only relayers can submit these proofs to the rollup, and its owner can make a post-quantum account the relayer."
category: classical-exposure
pattern: PQ-9
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa7aded125cb4663c0ddb1a563d03df158b191c0b'
  name: DCAPAttestationRouter
  project: jovay
  code: verified
  code_url: https://etherscan.io/address/0xa7aded125cb4663c0ddb1a563d03df158b191c0b#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa1e7758a84b40ba7aa1a80b3d3096e918a7950bb'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2166
impact: funds-loss
action: "Add a post-quantum relayer to the rollup and remove both present ones (addRelayer, removeRelayer); setMode(1) does not help."
evidence_level: source
checks:
- id: c1
  source: '0xa7aded125cb4663c0ddb1a563d03df158b191c0b'
  file: src/TEECacheVerifier.sol
  line: 219
  has: bool success = P256Verifier.ecdsaVerify(sha256(localAttestationData), ecdsa256BitSignature, ecdsaAttestationKey);
  says: V3 quotes are accepted on a P-256 ECDSA check
  for:
  - what
- id: c2
  source: '0xa7aded125cb4663c0ddb1a563d03df158b191c0b'
  file: src/TEECacheVerifier.sol
  line: 253
  has: bool success = P256Verifier.ecdsaVerify(sha256(localAttestationData), ecdsa256BitSignature, ecdsaAttestationKey);
  says: V4 quotes are accepted on a P-256 ECDSA check
  for:
  - action
  - evidence-1
  - justification
  - what
- id: c3
  source: '0xa7aded125cb4663c0ddb1a563d03df158b191c0b'
  file: src/TEECacheVerifier.sol
  line: 292
  has: bool success = P256Verifier.ecdsaVerify(sha256(localAttestationData), ecdsa256BitSignature, ecdsaAttestationKey);
  says: V5 quotes are accepted on a P-256 ECDSA check
  for:
  - evidence-3
  - what
- id: c4
  source: '0xa7aded125cb4663c0ddb1a563d03df158b191c0b'
  file: ../libraries/lib/automata-dcap-attestation/evm/contracts/utils/P256Verifier.sol
  line: 22
  has: function ecdsaVerify(bytes32 messageHash, bytes memory signature, bytes memory key)
  says: ecdsaVerify takes a message hash, signature and key
  for:
  - evidence-2
  - what
- id: c5
  source: '0xa7aded125cb4663c0ddb1a563d03df158b191c0b'
  file: ../libraries/lib/automata-dcap-attestation/evm/contracts/utils/P256Verifier.sol
  line: 34
  has: (bool success, bytes memory ret) = P256_VERIFIER.staticcall(args);
  says: ecdsaVerify calls the P256_VERIFIER
  for:
  - action
  - evidence-2
  - justification
  - what
- id: code
  code: '0xa7aded125cb4663c0ddb1a563d03df158b191c0b'
  is: contract
  bytes: 5072
  says: The address holds contract code
  for:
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
  claims: "72d05f4f69ace6f4bf5c9ca15a47a44b81eab8c033c14a9995e1567313ed70c1"
related: []
---

## What happens

This contract checks Intel TEE attestation quotes for Jovay's rollup. It accepts a quote when a P-256 ECDSA signature over it verifies. A quantum attacker who recovers that key, and the key of one of the rollup's relayers, can finalize a false state.

## Evidence

- [_verifyQuoteV4](https://etherscan.io/address/0xa7aded125cb4663c0ddb1a563d03df158b191c0b#code) accepts a quote only if ecdsaVerify succeeds on the attestation key.
- [ecdsaVerify](https://etherscan.io/address/0xa7aded125cb4663c0ddb1a563d03df158b191c0b#code) passes the signature and key to the P256_VERIFIER through a staticcall.
- [_verifyQuoteV5](https://etherscan.io/address/0xa7aded125cb4663c0ddb1a563d03df158b191c0b#code) uses the same P-256 check for TDX version 5 quotes.

## Reviewer notes

### Mechanism

verifyAndAttestOnChain dispatches by quote version to _verifyQuoteV3, _verifyQuoteV4 or _verifyQuoteV5 (lines 219, 253, 292). Each hashes the header and body with sha256. Each calls P256Verifier.ecdsaVerify (line 22) with the quote's 64-byte signature and 64-byte attestation key. ecdsaVerify does a staticcall to P256_VERIFIER (line 34). On success, the function returns the 32-byte commitment taken from the report data. Jovay's rollup, in mode 0, finalizes a batch on this commitment alone. The rollup's verifyBatch admits relayers only, and its owner, one account, sets that list. It holds two plain accounts, 0xa217ee13 and 0xae13ce4c: the only addRelayer calls ever made, and none was removed (traces, a reading). Both have to go. A relayer must have no code when it is added. Requiring ZK proofs too (setMode(1)) does not help: those are SP1 proofs on BN254, which a quantum computer forges as well. Cached keys are managed by addKey, deleteKey and clearCache under owner or authorized control. Uncached quotes go through Automata's quote verifiers, which check Intel's PCK chain and collateral with P-256 (SigVerifyBase.verifySignature, line 38).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: This contract holds no funds itself
- Ruled out: How keys enter the cache was not traced

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: LOW kept (#5908), for another reason: the relayer list. The old reason named ZK proofs, which are forgeable too, and a small escrow, which is no ground for a rating.
