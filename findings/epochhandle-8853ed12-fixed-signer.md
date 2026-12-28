---
id: epochhandle-8853ed12-fixed-signer
format: 2
title: Claims stop if the owner, a key nobody can replace, moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the claim and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8853ed1252b249bc54a0beeabff5a039234e9cbd'
  name: EpochHandle
  code: verified
  code_url: https://etherscan.io/address/0x8853ed1252b249bc54a0beeabff5a039234e9cbd#code
  copies: 13
  family: c67abe65053ff20b25691c5ed04dd5d1
  upgradeable: 'no'
  admin: '0x37a0ba6a4d9bc57c5423988fe75ec6b3cedc22e0'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Close the claim or deploy a new contract with a replaceable signer before moving the owner account to real
  code.
evidence_level: source
checks:
- id: recover
  source: '0x8853ed1252b249bc54a0beeabff5a039234e9cbd'
  file: contracts/standard/Contract.sol
  lines:
  - 47
  - 48
  has: require(signer == owner, "Invalid signature");
  says: claim recovers the signature with ecrecover and requires the owner
  for:
  - evidence-1
  - justification
  - what
- id: flag
  source: '0x8853ed1252b249bc54a0beeabff5a039234e9cbd'
  file: contracts/standard/Contract.sol
  lines:
  - 50
  - 51
  has: hasClaimed[msg.sender] = true;
  says: a successful claim only sets the claimer's flag; the transfer is a placeholder comment
  for:
  - evidence-1
  - what
- id: ctor
  source: '0x8853ed1252b249bc54a0beeabff5a039234e9cbd'
  file: contracts/standard/Contract.sol
  lines:
  - 29
  - 31
  has: owner = msg.sender;
  says: the owner is set in the constructor
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-transfer-owner
  selector: '0x8853ed1252b249bc54a0beeabff5a039234e9cbd'
  fn: transferOwnership(address)
  absent: true
  says: the runtime code has no transferOwnership function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: toggle
  source: '0x8853ed1252b249bc54a0beeabff5a039234e9cbd'
  file: contracts/standard/Contract.sol
  lines:
  - 56
  - 58
  has: function toggleClaim() external onlyOwner {
  says: the owner can close claims by a direct call
  for:
  - action
- id: withdraw
  source: '0x8853ed1252b249bc54a0beeabff5a039234e9cbd'
  file: contracts/standard/Contract.sol
  lines:
  - 64
  - 74
  has: payable(owner).transfer(address(this).balance);
  says: anything the contract holds is withdrawn to the owner
  for:
  - whose
- id: owner-eoa
  code: '0x37a0ba6a4d9bc57c5423988fe75ec6b3cedc22e0'
  is: empty
  says: the owner is an account with no code at the block
  for:
  - justification
- id: active
  call: '0x8853ed1252b249bc54a0beeabff5a039234e9cbd'
  fn: isClaimActive()(bool)
  args: []
  is: true
  says: claims are open at the block
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8853ed1252b249bc54a0beeabff5a039234e9cbd'
  is: 0
  says: the contract holds no ETH
  for:
  - what
  - whose
- id: "who-sends"
  source: "0x8853ed1252b249bc54a0beeabff5a039234e9cbd"
  file: "contracts/standard/Contract.sol"
  line: 42
  has: "bytes32 message = keccak256(abi.encodePacked(msg.sender));"
  says: "claim acts for its sender: claimants send it with the signature"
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
- who: r-8853ed12, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-22, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EpochHandle (verified): claim accepts only the owner''s ECDSA signature; the owner is set only
    in the constructor, with no setter; claims are open, the owner has no code (19 txs). Re-rated MEDIUM to INFORMATIONAL,
    PQ-17 (a migration notice). Refuter agreed; no correction by the reader.'
- who: "reader-22"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: EpochHandle (verified): claim accepts only the owner's ECDSA signature; the owner is set only in the constructor, with no setter; claims are open, the owner has no code (19 txs). Re-rated MEDIUM to..."
  claims: "c18b6aa1861f4f9f0ada90192e4715118db73b566ed7941d3b59bbc6b56b164b"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 10 checks re-ran ok; a claim only sets a flag and moves nothing; the owner is set once; the contract holds no ETH or priced tokens; claimants cannot make the owner vouch."
  claims: "13ced2e5d1f444e35f0f3be12467eb1677055696e46e04015be75da4ce2b672f"
related: []
---

## What happens

Each claim needs the owner's ECDSA signature over the claimer's address; a claim only marks the claimer and moves nothing. The owner is set once at deployment. If its account takes real code, claims fail. Claimants cannot make it vouch. Claims are open and the contract holds nothing.

## Evidence

- [claim](https://etherscan.io/address/0x8853ed1252b249bc54a0beeabff5a039234e9cbd#code) recovers the signature with ecrecover and requires it to equal the owner, then only sets hasClaimed.
- The [constructor](https://etherscan.io/address/0x8853ed1252b249bc54a0beeabff5a039234e9cbd#code) sets the owner, and no function changes it.

## Reviewer notes

### Mechanism

claim(v,r,s) (Contract.sol lines 39-52) requires isClaimActive and that the caller has not claimed, hashes the caller's address as an eth_sign message, recovers it with ecrecover and requires the result to equal owner (line 48), then sets hasClaimed[msg.sender] = true. Nothing is transferred; line 51 is a placeholder comment. owner is written only in the constructor (lines 29-31); the runtime code has no transferOwnership selector. Under EIP-8151, once the owner account (an account with no code and nonce 19 at the block) takes real code, ecrecover returns nothing for its signatures and every claim reverts. toggleClaim, withdrawTokens and withdrawETH are onlyOwner direct calls and need no signature. Amended text: claimants need the key's signature and lose the claim when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 13 addresses run this code.
- Ruled out: an ERC-1271 or second path for the owner's signature: claim has only the ecrecover comparison (lines 47-48).
- Ruled out: a way to replace the owner: no setter in the source and no transferOwnership selector in the runtime code.
- Ruled out: locked funds: the contract holds 0 ETH and no priced tokens at the block; withdrawETH pays the owner with a 2,300-gas transfer, which matters only if ETH arrives and the owner's new code rejects such a transfer.
- Ruled out: a closed path: isClaimActive is true at the block, and the owner is a plain account (nonce 19) that can still sign.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
