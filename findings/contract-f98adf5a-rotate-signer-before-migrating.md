---
id: contract-f98adf5a-rotate-signer-before-migrating
format: 2
title: Test VIM NFT signed mints stop if the signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Signed mints work until the signer's account takes real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf98adf5a48efefab29b73fec3e6f76c586169b95'
  code: bytecode
  code_url: https://etherscan.io/address/0xf98adf5a48efefab29b73fec3e6f76c586169b95#code
  proxy_of: '0x2833ee25feb5cb313aa91b04d2a34ca9be1d80f2'
  copies: 1
  upgradeable: 'yes'
  admin: '0xd6f5a1c1120f9cb1dd9757fb89fbff4e14cbf32d'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the mint signer with updateSignerAddress before moving the signer's account to real code.
evidence_level: executed
checks:
- id: impl
  storage: '0xf98adf5a48efefab29b73fec3e6f76c586169b95'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x2833ee25feb5cb313aa91b04d2a34ca9be1d80f2'
  says: the proxy runs the implementation 0x2833ee25
  for:
  - notes
- id: signer
  call: '0xf98adf5a48efefab29b73fec3e6f76c586169b95'
  fn: signerAddress()(address)
  is: '0xe5322d155a021ea0fcb16c8ad84e2692720e1e7e'
  says: the stored signer key at the block
  for:
  - what
- id: signer-slot
  storage: '0xf98adf5a48efefab29b73fec3e6f76c586169b95'
  slot: '0xca'
  is: '0xe5322d155a021ea0fcb16c8ad84e2692720e1e7e'
  says: the signer is kept in storage slot 0xca
  for:
  - notes
- id: signer-eoa
  code: '0xe5322d155a021ea0fcb16c8ad84e2692720e1e7e'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
- id: signer-nonce
  nonce: '0xe5322d155a021ea0fcb16c8ad84e2692720e1e7e'
  is: 0
  says: the signer account has never sent a transaction, so it is presumed live
  for:
  - notes
- id: mint-ok
  call: '0xf98adf5a48efefab29b73fec3e6f76c586169b95'
  data: '0x462c640d00000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000174876e7ff0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000212340000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000003b9acd0900000000000000000000000000000000000000000000000000000000000000413290efa46b44a05895b5d14133058c5907c6b22e839d78b5fe5f1d6cc93a2e020e565d22b18c49d440743f210ebc81ed36d7850a4d38dcce23e10e0822f1f8211c00000000000000000000000000000000000000000000000000000000000000'
  from: '0xe73db01b626f349aeb1503c8063ab1bb635c3263'
  override:
    '0xf98adf5a48efefab29b73fec3e6f76c586169b95':
      stateDiff:
        '0x00000000000000000000000000000000000000000000000000000000000000ca': '0x000000000000000000000000c6096d626f9406c680a3f32f33e03ce5dfc3f543'
  is: 0x
  says: 'with slot 0xca set to a test key, a mint signed by that key goes through: the recovered signer is compared
    with slot 0xca'
  for:
  - evidence-1
  - justification
  - what
- id: mint-bad
  call: '0xf98adf5a48efefab29b73fec3e6f76c586169b95'
  data: '0x462c640d00000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000174876e7ff0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000212340000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000003b9acd0900000000000000000000000000000000000000000000000000000000000000413290efa46b44a05895b5d14133058c5907c6b22e839d78b5fe5f1d6cc93a2e020e565d22b18c49d440743f210ebc81ed36d7850a4d38dcce23e10e0822f1f8211c00000000000000000000000000000000000000000000000000000000000000'
  from: '0xe73db01b626f349aeb1503c8063ab1bb635c3263'
  reverts_with: Invalid signerAddress
  says: the same signed mint reverts with 'Invalid signerAddress' when the signature is not the stored signer's
  for:
  - evidence-1
  - justification
  - what
- id: minter-only
  call: '0xf98adf5a48efefab29b73fec3e6f76c586169b95'
  data: '0x462c640d00000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000174876e7ff0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000212340000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000003b9acd0900000000000000000000000000000000000000000000000000000000000000413290efa46b44a05895b5d14133058c5907c6b22e839d78b5fe5f1d6cc93a2e020e565d22b18c49d440743f210ebc81ed36d7850a4d38dcce23e10e0822f1f8211c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x11a545dc75c613d45f299fe6ef185faeb80116e3'
  override:
    '0xf98adf5a48efefab29b73fec3e6f76c586169b95':
      stateDiff:
        '0x00000000000000000000000000000000000000000000000000000000000000ca': '0x000000000000000000000000c6096d626f9406c680a3f32f33e03ce5dfc3f543'
  reverts_with: VIMMinter only
  says: the signed mint can be sent only by the minter account
  for:
  - what
- id: minter-slot
  storage: '0xf98adf5a48efefab29b73fec3e6f76c586169b95'
  slot: '0xc9'
  is: '0xe73db01b626f349aeb1503c8063ab1bb635c3263'
  says: the minter account the signed mint requires
  for:
  - what
- id: minter-eoa
  code: '0xe73db01b626f349aeb1503c8063ab1bb635c3263'
  is: empty
  says: the minter account has no code
  for:
  - notes
- id: paused
  call: '0xf98adf5a48efefab29b73fec3e6f76c586169b95'
  fn: paused()(bool)
  is: false
  says: minting is not paused at the block
  for:
  - what
- id: ecdsa
  bytecode: '0x2833ee25feb5cb313aa91b04d2a34ca9be1d80f2'
  has: 45434453413a20696e76616c6964207369676e6174757265206c656e677468
  says: the implementation carries the ECDSA library's signature-length check
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0x2833ee25feb5cb313aa91b04d2a34ca9be1d80f2'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 entry
  for:
  - evidence-1
  - what
