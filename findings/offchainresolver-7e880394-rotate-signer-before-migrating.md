---
id: offchainresolver-7e880394-rotate-signer-before-migrating
format: 2
title: Resolver stops accepting proofs if its signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signer's account takes real code; the owner can transfer ownership to the signer
  to add a new one.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7e880394395ada7542659e7383644074d74525eb'
  name: OffchainResolver
  code: verified
  code_url: https://etherscan.io/address/0x7e880394395ada7542659e7383644074d74525eb#code
  copies: 2
  family: 34e2b789c0155aa1bf40960fb99eea64
  upgradeable: 'no'
  admin: '0x74c19105f358bab85f8e9fda9202a1326a714d89'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Transfer ownership to the signer, then add a new signer with setSigners before that account takes real code.
evidence_level: source
checks:
- id: resolve
  source: '0x7e880394395ada7542659e7383644074d74525eb'
  file: contracts/OffChainResolver.sol
  lines:
  - 46
  - 57
  has: revert OffchainLookup(
  says: resolve sends name queries to the gateway URL with resolveWithProof as callback
  for:
  - evidence-1
  - what
- id: recover
  source: '0x7e880394395ada7542659e7383644074d74525eb'
  file: contracts/SignatureVerifier.sol
  line: 27
  has: address signer = ECDSA.recover(makeSignatureHash(address(this), expires, request, result), sig);
  says: the callback recovers the reply signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-check
  source: '0x7e880394395ada7542659e7383644074d74525eb'
  file: contracts/OffChainResolver.sol
  lines:
  - 62
  - 68
  has: signers[signer]
  says: resolveWithProof returns the result only when the recovered signer is in the stored signers set
  for:
  - evidence-1
  - what
- id: ecdsa-empty
  source: '0x7e880394395ada7542659e7383644074d74525eb'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 142
  - 147
  has: if (signer == address(0)) {
  says: an empty ecrecover result returns an InvalidSignature error
  for:
  - what
- id: ecdsa-revert
  source: '0x7e880394395ada7542659e7383644074d74525eb'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 163
  - 173
  has: revert ECDSAInvalidSignature();
  says: ECDSA.recover reverts when ecrecover returns no address
  for:
  - action
  - justification
  - what
- id: deploy-signers
  logs: '0x7e880394395ada7542659e7383644074d74525eb'
  topic: '0xab0b9cc3a46b568cb08d985497cde8ab7e18892d01f58db7dc7f0d2af859b2d7'
  from: 18387194
  to: 18389193
  count: 1
  has: d0e06f86f772262f957f5c89bdaff419461d2115
  says: the constructor installed one signer, 0xd0e06f86f772262f957f5c89bdaff419461d2115
  for:
  - what
- id: signer
  call: '0x7e880394395ada7542659e7383644074d74525eb'
  fn: signers(address)(bool)
  args:
  - '0xd0e06f86f772262f957f5c89bdaff419461d2115'
  is: true
  says: the stored signer is in the signers set at the block
  for:
  - evidence-2
  - what
- id: signer-eoa
  code: '0xd0e06f86f772262f957f5c89bdaff419461d2115'
  is: empty
  says: the stored signer has no code at the block
  for:
  - evidence-2
  - what
- id: signer-nonce
  nonce: '0xd0e06f86f772262f957f5c89bdaff419461d2115'
  is: 0
  says: the stored signer has never sent a transaction
  for:
  - what
- id: owner
  call: '0x7e880394395ada7542659e7383644074d74525eb'
  fn: owner()(address)
  is: '0x74c19105f358bab85f8e9fda9202a1326a714d89'
  says: the owner at the block is 0x74c19105f358bab85f8e9fda9202a1326a714d89
  for:
  - action
  - what
- id: owner-not-signer
  call: '0x7e880394395ada7542659e7383644074d74525eb'
  fn: signers(address)(bool)
  args:
  - '0x74c19105f358bab85f8e9fda9202a1326a714d89'
  is: false
  says: the owner is not in the signers set at the block
  for:
  - action
  - evidence-2
  - what
- id: owner-eoa
  code: '0x74c19105f358bab85f8e9fda9202a1326a714d89'
  is: empty
  says: the owner is an account with no code at the block
  for:
  - action
- id: owner-nonce
  nonce: '0x74c19105f358bab85f8e9fda9202a1326a714d89'
  min: 1
  says: the owner has sent transactions
  for:
  - notes
- id: setter-owner
  source: '0x7e880394395ada7542659e7383644074d74525eb'
  file: contracts/OffChainResolver.sol
  line: 84
  has: function setSigners(address[] calldata _signers) external onlyOwner {
  says: setSigners is restricted to the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-signer
  source: '0x7e880394395ada7542659e7383644074d74525eb'
  file: contracts/OffChainResolver.sol
  line: 85
  has: 'require(signers[msg.sender], "OffchainResolver: Not a signer");'
  says: setSigners also requires the caller to be a current signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-adds
  source: '0x7e880394395ada7542659e7383644074d74525eb'
  file: contracts/OffChainResolver.sol
  line: 87
  has: signers[_signers[i]] = true;
  says: setSigners marks each given address as a signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0x7e880394395ada7542659e7383644074d74525eb'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  lines:
  - 84
  - 89
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can transfer ownership to another address
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-7e880394, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification: the owner cannot add a new signer itself: setSigners requires the caller to be
    a signer (OffChainResolver.sol:85) and the owner is not one (signers(owner)=false); a setSigners call from the
    owner reverts ''OffchainResolver: Not a signer''. The card should say the owner transfers ownership to the signer,
    which then adds a new signer.; what-2/what-3: ''Its one signer'' is only the signer installed at deployment
    (NewSigners at block 18,387,194); setSigners can add signers later and the N (the card was edited after this
    answer)'
- who: reader-145, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept INFORMATIONAL PQ-17: the resolver 0x7e880394395ada7542659e7383644074d74525eb''s resolveWithProof
    requires signers[ECDSA.recover] (OffChainResolver.sol 62-68); setSigners adds signers and requires the caller
    to be both owner and a current signer (84-90). The signer installed at deployment 0xd0e06f86f772262f957f5c89bdaff419461d2115
    has no code and nonce 0; the owner 0x74c19105f358bab85f8e9fda9202a1326a714d89 (no code, nonce 87) is not a signer,
    so the owner must transfer ownership to the signer, which then adds a new signer. Resolved the refuter''s objections:
    the justification now says the owner transfers ownership to the signer, which adds a new signer, and What happens
    now says ''the signer installed at deployment'' instead of ''its one signer''.'
- who: "reader-145"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-17 settled: resolveWithProof requires signers[ECDSA.recover] (OffChainResolver.sol:62-68); signer 0xd0e0\u2026 has no code, nonce 0; owner is not a signer; setSigners is onlyOwner and needs a signer."
  claims: "7bb7356728dfe88da5a238cba196e364c31650e51ed265f17d73a9bda40baff9"
- who: "reader-145, Qwen"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-17 settled: resolveWithProof requires signers[ECDSA.recover] (OffChainResolver.sol:62-68); signer 0xd0e0\u2026 has no code, nonce 0; owner is not a signer; setSigners is onlyOwner and needs a signer."
  claims: "7bb7356728dfe88da5a238cba196e364c31650e51ed265f17d73a9bda40baff9"
related: []
---

## What happens

Name queries go to an off-chain gateway; replies need an ECDSA signature from a stored signer. The signer installed at deployment has no code at the block. If that account takes real code, replies are refused until a new signer is added; the owner is not a signer and must transfer ownership first.

## Evidence

- [Verified source](https://etherscan.io/address/0x7e880394395ada7542659e7383644074d74525eb#code) recovers each reply's signer with ECDSA and requires it in the stored signers set.
- The [stored signer](https://etherscan.io/address/0xd0e06f86f772262f957f5c89bdaff419461d2115) has no code at the block; setSigners adds signers and needs the owner to be a signer too.

## Reviewer notes

### Mechanism

resolve (contracts/OffChainResolver.sol 46-57) reverts OffchainLookup with url and callback resolveWithProof. resolveWithProof (62-68) calls SignatureVerifier.verify (contracts/SignatureVerifier.sol 25-31), which decodes (result, expires, sig), checks expires >= block.timestamp and recovers signer = ECDSA.recover(makeSignatureHash(address(this), expires, extraData, result), sig). OpenZeppelin ECDSA.tryRecover (ECDSA.sol 137-148) treats address(0) as InvalidSignature and _throwError (163-173) reverts ECDSAInvalidSignature. resolveWithProof then requires signers[signer] (line 65). Under EIP-8151 ecrecover returns empty once the signer account has real code, so every reply signed by that signer reverts. signers is written only by the constructor (27-34) and setSigners (84-90); setSigners is onlyOwner, requires signers[msg.sender], and only sets true. At block 26,438,999 owner() is 0x74c19105f358bab85f8e9fda9202a1326a714d89 (an EOA with nonce 87), signers(owner) is false, and the signer 0xd0e06f86f772262f957f5c89bdaff419461d2115 is an EOA with nonce 0 and no code. The constructor's NewSigners log lists only 0xd0e06f86f772262f957f5c89bdaff419461d2115, so no setSigners call could have succeeded: the owner is not a signer, and the only signer has never sent a transaction. The owner can transferOwnership (Ownable.sol 84-89) to the signer, which then can call setSigners to add a new signer.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: SignatureVerifier.verify calls ECDSA.recover only; there is no ERC-1271 path (contracts/SignatureVerifier.sol 25-31).
- Ruled out: Fixed gas: ECDSA calls the ecrecover precompile with forwarded gas, not a fixed amount, and the dossier has no transactions of this address to replay (scan empty).
- Ruled out: Proxy or implementation-only: no DELEGATECALL and no upgrade selector; owner() reads this address, so the contract runs its own code.
- Ruled out: Signer already has code: code at 0xd0e06f86f772262f957f5c89bdaff419461d2115 is empty at the block.
- Ruled out: Other signers: the constructor's NewSigners log lists one signer; setSigners needs the owner and a current signer, the owner is not a signer, and the signer's nonce is 0, so no signer was added later.
- Ruled out: Value: the dossier's facts give 0 ETH and 0 priced tokens held by this address at the block; the notice is about the resolver service, not funds.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
