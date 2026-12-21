---
id: l1resolver-b0112dd3-rotate-signer-before-migrating
format: 2
title: Rotate approved L1Resolver signers before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Signatures are recovered with ECDSA and matched to approved addresses; the owner can replace them.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb0112dd35caa879fd0e0ec546d2946776c05983a'
  name: L1Resolver
  code: verified
  code_url: https://etherscan.io/address/0xb0112dd35caa879fd0e0ec546d2946776c05983a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7ab12fc240e6bb92eb73942679b4726aeff54587'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have the owner approve a new signer with addSigners and remove the old one with removeSigner before that
  signer's account takes real code.
evidence_level: source
checks:
- id: natspec
  source: '0xb0112dd35caa879fd0e0ec546d2946776c05983a'
  file: src/L1/L1Resolver.sol
  lines:
  - 14
  - 15
  has: Ethereum-mainnet resolver for `rhns.id`
  says: the contract is the Ethereum-mainnet resolver for rhns.id
  for:
  - what
- id: lookup
  source: '0xb0112dd35caa879fd0e0ec546d2946776c05983a'
  file: src/L1/L1Resolver.sol
  lines:
  - 170
  - 179
  has: revert OffchainLookup(address(this), urls, callData, L1Resolver.resolveWithProof.selector, callData);
  says: _resolveOrLookup reverts with OffchainLookup naming the gateway and resolveWithProof
  for:
  - what
- id: recover
  source: '0xb0112dd35caa879fd0e0ec546d2946776c05983a'
  file: src/lib/SignatureVerifier.sol
  line: 32
  has: address signer = ECDSA.recover(makeSignatureHash(address(this), expires, request, result), sig);
  says: verify recovers the response signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: precompile
  source: '0xb0112dd35caa879fd0e0ec546d2946776c05983a'
  file: lib/solady/src/utils/ECDSA.sol
  line: 71
  has: result := mload(staticcall(gas(), 1, 0x00, 0x80, 0x01, 0x20))
  says: the recovery calls precompile 1 with all gas and leaves result zero on empty output
  for:
  - what
- id: callback
  source: '0xb0112dd35caa879fd0e0ec546d2946776c05983a'
  file: src/L1/L1Resolver.sol
  lines:
  - 151
  - 155
  has: if (!signers[signer]) revert InvalidSigner();
  says: resolveWithProof reverts unless the recovered address is approved in signers
  for:
  - evidence-1
  - justification
  - what
