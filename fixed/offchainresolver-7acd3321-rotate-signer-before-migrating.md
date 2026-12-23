---
id: offchainresolver-7acd3321-rotate-signer-before-migrating
format: 2
title: OffchainResolver signers must rotate their keys before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and a current signer can add a replacement
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7acd3321996096c38358a3cfbfb03ec38aa97e77'
  name: OffchainResolver
  code: verified
  code_url: https://etherscan.io/address/0x7acd3321996096c38358a3cfbfb03ec38aa97e77#code
  copies: 2
  family: 0529014da4f6158d126381240463ae5c
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Add a replacement signer with setSigners before a signer moves its account to real code.
evidence_level: source
checks:
- id: gateway
  source: '0x7acd3321996096c38358a3cfbfb03ec38aa97e77'
  file: contracts/OffchainResolver.sol
  lines:
  - 12
  - 16
  has: Implements an ENS resolver that directs all queries to a CCIP read gateway.
  says: the contract is an ENS resolver that directs queries to an off-chain gateway
  for:
  - what
- id: resolve
  source: '0x7acd3321996096c38358a3cfbfb03ec38aa97e77'
  file: contracts/OffchainResolver.sol
  lines:
  - 41
  - 52
  has: revert OffchainLookup(
  says: resolve() reverts with the stored gateway URL and the resolveWithProof callback
  for:
  - what
- id: url
  call: '0x7acd3321996096c38358a3cfbfb03ec38aa97e77'
  fn: url()(string)
  is: https://ens-gateway.zhengqi.workers.dev/lookup/{sender}/{data}.json
  says: the resolver sends lookups to this gateway at the block
  for:
  - what
- id: verify
  source: '0x7acd3321996096c38358a3cfbfb03ec38aa97e77'
  file: contracts/SignatureVerifier.sol
  line: 28
  has: address signer = ECDSA.recover(makeSignatureHash(address(this), expires, request, result), sig);
  says: the response signature is recovered with ECDSA over the request and result hash
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x7acd3321996096c38358a3cfbfb03ec38aa97e77'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovered signer comes from the ecrecover precompile
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa-zero
  source: '0x7acd3321996096c38358a3cfbfb03ec38aa97e77'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 152
  - 155
  has: if (signer == address(0))
  says: an empty ecrecover result is treated as an invalid signature
  for:
  - notes
- id: ecdsa-revert
  source: '0x7acd3321996096c38358a3cfbfb03ec38aa97e77'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: ECDSA.recover reverts on an invalid signature
  for:
  - notes
- id: signer-set
  source: '0x7acd3321996096c38358a3cfbfb03ec38aa97e77'
  file: contracts/OffchainResolver.sol
  lines:
  - 57
  - 63
  has: signers[signer],
  says: resolveWithProof returns the result only when the recovered signer is in the signer set
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x7acd3321996096c38358a3cfbfb03ec38aa97e77'
  file: contracts/OffchainResolver.sol
  lines:
  - 80
  - 86
  has: function setSigners(address[] calldata _signers) external
  says: setSigners adds signer addresses to the stored set
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setter-guard
  source: '0x7acd3321996096c38358a3cfbfb03ec38aa97e77'
  file: contracts/OffchainResolver.sol
  line: 81
  has: 'require(signers[msg.sender], "OffchainResolver: Not a signer");'
  says: only a current signer can call setSigners
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer1
  call: '0x7acd3321996096c38358a3cfbfb03ec38aa97e77'
  fn: signers(address)(bool)
  args:
  - '0xededece49510cc26840a3ebf7840e223576bef8b'
  is: true
  says: 0xededece4 is in the signer set at the block
  for:
  - evidence-2
- id: signer2
  call: '0x7acd3321996096c38358a3cfbfb03ec38aa97e77'
  fn: signers(address)(bool)
  args:
  - '0x1d531c69989a68780647282a8c5554da2a9d26eb'
  is: true
  says: 0x1d531c69 is in the signer set at the block
  for:
  - evidence-3
- id: signer1-code
  code: '0xededece49510cc26840a3ebf7840e223576bef8b'
  is: empty
  says: the first signer account has no code at the block
  for:
  - evidence-2
- id: signer2-code
  code: '0x1d531c69989a68780647282a8c5554da2a9d26eb'
  is: empty
  says: the second signer account has no code at the block
  for:
  - evidence-3
- id: newsigners
  logs: '0x7acd3321996096c38358a3cfbfb03ec38aa97e77'
  topic: '0xab0b9cc3a46b568cb08d985497cde8ab7e18892d01f58db7dc7f0d2af859b2d7'
  from: 20745718
  to: 20745718
  has: ededece49510cc26840a3ebf7840e223576bef8b
  says: the deployment's NewSigners event names the signer set
  for:
  - notes
- id: contract-code
  code: '0x7acd3321996096c38358a3cfbfb03ec38aa97e77'
  is: contract
  bytes: 7911
  says: the address runs 7,911 bytes of contract code
  for:
  - notes
- id: gas
  bytecode: '0x7acd3321996096c38358a3cfbfb03ec38aa97e77'
  has: 5afa
  says: the single staticcall in the runtime code is preceded by GAS, so the recovery forwards the remaining gas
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
- who: r-7acd3321, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-145, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept INFORMATIONAL PQ-17: the ENS off-chain resolver 0x7acd3321996096c38358a3cfbfb03ec38aa97e77 requires
    signers[ECDSA.recover(...)] in resolveWithProof (OffchainResolver.sol 57-63); setSigners adds signers and only
    a current signer can call it (80-86). Two signers are in the set at the block (0xededece4...ef8b and 0x1d531c69...26eb),
    both without code; the signed path is not dormant because the set is populated. No fixed gas: the ecrecover
    STATICCALL forwards remaining gas. Refuter agreed.'
- who: "reader-145"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: resolveWithProof requires signers[ECDSA.recover(...)] (OffchainResolver.sol:57-63) and setSigners adds for a current signer (:80-86); both signers in set, no code at the block."
  claims: "2f6d30f0c94b3d67377c9ff6941e84b977255a9a59a69c3892ba7d893825ebfc"
- who: "reader-145, Qwen"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: resolveWithProof requires signers[ECDSA.recover(...)] (OffchainResolver.sol:57-63) and setSigners adds for a current signer (:80-86); both signers in set, no code at the block."
  claims: "2f6d30f0c94b3d67377c9ff6941e84b977255a9a59a69c3892ba7d893825ebfc"
related: []
---

## What happens

This ENS resolver directs lookups to an off-chain gateway and accepts an answer only when its ECDSA signature recovers to a stored signer. A current signer can add signers with setSigners. A signer whose account takes real code stops being accepted; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x7acd3321996096c38358a3cfbfb03ec38aa97e77#code) recovers the answer signer with ECDSA and requires it in the signer set; setSigners adds signers for a current signer.
- Signer [0xededece49510cc26840a3ebf7840e223576bef8b](https://etherscan.io/address/0xededece49510cc26840a3ebf7840e223576bef8b) is in the signer set at the block and has no code.
- Signer [0x1d531c69989a68780647282a8c5554da2a9d26eb](https://etherscan.io/address/0x1d531c69989a68780647282a8c5554da2a9d26eb) is in the signer set at the block and has no code.

## Reviewer notes

### Mechanism

resolve (OffchainResolver.sol lines 41-52) reverts with OffchainLookup naming the stored gateway url and the resolveWithProof callback. resolveWithProof (lines 57-63) calls SignatureVerifier.verify (SignatureVerifier.sol lines 26-33), which decodes (result, expires, sig), recovers signer = ECDSA.recover(makeSignatureHash(address(this), expires, request, result), sig) and requires expires >= block.timestamp; OpenZeppelin ECDSA.recover (ECDSA.sol lines 88-91, 152-155) calls ecrecover and reverts on an empty result (address(0)). resolveWithProof then requires signers[signer]. The signers mapping (OffchainResolver.sol line 18) is filled in the constructor (lines 23-29) and extended by setSigners (lines 80-86), callable only by a current signer (line 81), which sets signers[_signers[i]] = true and never clears. At block 26,438,999 url() returns the gateway url and both constructor signers (0xededece4…ef8b and 0x1d531c69…26eb, named in the deployment's NewSigners event at block 20,745,718) are in the set, each account with no code. Under EIP-8151 ecrecover returns nothing when the recovered account has real code, so ECDSA.recover reverts and that signer's answers stop verifying until a current signer adds a replacement with setSigners; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: No ERC-1271 path: SignatureVerifier.verify calls ECDSA.recover only; resolveWithProof compares the recovered address with signers[signer].
- Ruled out: Not fixed-gas: the source calls Solidity's ecrecover builtin and the runtime code's single STATICCALL is preceded by GAS (5afa), forwarding remaining gas; resolveWithProof is a view call and the dossier records no transaction or replay here.
- Ruled out: Not rechecked later: the signature is verified and the result returned in the same view call; no later on-chain step relies on it.
- Ruled out: No direct-call alternative: resolveWithProof requires a signature recovering to a signer and never compares msg.sender; a signer can call setSigners directly, which is the rotation path.
- Ruled out: setSigners only adds: it sets signers[addr] = true and never clears; the old key stays listed but stops recovering once its account takes real code.
- Ruled out: Not a proxy or an implementation: the tool read no proxy slot, no DELEGATECALL and no upgrade function; this address is the resolver itself (7,911 bytes).
- Ruled out: The row's family table lists one other address running this code; this card describes this address alone.
- Ruled out: The dossier has no calls in the 90 days to the block; resolveWithProof is view-only and the signer set holds two plain accounts at the block, so the signed path is not dormant.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
