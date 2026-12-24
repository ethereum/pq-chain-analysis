---
id: dininhoadventures-0c5805bc-fixed-signer
format: 2
title: Dininho Adventures whitelist mint stops if its fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0c5805bc1cd8ac2479141b1d914e72ac17a37b94'
  name: DininhoAdventures
  code: verified
  code_url: https://etherscan.io/address/0x0c5805bc1cd8ac2479141b1d914e72ac17a37b94#code
  copies: 1
  upgradeable: 'no'
  admin: '0x58c7c8517a0b5ea38c8d0e199663a476d835dddd'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
evidence_level: source
checks:
- id: const
  source: '0x0c5805bc1cd8ac2479141b1d914e72ac17a37b94'
  file: contracts/DAdventures.sol
  line: 16
  has: address private constant _SIGNER_PUBLIC_KEY = 0xc127A4c0c8C28F0a6c42010584EC6C2D9DC45Fd0;
  says: the signer is a constant in the code
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x0c5805bc1cd8ac2479141b1d914e72ac17a37b94'
  file: contracts/DAdventures.sol
  line: 40
  has: require(_recoverAddress(msg.sender, signature) == _SIGNER_PUBLIC_KEY
  says: whitelistMint requires the recovered signer to be the constant
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: paid
  source: '0x0c5805bc1cd8ac2479141b1d914e72ac17a37b94'
  file: contracts/DAdventures.sol
  lines:
  - 25
  - 29
  has: require(msg.value == amount * NORMAL_UNIT_PRICE
  says: the paid mint needs no signature
  for:
  - what
- id: signercode
  code: '0xc127a4c0c8c28f0a6c42010584ec6c2d9dc45fd0'
  is: empty
  says: the signer has no code at the block
  for:
  - what
- id: supply
  call: '0x0c5805bc1cd8ac2479141b1d914e72ac17a37b94'
  fn: totalSupply()(uint256)
  is: '0'
  says: no token minted at the block
  for:
  - what
- id: who-sends
  source: '0x0c5805bc1cd8ac2479141b1d914e72ac17a37b94'
  file: 'contracts/DAdventures.sol'
  line: 40
  has: 'require(_recoverAddress(msg.sender, signature) == _SIGNER_PUBLIC_KEY, "account is not whitelisted");'
  says: 'the signed data names the caller, so the user sends the call'
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-0c5805bc, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-24, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DininhoAdventures (verified): the whitelist mint accepts only a signature from a signer fixed
    in the code (line 16, compared at line 40), no setter, no ERC-1271 path; the paid mint needs no signature. Re-rated
    from MEDIUM to INFORMATIONAL PQ-17; nothing minted, sale open, holds 0 ETH. The refuter agreed.'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelistMint (DAdventures.sol:40) requires the recovered signer to equal constant _SIGNER_PUBLIC_KEY (line 16); no setter exists, and the node confirms no code at the signer and supply 0"
  claims: "2fb7d1736410aa5f620750b77c00c982f5fcc8c875ade1b1e943d21729ea58ae"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "59dd143bcde41333d011ca2c6eb318351fd4babc2a4c279342c01f228111058f"
related: []
---

## What happens

This NFT's free whitelist mint accepts only a signature by one signer address written into the code, with no function to change it. If that signer's account takes real code, whitelist mints stop and minters can't make it vouch; the paid mint does not need it. No token has been minted yet.

## Evidence

- [whitelistMint](https://etherscan.io/address/0x0c5805bc1cd8ac2479141b1d914e72ac17a37b94#code) requires the recovered signer to equal the constant signer address.

## Reviewer notes

### Mechanism

whitelistMint (DAdventures.sol line 40) recovers an EIP-712 signature over msg.sender with OpenZeppelin ECDSA.recover and requires it to equal _SIGNER_PUBLIC_KEY, a constant (line 16). No setter exists; the contract is not upgradeable. mint (lines 25-36) is a paid public mint with no signature. At the block totalSupply is 0, the sale opened at timestamp 1725443369, the signer has no code and nonce 0, the owner has nonce 239. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the recovery uses ECDSA.recover only (line 94).
- Ruled out: path closed: no pause, sale is open since 2024 and supply is below the cap; a signature from the live signer still mints.
- Ruled out: fixed gas: ECDSA.recover forwards all gas via staticcall.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
