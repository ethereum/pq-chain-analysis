---
id: mekadragons-1b23a683-rotate-signer-before-migrating
format: 2
title: MekaDragons mint signers must be replaced before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Free and presale mints stop if a signer key moves to real code; the owner can set new signer keys.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1b23a68375d24aa653a8c3af8181b506dafdfe67'
  name: MekaDragons
  code: verified
  code_url: https://etherscan.io/address/0x1b23a68375d24aa653a8c3af8181b506dafdfe67#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbaabda55a4c7af05e10cf51e61ff14c723fc3530'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set new keys with setGiftAddress and setPresaleAddress before either signer key's account moves to real
  code.
evidence_level: source
checks:
- id: recover
  source: '0x1b23a68375d24aa653a8c3af8181b506dafdfe67'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 173
  has: address signer = ecrecover(hash, v, r, s);
  says: the signer is computed with the ecrecover precompile
  for:
  - what
- id: ecdsa
  source: '0x1b23a68375d24aa653a8c3af8181b506dafdfe67'
  file: contracts/MekaDragons.sol
  lines:
  - 91
  - 93
  has: messageHash.toEthSignedMessageHash().recover(signature);
  says: verifyAddressSigner compares a reference address with the ECDSA-recovered signer
  for:
  - evidence-1
  - justification
  - what
- id: gift-check
  source: '0x1b23a68375d24aa653a8c3af8181b506dafdfe67'
  file: contracts/MekaDragons.sol
  line: 117
  has: verifyAddressSigner(giftAddress, messageHash, signature),
  says: preMint requires a signature from the stored gift key
  for:
  - evidence-1
  - justification
  - what
- id: presale-check
  source: '0x1b23a68375d24aa653a8c3af8181b506dafdfe67'
  file: contracts/MekaDragons.sol
  line: 156
  has: verifyAddressSigner(presaleAddress, messageHash, signature),
  says: presaleMint requires a signature from the stored presale key
  for:
  - evidence-1
  - justification
  - what
- id: set-gift
  source: '0x1b23a68375d24aa653a8c3af8181b506dafdfe67'
  file: contracts/MekaDragons.sol
  lines:
  - 270
  - 273
  has: giftAddress = _newAddress;
  says: setGiftAddress, owner only, replaces the gift key
  for:
  - action
  - evidence-2
  - justification
- id: set-presale
  source: '0x1b23a68375d24aa653a8c3af8181b506dafdfe67'
  file: contracts/MekaDragons.sol
  lines:
  - 265
  - 268
  has: presaleAddress = _newAddress;
  says: setPresaleAddress, owner only, replaces the presale key
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x1b23a68375d24aa653a8c3af8181b506dafdfe67'
  fn: owner()(address)
  is: '0xbaabda55a4c7af05e10cf51e61ff14c723fc3530'
  says: the owner is set at the block
  for:
  - action
  - evidence-2
  - justification
- id: owner-live
  nonce: '0xbaabda55a4c7af05e10cf51e61ff14c723fc3530'
  is: 84
  says: the owner account has sent 84 transactions, so it is a live key
  for:
  - action
- id: gift-key
  storage: '0x1b23a68375d24aa653a8c3af8181b506dafdfe67'
  slot: '0x15'
  is: '0x000000000000000000000000ddba858ba06bbca4df4fcfd430d3813e36fe64a0'
  says: the stored gift key is 0xddba858b
  for:
  - what
- id: presale-key
  storage: '0x1b23a68375d24aa653a8c3af8181b506dafdfe67'
  slot: '0x14'
  is: '0x000000000000000000000000dfc148b90146da2ee5bd0b5b341dae46c1576a87'
  says: the stored presale key is 0xdfc148b9
  for:
  - what
- id: gift-nocode
  code: '0xddba858ba06bbca4df4fcfd430d3813e36fe64a0'
  is: empty
  says: the gift key account has no code at the block
  for:
  - what
- id: presale-nocode
  code: '0xdfc148b90146da2ee5bd0b5b341dae46c1576a87'
  is: empty
  says: the presale key account has no code at the block
  for:
  - what
- id: workflow
  call: '0x1b23a68375d24aa653a8c3af8181b506dafdfe67'
  fn: workflow()(uint8)
  is: 0
  says: the sale phase is Before, so the presale has not started
  for:
  - what
- id: supply
  call: '0x1b23a68375d24aa653a8c3af8181b506dafdfe67'
  fn: totalSupply()(uint256)
  is: 0
  says: no token has been minted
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
- who: r-1b23a683, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-142, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Meka Dragons NFT: preMint and presaleMint accept only ECDSA signatures of the stored gift and presale
    keys (no code, never sent a transaction, presumed live); the live owner (84 transactions) can replace either
    with setGiftAddress or setPresaleAddress. Unused at the block (supply 0, sale at its first phase). Migration
    notice, PQ-17, INFORMATIONAL. Refuter agreed; no correction.'
- who: "reader-142"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: preMint/presaleMint compare ecrecover output with stored EOA keys (MekaDragons.sol:91-93,117,156); onlyOwner setters at 265-273, live owner; preMint unguarded, presale at workflow 0"
  claims: "9e1e299054cf1297675d630a3046a88b1f2d9a58c14551d1e52e4e7fcb550ca1"
related: []
---

## What happens

MekaDragons mints free claims and presale NFTs to callers holding an ECDSA signature from one of two stored signer keys. If a signer key's account moves to real code, its signatures stop counting; an EIP-7702 delegation keeps working. Nothing is minted yet and the presale has not started.

## Evidence

- [preMint and presaleMint](https://etherscan.io/address/0x1b23a68375d24aa653a8c3af8181b506dafdfe67#code) compare the recovered signer with the stored gift and presale keys.
- [setGiftAddress and setPresaleAddress](https://etherscan.io/address/0x1b23a68375d24aa653a8c3af8181b506dafdfe67#code) let the owner replace either key.

## Reviewer notes

### Mechanism

preMint (MekaDragons.sol lines 107-131) and presaleMint (lines 145-184) check that messageHash is keccak256(number, msg.sender), then verifyAddressSigner (lines 86-94) recovers the eth-signed hash with OpenZeppelin ECDSA.recover (plain ecrecover, all gas forwarded) and compares it with giftAddress (slot 21, 0xddba858b...) or presaleAddress (slot 20, 0xdfc148b9...). Both keys are accounts with no code and nonce 0 at the block. preMint has no sale-phase guard; presaleMint also needs workflow == Presale and block.timestamp < saleStart. At the block workflow is 0 (Before), saleStart is 0 and totalSupply is 0. setUpPresale (owner) opens the presale. setGiftAddress and setPresaleAddress (lines 265-273, onlyOwner, non-zero) replace the keys; owner() is an account with no code and nonce 84.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: verifyAddressSigner only compares the ecrecover result (lines 86-94).
- Ruled out: a fixed gas amount: ECDSA.recover calls ecrecover through Solidity, forwarding all gas.
- Ruled out: a signature held and relied on by another party: each signature is checked in the same call that mints, so this is a notice, not a rated issue.
- Ruled out: a direct path: publicSaleMint mints without a signature but at a price, and forceMint mints only to the owner, so they do not replace the free claim.
- Ruled out: a proxy or copies: the dossier lists no copies or dependents, and the scaffold found no proxy slots.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
