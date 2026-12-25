---
id: bridge-31341687-rotate-signer-before-migrating
format: 2
title: 'HASHI bridge users are locked out if a peer''s key account takes code'
status: confirmed
severity: CRITICAL
justification: 'Users submit the peers'' signatures; a peer with code cannot vouch there, and only all peers'' signatures change peers.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x313416870a4da6f12505a550b67bb73c8e21d5d3'
  name: Bridge
  project: sora
  code: verified
  code_url: https://etherscan.io/address/0x313416870a4da6f12505a550b67bb73c8e21d5d3#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 611607
  whose: users
  basis: held
activity:
  txs_90d: 472
impact: funds-locked
unfixed: third-party
action: Before a peer moves its account to real code, have all three peers sign addPeerByPeer for its successor,
  then removePeerByPeer for it.
evidence_level: source
checks:
- id: hashi
  source: '0x313416870a4da6f12505a550b67bb73c8e21d5d3'
  file: Bridge/Bridge.sol
  line: 12
  has: Provides functionality of the HASHI bridge
  says: the verified source names this contract the HASHI bridge
  for:
  - what
- id: needsigs
  source: '0x313416870a4da6f12505a550b67bb73c8e21d5d3'
  file: Bridge/Bridge.sol
  line: 614
  has: uint256 needSigs = peersCount - (peersCount - 1) / 3;
  says: 'the signatures needed are the peer count minus a third of one less, rounded down: 3 for 3 peers'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: loop
  source: '0x313416870a4da6f12505a550b67bb73c8e21d5d3'
  file: Bridge/Bridge.sol
  line: 620
  has: address recoveredAddress = recoverAddress(hash, v[i], r[i], s[i]);
  says: each signature is recovered in turn
  for:
  - evidence-1
  - what
- id: ispeer
  source: '0x313416870a4da6f12505a550b67bb73c8e21d5d3'
  file: Bridge/Bridge.sol
  line: 624
  has: isPeer[recoveredAddress] != true ||
  says: a recovered address that is not a stored peer is skipped
  for:
  - evidence-1
  - what
- id: count
  source: '0x313416870a4da6f12505a550b67bb73c8e21d5d3'
  file: Bridge/Bridge.sol
  line: 641
  has: return count >= needSigs;
  says: the check passes only if enough distinct peers were recovered
  for:
  - evidence-1
  - what
- id: ecr
  source: '0x313416870a4da6f12505a550b67bb73c8e21d5d3'
  file: Bridge/Bridge.sol
  line: 661
  has: address res = ecrecover(simple_hash, v, r, s);
  says: the recovery is plain ecrecover, with no other route for a peer with code
  for:
  - evidence-1
  - what
