---
id: pokerescrow-19e0f73f-signature-rechecked
format: 2
title: Poker escrow loser can void a signed result by moving its key to real code
status: confirmed
severity: HIGH
justification: A loser can void a result it signed by giving its session key real code; the owner can still upgrade
  the escrow.
category: voided-by-migration
pattern: PQ-15
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x19e0f73f3de874589cc011ba656a0390f0bca410'
  name: PokerEscrow
  code: verified
  code_url: https://etherscan.io/address/0x4985dc3d428c8143ce9b915ab95f089501a19aa2#code
  proxy_of: '0x4985dc3d428c8143ce9b915ab95f089501a19aa2'
  copies: 1
  upgradeable: 'yes'
  admin: '0x2c19ae6ade7c340fadc00bb78a2c47a6ec8b364a'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
action: Upgrade the settlement check before EIP-8151 so that a signed result still pays after a session key takes
  real code.
evidence_level: source
checks:
- id: recover-settle
  source: '0x4985dc3d428c8143ce9b915ab95f089501a19aa2'
  file: src/PokerEscrow.sol
  line: 586
  has: if (ECDSA.recover(digest, stateSigs[i]) != m.sessionKeys[i]) revert SignatureInvalid(i);
  says: settle reverts unless each signature recovers to that seat's stored session key
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x4985dc3d428c8143ce9b915ab95f089501a19aa2'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library recovers with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: payout
  source: '0x4985dc3d428c8143ce9b915ab95f089501a19aa2'
  file: src/PokerEscrow.sol
  line: 821
  has: if (payouts[i] > 0) erc20.safeTransfer(m.players[i], payouts[i]);
  says: an accepted result pays each player its share
  for:
  - what
  - whose
- id: pull
  source: '0x4985dc3d428c8143ce9b915ab95f089501a19aa2'
  file: src/PokerEscrow.sol
  line: 522
  has: erc20.safeTransferFrom(p.players[i], address(this), total);
  says: the escrowed tokens are pulled from the players
  for:
  - what
  - whose
- id: refund-deadline
  source: '0x4985dc3d428c8143ce9b915ab95f089501a19aa2'
  file: src/PokerEscrow.sol
  line: 679
  has: if (block.timestamp < m.deadline) revert NotStale();
  says: refund opens only after the match deadline
  for:
  - evidence-2
- id: refund-gate
  source: '0x4985dc3d428c8143ce9b915ab95f089501a19aa2'
  file: src/PokerEscrow.sol
  line: 690
  has: if (m.challengeUntil != 0) revert WindowOpen();
  says: refund is closed once a checkpoint was accepted
  for:
  - evidence-2
- id: refund-pay
  source: '0x4985dc3d428c8143ce9b915ab95f089501a19aa2'
  file: src/PokerEscrow.sol
  line: 697
  has: for (uint256 i = 0; i < n; ++i) erc20.safeTransfer(m.players[i], stake);
  says: refund returns every player's stake
  for:
  - evidence-2
- id: authorize
  source: '0x4985dc3d428c8143ce9b915ab95f089501a19aa2'
  file: src/PokerEscrow.sol
  lines:
  - 393
  - 396
  has: if (upgradesFrozen) revert UpgradesFrozen();
  says: upgrades are allowed to the owner until upgradesFrozen is set
  for:
  - action
  - evidence-3
  - justification
- id: frozen
  call: '0x19e0f73f3de874589cc011ba656a0390f0bca410'
  fn: upgradesFrozen()(bool)
  is: false
  says: upgrades are not frozen at the block
  for:
  - action
  - evidence-3
  - justification
- id: owner
  call: '0x19e0f73f3de874589cc011ba656a0390f0bca410'
  fn: owner()(address)
  is: '0x2c19ae6ade7c340fadc00bb78a2c47a6ec8b364a'
  says: the owner who may upgrade
  for:
  - action
  - evidence-3
  - justification
