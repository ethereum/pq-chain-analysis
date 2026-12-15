---
id: hannahgrey-eb95a73e-rotate-signer-before-migrating
format: 2
title: NFT whitelist mint stops if its signing key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signing key's account takes real code; the owner can set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeb95a73ed7480ae30fbc24e5728a3ba7e28b053c'
  name: HannahGrey
  code: verified
  code_url: https://etherscan.io/address/0xeb95a73ed7480ae30fbc24e5728a3ba7e28b053c#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb77973fb8fdc505a9099eb5c13590be6144e9c22'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signing key with setSigningAddress before the current key's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xeb95a73ed7480ae30fbc24e5728a3ba7e28b053c'
  file: contracts/mason/utils/EIP712Common.sol
  lines:
  - 132
  - 133
  has: if(recoveredAddress != signingKey) revert InvalidSignature();
  says: the whitelist signature is recovered with ECDSA and must equal the stored signing key
  for:
  - evidence-1
  - justification
  - what
- id: wl-mint
  source: '0xeb95a73ed7480ae30fbc24e5728a3ba7e28b053c'
  file: contracts/hannah_grey.sol
  line: 47
  has: function whitelistMint(uint256 _count, bytes calldata _signature) external requiresWhitelist(_signature)
    noContracts requireActiveWhitelist{
  says: whitelistMint requires the signature check and an active whitelist
  for:
  - evidence-1
  - what
- id: setter
  source: '0xeb95a73ed7480ae30fbc24e5728a3ba7e28b053c'
  file: contracts/mason/utils/EIP712Common.sol
  lines:
  - 79
  - 81
  has: function setSigningAddress(address newSigningKey) public onlyOwner {
  says: the owner alone replaces the signing key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xeb95a73ed7480ae30fbc24e5728a3ba7e28b053c'
  fn: owner()(address)
  is: '0xb77973fb8fdc505a9099eb5c13590be6144e9c22'
  says: the owner that can set the signing key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0xb77973fb8fdc505a9099eb5c13590be6144e9c22'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
  - justification
- id: key
  storage: '0xeb95a73ed7480ae30fbc24e5728a3ba7e28b053c'
  slot: '0x9'
  is: '0x000000000000000000000000d05f9d82c76076d0af50d14ad7273984d25fa9e4'
  says: the stored signing key is set
  for:
  - what
- id: key-eoa
  code: '0xd05f9d82c76076d0af50d14ad7273984d25fa9e4'
  is: empty
  says: the signing key's account has no code at the block
  for:
  - what
- id: wl-active
  call: '0xeb95a73ed7480ae30fbc24e5728a3ba7e28b053c'
  fn: whitelistIsActive()(bool)
  is: true
  says: the whitelist mint is open
  for:
  - what
- id: minted
  call: '0xeb95a73ed7480ae30fbc24e5728a3ba7e28b053c'
  fn: totalSupply()(uint256)
  is: 22
  says: 22 tokens are minted
  for:
  - what
- id: max
  call: '0xeb95a73ed7480ae30fbc24e5728a3ba7e28b053c'
  fn: MAX_SUPPLY()(uint256)
  is: 500
  says: the supply cap is 500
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
- who: r-eb95a73e, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-115, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: HannahGrey NFT: the open whitelist mint accepts a minter only with an ECDSA signature recovered
    to one stored signing key, no ERC-1271 path. PQ-17 migration notice, re-rated LOW to INFORMATIONAL: it breaks
    only if the key''s account takes real code, and the owner (no code) can replace it with setSigningAddress. 22
    of 500 minted at the block. The refuter agreed on every part; no corrections.'
- who: "reader-115"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelistMint (hannah_grey.sol:47) requires ECDSA recovery equal to signingKey (EIP712Common.sol:132-133), replaceable only by owner via setSigningAddress; whitelist active, 22/500"
  claims: "de189a421954e5b5a6f65379d106417b3fa48433a48ca75159958ccdcd63d6e7"
related: []
---

## What happens

This NFT's whitelist mint is open, with 22 of 500 tokens minted, and accepts a minter only with an ECDSA signature from one stored signing key. If that key's account takes real code, whitelist mints fail until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0xeb95a73ed7480ae30fbc24e5728a3ba7e28b053c#code) recovers the whitelist signature with ECDSA and requires it to equal the stored signing key.
- Only the [owner](https://etherscan.io/address/0xb77973fb8fdc505a9099eb5c13590be6144e9c22), an account without code, can replace the key with setSigningAddress.

## Reviewer notes

### Mechanism

whitelistMint (hannah_grey.sol line 47) runs the requiresWhitelist modifier (EIP712Common.sol lines 121-135): it reverts when signingKey is unset, builds an EIP-712 digest over msg.sender, recovers the signer with OpenZeppelin ECDSA.recover (which calls ecrecover) and reverts unless it equals signingKey. signingKey is set only by setSigningAddress (lines 79-81, onlyOwner). At the block signingKey (storage slot 9) is 0xd05f9d82c76076d0af50d14ad7273984d25fa9e4, an account without code with nonce 10; whitelistIsActive is true, saleIsActive false, 22 of MAX_SUPPLY 500 minted, MAX_PER_WALLET 1. The owner 0xb77973fb8fdc505a9099eb5c13590be6144e9c22 has no code and nonce 16.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signing key with code: requiresWhitelist has none, and no isValidSignature appears in the verified source.
- Ruled out: a direct path for minters: ownerMint (line 54) lets only the owner mint to any recipient, so the owner can still hand out tokens without the key.
- Ruled out: an unset or contract key: storage slot 9 holds 0xd05f9d82c76076d0af50d14ad7273984d25fa9e4, which has no code and nonce 10 at the block.
- Ruled out: a fixed gas amount: ECDSA.recover uses Solidity's ecrecover, which forwards all gas.
- Ruled out: the requiresClaim and requiresDiscount modifiers are declared but no function of HannahGrey uses them.
- Ruled out: the noContracts gate (msg.sender == tx.origin) on whitelistMint is a separate matter about minters, not filed here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
