---
id: rarestusertoken-05ea3488-rotate-signer-before-migrating
format: 2
title: RarestUserToken signers must rotate before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: The owner can add or remove signers; a signer that takes real code first cannot authorise a mint
  until it is replaced.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x05ea348852864e3fa3c5e35598d2b03f03d3dfd9'
  name: RarestUserToken
  code: verified
  code_url: https://etherscan.io/address/0x05ea348852864e3fa3c5e35598d2b03f03d3dfd9#code
  copies: 7
  family: 88edd7e5196ede25c3cbc61cbc3c19a7
  upgradeable: 'no'
  admin: '0x7c41f39b8d12409486d9ed36134aed9b2345cb6c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new signer and remove the old one before moving that key's account to real code.
evidence_level: source
checks:
- id: code-here
  code: '0x05ea348852864e3fa3c5e35598d2b03f03d3dfd9'
  is: contract
  bytes: 12726
  says: 'the address runs its own 12,726 bytes of code: not a proxy and not a delegation'
  for:
  - notes
- id: mint
  source: '0x05ea348852864e3fa3c5e35598d2b03f03d3dfd9'
  file: RarestUserToken.sol
  line: 1047
  has: function mint(uint256 id, uint8 v, bytes32 r, bytes32 s, Fee[] memory fees, uint256 supply, string memory
    uri) onlyOwner public {
  says: the deployed mint is onlyOwner and hands the voucher to the base check
  for:
  - evidence-1
  - what
- id: recover
  source: '0x05ea348852864e3fa3c5e35598d2b03f03d3dfd9'
  file: RarestUserToken.sol
  line: 617
  has: return ecrecover(keccak256(fullMessage), v, r, s);
  says: the signer is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: compare
  source: '0x05ea348852864e3fa3c5e35598d2b03f03d3dfd9'
  file: RarestUserToken.sol
  line: 1033
  has: require(isSigner(StringLibrary.getAddress(abi.encodePacked(this, id), v, r, s)), "signer should sign tokenId");
  says: the recovered account must be in the signer set
  for:
  - evidence-1
  - what
- id: signers
  source: '0x05ea348852864e3fa3c5e35598d2b03f03d3dfd9'
  file: RarestUserToken.sol
  line: 973
  has: Roles.Role private _signers;
  says: the signer set is kept in a role
  for:
  - what
- id: add
  source: '0x05ea348852864e3fa3c5e35598d2b03f03d3dfd9'
  file: RarestUserToken.sol
  line: 1024
  has: function addSigner(address account) public onlyOwner {
  says: the owner adds a signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove
  source: '0x05ea348852864e3fa3c5e35598d2b03f03d3dfd9'
  file: RarestUserToken.sol
  line: 1028
  has: function removeSigner(address account) public onlyOwner {
  says: the owner removes a signer
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x05ea348852864e3fa3c5e35598d2b03f03d3dfd9'
  fn: owner()(address)
  is: '0x7c41F39B8d12409486d9ED36134AED9B2345CB6C'
  says: the owner that can change signers is a live account
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0x7c41f39b8d12409486d9ed36134aed9b2345cb6c'
  is: '856'
  says: 'the owner account has sent 856 transactions: a live key at the block'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-05ea3488, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: mint is onlyOwner at the deployed entry point (RarestUserToken.sol line 1047; a call
    from another account reverts ''Ownable: caller is not the owner''), so only the owner mints and the signer''s
    signature is a second condition; the card cites the base body (line 1032) and should say the owner mints with
    a signature from a signer.; evidence-2: ''the owner at the block is a live account'' is not established by the
    card''s owner() check, which a zero or dead owner would also pass; add a nonce che (the card was edited after
    this answer)'
- who: reader-91, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RarestUserToken''s owner mints with a voucher signed by an address it added as a signer: the
    deployed mint (RarestUserToken.sol line 1047, onlyOwner) hands the voucher to the base mint (line 1032), which
    recovers the signer with ecrecover (line 617) and requires isSigner of it (line 1033); addSigner and removeSigner
    (lines 1024 and 1028, onlyOwner) change the set. PQ-17, INFORMATIONAL (the row was LOW): a signer whose account
    takes real code cannot authorise a mint until it is replaced, and the owner is a live account (no code, nonce
    856). The refuter objected that the card cited the base mint and did not back the owner''s liveness; I moved
    the check to the deployed mint at line 1047 and added a nonce check. Its checks stand in refute-before-edit.json.'
- who: "reader-91"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the deployed mint is onlyOwner and the base mint recovers the signer and requires it in the signer set (RarestUserToken.sol:1032-1033), which addSigner/removeSigner change."
  claims: "5c02e87916afe3b8c5c187ea2a7004e1a753ab2dd63c8559506901a958c8d184"
related: []
---

## What happens

RarestUserToken's owner mints a token only with a signature from an address it added as a signer. It recovers the signer with ecrecover and requires the recovered account to be in that set. The owner can add or remove signers; a signer that takes real code cannot authorise a mint until replaced.

## Evidence

- [mint](https://etherscan.io/address/0x05ea348852864e3fa3c5e35598d2b03f03d3dfd9#code) recovers the signer and requires it to be in the signer set.
- [addSigner](https://etherscan.io/address/0x05ea348852864e3fa3c5e35598d2b03f03d3dfd9#code) adds a signer, and the owner has no code and nonce 856 at the block.

## Reviewer notes

### Mechanism

mint (RarestUserToken.sol line 1032) recovers the signer from the token id with StringLibrary.getAddress (line 609, ecrecover at line 617) and requires isSigner of it (line 1033), which reads the _signers role set (line 973). addSigner (line 1024, onlyOwner) and removeSigner (line 1028, onlyOwner) change the set; the owner at the block is 0x7c41F39B8d12409486d9ED36134AED9B2345CB6C.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: A fixed gas amount on the recovery: ecrecover is called from Solidity, which forwards all gas.
- Ruled out: An ERC-1271 path: the recovered address is checked against the stored set and the signer account is never asked.
- Ruled out: A signer no function replaces: addSigner and removeSigner change the set, and the owner is a live account.
- Ruled out: A path closed for good: mint has no pause or end flag in the source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
