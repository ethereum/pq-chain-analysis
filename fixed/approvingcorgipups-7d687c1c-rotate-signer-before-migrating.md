---
id: approvingcorgipups-7d687c1c-rotate-signer-before-migrating
format: 2
title: Corgi pup breeding stops if its signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7d687c1c4704731985bc0970c42f8a1da19197fb'
  name: ApprovingCorgiPups
  code: verified
  code_url: https://etherscan.io/address/0x7d687c1c4704731985bc0970c42f8a1da19197fb#code
  copies: 1
  upgradeable: 'no'
  admin: '0x33ad94b8659bb4b2be9aa1ce71ecf853d58b48a6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the breeding signer with setSigner before that signer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x7d687c1c4704731985bc0970c42f8a1da19197fb'
  file: contracts/corgi-pups.sol
  line: 147
  has: return ECDSA.recover(digest, sig) == signer;
  says: the signature is recovered with ECDSA and compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: breed
  source: '0x7d687c1c4704731985bc0970c42f8a1da19197fb'
  file: contracts/corgi-pups.sol
  lines:
  - 69
  - 71
  has: require(isAuthorized(sig,digest),"CONTRACT_MINT_NOT_ALLOWED");
  says: breedCorgis requires the signer's signature
  for:
  - what
- id: setter
  source: '0x7d687c1c4704731985bc0970c42f8a1da19197fb'
  file: contracts/corgi-pups.sol
  lines:
  - 150
  - 152
  has: function setSigner(address _signer) external onlyOwner { signer = _signer; }
  says: the owner replaces the stored signer with setSigner
  for:
  - action
  - evidence-1
  - justification
- id: owner
  call: '0x7d687c1c4704731985bc0970c42f8a1da19197fb'
  fn: owner()(address)
  is: '0x33ad94b8659bb4b2be9aa1ce71ecf853d58b48a6'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: rotate
  call: '0x7d687c1c4704731985bc0970c42f8a1da19197fb'
  data: '0x6c19e783000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  from: '0x33ad94b8659bb4b2be9aa1ce71ecf853d58b48a6'
  is: 0x
  says: setSigner called by the owner succeeds at the block
  for:
  - action
  - evidence-2
  - justification
- id: rotateother
  call: '0x7d687c1c4704731985bc0970c42f8a1da19197fb'
  data: '0x6c19e783000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: 'Ownable: caller is not the owner'
  says: setSigner called by anyone else reverts
  for:
  - evidence-2
- id: signerslot
  storage: '0x7d687c1c4704731985bc0970c42f8a1da19197fb'
  slot: 23
  is: '0x00000000000000000000000049f8bbf2f2576f76f2bdd1a58dc26a4258492188'
  says: the stored signer is set
  for:
  - what
- id: signercode
  code: '0x49f8bbf2f2576f76f2bdd1a58dc26a4258492188'
  is: empty
  says: the signer's account has no code at the block
  for:
  - justification
- id: refused
  call: '0x7d687c1c4704731985bc0970c42f8a1da19197fb'
  data: '0x10b9bd140000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000002540be3ff000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000417577ac7094083fbee731c95c49fea38784fbb9f1dea75076679f5c40f42e2899758f7d8c7ea13f809eac5d32279daaaef78a25a23b9990e57a7f5e215f89d75a1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: CONTRACT_MINT_NOT_ALLOWED
  says: breeding with a signature from a key that is not the stored signer reverts
  for:
  - what
- id: withkey
  call: '0x7d687c1c4704731985bc0970c42f8a1da19197fb'
  data: '0x10b9bd140000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000002540be3ff000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000417577ac7094083fbee731c95c49fea38784fbb9f1dea75076679f5c40f42e2899758f7d8c7ea13f809eac5d32279daaaef78a25a23b9990e57a7f5e215f89d75a1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  override:
    '0x7d687c1c4704731985bc0970c42f8a1da19197fb':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000017': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: 0x
  says: 'the same call succeeds when slot 23 holds the signing key''s address: slot 23 is the signer and the breeding
    path is open'
  for:
  - what
- id: active
  call: '0x7d687c1c4704731985bc0970c42f8a1da19197fb'
  fn: isBreedingActive()(bool)
  is: true
  says: breeding is switched on
  for:
  - what
- id: supply
  call: '0x7d687c1c4704731985bc0970c42f8a1da19197fb'
  fn: totalSupply()(uint256)
  is: 0
  says: no pup exists at the block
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
- who: r-7d687c1c, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-112, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL (PQ-17): approving Corgi pups'' breedCorgis needs an ECDSA signature
    from one stored signer (slot 23, shown by a simulated call); the owner (keyless, 16 txs) can setSigner, which
    passes at the block. Breeding on, nothing minted, 0 ETH; whose null. The refuter agrees; no correction.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds against the source and the checks at the block: the signed path recovers with ECDSA and compares with the stated stored signer, role, admin list or owner, no ERC-1271 path exists, and the stated party can replace the key or act directly as the calls show; no other card covers this address."
  claims: "394f19b44fc0a1d1578d9553e7653e6f929e06fb55c77e1160cbc05729e63729"
related: []
---

## What happens

Approving Corgi Pups lets a caller breed a pup only with a signature from one stored signer key, checked with ECDSA. If the signer's account moves to real code, breeding by signature stops; an EIP-7702 delegation keeps working. Breeding is switched on, and no pup exists yet.

## Evidence

- [isAuthorized](https://etherscan.io/address/0x7d687c1c4704731985bc0970c42f8a1da19197fb#code) compares the ECDSA-recovered address with the stored signer; setSigner lets the owner replace it.
- The [owner](https://etherscan.io/address/0x33ad94b8659bb4b2be9aa1ce71ecf853d58b48a6) can call setSigner at the block; any other caller is refused.

## Reviewer notes

### Mechanism

breedCorgis (corgi-pups.sol, lines 69-83) hashes the caller and an expiry time and requires isAuthorized, which (line 147) compares ECDSA.recover of the signature with the stored signer (line 37, storage slot 23). Without a match it reverts CONTRACT_MINT_NOT_ALLOWED. setSigner (lines 150-152, onlyOwner) replaces the signer. At the block slot 23 holds an account with no code; a call with a test signature reverts, and the same call with slot 23 overridden to the test key's address succeeds, which ties slot 23 to the signer and shows the path open. The owner is an account with no code and 16 transactions; setSigner called from it succeeds, from another caller it reverts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: isAuthorized has none (line 147).
- Ruled out: a closed path: isBreedingActive is true and the stored signer is set, so breeding by signature is open.
- Ruled out: a direct path for users: breedForMinter (MINTER_ROLE) and mintForExisting (owner) mint without a signature, but only for the team's roles, not for a caller breeding its own pup (lines 85-96).
- Ruled out: the owner moving to real code: onlyOwner checks the caller, not a signature, so setSigner stays callable.
- Ruled out: a failure with nobody migrating: the recovery uses OpenZeppelin ECDSA with no fixed gas, and no pup was ever bred, so no signature another party holds is rechecked later.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
