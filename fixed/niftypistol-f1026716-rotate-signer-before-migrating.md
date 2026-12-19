---
id: niftypistol-f1026716-rotate-signer-before-migrating
format: 2
title: NiftyPistol must replace its mint signer before that account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signed mints stop if the signer's account takes real code, but the owner can install a new key, so
  nothing is locked.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf1026716ef967bdac62321d98eb8dea9943d3ca2'
  name: NiftyPistol
  code: verified
  code_url: https://etherscan.io/address/0xf1026716ef967bdac62321d98eb8dea9943d3ca2#code
  copies: 1
  upgradeable: 'no'
  admin: '0x587c4f17ff3492a1cc360eca8cb6617ce5b8997c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 216
impact: liveness
action: Replace the drop signer with a new key through updateSigner before that signer's account moves to real code.
evidence_level: source
checks:
- id: mint-recover
  source: '0xf1026716ef967bdac62321d98eb8dea9943d3ca2'
  file: contracts/NiftyPistol.sol
  lines:
  - 29
  - 30
  has: require(ECDSA.recover(hash, signature) == signer, "Signature failed to recover");
  says: the drop branch requires the recovered address to equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: signer-decl
  source: '0xf1026716ef967bdac62321d98eb8dea9943d3ca2'
  file: contracts/NiftyPistol.sol
  line: 8
  has: address private signer;
  says: one address is kept as the signer
  for:
  - what
- id: update-signer
  source: '0xf1026716ef967bdac62321d98eb8dea9943d3ca2'
  file: contracts/NiftyPistol.sol
  lines:
  - 16
  - 18
  has: function updateSigner(address newSigner) external onlyOwner
  says: only the owner can replace the stored signer
  for:
  - action
  - evidence-3
  - justification
  - what
- id: slot-signer
  storage: '0xf1026716ef967bdac62321d98eb8dea9943d3ca2'
  slot: 7
  is: '0xe1d34421d347a026912f1bb4a25abd0d7a8b0e04'
  says: the signer slot holds 0xe1d34421d347a026912f1bb4a25abd0d7a8b0e04 at the block
  for:
  - evidence-2
  - what
- id: signer-code
  code: '0xe1d34421d347a026912f1bb4a25abd0d7a8b0e04'
  is: empty
  bytes: 0
  says: 'the signer account holds no code: it is a plain key'
  for:
  - evidence-2
- id: signer-nonce
  nonce: '0xe1d34421d347a026912f1bb4a25abd0d7a8b0e04'
  is: 3236
  says: the signer key has sent 3,236 transactions, so it is a live key
  for:
  - notes
- id: owner
  call: '0xf1026716ef967bdac62321d98eb8dea9943d3ca2'
  fn: owner()(address)
  is: '0x587c4f17ff3492a1cc360eca8cb6617ce5b8997c'
  says: the owner is 0x587c4f17ff3492a1cc360eca8cb6617ce5b8997c
  for:
  - action
  - evidence-3
  - justification
- id: owner-code
  code: '0x587c4f17ff3492a1cc360eca8cb6617ce5b8997c'
  is: contract
  bytes: 171
  says: 'the owner is a contract: the 171-byte Safe proxy'
  for:
  - evidence-3
- id: owner-threshold
  call: '0x587c4f17ff3492a1cc360eca8cb6617ce5b8997c'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner Safe needs two of its owners to act
  for:
  - notes
- id: owner-nonce
  call: '0x587c4f17ff3492a1cc360eca8cb6617ce5b8997c'
  fn: nonce()(uint256)
  is: 46
  says: the owner Safe has executed 46 transactions, so it can still act
  for:
  - action
  - evidence-3
- id: no-1271
  selector: '0xf1026716ef967bdac62321d98eb8dea9943d3ca2'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 check
  for:
  - evidence-1
  - what
