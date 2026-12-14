---
id: wowaccount-0396c3ae-rotate-signer-before-migrating
format: 2
title: Wow Account's mint signer must be replaced before its key takes real code
status: candidate
severity: INFORMATIONAL
justification: Signed mints stop if the signer key's account takes real code; the owner can replace the key with
  setSigner.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0396c3aee8f68feeb9a617b5d39459d269a3c72e'
  name: WowAccount
  code: verified
  code_url: https://etherscan.io/address/0x0396c3aee8f68feeb9a617b5d39459d269a3c72e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x11ea8ce96daa350a99b5c1b6772e557e08eb572e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace the mint signer with setSigner before that key's account takes real code; an EIP-7702 delegation
  keeps working.
evidence_level: onchain
checks:
- id: signer
  call: '0x0396c3aee8f68feeb9a617b5d39459d269a3c72e'
  fn: signer()(address)
  is: '0xf427e249750c9e22c49a750869a231d605960f43'
  says: the stored mint signer at the block
  for:
  - what
- id: signer-slot
  storage: '0x0396c3aee8f68feeb9a617b5d39459d269a3c72e'
  slot: '0x000000000000000000000000000000000000000000000000000000000000000a'
  is: '0x000000000000000000000000f427e249750c9e22c49a750869a231d605960f43'
  says: the signer is kept in storage slot 10
  for:
  - notes
- id: signer-eoa
  code: '0xf427e249750c9e22c49a750869a231d605960f43'
  is: empty
  says: the signer key's account has no code at the block
  for:
  - evidence-2
- id: signer-nonce
  nonce: '0xf427e249750c9e22c49a750869a231d605960f43'
  is: 0
  says: the signer key has never sent a transaction
  for:
  - evidence-2
- id: open
  call: '0x0396c3aee8f68feeb9a617b5d39459d269a3c72e'
  data: '0x9bf2f792aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa0000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b530c22ad3bc88dc5c41ee88fb3beb66dfc75f8b34e6191c08eebea93ba9d6a2e1a1d2fe47c99ecb08f82039f474dcf39341c2e33a2af786dce0a84fd9a2e601e'
  from: '0x00000000000000000000000000000000000000bb'
  override:
    '0x0396c3aee8f68feeb9a617b5d39459d269a3c72e':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000a': '0x00000000000000000000000053b73a5ea5b58875dfd5b9aff111dbb38611e688'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002'
  says: 'with a test key in the signer slot, a fresh request it signed mints token 2 at the block: no guard stops
    the signed path'
  for:
  - what
- id: open-bad
  call: '0x0396c3aee8f68feeb9a617b5d39459d269a3c72e'
  data: '0x9bf2f792aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa0000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b530c22ad3bc88dc5c41ee88fb3beb66dfc75f8b34e6191c08eebea93ba9d6a2e1a1d2fe47c99ecb08f82039f474dcf39341c2e33a2af786dce0a84fd9a2e601e'
  from: '0x00000000000000000000000000000000000000bb'
  reverts_with: '0x5cd5d233'
  says: the same request signed by a key that is not the stored signer is refused with BadSignature
  for:
  - evidence-1
  - what
- id: no1271
  call: '0x0396c3aee8f68feeb9a617b5d39459d269a3c72e'
  data: '0x9bf2f792aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa0000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b530c22ad3bc88dc5c41ee88fb3beb66dfc75f8b34e6191c08eebea93ba9d6a2e1a1d2fe47c99ecb08f82039f474dcf39341c2e33a2af786dce0a84fd9a2e601e'
  from: '0x00000000000000000000000000000000000000bb'
  override:
    '0x00000000000000000000000000000000000000aa':
      code: '0x631626ba7e60e01b60005260206000f3'
    '0x0396c3aee8f68feeb9a617b5d39459d269a3c72e':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000a': '0x00000000000000000000000000000000000000000000000000000000000000aa'
  reverts_with: '0x5cd5d233'
  says: 'a signer with real code that answers the ERC-1271 magic value is refused: it is never asked'
  for:
  - evidence-1
  - justification
  - what
