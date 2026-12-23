---
id: csbasetoken-b1113ec3-signed-shortcut-lost
format: 2
title: Crypto stamp holders lose signed transfers once their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses the signed transfer; the direct transfer still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb1113ec3d9d033a737cb156b558caaba8f35c6f5'
  name: CSBaseToken
  code: verified
  code_url: https://etherscan.io/address/0xb1113ec3d9d033a737cb156b558caaba8f35c6f5#code
  copies: 9
  family: d066c67b12da456df4b832afcd1b579e
  upgradeable: 'no'
  admin: '0xcb8f4e71125373a6f22e3104511331e921d880a0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that transferFrom from their own account keeps working once it takes real code, and signedTransfer
  does not.
evidence_level: source
checks:
- id: sig
  source: '0xb1113ec3d9d033a737cb156b558caaba8f35c6f5'
  file: CSBaseToken.sol
  lines:
  - 2536
  - 2537
  has: ECDSA.recover(ECDSA.toEthSignedMessageHash(data), _signature) ==
  says: signedTransfer requires the ECDSA-recovered signer to equal the token's current owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct
  source: '0xb1113ec3d9d033a737cb156b558caaba8f35c6f5'
  file: CSBaseToken.sol
  lines:
  - 1590
  - 1594
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom moves a token for its owner or an approved account with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xb1113ec3d9d033a737cb156b558caaba8f35c6f5'
  fn: totalSupply()(uint256)
  is: 0
  says: no token exists at the block
  for:
  - what
- id: mint
  source: '0xb1113ec3d9d033a737cb156b558caaba8f35c6f5'
  file: CSBaseToken.sol
  lines:
  - 2544
  - 2546
  has: onlyRole(MINTER_ROLE)
  says: minting needs the minter role, checked in the config contract
  for:
  - what
- id: minter
  call: '0x127a19c09bc2329f21d100fe0d8bfc470175f3ad'
  data: '0x12d9a6ad9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6000000000000000000000000cb8f4e71125373a6f22e3104511331e921d880a0'
  is: 0x
  says: the config contract accepts the owner as holder of the minter role (it reverts for others)
  for:
  - what
- id: owner-eoa
  nonce: '0xcb8f4e71125373a6f22e3104511331e921d880a0'
  min: 184
  says: the owner account has sent transactions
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
- who: r-b1113ec3, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Crypto stamp holders lose signed transfers once their account takes real code. A holder can move
    a stamp token with an ECDSA-signed message that anyone sends, or by a direct transfer. A holder whose account
    takes real code loses the signed path; an EIP-7702 delegation keeps working. No token exists at the block; the
    owner''s account can mint. Tell holders that transferFrom from their own account keeps working once it takes
    real code, and signedTransfer INFORMATIONAL PQ-19 (confirmed), moved from the old entry. Refuter agree. Reader
    (overnight rule): whose set to null (no check shows whose money it is).'
related: []
---

## What happens

A holder can move a stamp token with an ECDSA-signed message that anyone sends, or by a direct transfer. A holder whose account takes real code loses the signed path; an EIP-7702 delegation keeps working. No token exists at the block; the owner's account can mint.

## Evidence

- [signedTransfer](https://etherscan.io/address/0xb1113ec3d9d033a737cb156b558caaba8f35c6f5#code) requires the recovered signer to equal the token's current owner.
- [transferFrom](https://etherscan.io/address/0xb1113ec3d9d033a737cb156b558caaba8f35c6f5#code) lets the owner or an approved account move the token with no signature.

## Reviewer notes

### Mechanism

signedTransfer (CSBaseToken.sol, lines 2518-2542) hashes the transfer with the token's current owner and nonce, recovers the signer with ECDSA and requires it to equal ownerOf(tokenId); it then calls _safeTransfer. There is no ERC-1271 branch. transferFrom (lines 1590-1595) moves the token for the owner or an approved account with no signature. Under EIP-8151 ecrecover returns nothing for a holder whose account has real code, so only the signed path fails. No token is minted at the block; mintMany and mintRange need MINTER_ROLE in the config contract, which the owner holds.

### Checks

- Header facts: this address alone, at block 26,438,999; 9 addresses run this code.
- Ruled out: the old root issue (a stored key a function can replace): setConfig (lines 2364-2366) replaces the config contract, not a signer; the signer is the token's owner, taken from an argument.
- Ruled out: an ERC-1271 path for holders with code: signedTransfer has none (lines 2518-2542).
- Ruled out: a closed path: the owner's account holds the minter role and has sent transactions, so tokens can still be minted and signed transfers used.
- Ruled out: a rated issue: no fixed gas amount, and the signature is checked in the same call that uses it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