- id: owner-eoa
  nonce: '0x2c19ae6ade7c340fadc00bb78a2c47a6ec8b364a'
  min: 60
  says: the owner key has sent transactions and is live
  for:
  - action
  - justification
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch, and a warm signer only lowers the price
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
- who: r-19e0f73f, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-19, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'moved: To signature-rechecked, LOW PQ-15: PokerEscrow re-checks every seat''s session-key signature at
    settle, so a losing player whose key''s account takes real code voids a result the others hold; the live owner
    can still upgrade (upgradesFrozen false). Author and refuter agree; verify_card accepted.'
- who: "reader-19"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: settle re-checks each session key's state signature with ECDSA.recover (PokerEscrow.sol:586, ecrecover); refund gate (679/690/697) and live UUPS owner (upgradesFrozen false) match the card"
  claims: "c562bbecbc4d99273e803ad8dd8b02a74e17c133a783c978d4a828feb8fbf5ef"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover-settle (line 586) and ecrecover (ECDSA.sol:190, all gas) show settle needs every session key; the winner cannot make the loser's key vouch"
  claims: "23bffee2a2633830e2a17d840ca8437baa84c5e834455714c0a59e136e5ba3f5"
- who: "skylenet:T-01a2acf2-dc05-7404-b5dc-b5f2dac32128, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at the block; the card's claims hold."
  claims: "2d2d6179afc89db1b40641cd11f52d37d6bd5dfa0ed3178bff38df784bc504e5"
related: []
---

## What happens

This escrow holds the players' token stakes for a match and pays on a result all their session keys signed. If a loser's key takes real code before the result is submitted, the winner cannot collect it. Only the key's own code could vouch, which the winner cannot make it do.

## Evidence

- [settle](https://etherscan.io/address/0x4985dc3d428c8143ce9b915ab95f089501a19aa2#code) recovers each session key's signature with ECDSA and reverts unless every one matches.
- [refund](https://etherscan.io/address/0x4985dc3d428c8143ce9b915ab95f089501a19aa2#code) returns every stake to its player once the deadline passes, when no checkpoint was posted.
- [_authorizeUpgrade](https://etherscan.io/address/0x4985dc3d428c8143ce9b915ab95f089501a19aa2#code) lets the owner upgrade until upgrades are frozen; they are not frozen at this block.

## Reviewer notes

### Mechanism

createMatch pulls each player's stake plus fee after checking the player's own wallet signature (lines 504, 522). settle (permissionless) hashes a Settlement and requires ECDSA.recover of each signature to equal the stored session key of that seat (line 586); OpenZeppelin ECDSA calls the ecrecover precompile (ECDSA.sol line 190) and has no ERC-1271 path. A final state pays out at once (lines 591-594, _payout line 821); a non-final one records payouts and opens a 6-hour challenge, after which finalize pays them without signatures. refund (permissionless) returns every stake after the deadline when no checkpoint was ever accepted (lines 679, 690, 697). Under EIP-8151 a session key whose account has real code recovers nothing, so every state carrying its signature reverts; a loser who does this after signing the final result leaves the winner with a refund (no checkpoint) or the last accepted checkpoint. An EIP-7702 delegation at the session key still recovers. The owner (an EOA, nonce 60) can upgrade through UUPS while upgradesFrozen is false (lines 393-396); renounceUpgradeability (lines 379-383) would freeze it for good, which would leave no update path.

Rated HIGH (R4, the owner, 2026-12-25): the winner cannot collect without the update.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: taken-back: without migrating, a player cannot void a result it signed: settle has no deadline check, so the holder of a fully signed state can submit it at once; refund only races a winner who waits past the deadline (lines 547-564, 679).
- Ruled out: an ERC-1271 or other path for session keys with code: settle compares only ECDSA.recover with the stored session key (line 586); no function changes the session keys of a match.
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA calls ecrecover through Solidity with all gas (ECDSA.sol line 190).
- Ruled out: a separate migration notice sits beside this: createMatch accepts a player only on that player's own wallet signature (line 504) with no direct-call path, so an account with real code cannot enter a match; that is an entry notice of its own.
- Ruled out: the old row's claim of one stored signer key replaceable only by upgrade: the contract has no such key; its signers are per-match session keys and player wallets.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: re-read for the amended EIP-8151; neither the vouch nor a warm signer helps the party that relied on the signature.
- 2026-12-25: re-rated LOW to HIGH (R4, the owner, 2026-12-25): the winner cannot collect without the update.

