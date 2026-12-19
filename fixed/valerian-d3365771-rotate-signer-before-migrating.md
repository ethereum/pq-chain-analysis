---
id: valerian-d3365771-rotate-signer-before-migrating
format: 2
title: Whitelist mints stop if the Valerian owner moves to real code
status: confirmed
severity: INFORMATIONAL
justification: A whitelist mint needs the owner key's ECDSA signature; the owner can hand the role over before it
  migrates.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd33657710bec49876c33e2204184c4d38b873f96'
  name: Valerian
  code: verified
  code_url: https://etherscan.io/address/0xd33657710bec49876c33e2204184c4d38b873f96#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5813f33acfb782c7545d56fa2854de5a5532be05'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Transfer ownership to a new key with transferOwnership before moving the owner's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xd33657710bec49876c33e2204184c4d38b873f96'
  file: contracts/Valerian.sol
  lines:
  - 193
  - 201
  has: .recover(signature),
  says: the whitelist signature is recovered with ECDSA and compared with the owner
  for:
  - evidence-1
  - justification
  - what
- id: entry
  source: '0xd33657710bec49876c33e2204184c4d38b873f96'
  file: contracts/Valerian.sol
  lines:
  - 190
  - 202
  has: owner() ==
  says: the whitelist mint is the entry point that reads the signature
  for:
  - evidence-1
  - justification
  - what
- id: owner
  source: '0xd33657710bec49876c33e2204184c4d38b873f96'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  lines:
  - 62
  - 65
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the contract uses Ownable, whose transferOwnership replaces the owner
  for:
  - action
  - evidence-2
  - justification
- id: owner-now
  call: '0xd33657710bec49876c33e2204184c4d38b873f96'
  fn: owner()(address)
  is: '0x5813f33acfb782c7545d56fa2854de5a5532be05'
  says: the owner set at the block
  for:
  - action
  - evidence-2
- id: wl-closed
  call: '0xd33657710bec49876c33e2204184c4d38b873f96'
  fn: startedWLMint()(bool)
  is: false
  says: the whitelist mint is closed at the block
  for:
  - what
- id: start-wl
  source: '0xd33657710bec49876c33e2204184c4d38b873f96'
  file: contracts/Valerian.sol
  lines:
  - 67
  - 68
  has: function startWLMint(uint256 _mintAmt) public onlyOwner {
  says: the owner can reopen the whitelist mint
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d3365771, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2 and the title: the whitelist sale is stopped at the block (startedWLMint is false) and
    only the owner''s startWLMint reopens it (3,110 minted of the 7,500 cap), so the card speaks as if whitelist
    minting runs; it must state the dormancy.; evidence-2: its `owner` check cites setPrice at Valerian.sol 57-60,
    which shows nothing about transferOwnership; the sentence needs the Ownable lines 62-64. (the card was edited
    after this answer)'
- who: reader-90, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Valerian''s whitelist mint requires owner() == recover(signature) over the caller, and transferOwnership
    moves that key. PQ-17 migration notice, severity moved from the study''s LOW to INFORMATIONAL. Correction from
    the refuter: startedWLMint is false at the block, so the card now says the path is dormant and names startWLMint,
    and the owner check now cites Ownable''s transferOwnership instead of an unrelated setter.'
- who: "reader-90"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the whitelist mint requires the recovery to equal owner(), which transferOwnership replaces; the card states the mint is closed at the block"
  claims: "3efafa4bf5828b75ff83a6ff89ad411775981657ff8a9c2e7a691675fbc03583"
related: []
---

## What happens

Valerian checks a whitelist signature over the caller and requires it to recover to the contract's owner. If the owner's account takes real code the recovery returns nothing; the whitelist mint is closed at the block, so the owner must reopen it and move ownership.

## Evidence

- [Valerian.sol](https://etherscan.io/address/0xd33657710bec49876c33e2204184c4d38b873f96#code) recovers the whitelist signature and requires it to equal owner().
- [transferOwnership](https://etherscan.io/address/0xd33657710bec49876c33e2204184c4d38b873f96#code) lets the owner hand the role to a new key; at the block it is 0x5813…BE05.

## Reviewer notes

### Mechanism

Valerian.sol lines 193-201 require owner() == keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", bytes32(uint256(uint160(msg.sender))))).recover(signature) in the whitelist mint. owner() is the Ownable owner, which transferOwnership replaces.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the comparison is ECDSA recovery against the owner, with no signature check on that account.
- Ruled out: no way to change the key: transferOwnership replaces the owner, and the owner is a live address at the block.
- Ruled out: a closed path: the whitelist mint is closed at the block (startedWLMint false), but startWLMint lets the owner reopen it, so the path is dormant.
- Ruled out: a proxy or a retired copy: the address runs its own verified code and the dossier lists no other address of it.
- Ruled out: a fault usable today: the owner is a plain account at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
