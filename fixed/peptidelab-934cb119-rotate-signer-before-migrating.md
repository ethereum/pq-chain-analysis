---
id: peptidelab-934cb119-rotate-signer-before-migrating
format: 2
title: PeptideLab design mints stop if its signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; the owner can set a new key first by a
  direct call.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x934cb119f455a0485c6096ec185197890d5bf16a'
  name: PeptideLab
  code: verified
  code_url: https://etherscan.io/address/0x934cb119f455a0485c6096ec185197890d5bf16a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5a547328dc68b6f65809ff1631698d6a06e30829'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new key with setAttestationSigner before moving the attestation signer's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x934cb119f455a0485c6096ec185197890d5bf16a'
  file: src/PeptideLab.sol
  line: 169
  has: address signer = ECDSA.recover(digest, signature);
  says: the design attestation is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x934cb119f455a0485c6096ec185197890d5bf16a'
  file: src/PeptideLab.sol
  line: 170
  has: if (signer != attestationSigner) revert BadSignature();
  says: the mint reverts unless the recovered address is the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x934cb119f455a0485c6096ec185197890d5bf16a'
  file: src/PeptideLab.sol
  lines:
  - 122
  - 126
  has: function setAttestationSigner(address newSigner) external onlyOwner {
  says: the owner replaces the stored signer by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x934cb119f455a0485c6096ec185197890d5bf16a'
  fn: attestationSigner()(address)
  is: '0x5a547328dc68b6f65809ff1631698d6a06e30829'
  says: the stored attestation signer
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0x934cb119f455a0485c6096ec185197890d5bf16a'
  fn: owner()(address)
  is: '0x5a547328dc68b6f65809ff1631698d6a06e30829'
  says: the owner is the same address as the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signercode
  code: '0x5a547328dc68b6f65809ff1631698d6a06e30829'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the signer holds an EIP-7702 delegation, not real code
  for:
  - what
- id: norandom
  call: '0x934cb119f455a0485c6096ec185197890d5bf16a'
  fn: totalRandomRolls()(uint256)
  is: '0'
  says: no random mint has happened
  for:
  - what
- id: wired
  call: '0xf3bbd4ba5d3ef008349a65de0807f38efdf07bc3'
  fn: lab()(address)
  is: '0x934cb119f455a0485c6096ec185197890d5bf16a'
  says: the Discovery NFT names this contract its lab
  for:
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
- who: r-934cb119, the row's refuter
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PeptideLab: design mints need one stored signer''s ECDSA signature; owner and signer are the same
    delegated account, which can replace the key. PQ-17, INFORMATIONAL. The refuter agreed without objection.'
- who: "reader-60"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintDesign requires the recovered signer to equal attestationSigner; the owner, the same delegated account, replaces it directly: PQ-17."
  claims: "cb878f57a98edd44541bd5ddccc39cd1c943489fd9414f2bd65d1abad7a43a01"
related: []
---

## What happens

PeptideLab mints a design-mode NFT only with an attestation signed by one stored key, held by the owner's own address. If that account moves to real code, design mints fail until a new key is set; its EIP-7702 delegation keeps working. Its NFT names it as its lab; no random mint has happened yet.

## Evidence

- [mintDesign](https://etherscan.io/address/0x934cb119f455a0485c6096ec185197890d5bf16a#code) recovers the signature with ECDSA and reverts unless it matches attestationSigner.
- [setAttestationSigner](https://etherscan.io/address/0x934cb119f455a0485c6096ec185197890d5bf16a#code) lets the owner replace the key; owner and signer are the same address.

## Reviewer notes

### Mechanism

mintDesign (PeptideLab.sol, lines 137-175) checks the fee, deadline, rarity and the caller's nonce, builds an EIP-712 digest, recovers it with OpenZeppelin ECDSA.recover (line 169) and reverts with BadSignature unless the result equals the stored attestationSigner (line 170). It then forwards the fee to a constant receiver and mints through the NFT, whose lab() is this address. setAttestationSigner (lines 122-126) is onlyOwner and replaces the key. At the block owner() and attestationSigner() are both 0x5a547328dc68b6f65809ff1631698d6a06e30829, an account holding an EIP-7702 delegation, which still recovers under EIP-8151. If it takes real code, recovery returns nothing and design mints revert; as owner it can still call setAttestationSigner directly, before or after. The setter is a plain caller check, so the amended text's vouch covers the key holder.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: mintDesign has none, only ECDSA.recover (lines 169-170).
- Ruled out: random mode (mintRandom, lines 196-226) checks no signature and is not affected.
- Ruled out: a fixed-gas or 2,300-gas issue: fees go out by a call with all gas (line 255) and the recovery uses the precompile through OpenZeppelin with all gas.
- Ruled out: funds at stake: the contract holds no ETH and forwards each fee in the same transaction (line 255).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-28: reviewed again and rewritten from checks that were re-run.
