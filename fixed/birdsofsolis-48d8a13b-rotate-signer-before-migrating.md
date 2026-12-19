---
id: birdsofsolis-48d8a13b-rotate-signer-before-migrating
format: 2
title: Stored signer must rotate its key before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: A signer that takes real code stops matching; the owner can replace it with setSigner.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x48d8a13b3e499c98db1566ea41aee212642ea182'
  name: BirdsOfSolis
  code: verified
  code_url: https://etherscan.io/address/0x48d8a13b3e499c98db1566ea41aee212642ea182#code
  copies: 1
  upgradeable: 'no'
  admin: '0x71ddd9b4c03cbb1104eeea5a0167a2eb05afbce3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner, called by the owner, before the signer's account takes real code.
evidence_level: source
checks:
- id: name
  source: '0x48d8a13b3e499c98db1566ea41aee212642ea182'
  file: BirdsOfSolis.sol
  line: 18
  has: contract BirdsOfSolis is BirdsBase
  says: the contract declaration names BirdsOfSolis
  for:
  - name
- id: free-head
  source: '0x48d8a13b3e499c98db1566ea41aee212642ea182'
  file: BirdsOfSolis.sol
  line: 46
  has: function freeBird(
  says: freeBird is declared here
  for:
  - what
- id: free-body
  source: '0x48d8a13b3e499c98db1566ea41aee212642ea182'
  file: BirdsOfSolis.sol
  lines:
  - 46
  - 59
  has: if (!verify(signature, wallet, tokenId)) {
  says: the body of freeBird calls verify on its signature argument and reverts BadSignature when it fails
  for:
  - what
- id: free-act
  source: '0x48d8a13b3e499c98db1566ea41aee212642ea182'
  file: BirdsOfSolis.sol
  line: 57
  has: _transfer(vault, wallet, tokenId);
  says: after the signature check freeBird transfers the token from vault to wallet
  for:
  - what
- id: verify-head
  source: '0x48d8a13b3e499c98db1566ea41aee212642ea182'
  file: BirdsBase.sol
  line: 49
  has: function verify(
  says: verify is declared here
  for:
  - evidence-1
- id: verify-body
  source: '0x48d8a13b3e499c98db1566ea41aee212642ea182'
  file: BirdsBase.sol
  lines:
  - 49
  - 59
  has: return ECDSA.recover(digest, signature) == _signer;
  says: the whole of verify recovers an address with ECDSA and compares it with the stored _signer
  for:
  - evidence-1
  - what
- id: compare
  source: '0x48d8a13b3e499c98db1566ea41aee212642ea182'
  file: BirdsBase.sol
  line: 58
  has: return ECDSA.recover(digest, signature) == _signer;
  says: line 58 compares the recovered address with _signer
  for:
  - evidence-1
  - justification
  - what
- id: set-head
  source: '0x48d8a13b3e499c98db1566ea41aee212642ea182'
  file: BirdsBase.sol
  line: 45
  has: function setSigner(address signer) external onlyOwner {
  says: setSigner is declared with the onlyOwner modifier
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x48d8a13b3e499c98db1566ea41aee212642ea182'
  has: 1626ba7e
  absent: true
  says: the runtime code does not contain the ERC-1271 isValidSignature selector
  for:
  - what
- id: owner
  call: '0x48d8a13b3e499c98db1566ea41aee212642ea182'
  fn: owner()(address)
  is: '0x71ddd9b4c03cbb1104eeea5a0167a2eb05afbce3'
  says: the owner at the block
  for:
  - evidence-2
- id: owner-eoa
  code: '0x71ddd9b4c03cbb1104eeea5a0167a2eb05afbce3'
  is: empty
  says: the owner account holds no code at the block
  for:
  - action
  - evidence-2
  - justification
- id: set-guard
  call: '0x48d8a13b3e499c98db1566ea41aee212642ea182'
  fn: setSigner(address)
  args:
  - '0x0000000000000000000000000000000000000002'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: a caller other than the owner is refused by setSigner
  for:
  - action
  - evidence-2
  - justification
- id: set-ok
  call: '0x48d8a13b3e499c98db1566ea41aee212642ea182'
  from: '0x71ddd9b4c03cbb1104eeea5a0167a2eb05afbce3'
  reverts: false
  says: the same call from the owner does not revert
  data: '0x6c19e7830000000000000000000000000000000000000000000000000000000000000002'
  for:
  - action
  - justification
- id: signer-slot
  storage: '0x48d8a13b3e499c98db1566ea41aee212642ea182'
  slot: '0x000000000000000000000000000000000000000000000000000000000000000c'
  is: '0x0000000000000000000000004ead345ef5a18118499666c1673bf8005c7e3fd3'
  says: storage slot 12 reads this address
  for:
  - what
- id: signer-eoa
  code: '0x4ead345ef5a18118499666c1673bf8005c7e3fd3'
  is: empty
  says: the account in slot 12 holds no code at the block
  for:
  - what
- id: signer-nonce
  nonce: '0x4ead345ef5a18118499666c1673bf8005c7e3fd3'
  is: 0
  says: the account in slot 12 has sent no transaction
  for:
  - what
- id: verify-slot12
  call: '0x48d8a13b3e499c98db1566ea41aee212642ea182'
  fn: verify(bytes,address,uint256)(bool)
  args:
  - '0x9c8d6e70425cd383a0656a7b060bc78b3e6824e8b3d5d9be0ea1e206019453c3548cf9511f89e3a284498182118bb1345c41236f55c642f341b71a4a524f695e1b'
  - '0x0000000000000000000000000000000000000001'
  - 5
  override:
    '0x48d8a13b3e499c98db1566ea41aee212642ea182':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000c': '0x00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  is: true
  says: with slot 12 set to the address of a throwaway key, verify returns true for that key's signature over (wallet,
    tokenId 5)
  for:
  - what
- id: verify-stored
  call: '0x48d8a13b3e499c98db1566ea41aee212642ea182'
  fn: verify(bytes,address,uint256)(bool)
  args:
  - '0x9c8d6e70425cd383a0656a7b060bc78b3e6824e8b3d5d9be0ea1e206019453c3548cf9511f89e3a284498182118bb1345c41236f55c642f341b71a4a524f695e1b'
  - '0x0000000000000000000000000000000000000001'
  - 5
  is: false
  says: the same call with the stored slot 12 returns false
  for:
  - what
- id: free-ok
  call: '0x48d8a13b3e499c98db1566ea41aee212642ea182'
  override:
    '0x48d8a13b3e499c98db1566ea41aee212642ea182':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000c': '0x00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts: false
  says: with slot 12 set to the throwaway key's address, freeBird for token 5 with its signature does not revert
  data: '0x97f6013300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000419c8d6e70425cd383a0656a7b060bc78b3e6824e8b3d5d9be0ea1e206019453c3548cf9511f89e3a284498182118bb1345c41236f55c642f341b71a4a524f695e1b00000000000000000000000000000000000000000000000000000000000000'
  for:
  - what
- id: free-bad
  call: '0x48d8a13b3e499c98db1566ea41aee212642ea182'
  fn: freeBird(address,uint256,bytes)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 6
  - '0x9c8d6e70425cd383a0656a7b060bc78b3e6824e8b3d5d9be0ea1e206019453c3548cf9511f89e3a284498182118bb1345c41236f55c642f341b71a4a524f695e1b'
  override:
    '0x48d8a13b3e499c98db1566ea41aee212642ea182':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000c': '0x00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0x5cd5d233'
  says: the same call with another tokenId reverts with the BadSignature selector
  for:
  - what
- id: vault
  call: '0x48d8a13b3e499c98db1566ea41aee212642ea182'
  fn: vault()(address)
  is: '0x8455c49c92c814dd293c6be2888298e88b274007'
  says: the vault the token is transferred from
  for:
  - notes
- id: vault-bal
  call: '0x48d8a13b3e499c98db1566ea41aee212642ea182'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8455c49c92c814dd293c6be2888298e88b274007'
  is: 1236
  says: the vault holds 1236 tokens at the block
  for:
  - notes
- id: owner-of-5
  call: '0x48d8a13b3e499c98db1566ea41aee212642ea182'
  fn: ownerOf(uint256)(address)
  args:
  - 5
  is: '0x8455c49c92c814dd293c6be2888298e88b274007'
  says: token 5 is held by the vault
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
- who: r-0x48d8a13b, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: 'agree: wording: the card never states whether the claim path is live; checks vault-bal and owner-of-5 show
    the vault holds 1236 tokens and token 5 is claimable (rule 6), so a sentence saying so would fit'
- who: reader-144, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: A signer that takes real code stops matching; the owner can replace it with
    setSigner.; the refuter was agree, with these remarks the reader accepted as wording or stated limits: wording:
    the card never states whether the claim path is live; checks vault-bal and owner-of-5 show the vault holds 1236
    tokens and token 5 is claimable (rule 6), so a sentence saying so would fit.'
- who: "reader-144"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: verify compares ECDSA.recover with _signer (lines 49-59, 58); slot 12 is _signer (state-override differential changes only slot 12); signer has no code and nonce 0; setSigner is onlyOwner with guard and owner-call checks; freeBird has no pause beyond signature check and token id bound; no ERC-1271 selector."
  claims: "19e4dc1e66dd592e45fb38f2545446a553e1cdaef70b05e16fefaa28fcd21d6c"
related: []
---

## What happens

freeBird transfers a token from the vault when the signature recovers to the stored signer; that account has no code and has sent no transaction. If that account takes real code, no signature recovers to it and freeBird reverts until setSigner replaces it.

## Evidence

- [verify](https://etherscan.io/address/0x48d8a13b3e499c98db1566ea41aee212642ea182#code) compares the ECDSA-recovered address with the stored signer.
- [setSigner](https://etherscan.io/address/0x48d8a13b3e499c98db1566ea41aee212642ea182#code) is onlyOwner; the owner account holds no code and a non-owner call is refused.

## Reviewer notes

### Mechanism

free-body: freeBird calls verify; verify-body/compare: the recovered address is compared with _signer; signer-slot with verify-slot12 and verify-stored: slot 12 is _signer; free-act: the token moves from vault; vault-bal and owner-of-5: the vault holds tokens at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: no-1271 reads the ERC-1271 selector absent from the runtime code, and verify-body shows the whole of verify.
- Ruled out: A pause or window on freeBird: free-body shows the whole function and it has none beyond the signature check and the token id bound; whether a given token is still in the vault is read per token (owner-of-5).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