- id: wrong-sig
  call: '0xf1026716ef967bdac62321d98eb8dea9943d3ca2'
  fn: mint(address,uint256,bytes)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 999999
  - '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000411d91dcbb3f0a493a7729ab3cffd8b182631f3e318e2e92fe818b25becd2690730cc68e5fc1b05683c6837a73bb1346c7b925b2cb6f2a8d6bfcfc86f7d49959261c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Signature failed to recover
  says: a mint signed by another key is refused against the stored signer
  for:
  - what
- id: slot-is-key
  call: '0xf1026716ef967bdac62321d98eb8dea9943d3ca2'
  fn: mint(address,uint256,bytes)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 999999
  - '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000411d91dcbb3f0a493a7729ab3cffd8b182631f3e318e2e92fe818b25becd2690730cc68e5fc1b05683c6837a73bb1346c7b925b2cb6f2a8d6bfcfc86f7d49959261c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  is: ''
  override:
    '0xf1026716ef967bdac62321d98eb8dea9943d3ca2':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000007': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  says: with the signer slot set to a test key, that key's signature mints
  for:
  - notes
- id: owner-branch
  call: '0xf1026716ef967bdac62321d98eb8dea9943d3ca2'
  fn: mint(address,uint256,bytes)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 999999
  - '0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: msg.sender is not authorized to mint
  says: a caller that is neither the owner nor approved cannot mint unsigned
  for:
  - evidence-3
  - what
- id: owner-mints
  call: '0xf1026716ef967bdac62321d98eb8dea9943d3ca2'
  fn: mint(address,uint256,bytes)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 999999
  - '0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x587c4f17ff3492a1cc360eca8cb6617ce5b8997c'
  is: ''
  says: the owner can mint without a signature
  for:
  - what
- id: signer-not-approved
  call: '0xf1026716ef967bdac62321d98eb8dea9943d3ca2'
  fn: isApprovedForAll(address,address)(bool)
  args:
  - '0x587c4f17ff3492a1cc360eca8cb6617ce5b8997c'
  - '0xe1d34421d347a026912f1bb4a25abd0d7a8b0e04'
  is: false
  says: the signer key is not approved to mint through the unsigned branch
  for:
  - notes
- id: real-mint
  tx: '0xcc613ced1ce02c21500620ffa57250ffaa6e50d354760a96b9dbabc39b5468ae'
  to: '0xf1026716ef967bdac62321d98eb8dea9943d3ca2'
  ok: true
  says: a mint carrying a signature went through at block 13,730,088
  for:
  - evidence-2
- id: token-held
  call: '0xf1026716ef967bdac62321d98eb8dea9943d3ca2'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  is: '0xf1badb0cd56bfd73f4c2cf334ced9370f53a755e'
  says: the token that mint minted, 1, is held by an outside address
  for:
  - evidence-2
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf1026716ef967bdac62321d98eb8dea9943d3ca2'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f1026716, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-63, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PQ-17, INFORMATIONAL: NiftyPistol mints on a 65-byte signature that must recover to one signer stored
    in slot 7 (NiftyPistol.sol 30), replaced only by updateSigner, which is onlyOwner; the owner is a live 171-byte
    Safe with threshold 2 and three live EOA owners (nonces 63, 312 and 212). The signer is a plain EOA (nonce 3,236).
    The signed path is open: a real signed mint went through at block 13,730,088 (token 1, a single Transfer from
    zero), nothing pauses or caps mint, and the contract holds 0 ETH. There is no ERC-1271 fallback: 0x1626ba7e
    is absent and an isValidSignature call reverts with empty data. There is no direct path for a voucher holder
    or for the signer itself: an unsigned mint from anyone else reverts and isApprovedForAll(owner, signer) is false,
    so PQ-19 does not apply. The refuter agreed with no objection and re-ran 30 checks, including setting slot 7
    to a test key and minting with it; it noted that the 2022 mint was signed by the signer stored then (0x9ed078...),
    not today''s 0xe1d3..., and both are codeless, so the card''s sentence stays true. The study''s recovery table
    ends at block 24,493,820 and logs were not re-read, so the card does not claim recent use.'
