---
id: usdt-b0733af9-signed-shortcut-lost
format: 2
title: USDT-named token's permit stops working for holders with real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder who moves its account to real code loses permit; a direct approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb0733af9c43029e5eac5a287677708ee13e90239'
  name: USDT
  code: verified
  code_url: https://etherscan.io/address/0xb0733af9c43029e5eac5a287677708ee13e90239#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd8120d3c96570c4191c175030a1f8ec31587fe4d'
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct approve call after moving an account to real code; permit signatures stop
  counting then.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0xb0733af9c43029e5eac5a287677708ee13e90239'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 59
  - 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA, reverts unless it is the holder, then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xb0733af9c43029e5eac5a287677708ee13e90239'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - what
- id: approve-direct
  source: '0xb0733af9c43029e5eac5a287677708ee13e90239'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 120
  - 122
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: name
  call: '0xb0733af9c43029e5eac5a287677708ee13e90239'
  fn: name()(string)
  is: USDT
  says: the token's name is USDT
  for:
  - what
- id: supply
  call: '0xb0733af9c43029e5eac5a287677708ee13e90239'
  fn: totalSupply()(uint256)
  is: '50000000000000000000000000'
  says: 50 million tokens exist
  for:
  - whose
- id: owner
  call: '0xb0733af9c43029e5eac5a287677708ee13e90239'
  fn: owner()(address)
  is: '0xd8120d3c96570c4191c175030a1f8ec31587fe4d'
  says: the deployer is the owner
  for:
  - whose
- id: owner-bal
  call: '0xb0733af9c43029e5eac5a287677708ee13e90239'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd8120d3c96570c4191c175030a1f8ec31587fe4d'
  is: '49999500000000000000000000'
  says: the owner holds all but 500 tokens; other holders hold the rest
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-b0733af9, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: PQ-19 is Fixed by vouch and the card has no unfixed; the holder who loses can vouch
    for its own permit, so the card belongs in fixed/, not findings/; what-3 and title: under the amended EIP-8151
    a holder with code that vouches keeps permit; ''loses permit'' and ''stops working'' hold only for a wallet
    that does not vouch; action: ''permit signatures stop counting then'' is false under the amended text; it should
    say use approve, or have the wallet vouch for the permit signature'
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A token that calls itself USDT, with OpenZeppelin''s permit. It takes only the holder''s ECDSA signature;
    approve stays open. PQ-19, INFORMATIONAL. The refuter disagreed on two points. First, that a covered card belongs
    in fixed/: it does, and the draft has no unfixed, so the filing puts it on that path. Second, that a holder
    whose wallet vouches keeps permit under the amended text: true, and it is the reason the card is covered; its
    sentences describe the pinned text, as AUTHOR.md asks and as the other cards of this pattern do. No fact was
    disputed, so no correction was made.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: OpenZeppelin permit requires the ECDSA signer to be the holder; approve is direct; the action and rating fit PQ-19."
  claims: "6789da12cbd0e964c487a1710c6fa59af9c12640c81cbb23aebb0b3038151c9d"
related: []
---

## What happens

This token, named USDT, lets a holder approve a spender with a signed permit or with a direct approve call. Permit accepts only an ECDSA signature that recovers to the holder. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and direct approve stays open.

## Evidence

- [permit](https://etherscan.io/address/0xb0733af9c43029e5eac5a287677708ee13e90239#code) recovers the signer with ECDSA and reverts unless it equals the holder.
- [approve](https://etherscan.io/address/0xb0733af9c43029e5eac5a287677708ee13e90239#code) sets the same allowance for the caller without a signature.

## Reviewer notes

### Mechanism

permit (OpenZeppelin ERC20Permit, lines 42-65) builds the EIP-712 hash, recovers the signer with ECDSA.recover, which calls the ecrecover precompile (ECDSA.sol line 190), and reverts unless the signer equals owner; it then calls _approve(owner, spender, value). approve (ERC20.sol lines 120-122) calls _approve with msg.sender as owner, so a holder can set the same allowance without a signature. The token is not a proxy and has no upgrade path. Its owner can mint up to the cap but has no function that sets allowances for others.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit uses ECDSA.recover only, and no isValidSignature appears in the verified source.
- Ruled out: a fault that breaks with nobody migrating: permit forwards all gas to the precompile through Solidity's ecrecover; no fixed gas amount.
- Ruled out: a signature someone else holds and acted on: a holder can already take back what a permit grants without migrating, by moving its tokens away or by approve after the permit is used.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
