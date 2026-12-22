---
id: sonadirectmint-db45ed7e-fixed-signer
format: 2
title: Sona signed mints fail if the fixed authorizer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the authorizer takes real code; anyone may submit its signature and no function replaces
  the key.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdb45ed7ec3e4d596829c5edde8a3821e2d0bd170'
  name: SonaDirectMint
  code: verified
  code_url: https://etherscan.io/address/0xdb45ed7ec3e4d596829c5edde8a3821e2d0bd170#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Before the authorizer's account takes real code, deploy a new mint contract with another key and give it
  the token's minter role.
evidence_level: source
checks:
- id: mint
  source: '0xdb45ed7ec3e4d596829c5edde8a3821e2d0bd170'
  file: contracts/SonaDirectMint.sol
  lines:
  - 65
  - 70
  has: external bundlesAuthorized(_metadatas, _signature)
  says: mint has no check but the signature
  for:
  - evidence-1
  - justification
  - what
- id: modifier
  source: '0xdb45ed7ec3e4d596829c5edde8a3821e2d0bd170'
  file: contracts/SonaDirectMint.sol
  lines:
  - 31
  - 38
  has: revert SonaAuthorizor_InvalidSignature();
  says: a signature that does not verify reverts
  for:
  - evidence-1
  - what
- id: ctor
  source: '0xdb45ed7ec3e4d596829c5edde8a3821e2d0bd170'
  file: contracts/SonaDirectMint.sol
  lines:
  - 43
  - 45
  has: _authorizor = authorizor_;
  says: the constructor writes the authorizer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: single
  source: '0xdb45ed7ec3e4d596829c5edde8a3821e2d0bd170'
  file: contracts/SonaDirectMint.sol
  line: 16
  has: contract SonaDirectMint is SonaTokenAuthorizor {
  says: 'the contract: its one external function is mint, and nothing after the constructor writes the authorizer'
  for:
  - evidence-2
- id: compare
  source: '0xdb45ed7ec3e4d596829c5edde8a3821e2d0bd170'
  file: contracts/SonaTokenAuthorizor.sol
  lines:
  - 50
  - 57
  has: return _recoverAddress(_metadatas, v, r, s) == _authorizor;
  says: the recovered signer must be the authorizer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xdb45ed7ec3e4d596829c5edde8a3821e2d0bd170'
  file: contracts/SonaTokenAuthorizor.sol
  line: 69
  has: recovered = ecrecover(digest, v, r, s);
  says: the signer is recovered with ecrecover
  for:
  - notes
- id: artist
  source: '0x9759b9d3c31c4d08c3068c43f3f55eaf0842f819'
  file: contracts/SonaRewardToken.sol
  lines:
  - 123
  - 134
  has: _mint(_metadatas[i].tokenId.getAddress(), _metadatas[i].tokenId);
  says: the token goes to the address its id names
  for:
  - what
- id: minter
  source: '0x9759b9d3c31c4d08c3068c43f3f55eaf0842f819'
  file: contracts/SonaRewardToken.sol
  lines:
  - 123
  - 126
  has: external onlySonaMinter
  says: the token mints only for a holder of the minter role
  for:
  - action
- id: impl
  storage: '0x4a006bbbfaddff8b042edb3ffc1d8e72a27b7b89'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x9759b9d3c31c4d08c3068c43f3f55eaf0842f819'
  says: the token's code
  for:
  - notes
- id: tname
  call: '0x4a006bbbfaddff8b042edb3ffc1d8e72a27b7b89'
  fn: name()(string)
  is: Sona Rewards Token
  says: the token is Sona Rewards Token
  for:
  - what
- id: token
  call: '0xdb45ed7ec3e4d596829c5edde8a3821e2d0bd170'
  fn: token()(address)
  is: '0x4a006bbbfaddff8b042edb3ffc1d8e72a27b7b89'
  says: the token this contract mints
  for:
  - notes
- id: role
  call: '0x4a006bbbfaddff8b042edb3ffc1d8e72a27b7b89'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0xdb45ed7ec3e4d596829c5edde8a3821e2d0bd170'
  is: true
  says: this contract holds the token's minter role at the block
  for:
  - action
  - what
- id: key
  storage: '0xdb45ed7ec3e4d596829c5edde8a3821e2d0bd170'
  slot: '0x1'
  is: '0x8d56e2a775542224a02d861539326012075bf56f'
  says: the authorizer at the block
  for:
  - what
- id: keycode
  code: '0x8d56e2a775542224a02d861539326012075bf56f'
  is: empty
  says: the authorizer has no code
  for:
  - notes
- id: used
  tx: '0x08769664c0de431441a94c8c9fa976a346acb65994675eb0af34e20acc3828e0'
  to: '0xdb45ed7ec3e4d596829c5edde8a3821e2d0bd170'
  ok: true
  says: a signed mint of March 2024 went through
  for:
  - evidence-3
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code unless that account's own code vouches in the same
    transaction
  for:
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-db45ed7e, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification: ''artists submit its signature'' is backed by no check; the only signed mint cited
    was sent by an admin of the token, for three artists. Say ''anyone may submit its signature and no function
    replaces the key''. (the card was edited after this answer)'
- who: reader-201, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter disagreed on one word of the justification (who sends); corrected'
- who: "reader-201"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. Refuter disagreed on one word of the justification (who sends); corrected"
  claims: "bb080ea1ed363074df7c262e32cfa2dd6c03f94aa22edc507423d1dc9fd0b260"
related: []
---

## What happens

This contract mints Sona music tokens to artists when one key, set at deployment, signed the tokens' data. Anyone may send the signed data. If that key's account takes real code, these mints fail, and the artist cannot make it vouch. The path is open: this contract still has the token's minter role.

## Evidence

- [mint](https://etherscan.io/address/0xdb45ed7ec3e4d596829c5edde8a3821e2d0bd170#code) has no caller check and reverts unless the signature recovers to the authorizer.
- [The constructor](https://etherscan.io/address/0xdb45ed7ec3e4d596829c5edde8a3821e2d0bd170#code) writes the authorizer, and no function changes it.
- [A signed mint](https://etherscan.io/tx/0x08769664c0de431441a94c8c9fa976a346acb65994675eb0af34e20acc3828e0) went through in March 2024.

## Reviewer notes

### Mechanism

mint (SonaDirectMint.sol lines 65-70) checks the bundlesAuthorized modifier (31-38), which calls _verify (SonaTokenAuthorizor.sol 50-57). _verify recovers the signer of the token list with ecrecover (69) and compares it with _authorizor (56), written in the constructor (SonaDirectMint.sol 45). A failed recovery gives the zero address, which is not the authorizer, so the call reverts. mintMultipleToArtist on the token then mints each token to the address its id begins with. The sender can be the artist or anyone else, and neither can make the authorizer's account vouch: third-party.

State: open. The contract still holds the token's MINTER_ROLE at the block and has no pause. One mint is in the transaction index, of 7 March 2024 (a lead from XATU), so whether the key still signs is not established. The token is behind a proxy; its admins can give the role to another contract.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: only the recovered address is compared.
- Ruled out: a setter or upgrade for the key: _authorizor has one write after its initial value, in the constructor; not a proxy.
- Ruled out: a closed path: the minter role is still held at the block and mint has no pause.
- Ruled out: a signature relied on earlier and checked later: it is checked in the call that uses it.
- Ruled out: a fixed gas amount: the recovery forwards all gas.
- Ruled out: money: mint takes no payment and moves no tokens held here.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