- who: "reader-63"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: mint recovers the signature with ECDSA and requires it to equal the signer in slot 7 (NiftyPistol.sol 26-30), updateSigner is onlyOwner on the live 2-of-N Safe 0x587c, there is no ERC-1271 selector, the unsigned branch requires the owner or its approved operator, and a real signed mint minted token 1."
  claims: "bf4aca9750793596f79bd404c5e457385dfa9e0f2232f570c3c87d9fb542600d"
related: []
---

## What happens

A signature from the one key the contract stores mints the token it names to the address it names; without one, only the owner or its approved operator can mint. If that key's account takes real code, its signatures stop recovering and signed mints fail until the owner installs a new key.

## Evidence

- [mint](https://etherscan.io/address/0xf1026716ef967bdac62321d98eb8dea9943d3ca2#code) recovers the signature with ECDSA and requires it to equal the stored signer; no ERC-1271 check stands beside it.
- [This mint](https://etherscan.io/tx/0xcc613ced1ce02c21500620ffa57250ffaa6e50d354760a96b9dbabc39b5468ae) carried a signature and minted token 1; the stored signer is a plain account with no code.
- [The owner](https://etherscan.io/address/0x587c4F17ff3492a1CC360eca8Cb6617ce5B8997C) is a live Safe that can replace the signer; an unsigned mint from any other caller is refused.

## Reviewer notes

### Mechanism

mint(to, tokenId, extraBytes) decodes (bool drop, bytes signature). With drop true it requires ECDSA.recover(ECDSA.toEthSignedMessageHash(keccak256(abi.encodePacked(to, tokenId))), signature) == signer (contracts/NiftyPistol.sol lines 26-30); the library reverts with 'ECDSA: invalid signature' when the precompile returns no address. The signer is the storage slot 7 value, set in the constructor (line 13) and by updateSigner (lines 16-18, onlyOwner). With drop false the branch requires msg.sender == owner() or isApprovedForAll(owner(), msg.sender) (line 32); _safeMint(to, tokenId) follows (line 35). At block 26,438,999 slot 7 is 0xe1d34421d347a026912f1bb4a25abd0d7a8b0e04, an account with no code and nonce 3,236; owner() is 0x587c4F17ff3492a1CC360eca8Cb6617ce5B8997C, a Safe 1.3.0 proxy with threshold 2 and 46 executed transactions. A mint with a test key's signature reverts 'Signature failed to recover' and succeeds once slot 7 is overridden to that key, so the comparison reads slot 7.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: no isValidSignature selector (0x1626ba7e) in the runtime code, and line 30 compares the recovered address with the stored key, so a signer with real code is never asked another way.
- Ruled out: Direct path (PQ-19): the unsigned branch needs msg.sender == owner() or the owner's approval; a random caller reverts 'msg.sender is not authorized to mint', and isApprovedForAll(owner, signer) is false, so neither a voucher holder nor the signer key can mint unsigned.
- Ruled out: Re-checked later (PQ-15): the drop signature is checked in the call that uses it, so the pattern's exclusion applies.
- Ruled out: Closed or unset: slot 7 holds a live account (nonce 3,236), no function pauses or caps mint, and the owner can set a new key at any time, so the path is open.
- Ruled out: In use: a signed mint went through at block 13,730,088 and its token 1 is held by 0xf1BaDb0Cd56BFd73F4c2CF334ceD9370f53A755e.
- Ruled out: Delegation: an account with an EIP-7702 delegation still recovers under the change; only real code loses the path.
- Ruled out: Copies: the study lists no other address running this code.
- Ruled out: Replays: the dossier holds no replay of this family, and no fixed gas sits on the recovery, so nothing fails with nobody migrating.
- Ruled out: Holdings: 0 ETH at the block, so the change touches the mint path, not funds kept here.
- Ruled out: The dossier's recovery table records 6,171 recoveries up to block 24,493,820; I did not re-run it and the card claims no recent use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
