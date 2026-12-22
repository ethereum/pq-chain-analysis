---
id: nbaycgame-d8e39bba-fixed-signer
format: 2
title: NBAYC game matches cannot be settled if the fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Fails only if the signer takes real code; the key is fixed and players cannot make it vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd8e39bba2e55939726d718f41987808f1032dbda'
  name: NbaycGame
  code: verified
  code_url: https://etherscan.io/address/0xd8e39bba2e55939726d718f41987808f1032dbda#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Before the signer 0xe5bf…9f85 takes real code, deploy the game with another signer; this contract cannot
  change it.
evidence_level: source
checks:
- id: lostfn
  source: '0xd8e39bba2e55939726d718f41987808f1032dbda'
  file: contracts/NbaycGame.sol
  lines:
  - 227
  - 232
  has: function matchLost(
  says: a player settles a lost match by paying game tokens
  for:
  - what
- id: wonfn
  source: '0xd8e39bba2e55939726d718f41987808f1032dbda'
  file: contracts/NbaycGame.sol
  lines:
  - 255
  - 262
  has: function matchWon(
  says: 'a player settles a won match: it pays game tokens and gets skill points'
  for:
  - what
- id: lost
  source: '0xd8e39bba2e55939726d718f41987808f1032dbda'
  file: contracts/NbaycGame.sol
  lines:
  - 233
  - 235
  has: 'require(signer == _signer, "ECDSA: invalid signature ... cheater");'
  says: a lost match needs a signature of the fixed key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: won
  source: '0xd8e39bba2e55939726d718f41987808f1032dbda'
  file: contracts/NbaycGame.sol
  lines:
  - 280
  - 284
  has: 'require(signer == _signer, "ECDSA: invalid signature ... cheater");'
  says: a won match needs one too
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rec
  source: '0xd8e39bba2e55939726d718f41987808f1032dbda'
  file: contracts/NbaycGame.sol
  line: 224
  has: return ecrecover(check, v, r, s);
  says: the signer is recovered with ecrecover
  for:
  - what
- id: ctor
  source: '0xd8e39bba2e55939726d718f41987808f1032dbda'
  file: contracts/NbaycGame.sol
  line: 59
  has: _signer = adminAddr;
  says: the constructor sets the signer, the one write to it in the source
  for:
  - action
  - evidence-2
  - justification
  - what
- id: caller
  source: '0xd8e39bba2e55939726d718f41987808f1032dbda'
  file: contracts/NbaycGame.sol
  lines:
  - 247
  - 251
  has: msg.sender,
  says: the game tokens are taken from the caller
  for:
  - notes
- id: set
  source: '0xd8e39bba2e55939726d718f41987808f1032dbda'
  file: contracts/NbaycGame.sol
  lines:
  - 396
  - 399
  has: _ballAddress = _ball;
  says: an administrator sets the game token
  for:
  - what
- id: token
  storage: '0xd8e39bba2e55939726d718f41987808f1032dbda'
  slot: '0xb'
  is: '0x9304a5027097a76ab5848083a7e2a2446d77f7ec'
  says: the game token set in the contract
  for:
  - evidence-3
  - what
- id: tokencode
  code: '0x9304a5027097a76ab5848083a7e2a2446d77f7ec'
  is: empty
  says: that address has no code at the block
  for:
  - evidence-3
  - what
- id: setcall
  call: '0xd8e39bba2e55939726d718f41987808f1032dbda'
  data: '0xd8952a4900000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002'
  from: '0xe5bfec0f57fc658f3fce7c63609fc6a141949f85'
  is: 0x
  says: the call that sets other contracts succeeds from the account set at deployment
  for:
  - what
- id: key
  storage: '0xd8e39bba2e55939726d718f41987808f1032dbda'
  slot: '0xc'
  is: '0xe5bfec0f57fc658f3fce7c63609fc6a141949f85'
  says: the signer at the block
  for:
  - notes
- id: keycode
  code: '0xe5bfec0f57fc658f3fce7c63609fc6a141949f85'
  is: empty
  says: the signer has no code
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code unless that account's own code vouches in the same
    transaction
  for:
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d8e39bba, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title, what-1, justification, action: ''server key'' is not shown by any check. The key is adminAddr,
    the constructor''s administrator, and the account that deployed the contract (its nonce 60 gives this address).
    Say ''the deployer''s key'' or ''one fixed key'', and tell the team which account it is.; what-1: matchLost
    records nothing; it only takes the caller''s game tokens. Say that players settle a match: a lost one pays tokens,
    a won one pays tokens and adds skill points. (the card was edited after this answer)'
- who: reader-201, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter disagreed on wording (whose key, what the calls do); corrected'
- who: "reader-201"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. Refuter disagreed on wording (whose key, what the calls do); corrected"
  claims: "1db3a9a24d3568620d285feeda0e6b390860e720f0b9f49151215901d225f8ee"
related: []
---

## What happens

This game lets players settle a won or lost match with a signature of one key, set at deployment. It is dormant: the game token it points to has no code here, until an administrator sets another. If the key has real code then, matches cannot be settled, and players cannot make it vouch.

## Evidence

- [matchLost and matchWon](https://etherscan.io/address/0xd8e39bba2e55939726d718f41987808f1032dbda#code) revert unless the signature recovers to the stored signer.
- [The constructor](https://etherscan.io/address/0xd8e39bba2e55939726d718f41987808f1032dbda#code) sets the signer, and no function changes it.
- [The game token](https://etherscan.io/address/0x9304a5027097a76ab5848083a7e2a2446d77f7ec) set in the contract has no code at the block.

## Reviewer notes

### Mechanism

matchLost (NbaycGame.sol lines 227-253) and matchWon (255-323) rebuild a message from the match's numbers, recover its signer with ecrecover in verifyString (224) and require _signer (235 and 284), written in the constructor (59) and by no function. An empty recovery gives the zero address, which is not the signer, so the call reverts. The player is the caller: the game tokens are taken from it. So the key's holder cannot send the call for a player, and the player cannot make the key vouch: third-party.

matchLost only takes the player's game tokens; matchWon takes them and adds skill points.

State: dormant. Both functions read the caller's balance in the game token 0x9304a502, which has no code on this chain at the block, so they revert whatever the signature. setContracts (396-399) can point the game at another token; the call succeeds from the account set at deployment. The transaction index shows no call to this contract (a lead from XATU), so it may never have been used here.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: only the recovered address is compared.
- Ruled out: a setter or upgrade for the key: _signer has one write, in the constructor; not a proxy.
- Ruled out: closed for good: the game token's address can be set again.
- Ruled out: locked funds: the contract holds no ETH; the game token it would take has no code.
- Ruled out: a signature relied on earlier and checked later: it is checked in the call that uses it.
- Ruled out: a fixed gas amount: the recovery forwards all gas.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
