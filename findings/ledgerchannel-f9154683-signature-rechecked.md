---
id: ledgerchannel-f9154683-signature-rechecked
format: 2
title: Ledger channel parties can void newer co-signed states by taking real code
status: confirmed
severity: CRITICAL
justification: "No update path: a party that disputes with an old state and takes real code voids the newer state that answers it."
category: voided-by-migration
pattern: PQ-15
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xf91546835f756da0c10cfa0cda95b15577b84aa7"
  name: "LedgerChannel"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf91546835f756da0c10cfa0cda95b15577b84aa7#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: none
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Open no new channels here; parties should close any channel cooperatively before EIP-8151 activates.
evidence_level: source
checks:
- id: lib-recover
  source: "0xf91546835f756da0c10cfa0cda95b15577b84aa7"
  file: LedgerChannel.sol
  line: 79
  has: return ecrecover(prefixedHash, v, r, s);
  says: the ECTools library recovers a signer with ecrecover only
  for:
  - what
  - evidence-1
  - justification
- id: update-both
  source: "0xf91546835f756da0c10cfa0cda95b15577b84aa7"
  file: LedgerChannel.sol
  lines: [575, 576]
  has: 'require(channel.partyAddresses[0] == ECTools.recoverSigner(_state, _sigA)); require(channel.partyAddresses[1] == ECTools.recoverSigner(_state, _sigI));'
  says: every disputed state must carry both parties' signatures
  for:
  - what
  - evidence-1
  - justification
- id: coop-close
  source: "0xf91546835f756da0c10cfa0cda95b15577b84aa7"
  file: LedgerChannel.sol
  lines: [518, 519]
  has: 'require(Channels[_lcID].partyAddresses[0] == ECTools.recoverSigner(_state, _sigA)); require(Channels[_lcID].partyAddresses[1] == ECTools.recoverSigner(_state, _sigI));'
  says: a cooperative close also needs both parties' signatures, so it must happen before either account takes code
  for:
  - action
- id: update-newer
  source: "0xf91546835f756da0c10cfa0cda95b15577b84aa7"
  file: LedgerChannel.sol
  lines: [550, 557]
  has: 'require(channel.isOpen); require(channel.sequence < updateParams[0]); // do same as vc sequence check'
  says: any caller can put a co-signed state with a higher sequence on chain, and only a still higher one replaces it
  for:
  - what
  - notes
- id: update-timeout
  source: "0xf91546835f756da0c10cfa0cda95b15577b84aa7"
  file: LedgerChannel.sol
  lines: [586, 587]
  has: 'channel.isUpdateLCSettling = true; channel.updateLCtimeout = now + channel.confirmTime;'
  says: each update opens a window of confirmTime for an answer
  for:
  - what
  - notes
- id: close-pays
  source: "0xf91546835f756da0c10cfa0cda95b15577b84aa7"
  file: LedgerChannel.sol
  lines: [752, 753]
  has: 'require(channel.numOpenVC == 0); require(channel.updateLCtimeout < now, "LC timeout over.");'
  says: after the window anyone closes the channel on the last state put on chain
  for:
  - what
  - justification
- id: close-transfer
  source: "0xf91546835f756da0c10cfa0cda95b15577b84aa7"
  file: LedgerChannel.sol
  lines: [788, 789]
  has: 'channel.partyAddresses[0].transfer(ethbalanceA); channel.partyAddresses[1].transfer(ethbalanceI);'
  says: the close pays the two parties their balances in that state
  for:
  - what
  - whose
- id: lib-linked
  bytecode: "0xf91546835f756da0c10cfa0cda95b15577b84aa7"
  has: "73cb107c7d2a93e638b20342f46b10b9b6d81377bf"
  says: the library the contract calls sits at a fixed address
  for:
  - upgradeable
  - notes
- id: lib-code
  code: "0xcb107c7d2a93e638b20342f46b10b9b6d81377bf"
  is: contract
  says: the linked library is deployed code
  for:
  - notes
- id: no-upgrade
  selector: "0xf91546835f756da0c10cfa0cda95b15577b84aa7"
  fn: upgradeTo(address)
  absent: true
  says: there is no upgrade function
  for:
  - upgradeable
  - justification
- id: no-owner
  selector: "0xf91546835f756da0c10cfa0cda95b15577b84aa7"
  fn: owner()
  absent: true
  says: there is no owner function
  for:
  - admin
- id: channels
  call: "0xf91546835f756da0c10cfa0cda95b15577b84aa7"
  fn: numChannels()(uint256)
  is: "379"
  says: the contract counts 379 channels as not closed
  for:
  - evidence-2
- id: no-eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args:
  - "0xf91546835f756da0c10cfa0cda95b15577b84aa7"
  is: "0"
  says: the contract holds no ETH
  for:
  - evidence-2
  - notes
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch, and a warm signer only lowers the price
  for:
  - what
  - justification
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "T-01a28fa9-c366-7151-88c9-12538bdf8587, Amazon Ergo"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: updateLCstate and the cooperative close both require the two parties' recovered signatures, so a migrated party voids the newer answer; no owner or upgrade exists."
  claims: "730580269b8140726650ef68538f2a9ab957070599f9f1f03c1f8d7d96fd63b9"
related: []
---

## What happens

A ledger channel settles a dispute on the last state both parties signed. A party can put an old co-signed state on chain in its own call; the answer is a newer state, which needs that party's signature too. If it takes real code, the answer fails and the old balances are paid.

## Evidence

- [updateLCstate](https://etherscan.io/address/0xf91546835f756da0c10cfa0cda95b15577b84aa7#code) accepts a state only when ecrecover returns both parties; byzantineCloseChannel pays the last one after the window.
- [The contract](https://etherscan.io/address/0xf91546835f756da0c10cfa0cda95b15577b84aa7) counts 379 channels not closed but holds no ETH; it has no owner and no upgrade.

## Reviewer notes

### Mechanism

updateLCstate (lines 540-603), callable by anyone, stores a channel state with a higher sequence once ECTools.recoverSigner returns party A and the hub for it (lines 575-576), and opens a window of confirmTime (lines 586-587). Only a state with a still higher sequence, again signed by both, replaces it. After the window byzantineCloseChannel (lines 746-807) pays both parties the stored balances (lines 788-789). recoverSigner ends in ecrecover (line 79) in the ECTools library, reached by DELEGATECALL at a fixed address. A party whose account has real code can vouch for its own old state in its own call, but the counterparty's newer state carries that party's signature, which its code gains by refusing, so under EIP-8151 the old balances are paid.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Scan: not a row of review/ and no card or triage entry names it (tools/find.py).
- Ruled out: a fix by an owner: no owner or upgrade function; the only DELEGATECALL target is the linked library.
- Not part of this card: the contract holds no ETH at the block, so no ETH is at stake; new channels would carry the issue.

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: judged for discover task #3739.
