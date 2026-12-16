---
id: guestbook-v1-2-1fe2af9f-rotate-signer-before-migrating
format: 2
title: Signed mints stop if the IYK signing key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signing account takes real code; the owner can point the contract at a new key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1fe2af9f7576841c2b0c880fbf046c912f2724cd'
  name: Guestbook__v1_2
  project: iyk
  code: verified
  code_url: https://etherscan.io/address/0xa97d598e8a1d74ea4f54a97d7b1de4be0f76047a#code
  proxy_of: '0xa97d598e8a1d74ea4f54a97d7b1de4be0f76047a'
  copies: 2
  family: cbe6f87b2265ccf1c4b4a8bba60c0350
  upgradeable: 'yes'
  admin: '0x5fe770cf8ad1df5dde2c1447a898b087c275f6c1'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new signing key with setSignVerifier before moving the current signer's account to real code.
evidence_level: source
checks:
- id: comment
  source: '0xa97d598e8a1d74ea4f54a97d7b1de4be0f76047a'
  file: contracts/guestbook/Guestbook__v1_0.sol
  line: 15
  has: // IYK-controlled address to sign mint messages for txn relayers
  says: the source names IYK as the holder of the mint-signing key
  for:
  - project
  - what
- id: recover
  source: '0xa97d598e8a1d74ea4f54a97d7b1de4be0f76047a'
  file: contracts/guestbook/Guestbook__v1_0.sol
  line: 72
  has: require(ECDSA.recover(message, sig) == signVerifier, "Permission to call this function failed");
  says: mintWithSig accepts a mint only when the ECDSA signer equals the stored signVerifier
  for:
  - evidence-1
  - justification
  - what
- id: mintsig
  source: '0xa97d598e8a1d74ea4f54a97d7b1de4be0f76047a'
  file: contracts/guestbook/Guestbook__v1_0.sol
  lines:
  - 64
  - 78
  has: _mint(account, id, 1, data);
  says: anyone may submit a signed mint and it mints one token to the account
  for:
  - what
- id: setter
  source: '0xa97d598e8a1d74ea4f54a97d7b1de4be0f76047a'
  file: contracts/guestbook/Guestbook__v1_0.sol
  lines:
  - 42
  - 44
  has: function setSignVerifier(address verifier) external virtual onlyOwner {
  says: the owner replaces the signing key with setSignVerifier
  for:
  - action
  - evidence-2
  - justification
- id: ownermint
  source: '0xa97d598e8a1d74ea4f54a97d7b1de4be0f76047a'
  file: contracts/guestbook/Guestbook__v1_0.sol
  lines:
  - 80
  - 87
  has: ) external virtual onlyOwner {
  says: the owner can mint directly without a signature
  for:
  - what
- id: verifier
  call: '0x1fe2af9f7576841c2b0c880fbf046c912f2724cd'
  fn: signVerifier()(address)
  is: '0xfc95c9ffba80cb60f76c653ea8e5ce01253b6c6a'
  says: the signing key stored at the block
  for:
  - action
- id: verifiercode
  code: '0xfc95c9ffba80cb60f76c653ea8e5ce01253b6c6a'
  is: empty
  says: the signing account has no code at the block
  for:
  - action
- id: owner
  call: '0x1fe2af9f7576841c2b0c880fbf046c912f2724cd'
  fn: owner()(address)
  is: '0x5fe770cf8ad1df5dde2c1447a898b087c275f6c1'
  says: the owner that can replace the signing key
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0x5fe770cf8ad1df5dde2c1447a898b087c275f6c1'
  is: empty
  says: the owner account has no code at the block
  for:
  - evidence-2
- id: ownernonce
  nonce: '0x5fe770cf8ad1df5dde2c1447a898b087c275f6c1'
  is: 283
  says: the owner account has sent 283 transactions, so it is a live key
  for:
  - justification
- id: verifiernonce
  nonce: '0xfc95c9ffba80cb60f76c653ea8e5ce01253b6c6a'
  is: 2976
  says: the signing account has sent 2,976 transactions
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
- who: r-1fe2af9f, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-142, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: IYK Guestbook proxy (Guestbook__v1_2): mintWithSig accepts a mint only when ECDSA.recover returns
    the stored signVerifier (no code), no ERC-1271; the owner (no code, has sent transactions) can replace it with
    setSignVerifier, and also mints directly, but the signing key is not the owner''s, so this stays PQ-17. Migration
    notice, INFORMATIONAL. Refuter agreed; no correction.'
- who: "reader-142"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintWithSig requires ECDSA.recover == signVerifier (Guestbook__v1_0.sol:72), owner-only setSignVerifier (42-44); signer and owner are codeless live keys at the block"
  claims: "29805ef5b2270b9403b2961023eb71b20ff8fe7bf12d3e7160824c5368179936"
related: []
---

## What happens

This IYK token contract lets relayers mint a token to an account when the stored signing key signs the mint. If that key's account moves to real code, signed mints fail; an EIP-7702 delegation keeps working, and the owner can still mint directly.

## Evidence

- [mintWithSig](https://etherscan.io/address/0xa97d598e8a1d74ea4f54a97d7b1de4be0f76047a#code) requires the ECDSA signer of the mint to equal the stored signVerifier.
- [setSignVerifier](https://etherscan.io/address/0xa97d598e8a1d74ea4f54a97d7b1de4be0f76047a#code) lets the owner, an account without real code, replace the key.

## Reviewer notes

### Mechanism

The address is an ERC1967 proxy of Guestbook__v1_2, whose mintWithSig (Guestbook__v1_0.sol, lines 64-78) hashes expiry, account, id, contract and the account's nonce, recovers the signer with OpenZeppelin ECDSA.recover (the ecrecover precompile, no ERC-1271 path) and requires it to equal signVerifier (line 72), then mints one token. signVerifier is stored at slot set by setSignVerifier (lines 42-44, onlyOwner). At the block signVerifier is 0xfc95c9ff…6c6a, an account without code with nonce 2976, and the owner is 0x5fe770cf…6f6c1, an account without code with nonce 283. The owner can also mint with mint and mintBatch without a signature (lines 80-96).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a signer with code: mintWithSig compares only the ECDSA result (line 72).
- Ruled out: an unset or contract signer: signVerifier at the block is an account without code.
- Ruled out: a fixed gas amount: ECDSA.recover calls ecrecover with all gas forwarded (ECDSA.sol line 169).
- Ruled out: a signature held by another party and checked later: the relayer submits the mint signature at once and the signer can refuse to sign, so this is a notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
