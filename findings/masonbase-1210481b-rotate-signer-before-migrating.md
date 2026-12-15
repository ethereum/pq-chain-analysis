---
id: masonbase-1210481b-rotate-signer-before-migrating
format: 2
title: NFT whitelist signer must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Whitelist mints stop if the signing key moves to real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1210481b1a49c6f8e991c72fc7ff82d4bd2e4b0d'
  name: MasonBase
  code: verified
  code_url: https://etherscan.io/address/0x1210481b1a49c6f8e991c72fc7ff82d4bd2e4b0d#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb66d49b0c77dc222028458a27a1eee40749089bb'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signing key with setSigningAddress before moving that key's account to real code.
evidence_level: source
checks:
- id: wlmint
  source: '0x1210481b1a49c6f8e991c72fc7ff82d4bd2e4b0d'
  file: contracts/MasonBase.sol
  line: 69
  has: function whitelistMint(uint256 _count, bytes calldata _signature) external payable requiresWhitelist(_signature)
  says: whitelistMint runs the requiresWhitelist signature check
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x1210481b1a49c6f8e991c72fc7ff82d4bd2e4b0d'
  file: contracts/mason/utils/EIP712Common.sol
  line: 132
  has: address recoveredAddress = digest.recover(signature);
  says: the whitelist signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x1210481b1a49c6f8e991c72fc7ff82d4bd2e4b0d'
  file: contracts/mason/utils/EIP712Common.sol
  line: 133
  has: if(recoveredAddress != signingKey) revert InvalidSignature();
  says: the recovered address must equal the stored signing key
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x1210481b1a49c6f8e991c72fc7ff82d4bd2e4b0d'
  file: contracts/mason/utils/EIP712Common.sol
  lines:
  - 79
  - 81
  has: function setSigningAddress(address newSigningKey) public onlyOwner {
  says: the owner can replace the signing key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x1210481b1a49c6f8e991c72fc7ff82d4bd2e4b0d'
  fn: owner()(address)
  is: '0xb66d49b0c77dc222028458a27a1eee40749089bb'
  says: the owner is set at the block
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0xb66d49b0c77dc222028458a27a1eee40749089bb'
  is: empty
  says: the owner is an account without code, able to send transactions
  for:
  - action
  - evidence-2
- id: keyslot
  call: '0x1210481b1a49c6f8e991c72fc7ff82d4bd2e4b0d'
  fn: checkWhitelist(bytes)(bool)
  args:
  - '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b'
  reverts_with: '0x8baa579f'
  says: 'a signing key is set: a junk signature fails with InvalidSignature, not NoSigningKey'
  for:
  - what
- id: keyzero
  call: '0x1210481b1a49c6f8e991c72fc7ff82d4bd2e4b0d'
  fn: checkWhitelist(bytes)(bool)
  args:
  - '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b'
  override:
    '0x1210481b1a49c6f8e991c72fc7ff82d4bd2e4b0d':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000009': '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xeac1e662'
  says: with slot 9 zeroed the check reverts NoSigningKey, so slot 9 holds the signing key
  for:
  - notes
- id: keyval
  storage: '0x1210481b1a49c6f8e991c72fc7ff82d4bd2e4b0d'
  slot: '0x9'
  is: '0x000000000000000000000000d05f9d82c76076d0af50d14ad7273984d25fa9e4'
  says: the signing key at the block
  for:
  - notes
- id: keycode
  code: '0xd05f9d82c76076d0af50d14ad7273984d25fa9e4'
  is: empty
  says: the signing key's account has no code at the block
  for:
  - notes
- id: wloff
  call: '0x1210481b1a49c6f8e991c72fc7ff82d4bd2e4b0d'
  fn: whitelistIsActive()(bool)
  is: false
  says: the whitelist sale is off
  for:
  - what
- id: saleoff
  call: '0x1210481b1a49c6f8e991c72fc7ff82d4bd2e4b0d'
  fn: saleIsActive()(bool)
  is: false
  says: the public sale is off
  for:
  - what
- id: minted
  call: '0x1210481b1a49c6f8e991c72fc7ff82d4bd2e4b0d'
  fn: totalSupply()(uint256)
  is: 0
  says: no token is minted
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
- who: r-1210481b, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-125, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MasonBase mints for whitelisted buyers only with an ECDSA signature from one stored signing key
    (slot 9, an account with no code), with no ERC-1271 path; the recovery forwards all gas. It breaks only if that
    key''s account moves to real code: a migration notice, INFORMATIONAL, PQ-17 (was LOW). The owner (no code, 4
    transactions) can replace the key with setSigningAddress first. Both sale flags are off and nothing is minted
    at block 26,438,999, so the path is dormant; the owner can reopen it, and the card says so. The contract holds
    $0, so whose stays empty. Refuter agreed; no corrections.'
- who: "reader-125"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelistMint requires an ECDSA match to signingKey (EIP712Common.sol:132-133), setSigningAddress (79-81) lets the code-less owner rotate it, and the node confirms the key, flags and owner nonce 4"
  claims: "3c25f2e1307dd0eb3309eb88ce6b4c3e7146d1a628f0e057523dcd0e82152761"
related: []
---

## What happens

This NFT sale lets whitelisted buyers mint only with an ECDSA signature from one stored signing key, which the owner can replace. If that key's account takes real code, whitelist mints fail; an EIP-7702 delegation keeps working. Both sales are off and nothing is minted yet.

## Evidence

- [whitelistMint](https://etherscan.io/address/0x1210481b1a49c6f8e991c72fc7ff82d4bd2e4b0d#code) recovers the buyer's signature with ECDSA and reverts unless it matches the stored signing key.
- [setSigningAddress](https://etherscan.io/address/0x1210481b1a49c6f8e991c72fc7ff82d4bd2e4b0d#code) lets the owner, an account without code, replace the signing key.

## Reviewer notes

### Mechanism

whitelistMint (MasonBase.sol line 69) runs requiresWhitelist (EIP712Common.sol lines 121-135): it reverts NoSigningKey when the key is unset, builds an EIP-712 digest of the caller's address, recovers it with the Solady ECDSA library (ecrecover with all remaining gas) and reverts InvalidSignature unless it equals signingKey. signingKey sits in storage slot 9 and is set at the block (a call reverts InvalidSignature for a junk signature, and NoSigningKey once slot 9 is zeroed by an override); it holds an account with no code. setSigningAddress (lines 79-81) is onlyOwner; the owner is an account with no code and nonce 4. whitelistIsActive and saleIsActive are false and totalSupply is 0, but flipWhitelistState (Toggleable.sol) lets the owner open the sale again, so the path is dormant, not closed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: requiresWhitelist has none (EIP712Common.sol lines 121-135).
- Ruled out: a fixed gas amount: the recovery forwards gas() to the precompile (ECDSA.sol), so nothing breaks with nobody migrating.
- Ruled out: a closed path: both sale flags are off and nothing is minted, but the owner is an account without code that can flip them again.
- Ruled out: the public mint() needs no signature and is open only while saleIsActive is true; it does not replace the whitelist price path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
