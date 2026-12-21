---
id: onedayonecolor-e35e4239-rotate-signer-before-migrating
format: 2
title: Mint signer key must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signed minting works until the signer's account takes real code; the admin can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe35e4239383eb8c602141a4680bb1189fc54e2cf'
  name: OneDayOneColor
  code: verified
  code_url: https://etherscan.io/address/0xe35e4239383eb8c602141a4680bb1189fc54e2cf#code
  copies: 1
  upgradeable: 'no'
  admin: '0x630f461cf7aab18c5b7a7e16083b49a1ea93a10b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace the mint signer with setSigner before its account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xe35e4239383eb8c602141a4680bb1189fc54e2cf'
  file: contracts/leon/OneDayOneColor.sol
  line: 56
  has: address recoveredAddress = ECDSA.recover(message, _signature);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xe35e4239383eb8c602141a4680bb1189fc54e2cf'
  file: contracts/leon/OneDayOneColor.sol
  line: 57
  has: require(recoveredAddress == signer, "Invalid Signature");
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xe35e4239383eb8c602141a4680bb1189fc54e2cf'
  file: contracts/leon/OneDayOneColor.sol
  lines:
  - 169
  - 172
  has: function setSigner(address _value) external onlyRole(ADMIN) {
  says: setSigner replaces the signer and needs the ADMIN role
  for:
  - action
  - evidence-2
  - justification
- id: signer
  call: '0xe35e4239383eb8c602141a4680bb1189fc54e2cf'
  fn: signer()(address)
  is: '0xac37df278345aa26a2fc1760f91959ffdbd4e81f'
  says: the stored signer
  for:
  - what
- id: signer-eoa
  code: '0xac37df278345aa26a2fc1760f91959ffdbd4e81f'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: owner
  call: '0xe35e4239383eb8c602141a4680bb1189fc54e2cf'
  fn: owner()(address)
  is: '0x630f461cf7aab18c5b7a7e16083b49a1ea93a10b'
  says: the owner
  for:
  - action
  - evidence-2
  - justification
- id: owner-admin
  call: '0xe35e4239383eb8c602141a4680bb1189fc54e2cf'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x41444d494e000000000000000000000000000000000000000000000000000000'
  - '0x630f461cf7aab18c5b7a7e16083b49a1ea93a10b'
  is: true
  says: the owner holds the ADMIN role
  for:
  - action
  - evidence-2
  - justification
- id: paused
  call: '0xe35e4239383eb8c602141a4680bb1189fc54e2cf'
  fn: paused()(bool)
  is: false
  says: minting is not paused
  for:
  - what
- id: minted
  call: '0xe35e4239383eb8c602141a4680bb1189fc54e2cf'
  fn: totalMinted()(uint256)
  is: 23
  says: 23 tokens are minted
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-e35e4239, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Mint signer key must be replaced before its account takes real code. Minting this 600-token NFT needs
    a signature from one stored signer key, checked with ECDSA. If that key''s account takes real code, minting
    by signature stops; an EIP-7702 delegation keeps working. Minting is open, with 23 minted. Replace the mint
    signer with setSigner before its account takes real code. INFORMATIONAL PQ-17 (confirmed), kept from the old
    entry. Refuter agree.'
related: []
---

## What happens

Minting this 600-token NFT needs a signature from one stored signer key, checked with ECDSA. If that key's account takes real code, minting by signature stops; an EIP-7702 delegation keeps working. Minting is open, with 23 minted.

## Evidence

- [The signature check](https://etherscan.io/address/0xe35e4239383eb8c602141a4680bb1189fc54e2cf#code) recovers the signer with ECDSA and requires it to equal the stored signer.
- [setSigner](https://etherscan.io/address/0xe35e4239383eb8c602141a4680bb1189fc54e2cf#code) lets an account with the ADMIN role replace the signer; the owner holds that role.

## Reviewer notes

### Mechanism

The isValidSignature modifier (OneDayOneColor.sol, lines 43-61) hashes the token id, sender, recipient, value, nonce and deadline, recovers the signer with OpenZeppelin ECDSA.recover and requires it to equal the stored signer (line 57). mint uses the modifier. Under EIP-8151 ecrecover returns nothing for an account with real code, so recover reverts. setSigner (line 169) replaces the signer and needs the ADMIN role; the owner EOA holds it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: the modifier has none (lines 56-57).
- Ruled out: a direct path: the ADMIN role can airdrop and a MINTER role can externalMint without a signature (lines 75, 101), so the team can still hand out tokens if signed minting stops.
- Ruled out: who holds the signer key: nothing in the source or on chain shows it, so the action goes to the admin that can replace it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