- id: no1271-sel
  selector: '0x0396c3aee8f68feeb9a617b5d39459d269a3c72e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no1271-legacy
  selector: '0x0396c3aee8f68feeb9a617b5d39459d269a3c72e'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor the legacy ERC-1271 selector
  for:
  - what
- id: real-tx
  tx: '0x64e90b623c77f031186ad9adcf51ffba0f9a9be2fef9cbca833f8c2f7eea7e95'
  to: '0x0396c3aee8f68feeb9a617b5d39459d269a3c72e'
  ok: true
  says: a real signed mint to this address succeeded
  for:
  - evidence-2
- id: real-ok
  call: '0x0396c3aee8f68feeb9a617b5d39459d269a3c72e'
  data: '0x9bf2f79283809cdc477e917c2d8950359329b5b699f1b65ce201c0327a806e4ae72d42b7000000000000000000000000000000000000000000000000000000006ad6ec37000000000000000000000000000000000000000000000000000000000000001bd59251d172ad32083105c964d3158891e48d9c33ad247427cc6d9d21add8f8d43c1c238c97e54727a14694cdc029879d11e210a85d3b2af4bebee6c9bd7d0eba'
  from: '0x228a37874dac52e40a6b419f1084d4d305ce4b1a'
  at: 26231221
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: that mint's request passes the block before it was sent, when the stored signer was the same key
  for:
  - evidence-2
- id: real-signer
  call: '0x0396c3aee8f68feeb9a617b5d39459d269a3c72e'
  fn: signer()(address)
  at: 26231221
  is: '0xf427e249750c9e22c49a750869a231d605960f43'
  says: the stored signer was the same key when the real mint was sent
  for:
  - evidence-2
- id: real-other
  call: '0x0396c3aee8f68feeb9a617b5d39459d269a3c72e'
  data: '0x9bf2f79283809cdc477e917c2d8950359329b5b699f1b65ce201c0327a806e4ae72d42b7000000000000000000000000000000000000000000000000000000006ad6ec37000000000000000000000000000000000000000000000000000000000000001bd59251d172ad32083105c964d3158891e48d9c33ad247427cc6d9d21add8f8d43c1c238c97e54727a14694cdc029879d11e210a85d3b2af4bebee6c9bd7d0eba'
  from: '0x228a37874dac52e40a6b419f1084d4d305ce4b1a'
  at: 26231221
  override:
    '0x0396c3aee8f68feeb9a617b5d39459d269a3c72e':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000a': '0x0000000000000000000000001111111111111111111111111111111111111111'
  reverts_with: '0x5cd5d233'
  says: 'the real request fails with BadSignature once the stored signer is another address: recovery is compared
    with it'
  for:
  - evidence-1
  - justification
  - what
- id: owner
  call: '0x0396c3aee8f68feeb9a617b5d39459d269a3c72e'
  fn: owner()(address)
  is: '0x11ea8ce96daa350a99b5c1b6772e557e08eb572e'
  says: the owner at the block
  for:
  - action
  - evidence-3
  - justification
- id: owner-eoa
  code: '0x11ea8ce96daa350a99b5c1b6772e557e08eb572e'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-3
- id: owner-nonce
  nonce: '0x11ea8ce96daa350a99b5c1b6772e557e08eb572e'
  is: 2
  says: the owner has sent transactions, so its key is live
  for:
  - what
- id: rotate
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  data: '0x252dba4200000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000396c3aee8f68feeb9a617b5d39459d269a3c72e000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000246c19e7830000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000000000000000000000396c3aee8f68feeb9a617b5d39459d269a3c72e00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000004238ac93300000000000000000000000000000000000000000000000000000000'
  override:
    '0x0396c3aee8f68feeb9a617b5d39459d269a3c72e':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000007': '0x000000000000000000000000ca11bde05977b3631167028862be2a173976ca11'
  is: '0x0000000000000000000000000000000000000000000000000000000001936d570000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000200000000000000000000000001111111111111111111111111111111111111111'
  says: 'with the owner slot set to a test caller, setSigner then signer() returns the new key: setSigner replaces
    the signer'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: rotate-guard
  call: '0x0396c3aee8f68feeb9a617b5d39459d269a3c72e'
  fn: setSigner(address)
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x228a37874dac52e40a6b419f1084d4d305ce4b1a'
  reverts_with: '0x118cdaa7'
  says: setSigner refuses a caller that is not the owner
  for:
  - action
  - evidence-3
