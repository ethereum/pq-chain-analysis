---
id: casinoproxy-bd18a433-entry-by-own-signature-only
format: 2
title: Players whose accounts take real code cannot play or authorize a casino
status: confirmed
severity: INFORMATIONAL
justification: Works until a player moves its account to real code; only the authorized casino sends move, so the
  player cannot vouch.
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbd18a4335aef9c1bff9ca2f7166ae8b9c5420a7b'
  name: casinoProxy
  code: verified
  code_url: https://etherscan.io/address/0xbd18a4335aef9c1bff9ca2f7166ae8b9c5420a7b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7ab5dfc486af477c19055d0e34ba0436b32c5e54'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Tell players to finish playing and authorize their casino before moving to real code; an EIP-7702 delegation
  keeps working.
evidence_level: source
checks:
- id: move-recover
  source: '0xbd18a4335aef9c1bff9ca2f7166ae8b9c5420a7b'
  file: casinoProxy.sol
  lines:
  - 331
  - 336
  has: var player = ecrecover(keccak256(data), v, r, s);
  says: move recovers the player from the signed data with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: check-address
  source: '0xbd18a4335aef9c1bff9ca2f7166ae8b9c5420a7b'
  file: casinoProxy.sol
  lines:
  - 344
  - 356
  has: function checkAddress(address player, bytes data) constant internal returns(bool){
  says: the recovered player must be the first address embedded in the signed data
  for:
  - evidence-1
  - what
- id: onlyauth
  source: '0xbd18a4335aef9c1bff9ca2f7166ae8b9c5420a7b'
  file: casinoProxy.sol
  lines:
  - 189
  - 192
  has: require(authorized[msg.sender]);
  says: only an authorized casino address may call move
  for:
  - evidence-2
  - justification
  - what
- id: authorize
  source: '0xbd18a4335aef9c1bff9ca2f7166ae8b9c5420a7b'
  file: casinoProxy.sol
  lines:
  - 288
  - 292
  has: require(player == playerAddress);
  says: authorizeCasino requires the player's signature and sets authorizedByUser
  for:
  - evidence-2
  - what
- id: ecrecover
  source: '0xbd18a4335aef9c1bff9ca2f7166ae8b9c5420a7b'
  file: casinoProxy.sol
  line: 333
  has: var player = ecrecover(keccak256(data), v, r, s);
  says: the recovery is the precompile directly, with no ERC-1271 branch
  for:
  - action
  - what
- id: request
  source: '0xbd18a4335aef9c1bff9ca2f7166ae8b9c5420a7b'
  file: casinoProxy.sol
  lines:
  - 102
  - 104
  has: withdrawAfter[msg.sender] = now + 7 minutes;
  says: a player requests a direct withdrawal for itself
  for:
  - evidence-3
  - what
- id: withdraw
  source: '0xbd18a4335aef9c1bff9ca2f7166ae8b9c5420a7b'
  file: casinoProxy.sol
  lines:
  - 118
  - 126
  has: assert(edg.transfer(msg.sender, amount));
  says: withdraw pays the caller directly after the request delay
  for:
  - evidence-3
  - what
- id: no1271
  selector: '0xbd18a4335aef9c1bff9ca2f7166ae8b9c5420a7b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - action
  - justification
- id: no1271-legacy
  selector: '0xbd18a4335aef9c1bff9ca2f7166ae8b9c5420a7b'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code has no legacy isValidSignature selector
  for:
  - notes
- id: code
  code: '0xbd18a4335aef9c1bff9ca2f7166ae8b9c5420a7b'
  is: contract
  bytes: 6193
  says: the address runs its verified code directly, with no proxy
  for:
  - notes
- id: census
  ref: https://github.com/ethereum/pq-chain-analysis/blob/8da0773310db79551c2bd403a39951dbd2ebf3bb/studies/ecrecover-caller-census/results/tail.csv
  says: the census records 830 recoveries on this code, the last at block 4,951,081
  for:
  - notes
- id: "rate"
  call: "0xbd18a4335aef9c1bff9ca2f7166ae8b9c5420a7b"
  fn: "gasPrice()(uint8)"
  is: 0
  says: "the gas charge is 0 at the block"
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bd18a433, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-186, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: casinoProxy 0xbd18a433: move (casinoProxy.sol 331-337) is onlyAuthorized (189-192) and recovers player
    = ecrecover(keccak256(data), v, r, s) (333), checks the player is the first address in data (335, 344-356) and
    calls the game; authorizeCasino (288-292) requires the player''s signature. PQ-21 entry-by-own-signature-only,
    migration notice, INFORMATIONAL, liveness: a player whose account takes real code cannot play or authorize a
    casino; the authorized casino sends move and the player''s account is never called before the check, so the
    player cannot vouch; unfixed: no-vouch (lead ruling #4197). The player can still requestWithdrawal (102-104)
    and withdraw (118-126) directly, so no funds are locked. Refuter r-bd18a433 agreed; draft written by the reader
    session (subagent quota unavailable).'
- who: "reader-186"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims are backed by the source checks at the block; the contract holds no funds and the only signed path is the one the card describes, sent by another party, so the signer cannot vouch under the amended EIP-8151."
  claims: "51fdd34ca1313d30be6dc32464e4c020eb1aa26a87de530b24e5295018326410"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. An authorized casino account sends the call and is paid nothing: the gas charge is 0, so the signer's wallet has no turn to vouch: no-vouch stays."
  claims: "cbc456a85cc39a97a1f7889e1fecdd0bf919ae5d864441d94b62f5280987f57c"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: onlyauth shows only an authorized casino sends move, and rate shows its gas charge is 0, so it is paid nothing by the call: no-vouch holds"
  claims: "cbc456a85cc39a97a1f7889e1fecdd0bf919ae5d864441d94b62f5280987f57c"
related: []
---

## What happens

casinoProxy plays a move only on the player's ECDSA signature, sent by an authorized casino address. A player whose account takes real code cannot vouch in that call or authorize a casino; it can still withdraw directly. An EIP-7702 delegation works.

## Evidence

- [casinoProxy.sol](https://etherscan.io/address/0xbd18a4335aef9c1bff9ca2f7166ae8b9c5420a7b#code) recovers the player with ecrecover in move and requires the recovered address to be the player in the signed data.
- [casinoProxy.sol](https://etherscan.io/address/0xbd18a4335aef9c1bff9ca2f7166ae8b9c5420a7b#code) gates move to authorized casino addresses and authorizes a casino only on the player's signature.
- [casinoProxy.sol](https://etherscan.io/address/0xbd18a4335aef9c1bff9ca2f7166ae8b9c5420a7b#code) pays a player out by direct withdraw after a request, so no funds are locked.

## Reviewer notes

### Mechanism

move (casinoProxy.sol 331-337) is onlyAuthorized (189-192: authorized[msg.sender]) and isAlive; it recovers player = ecrecover(keccak256(data), v, r, s) (333), requires withdrawAfter[player] == 0 || now < withdrawAfter[player] (334), checks the player is the first address in data (335, 344-356) and calls the game (336). authorizeCasino (288-292) and deauthorizeCasino (300-305) recover the player from the player's signature and require player == playerAddress; only authorizeCasino sets authorizedByUser, so a player with real code cannot authorize a casino. withdrawFor (245-254) is onlyAuthorized and recovers the player from the withdrawal signature; a player can instead call requestWithdrawal (102-104) and withdraw (118-126) directly. No ERC-1271 selector is in the runtime code. Only an authorized casino account can send these calls. The gas cost they charge is 0 at the block, and whether a move wins or loses is open, so the signer's wallet has no turn to vouch: `unfixed: no-vouch`. The owner can authorize addresses and set the game address. The contract holds 0 ETH and no priced tokens at the block. The census records 830 recoveries on this code, the last at block 4,951,081.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for players with real code: the runtime code has neither isValidSignature selector and the recoveries use ecrecover directly.
- Ruled out: a direct call that plays a move: move is onlyAuthorized, and the player's signature is the only way to set authorizedByUser or pass the player check.
- Ruled out: a lock on the player's balance: withdraw (118-126) pays the caller after requestWithdrawal (102-104); the signed withdrawFor path is a shortcut beside that direct exit.
- Ruled out: the signer is called first: move reads the signature and data and never calls the player's account before the check.
- Ruled out: a fixed or tight gas amount: ecrecover is called with the call's gas.
- Ruled out: a closed path: the contract is not a proxy and has no pause; the census records 830 recoveries, the last at block 4,951,081.
- Ruled out: another copy of the code: the dossier lists no copies and no dependents.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5009: re-judged by the owner's sender ruling of 2026-12-23: an authorized casino account sends the call and is paid nothing: the gas charge is 0, so it stays no-vouch.
