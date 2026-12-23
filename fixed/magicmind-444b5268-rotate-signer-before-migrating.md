---
id: magicmind-444b5268-rotate-signer-before-migrating
format: 2
title: MagicMind presale passes stop if the owner account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Presale passes fail once the owner account has real code; the owner can hand ownership to another
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x444b526826e279b8e1a09abc9de3c45f33dc8275'
  name: MagicMind
  code: verified
  code_url: https://etherscan.io/address/0x444b526826e279b8e1a09abc9de3c45f33dc8275#code
  copies: 2
  family: a725017a4d4e1bcac66098698b6de983
  upgradeable: 'no'
  admin: '0xc61088c04186e68ea3e61d60f13df15a2b2ec599'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Transfer ownership to a key without real code before moving the owner account to real code or reopening
  the presale.
evidence_level: source
checks:
- id: premint-gate
  source: '0x444b526826e279b8e1a09abc9de3c45f33dc8275'
  file: contracts/MagicMind_Flat.sol
  lines:
  - 981
  - 983
  has: require(_checkSig(msg.sender, sig), "User not whitelisted!");
  says: preMint requires the presale open and a valid pass for the caller
  for:
  - evidence-1
  - what
- id: premint-pay
  source: '0x444b526826e279b8e1a09abc9de3c45f33dc8275'
  file: contracts/MagicMind_Flat.sol
  lines:
  - 985
  - 988
  has: _mint(amount, msg.sender);
  says: the buyer pays ETH and receives the NFTs
  for:
  - notes
- id: checksig
  source: '0x444b526826e279b8e1a09abc9de3c45f33dc8275'
  file: contracts/MagicMind_Flat.sol
  lines:
  - 991
  - 995
  has: ) == owner();
  says: the pass is recovered with ECDSA and compared with the owner
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x444b526826e279b8e1a09abc9de3c45f33dc8275'
  file: contracts/MagicMind_Flat.sol
  lines:
  - 64
  - 66
  has: function transferOwnership(address newOwner) external virtual onlyOwner {
  says: the owner can install a new owner
  for:
  - action
  - evidence-2
  - justification
- id: toggle
  source: '0x444b526826e279b8e1a09abc9de3c45f33dc8275'
  file: contracts/MagicMind_Flat.sol
  lines:
  - 1068
  - 1069
  has: _onlyMagicList = !_onlyMagicList;
  says: the owner can open or close the presale
  for:
  - what
- id: owner
  call: '0x444b526826e279b8e1a09abc9de3c45f33dc8275'
  fn: owner()(address)
  is: '0xc61088c04186e68ea3e61d60f13df15a2b2ec599'
  says: the owner, who signs passes, at the block
  for:
  - action
  - evidence-2
  - justification
- id: owner-code
  code: '0xc61088c04186e68ea3e61d60f13df15a2b2ec599'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - what
- id: owner-nonce
  nonce: '0xc61088c04186e68ea3e61d60f13df15a2b2ec599'
  is: 18
  says: the owner has sent transactions
  for:
  - what
- id: presale-off
  call: '0x444b526826e279b8e1a09abc9de3c45f33dc8275'
  fn: isPresale()(bool)
  is: false
  says: the presale is closed at the block
  for:
  - what
- id: public-off
  call: '0x444b526826e279b8e1a09abc9de3c45f33dc8275'
  fn: isMinting()(bool)
  is: false
  says: the public sale is closed at the block
  for:
  - notes
- id: withdraw
  source: '0x444b526826e279b8e1a09abc9de3c45f33dc8275'
  file: contracts/MagicMind_Flat.sol
  lines:
  - 1048
  - 1048
  has: function withdraw() onlyOwner external {
  says: only the owner withdraws the sale revenue, to team addresses
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r76-444b5268, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: held ETH is sale revenue that only the owner''s withdraw sends to team addresses, buyers
    have no claim; the card should say operator, not users (the card was edited after this answer)'
- who: reader-76, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: PQ-17; MagicMind preMint passes must recover to owner(), which can hand
    over with transferOwnership. Dormant: both sales closed, live owner can reopen. Reader corrected whose to operator
    per the refuter''s one objection (owner-only withdraw to team addresses, line 1048).'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: preMint pass must recover to owner(); transferOwnership; state stated: sales closed, owner can reopen; whose backed by owner-only withdraw"
  claims: "5a82839ce175ae6ad5f1f2a636b85d88bccc8e92d3fcee193f5ddc5112ba0806"
related: []
---

## What happens

MagicMind's presale mints NFTs to a buyer only with a pass the owner signed with ECDSA for that buyer's address. If the owner account moves to real code, no pass verifies; an EIP-7702 delegation keeps working. The presale is closed at the block, and the owner can reopen it.

## Evidence

- [preMint](https://etherscan.io/address/0x444b526826e279b8e1a09abc9de3c45f33dc8275#code) requires a signature over the buyer's address that recovers to owner().
- [transferOwnership](https://etherscan.io/address/0x444b526826e279b8e1a09abc9de3c45f33dc8275#code) lets the owner hand the signing role to another key.

## Reviewer notes

### Mechanism

preMint (lines 981-989) requires _onlyMagicList, then _checkSig(msg.sender, sig): ECDSA.recover of the eth-signed hash of the buyer's address must equal owner() (lines 991-996). The signer is therefore the Ownable owner (slot 0), an account without code with nonce 18 at the block. transferOwnership (line 64) lets the owner install a new owner, which then signs passes. togglePresale (lines 1068-1070) is onlyOwner, so the closed presale (isPresale false at the block) can be reopened by the live owner. Under EIP-8151 a pass signed by an owner whose account has real code recovers nothing and preMint reverts.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: _checkSig only compares the ECDSA result with owner() (lines 991-996).
- Ruled out: the presale being closed for good: isPresale is false but the owner is an account without code (nonce 18) that can call togglePresale.
- Ruled out: other paths: the public mint (mint, no signature) is also off at the block (isMinting false); the owner can mint to anyone from the reserve by direct call (mintFromReserve), which needs no signature and keeps working.
- Ruled out: a rated issue: nothing breaks under the change unless the owner moves its account to real code; the 90-day transactions traced (setApprovalForAll and others) made no recovery here.
- Ruled out: the copy: the dossier counts 2 addresses with this code but names no copy; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