- id: rotate-sel
  selector: '0x2833ee25feb5cb313aa91b04d2a34ca9be1d80f2'
  fn: updateSignerAddress(address)
  says: the implementation has updateSignerAddress
  for:
  - evidence-2
- id: rotate-ok
  call: '0xf98adf5a48efefab29b73fec3e6f76c586169b95'
  data: '0x8fa2a9f00000000000000000000000002222222222222222222222222222222222222222'
  from: '0x11a545dc75c613d45f299fe6ef185faeb80116e3'
  is: 0x
  says: the owner can call updateSignerAddress at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-denied
  call: '0xf98adf5a48efefab29b73fec3e6f76c586169b95'
  data: '0x8fa2a9f00000000000000000000000002222222222222222222222222222222222222222'
  from: '0xe73db01b626f349aeb1503c8063ab1bb635c3263'
  reverts_with: 'Ownable: caller is not the owner'
  says: no one but the owner can call updateSignerAddress
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xf98adf5a48efefab29b73fec3e6f76c586169b95'
  fn: owner()(address)
  is: '0x11a545dc75c613d45f299fe6ef185faeb80116e3'
  says: the contract's owner
  for:
  - evidence-2
  - what
- id: owner-eoa
  code: '0x11a545dc75c613d45f299fe6ef185faeb80116e3'
  is: empty
  says: the owner account has no code
  for:
  - evidence-2
- id: owner-nonce
  nonce: '0x11a545dc75c613d45f299fe6ef185faeb80116e3'
  min: 99
  says: the owner account has sent 99 transactions, so it is live
  for:
  - action
  - evidence-2
- id: admin-owner
  call: '0xd6f5a1c1120f9cb1dd9757fb89fbff4e14cbf32d'
  fn: owner()(address)
  is: '0x4841f1058a1877073dc058c29ac7c9bc114ed236'
  says: the proxy's admin contract is owned by 0x4841f105
  for:
  - notes
- id: admin-owner-nonce
  nonce: '0x4841f1058a1877073dc058c29ac7c9bc114ed236'
  min: 213
  says: the admin contract's owner has sent 213 transactions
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
- who: r-f98adf5a, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-126, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Test VIM NFT EIP-1967 proxy (added for implementation 0x2833ee25, unverified): the minter''s
    signed mint checks an ECDSA signature against the signer in slot 0xca (no ERC-1271: a stub signer is refused);
    the live owner replaces it with updateSignerAddress, and a live ProxyAdmin owner can upgrade. Path live, unused
    so far. Re-rated LOW to INFORMATIONAL (migration notice). The refuter agreed with no objections. Evidence level
    set to executed (the override mint call), as for 0xa3e52fe6; nothing else changed.'
- who: "reader-126"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode and override calls back each claim: ECDSA vs slot 0xca, no 1271, owner-only updateSignerAddress, unpaused. PQ-17 INFORMATIONAL fits."
  claims: "974524aa116ba4650ef5ed7db945d95490540ad312c97255d666da9cc986f8ce"
related: []
---

## What happens

This Test VIM NFT contract mints tokens when its minter account sends a request signed by a stored signer key, and minting is not paused. If the signer's account takes real code, the signature check fails and these mints stop; an EIP-7702 delegation keeps working. The owner can replace the signer.

## Evidence

- [The contract's code](https://etherscan.io/address/0x2833ee25feb5cb313aa91b04d2a34ca9be1d80f2#code) recovers the signer with ECDSA and reverts with "Invalid signerAddress" unless it is the stored signer; it has no ERC-1271 path.
- [updateSignerAddress](https://etherscan.io/address/0x2833ee25feb5cb313aa91b04d2a34ca9be1d80f2#code) replaces the signer, and only the owner, an account with no code that has sent 99 transactions, can call it.

## Reviewer notes

### Mechanism

The proxy (EIP-1967) runs unverified code at 0x2833ee25. Its function 0x462c640d(bytes,uint256,address,uint256[],uint32,bytes) requires msg.sender to be the minter in slot 0xc9 ('VIMMinter only'), the pause flag in slot 0xce to be clear, the recipient non-zero, block.timestamp not past the deadline and a non-empty id list; it then hashes abi.encode(msg.sender, data, deadline, to, ids, x) with keccak256 (no prefix), recovers it with OpenZeppelin ECDSA.recover (ecrecover precompile at 0x2158) and requires the result to equal slot 0xca (signerAddress), else 'Invalid signerAddress'. It then mints each id, checking the type's supply limit in another contract. A signature by a test key passes once slot 0xca holds that key and the call mints a type-1 token; without the override the same call reverts. updateSignerAddress (0x8fa2a9f0) is onlyOwner and rejects the zero address; the owner 0x11a545dc is an account with no code and 99 transactions. Under EIP-8151 ecrecover returns nothing for a signer whose account has real code, so the comparison fails and these mints revert until the owner sets a new signer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: isValidSignature(bytes32,bytes) is absent and the only comparison is against the recovered address
- Ruled out: a closed path: the pause flag is clear, the minter and signer are set, and a type-1 mint passes under the override
- Ruled out: a setter nobody can call: the owner, a live account with no code, calls updateSignerAddress at the block; others are refused
- Ruled out: an upgrade-only key: the signer sits in storage and has its own setter; the proxy's admin contract 0xd6f5a1c1 is owned by 0x4841f105 (213 transactions) and can also upgrade
- Ruled out: a rated issue: no fixed gas amount is given to the precompile (it forwards GAS), and no signature another party holds is checked later
- Ruled out: a second minting path: two 'Store only' functions (0x6468316b, 0xbece46c3) mint without a signature for the store contract in slot 0xcb, and the owner can set that store; they do not use the signer

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
