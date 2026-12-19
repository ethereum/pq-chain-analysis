---
id: bridge-fc7f6bee-rotate-signer-before-migrating
format: 2
title: HASHI bridge peers must rotate their keys before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until peers move to real code; the other peers can first replace a peer's key by signature.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfc7f6bee0df879e8fb6ba130dd32b833e68322c6'
  name: Bridge
  code: verified
  code_url: https://etherscan.io/address/0xfc7f6bee0df879e8fb6ba130dd32b833e68322c6#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Replace a peer's key with addPeerByPeer and removePeerByPeer before moving that peer's account to real code.
evidence_level: source
checks:
- id: hashi
  source: '0xfc7f6bee0df879e8fb6ba130dd32b833e68322c6'
  file: Bridge/Bridge.sol
  line: 10
  has: Provides functionality of the HASHI bridge
  says: the verified source calls itself the HASHI bridge
  for:
  - what
- id: ecrecover
  source: '0xfc7f6bee0df879e8fb6ba130dd32b833e68322c6'
  file: Bridge/Bridge.sol
  line: 329
  has: address res = ecrecover(simple_hash, v, r, s);
  says: each signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: peer
  source: '0xfc7f6bee0df879e8fb6ba130dd32b833e68322c6'
  file: Bridge/Bridge.sol
  line: 301
  has: if (isPeer[recoveredAddress] != true || _uniqueAddresses[recoveredAddress] == true) {
  says: a recovered address counts only if it is a stored peer and not repeated
  for:
  - evidence-1
  - justification
  - what
- id: need
  source: '0xfc7f6bee0df879e8fb6ba130dd32b833e68322c6'
  file: Bridge/Bridge.sol
  line: 292
  has: uint256 needSigs = peersCount - (peersCount - 1) / 3;
  says: the quorum is peersCount minus a third of (peersCount - 1)
  for:
  - evidence-1
  - what
- id: ret
  source: '0xfc7f6bee0df879e8fb6ba130dd32b833e68322c6'
  file: Bridge/Bridge.sol
  line: 316
  has: return count >= needSigs;
  says: the check passes only when the distinct peers reach the quorum
  for:
  - evidence-1
  - what
- id: count
  call: '0xfc7f6bee0df879e8fb6ba130dd32b833e68322c6'
  fn: peersCount()(uint256)
  is: 4
  says: 4 peers at the block, so 3 signatures are needed
  for:
  - what
- id: payout
  source: '0xfc7f6bee0df879e8fb6ba130dd32b833e68322c6'
  file: Bridge/Bridge.sol
  lines:
  - 257
  - 270
  has: coin.safeTransfer(to, amount);
  says: receiveByEthereumAssetAddress pays out tokens after checkSignatures
  for:
  - what
- id: add
  source: '0xfc7f6bee0df879e8fb6ba130dd32b833e68322c6'
  file: Bridge/Bridge.sol
  lines:
  - 185
  - 197
  has: addPeer(newPeerAddress);
  says: addPeerByPeer adds a peer after checkSignatures passes
  for:
  - action
  - evidence-2
  - justification
- id: remove
  source: '0xfc7f6bee0df879e8fb6ba130dd32b833e68322c6'
  file: Bridge/Bridge.sol
  lines:
  - 218
  - 230
  has: removePeer(peerAddress);
  says: removePeerByPeer removes a peer after checkSignatures passes
  for:
  - action
  - evidence-2
  - justification
- id: addpeer
  source: '0xfc7f6bee0df879e8fb6ba130dd32b833e68322c6'
  file: Bridge/Bridge.sol
  line: 340
  has: isPeer[newAddress] = true;
  says: addPeer stores the new peer
  for:
  - action
  - evidence-2
- id: rmpeer
  source: '0xfc7f6bee0df879e8fb6ba130dd32b833e68322c6'
  file: Bridge/Bridge.sol
  line: 347
  has: isPeer[peerAddress] = false;
  says: removePeer clears the old peer
  for:
  - action
  - evidence-2
- id: state
  storage: '0xfc7f6bee0df879e8fb6ba130dd32b833e68322c6'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: initialized_ is set and preparedForMigration_ is clear
  for:
  - notes
- id: noowner
  call: '0xfc7f6bee0df879e8fb6ba130dd32b833e68322c6'
  fn: owner()(address)
  reverts: true
  says: the contract has no owner() function
  for:
  - notes
- id: setter
  source: '0xfc7f6bee0df879e8fb6ba130dd32b833e68322c6'
  file: Bridge/Bridge.sol
  lines:
  - 178
  - 190
  has: checkSignatures(
  says: addPeerByPeer adds a peer only when the peer quorum's signatures pass
  for:
  - notes
- id: open-submit
  source: '0xfc7f6bee0df879e8fb6ba130dd32b833e68322c6'
  file: Bridge/Bridge.sol
  lines:
  - 246
  - 255
  has: ) external shouldBeInitialized {
  says: receiveByEthereumAssetAddress has no caller check
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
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
- who: r-fc7f6bee, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-132, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The HASHI bridge pays out, changes peers or migrates only on 3 ECDSA signatures of its 4 stored
    peers; no ERC-1271 path. The peers can swap a key with addPeerByPeer and removePeerByPeer, so it breaks only
    if two peers move to real code unprepared: a migration notice, PQ-17 INFORMATIONAL (was LOW). The refuter found
    the four peers in the creation transaction still the whole set, all without code. It holds 0 ETH and 0 WANLOG.
    The refuter agreed; no corrections.'
- who: "reader-132"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checkSignatures (Bridge.sol:282-317) needs peersCount-(peersCount-1)/3 distinct ecrecover'd peers (3 of 4); add/removePeerByPeer rotate keys; slot 0 = 1 shows the path live"
  claims: "7b1392212754ea92165fcb189c7faef3a69652e65f0442a97a4fe8ba23c0ca20"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: receiveByEthereumAssetAddress is open and pays recipients on 3 of 4 peer signatures (Bridge.sol:246-316); only peer-signed addPeerByPeer or removePeerByPeer change the set"
  claims: "dd177dcefee530a190012cb3234878086f792ae5907a7f3e596d6081d78b9860"
- who: "parithosh:01a25f3a-cd7a, Zhipu GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: receiveByEthereumAssetAddress takes any caller (open-submit, lines 246-272) and only peer-signed addPeerByPeer/removePeerByPeer change the set; a peer's code cannot vouch there, so peers must rotate before migrating; all 15 checks re-ran ok at the block."
  claims: "dd177dcefee530a190012cb3234878086f792ae5907a7f3e596d6081d78b9860"
related: []
---

## What happens

This HASHI bridge pays out tokens when 3 of its 4 peers sign with ECDSA; anyone sends the payout call. A peer account with real code cannot vouch there, as its code does not run in that call. Only peer signatures change the peers, so if two peers move, recipients' payouts stop. EIP-7702 still works.

## Evidence

- [checkSignatures](https://etherscan.io/address/0xfc7f6bee0df879e8fb6ba130dd32b833e68322c6#code) recovers each signature with ecrecover, counts distinct peers and needs all but a third of them.
- [addPeerByPeer and removePeerByPeer](https://etherscan.io/address/0xfc7f6bee0df879e8fb6ba130dd32b833e68322c6#code) change the peer set when that same quorum signs.

## Reviewer notes

### Mechanism

receiveByEthereumAssetAddress (lines 246-272), addPeerByPeer (178-200), removePeerByPeer (211-233), prepareForMigration (91-105) and shutDownAndMigrate (117-146) each call checkSignatures (282-317). It requires peersCount - (peersCount - 1) / 3 signatures, recovers each with ecrecover over the eth_sign prefixed hash (recoverAddress, 327-331), skips addresses that are not peers or are repeated, and returns true when the distinct peers reach that number. With 4 peers at block 26,438,999 it needs 3. A peer whose account takes real code recovers nothing under EIP-8151, so with two such peers only 2 can count and no signed act passes again. Before that, 3 peers can add a new key (addPeer, 338-343) and remove the old one (removePeer, 345-349). At the block the contract is initialized and not prepared for migration (slot 0 is 1). Amended text: receiveByEthereumAssetAddress takes any caller (open-submit); the peer's code never runs there to vouch, and only peer-signed addPeerByPeer (setter) or removePeerByPeer replaces the set.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for peers with code: checkSignatures and recoverAddress have none (lines 282-331).
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover builtin, which forwards the available gas.
- Ruled out: an owner or admin path: owner() reverts through the fallback; every state-changing function except sendERC20ToSidechain and receivePayment goes through checkSignatures.
- Ruled out: a closed path: slot 0 shows initialized_ set and preparedForMigration_ clear, and peersCount is 4, so the signed paths are open.
- Ruled out: the peer addresses were not listed (they are a mapping filled in the constructor; listing them needs the creation transaction or logs), so whether any peer already has real code is not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: #3675: back from fixed/: a relayer or user submits, and the signers' code cannot vouch there (unfixed: third-party).