- id: safemint
  call: '0x0396c3aee8f68feeb9a617b5d39459d269a3c72e'
  fn: safeMint(address)(uint256)
  args:
  - '0x228a37874dac52e40a6b419f1084d4d305ce4b1a'
  from: '0x11ea8ce96daa350a99b5c1b6772e557e08eb572e'
  is: '2'
  says: the owner mints directly without a signature
  for:
  - evidence-3
  - what
- id: safemint-guard
  call: '0x0396c3aee8f68feeb9a617b5d39459d269a3c72e'
  fn: safeMint(address)(uint256)
  args:
  - '0x228a37874dac52e40a6b419f1084d4d305ce4b1a'
  from: '0x228a37874dac52e40a6b419f1084d4d305ce4b1a'
  reverts_with: '0x118cdaa7'
  says: safeMint refuses a caller that is not the owner
  for:
  - what
- id: srcname
  source: '0x0396c3aee8f68feeb9a617b5d39459d269a3c72e'
  file: WowAccount.sol
  line: 5306
  has: contract WowAccount is
  says: the verified source names the contract WowAccount
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0396c3ae, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-94, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Wow Account NFT: mints only when ECDSA recovers the one stored signer key, no ERC-1271; the owner
    key can replace it with setSigner. INFORMATIONAL PQ-17; live. Refuter agreed; after verification the notes''
    ''unverified code'' was corrected and the contract name WowAccount added with a source check, which the gate
    asked for.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintWithPermit (WowAccount.sol) compares tryRecover with the stored signer, no ERC-1271; override calls show the path live and refusing coded signers; setSigner is onlyOwner"
  claims: "42adc70d172f454accf8a01218f20307a7753ae9b09d09e480339c41209c5e5b"
related: []
---

## What happens

Wow Account mints an NFT to any caller holding a request that one stored signer key signed with ECDSA. This signed minting is open at the block, and the owner can also mint without a signature. If that key's account takes real code, signed mints fail until the owner sets a new signer.

## Evidence

- [mintWithPermit](https://etherscan.io/address/0x0396c3aee8f68feeb9a617b5d39459d269a3c72e#code) mints only if ECDSA recovers the stored signer; a signer with real code answering ERC-1271 is refused.
- [A real signed mint](https://etherscan.io/tx/0x64e90b623c77f031186ad9adcf51ffba0f9a9be2fef9cbca833f8c2f7eea7e95) passed with the stored signer, a key that has never sent a transaction.
- The [owner](https://etherscan.io/address/0x11ea8ce96daa350a99b5c1b6772e557e08eb572e), an account without code, can replace the signer with setSigner and can mint directly.

## Reviewer notes

### Mechanism

The source is verified (WowAccount.sol); every claim rests on calls and reads at the block. mintWithPermit(requestId, deadline, v, r, s) requires a nonzero request id not minted before and a deadline not passed, builds an EIP-712 digest of Mint(msg.sender, requestId, deadline) under the domain Wow Account version 1, recovers it with ECDSA (OpenZeppelin, with the s-bound check) and compares the result with the signer in slot 10, else reverts BadSignature. It then mints the next token id to msg.sender. No ERC-1271 call exists. setSigner (owner only, nonzero) replaces slot 10; safeMint (owner only) mints to any address without a signature; owner is slot 7, an EOA with nonce 2.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: a signer with real code that returns the magic value is refused (override call), and the selector is absent.
- Ruled out: a closed or dormant path: a fresh request signed by a test key in the signer slot mints at the block; nothing else gates it.
- Ruled out: a signature another party already relied on: a mint request is free and unexecuted until sent, so a lost request costs no funds and no rated issue applies.
- Ruled out: a rated gas issue: the study's record holds no replay for this code and the scanner found no fixed gas amount; not checked further here.

### Questions

- Which team runs this contract? Its contractURI points to worldofwhales.xyz, which is a lead only; no verified source or team page names it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