- id: add
  source: '0xb0112dd35caa879fd0e0ec546d2946776c05983a'
  file: src/L1/L1Resolver.sol
  line: 93
  has: function addSigners(address[] calldata signers_) external onlyOwner {
  says: addSigners is owner-guarded and adds approved signers
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove
  source: '0xb0112dd35caa879fd0e0ec546d2946776c05983a'
  file: src/L1/L1Resolver.sol
  line: 101
  has: function removeSigner(address signer) external onlyOwner {
  says: removeSigner is owner-guarded and removes an approved signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xb0112dd35caa879fd0e0ec546d2946776c05983a'
  fn: owner()(address)
  is: '0x7ab12FC240e6bb92eb73942679b4726aeFF54587'
  says: the owner that can call addSigners and removeSigner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x7ab12fc240e6bb92eb73942679b4726aeff54587'
  is: empty
  says: the owner's account has no code
  for:
  - action
  - justification
  - what
- id: ownernonce
  nonce: '0x7ab12fc240e6bb92eb73942679b4726aeff54587'
  is: 0
  says: the owner's account has sent no transactions and its key is presumed live
  for:
  - action
  - what
- id: deploylog
  logs: '0xb0112dd35caa879fd0e0ec546d2946776c05983a'
  topic: '0xf0c86dfb7b670da451b3fbaafd9115373f8c42c5db463a2ca764520a57c7f9b1'
  from: 26195411
  to: 26195411
  has: 2587e5fee53a1e191f9346b7fe620ac49c817601
  says: the creation-block AddedSigners log lists the signer
  for:
  - evidence-3
- id: approved
  call: '0xb0112dd35caa879fd0e0ec546d2946776c05983a'
  fn: signers(address)(bool)
  args:
  - '0x2587e5fee53a1e191f9346b7fe620ac49c817601'
  is: true
  says: the signer is approved in the signers mapping at the block
  for:
  - evidence-3
  - what
- id: signercode
  code: '0x2587e5fee53a1e191f9346b7fe620ac49c817601'
  is: empty
  says: the approved signer's account has no code at the block
  for:
  - evidence-3
  - what
- id: signernonce
  nonce: '0x2587e5fee53a1e191f9346b7fe620ac49c817601'
  is: 0
  says: the approved signer's account has sent no transactions
  for:
  - notes
- id: root
  call: '0xb0112dd35caa879fd0e0ec546d2946776c05983a'
  fn: rootResolver()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: rootResolver is unset at the block
  for:
  - notes
- id: selfcode
  code: '0xb0112dd35caa879fd0e0ec546d2946776c05983a'
  is: contract
  bytes: 5543
  says: this address holds the contract's own code, not a proxy delegation
  for:
  - notes
- id: no1271
  bytecode: '0xb0112dd35caa879fd0e0ec546d2946776c05983a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no1271legacy
  bytecode: '0xb0112dd35caa879fd0e0ec546d2946776c05983a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-b0112dd3, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-130, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated INFORMATIONAL (PQ-17, migration-notice): L1Resolver checks an ECDSA signature against
    its approved-signer mapping, which the live owner (code-less EOA, nonce 0) can change with addSigners/removeSigner.
    At block 26,438,999 the approved signer 0x2587e5fee53a1e191f9346b7fe620ac49c817601 has no code (nonce 0) and
    the creation AddedSigners log lists only it; no ERC-1271 path; recovery forwards all gas. A signer account taking
    real code stops recovering until replaced, a 7702 delegation keeps working. Refuter agreed; no correction.'
- who: "reader-130"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims hold: resolveWithProof recovers ECDSA against approved signers; owner can addSigners/removeSigner; approved signer code-less and owner live; no ERC-1271; later signer logs not claimed."
  claims: "bb9fefb3b3f3ced987f39cce4952116b46740146fe90d0fffaee45454f111e43"
related: []
---

## What happens

This ENS resolver answers rhns.id lookups by CCIP-read. resolveWithProof checks that an ECDSA signature recovers to an approved signer; an approved signer has no code, so the signed path is live. A signer taking real code is refused; an EIP-7702 delegation works. The owner can replace signers.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0xb0112dd35caa879fd0e0ec546d2946776c05983a#code) recovers the reply with ECDSA and reverts unless the signer is approved.
- [addSigners and removeSigner](https://etherscan.io/address/0xb0112dd35caa879fd0e0ec546d2946776c05983a#code) require the owner and change the approved signer set.
- The approved signer [0x2587e5fee53a1e191f9346b7fe620ac49c817601](https://etherscan.io/address/0x2587e5fee53a1e191f9346b7fe620ac49c817601) has no code at the block.

## Reviewer notes

### Mechanism

resolveWithProof (L1Resolver.sol lines 151-155) calls SignatureVerifier.verify(extraData, response). verify (SignatureVerifier.sol lines 29-34) decodes (result, expires, sig), rejects an expired response, and recovers the signer with ECDSA.recover(makeSignatureHash(address(this), expires, request, result), sig). ECDSA.recover (solady ECDSA.sol line 71) calls precompile 1 with all gas and leaves the result zero when it returns empty; under EIP-8151 ecrecover returns empty when the recovered account has real code, so signers[address(0)] is false and resolveWithProof reverts InvalidSigner. addSigners (line 93) and removeSigner (line 101) are onlyOwner and change the signers mapping; owner() at the block is 0x7ab12FC240e6bb92eb73942679b4726aeFF54587 (empty code, nonce 0). The creation-block AddedSigners log lists 0x2587e5fee53a1e191f9346b7fe620ac49c817601; signers() is true for it at the block, with empty code and nonce 0. rootResolver() is zero, so lookups fall to OffchainLookup.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with code: the code has no isValidSignature selector (bytecode 0x1626ba7e and 0x20c13b0b absent) and verify calls ECDSA.recover and nothing else.
- Ruled out: A fixed gas amount: ECDSA.recover forwards all gas to precompile 1 (solady ECDSA.sol line 71), so the 3,100-gas increase cannot fail the recovery by itself.
- Ruled out: A signature re-checked later (signature-rechecked): resolveWithProof returns the result in the same call and writes no state; no later step re-checks it.
- Ruled out: A direct path returning a chosen result without a signature: resolveWithProof requires signers[signer]; rootResolver() is zero at the block, so _resolve and the fallback staticcall address(0) and return empty.
- Ruled out: An uninitialized implementation or retired copy: this address holds the contract's own 5,543-byte code, not a proxy or delegation; its creation-block log shows the constructor set the owner and added the signer.
- Ruled out: Other approved signers: the creation-block AddedSigners log is the one log read; later AddedSigners or RemovedSigner events were not scanned, so other approved addresses may exist and are not described.
- Ruled out: Owner unable to act: owner() is 0x7ab12FC240e6bb92eb73942679b4726aeFF54587 with empty code and nonce 0, not a zero, renounced or contract owner.
- Ruled out: Value: value.usd is 0 from the tool's read and whose is left empty; the card makes no claim about tokens held.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
