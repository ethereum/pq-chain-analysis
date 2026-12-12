---
id: somaresolver-10adccea-rotate-signer-before-migrating
format: 2
title: 'SomaResolver: replace the gateway signer before it moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a gateway signer moves its account to real code; the owner can add a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x10adcceac26546aa44d0d9912abf554b51b6a1c9'
  name: SomaResolver
  code: verified
  code_url: https://etherscan.io/address/0x10adcceac26546aa44d0d9912abf554b51b6a1c9#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7fa70944eb2e093ce8199ae617d68cd910e0854b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new gateway signer with addSigner and remove the old one with removeSigner before that signer's account
  moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x10adcceac26546aa44d0d9912abf554b51b6a1c9'
  file: src/SomaResolver.sol
  line: 152
  has: address recovered = ECDSA.recover(digest, sig);
  says: the gateway's answer is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: cmp
  source: '0x10adcceac26546aa44d0d9912abf554b51b6a1c9'
  file: src/SomaResolver.sol
  line: 153
  has: if (!signers[recovered]) revert InvalidSigner();
  says: resolveWithProof reverts with InvalidSigner unless the recovered address is in the stored signer set
  for:
  - evidence-1
  - what
- id: zero-lib
  source: '0x10adcceac26546aa44d0d9912abf554b51b6a1c9'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 190
  - 193
  has: if (signer == address(0)) {
  says: a zero recovery is turned into the InvalidSignature error
  for:
  - justification
  - what
- id: zero-throw
  source: '0x10adcceac26546aa44d0d9912abf554b51b6a1c9'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 276
  - 277
  has: revert ECDSAInvalidSignature();
  says: recover raises that error as ECDSAInvalidSignature
  for:
  - what
- id: sim-zero
  call: '0x10adcceac26546aa44d0d9912abf554b51b6a1c9'
  data: '0xf4d4d2f80000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000ffffffffffffffff00000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000212340000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000011b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xf645eedf'
  says: an answer whose signature recovers zero reverts with ECDSAInvalidSignature
  for:
  - justification
  - what
- id: sim-lookup
  call: '0x10adcceac26546aa44d0d9912abf554b51b6a1c9'
  data: '0x9061b92300000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000e08736f6d6174656368036574680000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000243b3b57dec2cb2567fd4db813870861e1b329177430a2ec3f42c9b3b61e54db80c24ca05b00000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x556f183000000000000000000000000010adcceac26546aa44d0d9912abf554b51b6a1c9'
  says: resolve for somatech.eth reverts with OffchainLookup, sending the client to the gateway
  for:
  - what
- id: url
  call: '0x10adcceac26546aa44d0d9912abf554b51b6a1c9'
  fn: gatewayUrls(uint256)(string)
  args:
  - '0'
  is: https://ccip.somatechnology.com.br/{sender}/{data}.json
  says: the gateway URL is Soma Technology's
  for:
  - what
- id: url-count
  call: '0x10adcceac26546aa44d0d9912abf554b51b6a1c9'
  fn: gatewayUrlsLength()(uint256)
  is: '1'
  says: one gateway URL is stored
  for:
  - notes
- id: ens-soma
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: resolver(bytes32)(address)
  args:
  - '0xc2cb2567fd4db813870861e1b329177430a2ec3f42c9b3b61e54db80c24ca05b'
  is: '0x10adcceac26546aa44d0d9912abf554b51b6a1c9'
  says: somatech.eth uses this resolver in the ENS registry
  for:
  - what
- id: ens-owner
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: owner(bytes32)(address)
  args:
  - '0xc2cb2567fd4db813870861e1b329177430a2ec3f42c9b3b61e54db80c24ca05b'
  is: '0x7fa70944eb2e093ce8199ae617d68cd910e0854b'
  says: the resolver's owner also owns somatech.eth in the ENS registry
  for:
  - notes
- id: expiry
  call: '0x57f1887a8bf19b14fc0df6fd9b2acc9af147ea85'
  fn: nameExpires(uint256)(uint256)
  args:
  - '0x534ab258f1199fd5b316bee3744d2f771cc3d3d73024a5798d3e04996e718608'
  is: '1811796371'
  says: somatech.eth is registered until 1811796371
  for:
  - notes
- id: now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: '1794969479'
  says: the block's time is 1794969479, before the name expires
  for:
  - notes
- id: no-1271
  bytecode: '0x10adcceac26546aa44d0d9912abf554b51b6a1c9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x10adcceac26546aa44d0d9912abf554b51b6a1c9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: add
  source: '0x10adcceac26546aa44d0d9912abf554b51b6a1c9'
  file: src/SomaResolver.sol
  lines:
  - 79
  - 83
  has: function addSigner(address signer) external onlyOwner {
  says: the owner adds a signer with addSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove
  source: '0x10adcceac26546aa44d0d9912abf554b51b6a1c9'
  file: src/SomaResolver.sol
  lines:
  - 85
  - 88
  has: function removeSigner(address signer) external onlyOwner {
  says: the owner removes a signer with removeSigner
  for:
  - action
  - evidence-2
  - justification
- id: renounce
  source: '0x10adcceac26546aa44d0d9912abf554b51b6a1c9'
  file: src/SomaResolver.sol
  lines:
  - 71
  - 73
  has: revert RenounceDisabled();
  says: the owner cannot renounce ownership
  for:
  - notes
- id: owner
  call: '0x10adcceac26546aa44d0d9912abf554b51b6a1c9'
  fn: owner()(address)
  is: '0x7fa70944eb2e093ce8199ae617d68cd910e0854b'
  says: the owner is 0x7fa7…854b
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pending
  call: '0x10adcceac26546aa44d0d9912abf554b51b6a1c9'
  fn: pendingOwner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no ownership transfer is pending
  for:
  - notes
- id: owner-code
  code: '0x7fa70944eb2e093ce8199ae617d68cd910e0854b'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the owner is a key-held account with an EIP-7702 delegation, not real code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0x7fa70944eb2e093ce8199ae617d68cd910e0854b'
  is: 53
  says: the owner has sent 53 transactions
  for:
  - action
  - evidence-2
  - justification
- id: signer-set
  logs: '0x10adcceac26546aa44d0d9912abf554b51b6a1c9'
  topic: '0x47d1c22a25bb3a5d4e481b9b1e6944c2eade3181a0a20b495ed61d35b5323f24'
  from: 25219870
  to: 25219870
  has: e425b747a1174acbd38440cfd9746e785d712803
  says: the deployment added 0xe425…2803 as a signer
  for:
  - evidence-3
- id: signer
  call: '0x10adcceac26546aa44d0d9912abf554b51b6a1c9'
  fn: signers(address)(bool)
  args:
  - '0xe425b747a1174acbd38440cfd9746e785d712803'
  is: true
  says: 0xe425…2803 is a signer at the block
  for:
  - evidence-3
- id: signer-eoa
  code: '0xe425b747a1174acbd38440cfd9746e785d712803'
  is: empty
  says: that signer's account has no code
  for:
  - evidence-3
- id: signer-nonce
  nonce: '0xe425b747a1174acbd38440cfd9746e785d712803'
  is: 0
  says: 'the signer key has sent no transaction: it signs answers off chain'
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-10adccea, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SomaResolver, the CCIP-Read resolver of somatech.eth (the ENS registry''s resolver for its namehash
    at the block): resolveWithProof accepts a gateway answer only if ECDSA recovers a stored signer (no ERC-1271);
    a zero recovery reverts ECDSAInvalidSignature. Signer 0xe425 has no code; the owner (EIP-7702-delegated account,
    53 txs) can addSigner/removeSigner. Holds no money. LOW -> INFORMATIONAL PQ-17, liveness. The refuter agreed.
    No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Pinned checks and source confirm a live ECDSA-only gateway path, rejection on zero recovery, and owner-controlled signer rotation; no duplicate is filed."
  claims: "57a8a34f5fd452ae4ad97bbd94b4f8c0b9e189dd0acc6111158121c667cdf529"
related: []
---

## What happens

This resolver serves somatech.eth names through CCIP-Read and accepts the gateway's answer only if a signer stored here signed it with ECDSA. If that signer's account takes real code, answers are refused until the owner adds a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0x10adcceac26546aa44d0d9912abf554b51b6a1c9#code) recovers the gateway's signature with ECDSA and reverts unless it is a stored signer.
- addSigner and removeSigner let the [owner](https://etherscan.io/address/0x7fa70944eb2e093ce8199ae617d68cd910e0854b), an account with an EIP-7702 delegation, change the signers.
- The signer added at deployment, [0xe425…2803](https://etherscan.io/address/0xe425b747a1174acbd38440cfd9746e785d712803), is still a signer and has no code.

## Reviewer notes

### Mechanism

resolve (SomaResolver.sol, lines 113-131) always reverts with OffchainLookup, sending the client to the stored gateway URL (https://ccip.somatechnology.com.br/{sender}/{data}.json). The client then calls resolveWithProof (lines 141-156): it checks expiry, hashes 0x1900, this address, expires and the request and result (lines 159-174), recovers the signer with OpenZeppelin 5.6 ECDSA.recover, which calls ecrecover with all remaining gas, and reverts with InvalidSigner unless the signers mapping marks that address. Under EIP-8151 ecrecover returns zero for a signer whose account has real code; ECDSA.recover then reverts with ECDSAInvalidSignature (0xf645eedf), as a signature that recovers zero does at the block. An EIP-7702 delegation still recovers. addSigner and removeSigner (lines 79-88, onlyOwner) change the set; renounceOwnership is disabled (lines 71-73). The owner is an account with an EIP-7702 delegation that has sent 53 transactions, with no pending transfer. The ENS registry names this address the resolver of somatech.eth, whose registration runs past the block. The signer added at deployment is still a signer and has no code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path or a second way to accept an answer: neither isValidSignature selector is in the code; resolveWithProof only checks the ECDSA recovery against the signer set (lines 152-153).
- Ruled out: a failure with nobody migrating: ecrecover gets no fixed gas amount; resolveWithProof is a view call with no transaction to replay.
- Ruled out: unused implementation code: not a proxy; its constructor set the owner, a signer and the gateway URL, and the ENS registry points somatech.eth here.
- Ruled out: a dead owner: the owner is a key-held account with an EIP-7702 delegation (not real code) that has sent 53 transactions; pendingOwner is zero.
- Ruled out: an expired name: somatech.eth's registration ends at 1811796371, after the block's time, 1794969479.
- Ruled out: the full signer set: the deployment added 0xe425…2803; signers added later would need logs past the deployment block, and do not change the verdict.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