- id: addpeer
  source: '0x313416870a4da6f12505a550b67bb73c8e21d5d3'
  file: Bridge/Bridge.sol
  lines:
  - 407
  - 437
  has: checkSignatures(
  says: addPeerByPeer adds a peer only when checkSignatures passes
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rmpeer
  source: '0x313416870a4da6f12505a550b67bb73c8e21d5d3'
  file: Bridge/Bridge.sol
  lines:
  - 448
  - 478
  has: removePeer(peerAddress);
  says: removePeerByPeer removes a peer only after checkSignatures passes
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw
  source: '0x313416870a4da6f12505a550b67bb73c8e21d5d3'
  file: Bridge/Bridge.sol
  lines:
  - 491
  - 533
  has: coin.safeTransfer(to, amount);
  says: receiveByEthereumAssetAddress pays ETH or tokens out to the user only after checkSignatures
  for:
  - what
  - whose
- id: mint
  source: '0x313416870a4da6f12505a550b67bb73c8e21d5d3'
  file: Bridge/Bridge.sol
  lines:
  - 546
  - 588
  has: tokenInstance.mintTokens(to, amount);
  says: receiveBySidechainAssetId mints SORA tokens only after checkSignatures
  for:
  - what
- id: migrate
  source: '0x313416870a4da6f12505a550b67bb73c8e21d5d3'
  file: Bridge/Bridge.sol
  lines:
  - 237
  - 276
  has: function shutDownAndMigrate(
  says: moving the funds to a new bridge also needs checkSignatures
  for:
  - what
- id: deposit
  source: '0x313416870a4da6f12505a550b67bb73c8e21d5d3'
  file: Bridge/Bridge.sol
  line: 388
  has: token.safeTransferFrom(msg.sender, address(this), amount);
  says: users deposit Ethereum tokens into this address to bridge them
  for:
  - whose
- id: depeth
  source: '0x313416870a4da6f12505a550b67bb73c8e21d5d3'
  file: Bridge/Bridge.sol
  line: 357
  has: emit Deposit(to, msg.value, address(0x0), empty);
  says: users deposit ETH into this address to bridge it
  for:
  - whose
- id: noowner
  source: '0x313416870a4da6f12505a550b67bb73c8e21d5d3'
  file: Bridge/Bridge.sol
  line: 14
  has: contract Bridge is EthTokenReciever {
  says: the bridge inherits no owner contract
  for:
  - evidence-2
  - justification
  - what
- id: noownersel
  call: '0x313416870a4da6f12505a550b67bb73c8e21d5d3'
  fn: owner()(address)
  args: []
  reverts: true
  says: 'the bridge answers no owner() call: there is no owner'
  for:
  - evidence-2
  - what
- id: no1271
  selector: '0x313416870a4da6f12505a550b67bb73c8e21d5d3'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a peer through ERC-1271
  for:
  - what
- id: count3
  call: '0x313416870a4da6f12505a550b67bb73c8e21d5d3'
  fn: peersCount()(uint256)
  args: []
  is: 3
  says: the bridge has three peers at the block
  for:
  - action
  - evidence-1
  - justification
  - what
- id: p1
  call: '0x313416870a4da6f12505a550b67bb73c8e21d5d3'
  fn: isPeer(address)(bool)
  args:
  - '0x6219d0ba6a0bafa69cd2b1b15633a3fd864dd371'
  is: true
  says: 0x6219d0ba6a0bafa69cd2b1b15633a3fd864dd371 is a peer
  for:
  - what
- id: p2
  call: '0x313416870a4da6f12505a550b67bb73c8e21d5d3'
  fn: isPeer(address)(bool)
  args:
  - '0x6c9e8391a0444c739e7e2edd37a2c6e3381b1cbf'
  is: true
  says: 0x6c9e8391a0444c739e7e2edd37a2c6e3381b1cbf is a peer
  for:
  - what
- id: p3
  call: '0x313416870a4da6f12505a550b67bb73c8e21d5d3'
  fn: isPeer(address)(bool)
  args:
  - '0xef22d478a53bc8bbe854cef8ba2eb79c49a1a171'
  is: true
  says: 0xef22d478a53bc8bbe854cef8ba2eb79c49a1a171 is a peer
  for:
  - what
- id: c1
  code: '0x6219d0ba6a0bafa69cd2b1b15633a3fd864dd371'
  is: empty
  says: the first peer has no code today
  for:
  - what
- id: c2
  code: '0x6c9e8391a0444c739e7e2edd37a2c6e3381b1cbf'
  is: empty
  says: the second peer has no code today
  for:
  - what
- id: c3
  code: '0xef22d478a53bc8bbe854cef8ba2eb79c49a1a171'
  is: empty
  says: the third peer has no code today
  for:
  - what
- id: state
  storage: '0x313416870a4da6f12505a550b67bb73c8e21d5d3'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the bridge is initialized and not prepared for migration
  for:
  - what
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x313416870a4da6f12505a550b67bb73c8e21d5d3'
  is: '166424306660016196584'
  says: the bridge holds 166.42 ETH of bridged deposits
  for:
  - whose
- id: open-receive
  source: '0x313416870a4da6f12505a550b67bb73c8e21d5d3'
  file: 'Bridge/Bridge.sol'
  line: 500
  has: ') external shouldBeInitialized {'
  says: receiveByEthereumAssetAddress has no sender check, only the initialisation guard
  for:
  - what
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-31341687-rot, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-1: the threshold is peersCount minus a third of (peersCount - 1), rounded down (line
    614), not ''minus a third of it''; as written the formula gives 2 of 3 and contradicts the ''three of three''
    it ends with. Should say: ''needs peersCount minus a third of one less than it, rounded down: three of three.''
    (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SORA HASHI Bridge (users'' funds: 166.42 ETH plus deposited tokens; no owner). Every path except
    deposits (payouts, mints, peer changes, migration) needs ECDSA signatures of peersCount - (peersCount-1)/3 peers:
    three of three; no ERC-1271; all three peers have no code. Re-rated LOW -> INFORMATIONAL PQ-17 rotate notice,
    impact funds-locked: one peer moving to real code freezes the bridge for good, since nothing can then reach
    three signatures. Fix: before a peer migrates, all three sign addPeerByPeer for its successor, then removePeerByPeer.
    The old card wrongly said the key could be rotated afterwards and that an owner exists. Refuter objected only
    to evidence-1''s statement of the threshold formula; the reader corrected it to ''minus a third of one less
    than it, rounded down'' and resubmitted ACCEPTED.'
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block. The operator's key is fixed, or its setter recovers the same keys it replaces, and the payout is sent by users: the entry point takes any caller or pays the caller (the added open-call or pay-caller check). Under the amended text that is the third-party case: the users who lose send the transaction, and the operator's key accounts run no code there to vouch. It stays a migration notice at INFORMATIONAL, since nothing breaks unless a key holder takes real code."
  claims: "c2f2211c5aba791523bffea8868ecc1c0e68ea7e322bb1ed0d535f9d2e28c1d9"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 26 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "7b0a97cb5bc77175bd0ba665752acf72fd05476199d88c8d76b6ef017af2dd42"
- who: "skylenet:T-01a2ad7c-ed9b-7340-bc0e-586b82643f89, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 26 checks and header facts re-ran ok, no other card covers this issue; all three peers must sign any peer change, so a migrated peer cannot be replaced: CRITICAL by R3/R4."
  claims: "7b0a97cb5bc77175bd0ba665752acf72fd05476199d88c8d76b6ef017af2dd42"
related: []
---

## What happens

SORA's HASHI bridge pays out and mints when its three stored peers sign with ECDSA; anyone submits the signatures. If a peer's account takes real code, its key recovers nothing in a user's transaction, and changing peers needs that same signature, so payouts stop. EIP-7702 still works.

## Evidence

- [checkSignatures](https://etherscan.io/address/0x313416870a4da6f12505a550b67bb73c8e21d5d3#code) recovers each signature with ecrecover and needs peersCount minus a third of one less than it, rounded down: three of three.
- [Peers](https://etherscan.io/address/0x313416870a4da6f12505a550b67bb73c8e21d5d3#code) are added or removed only by addPeerByPeer and removePeerByPeer, which need the same signatures; the bridge has no owner.

## Reviewer notes

### Mechanism

checkSignatures (Bridge.sol 598-642) requires peersCount >= 1, computes needSigs = peersCount - (peersCount - 1) / 3 (line 614), recovers each signature with ecrecover over the eth_sign hash (recoverAddress, 652-663), skips addresses that are not in isPeer or repeat (623-628), and returns count >= needSigs (641). At block 26,438,999 peersCount() is 3, isPeer is true for 0x6219d0ba6a0bafa69cd2b1b15633a3fd864dd371, 0x6c9e8391a0444c739e7e2edd37a2c6e3381b1cbf and 0xef22d478a53bc8bbe854cef8ba2eb79c49a1a171 (the three addresses recovered in the study window), so needSigs is 3: every peer must sign. All three have no code. Every state-changing path except deposits calls checkSignatures: receiveByEthereumAssetAddress (ETH by transfer, tokens by safeTransfer), receiveBySidechainAssetId (mints), addEthNativeToken, addNewSidechainToken, prepareForMigration, shutDownAndMigrate, addPeerByPeer, removePeerByPeer. Under EIP-8151 a peer whose account has real code recovers to nothing, so only two can count and every one of those reverts, including the peer changes that could repair it. Bridge inherits only EthTokenReciever and has no owner function, so no one else can reset the peers. Slot 0 is 1: initialized, not prepared for migration. It holds 166.42 ETH and the tokens users deposit by sendERC20ToSidechain and sendEthToSidechain. Amended text: receiveByEthereumAssetAddress takes any caller (open-receive); the peer's code never runs there to vouch.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a peer with code: checkSignatures only calls ecrecover (lines 598-663) and the code has no isValidSignature selector.
- Ruled out: an owner or admin who could replace the peers: Bridge is EthTokenReciever only (line 14) and owner() reverts; Ownable.sol is imported for the tokens it creates and hands over on migration.
- Ruled out: rotating after a peer migrates, as the old card said (it also named an owner): with three peers both peer changes need all three signatures, so a migrated peer cannot be removed.
- Ruled out: a signature another party already relies on (PQ-15): a user's withdrawal signatures are checked in the same call that pays; used[txHash] is set only on success, so the peers can sign it again after a rotation.
- Ruled out: breaking by itself: the replay of withdrawal 0xeef3d0efaff0dae679b64c91b0af6dde03bf9cba6ef81469ef860ee215ddeff7 fails under EIP-8151 alone, on its sender's gas limit; that is this address's separate sender-gas-limits row, not folded here.
- Ruled out: the old LOW rating: a peer must move its own account to code before anything breaks, so this is a migration notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: kept under the amended EIP-8151: users submit, and the keys cannot vouch there.
- 2026-12-25: INFORMATIONAL to CRITICAL (R3/R4, the owner, 2026-12-25).
