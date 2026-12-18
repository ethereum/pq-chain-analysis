---
id: smarthive-5b419735-rotate-signer-before-migrating
format: 2
title: SmartHive owner must hand over its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Signed payouts stop once the owner's account takes real code; the owner can hand ownership over first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5b41973594819b00e7001b6ac6ed452b3d78fc85'
  name: SmartHive
  code: verified
  code_url: https://etherscan.io/address/0x92a07d6c47b3924c24886149caf6089145ad1e0b#code
  proxy_of: '0x92a07d6c47b3924c24886149caf6089145ad1e0b'
  copies: 2
  family: f7bcc7100c89ef036fe42b022ed8d866
  upgradeable: 'yes'
  admin: '0xd1a67dd243824bfe9b4f7767822d93dfb0952657'
value:
  usd: 39
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call transferOwnership to a key that stays a plain account before the owner's account takes real code; it
  also takes over upgrades.
evidence_level: source
checks:
- id: pay-recover
  source: '0x92a07d6c47b3924c24886149caf6089145ad1e0b'
  file: contracts/smarthive_upgradeable.sol
  line: 227
  has: address signer = ECDSA.recover(digest, signature);
  says: executePayout recovers the signer with ECDSA only
  for:
  - evidence-1
  - justification
  - what
- id: pay-owner
  source: '0x92a07d6c47b3924c24886149caf6089145ad1e0b'
  file: contracts/smarthive_upgradeable.sol
  line: 229
  has: require(signer == owner(), "INV_SIGNATURE");
  says: the recovered signer must be the owner
  for:
  - evidence-1
  - justification
  - what
- id: free-owner
  source: '0x92a07d6c47b3924c24886149caf6089145ad1e0b'
  file: contracts/smarthive_upgradeable.sol
  line: 289
  has: require(signer == owner(), "INV_SIGNATURE");
  says: freeChallenge asks for the same owner signature
  for:
  - what
- id: transfer
  source: '0x92a07d6c47b3924c24886149caf6089145ad1e0b'
  file: '@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol'
  line: 102
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can hand ownership to another account
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upgrade
  source: '0x92a07d6c47b3924c24886149caf6089145ad1e0b'
  file: contracts/smarthive_upgradeable.sol
  lines:
  - 110
  - 113
  has: onlyOwner
  says: only the owner authorises an upgrade
  for:
  - action
  - evidence-3
- id: owner-call
  call: '0x5b41973594819b00e7001b6ac6ed452b3d78fc85'
  fn: owner()(address)
  is: '0xd1a67dd243824bfe9b4f7767822d93dfb0952657'
  says: the stored owner is this account
  for:
  - what
- id: owner-eoa
  code: '0xd1a67dd243824bfe9b4f7767822d93dfb0952657'
  is: empty
  says: the owner is an ordinary account with no code at the block
  for:
  - action
  - what
- id: admit-by-deposit
  source: '0x92a07d6c47b3924c24886149caf6089145ad1e0b'
  file: contracts/smarthive_upgradeable.sol
  line: 448
  has: isCustomer[customer] = true;
  says: paid deposits admit customers without a signature
  for:
  - what
- id: deposit-by-owner
  logs: '0x5b41973594819b00e7001b6ac6ed452b3d78fc85'
  topic: '0x643e927b32d5bfd08eccd2fcbd97057ad413850f857a2359639114e8e8dd3d7b'
  topics:
  - '0x000000000000000000000000d1a67dd243824bfe9b4f7767822d93dfb0952657'
  from: 21740700
  to: 21740700
  count: 1
  says: the one deposit was made by the owner address
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5b419735, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: admission is not owner-signature-only; paid deposits admit customers (finalizeDeposit
    line 448). Say it pays out only on the owner''s signature and the free route needs it too; whose: the card leaves
    it empty but the $39.2 is the owner''s own test deposit (operator''s); state it; dormancy: all 6 transactions
    are from 2025-01-30; the card should say it has been unused since then and a live owner could restart it (the
    card was edited after this answer)'
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SmartHive (a proxy): payouts and the free route need an ECDSA signature equal to owner() (no
    ERC-1271), and the owner can hand the key on with transferOwnership; the same key gates upgrades. A migration
    notice (PQ-17), INFORMATIONAL. The refuter objected that the card said customers are admitted only when the
    owner signs (paid deposits admit with no signature), that whose was left empty (the only deposit was the owner''s
    own, so operator) and that dormancy was not stated: the reader fixed What happens, set whose to operator and
    added ''its latest known deposit is the owner''s own, in January 2025'', with the refuter''s checks. The implementation
    0x92a07d6c reads zero owner and needs no row.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executePayout (smarthive_upgradeable.sol:227-229) and freeChallenge (289) need ECDSA.recover == owner(); no 1271 or signature-free payout path; transferOwnership rotates it."
  claims: "1d56bdc7df0b94bfd606fbd5bd6a8263ab7bd5710c66261b39045a6d9c0c01a3"
related: []
---

## What happens

SmartHive pays out, and admits free-route customers, only on its owner's ECDSA signature; paid deposits need none. If the owner's account takes real code, those signatures stop until ownership moves; a 7702 delegation keeps working. Its latest known deposit is the owner's own, in January 2025.

## Evidence

- [executePayout](https://etherscan.io/address/0x92a07d6c47b3924c24886149caf6089145ad1e0b#code) recovers the signature with ECDSA and requires the signer to be owner().
- [transferOwnership](https://etherscan.io/address/0x92a07d6c47b3924c24886149caf6089145ad1e0b#code) lets the owner hand its role to another account.
- [_authorizeUpgrade](https://etherscan.io/address/0x92a07d6c47b3924c24886149caf6089145ad1e0b#code) lets only the owner upgrade the contract.

## Reviewer notes

### Mechanism

The proxy runs the implementation named in its EIP-1967 slot. executePayout (lines 183-267) and freeChallenge (269-300) recover the signature with ECDSA.recover and require signer == owner(). The owner is a stored value that only the owner can change with transferOwnership. There is no ERC-1271 branch and no signature-free path to the same acts (payouts only leave through executePayout and the deposit fee). The owner key also gates _authorizeUpgrade and the setters, and receives the owner share of payouts, so rotating the signer means handing over all of it. The owner is an ordinary account at the block (no code, nonce 2,721), so it can still call transferOwnership directly after taking real code, but it cannot sign payouts.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: neither executePayout nor freeChallenge asks a signer with code (lines 227-229, 287-289).
- Ruled out: A separate signer: the code compares only with owner(); no signer setter exists.
- Ruled out: A direct path for payouts without a signature: none; USDC leaves only through executePayout and the deposit fee to the management wallet (lines 257-260, 445).
- Ruled out: Another address runs the same code (the study counts two); not named here.
- Ruled out: Fixed gas or a failure under the change alone: no gas amount is fixed and nothing here fails with nobody migrating.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
