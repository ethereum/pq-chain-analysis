---
id: ioxdistribution-2906864b-fixed-signer
format: 2
title: IOX claims stop if the fixed owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner's account takes real code; no function replaces the key and claimants cannot
  make it vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2906864bf60aa6e29d80c0ef09149c8cd78e8f96'
  name: IOXDistribution
  code: verified
  code_url: https://etherscan.io/address/0x2906864bf60aa6e29d80c0ef09149c8cd78e8f96#code
  copies: 1
  upgradeable: 'no'
  admin: '0xedb961189dfb9edb8056254c4973c0d1b9638205'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Before the owner's account takes real code, deploy a new contract with another signer and send no more IOX
  to this one.
evidence_level: source
checks:
- id: ctor
  source: '0x2906864bf60aa6e29d80c0ef09149c8cd78e8f96'
  file: IOXDistribution.sol
  lines:
  - 15
  - 18
  has: owner = msg.sender;
  says: the constructor sets the owner to the deployer, the one write to it in the source
  for:
  - action
  - evidence-1
  - justification
  - what
- id: nosetter
  selector: '0x2906864bf60aa6e29d80c0ef09149c8cd78e8f96'
  fn: transferOwnership(address)
  absent: true
  says: the code has no transferOwnership
  for:
  - justification
  - what
- id: claim
  source: '0x2906864bf60aa6e29d80c0ef09149c8cd78e8f96'
  file: IOXDistribution.sol
  lines:
  - 20
  - 27
  has: ioxToken.transfer(msg.sender, amount *10**18);
  says: a claimant sends the claim with the signature and is paid from the balance
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: compare
  source: '0x2906864bf60aa6e29d80c0ef09149c8cd78e8f96'
  file: IOXDistribution.sol
  lines:
  - 23
  - 65
  has: return signer == ecrecovery(hash, sig);
  says: the recovered signer must be the owner; an owner with real code is not asked
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x2906864bf60aa6e29d80c0ef09149c8cd78e8f96'
  file: IOXDistribution.sol
  line: 61
  has: return ecrecover(hash, v, r, s);
  says: the signer is recovered with ecrecover
  for:
  - what
- id: signer
  call: '0x2906864bf60aa6e29d80c0ef09149c8cd78e8f96'
  fn: owner()(address)
  is: '0xedb961189dfb9edb8056254c4973c0d1b9638205'
  says: the owner at the block
  for:
  - notes
- id: signercode
  code: '0xedb961189dfb9edb8056254c4973c0d1b9638205'
  is: empty
  says: the owner's account has no code
  for:
  - notes
- id: sym
  call: '0x96995863e238e78c177ddc5a0c462f1c453fe2ab'
  fn: symbol()(string)
  is: IOX
  says: the token is IOX
  for:
  - what
- id: token
  call: '0x2906864bf60aa6e29d80c0ef09149c8cd78e8f96'
  fn: ioxToken()(address)
  is: '0x96995863e238e78c177ddc5a0c462f1c453fe2ab'
  says: the token this contract pays
  for:
  - notes
- id: held
  call: '0x96995863e238e78c177ddc5a0c462f1c453fe2ab'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2906864bf60aa6e29d80c0ef09149c8cd78e8f96'
  is: 0
  says: the contract holds no IOX
  for:
  - action
  - evidence-2
  - what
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
- who: r-2906864b, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: it tells the team to act once the owner''s account has real code, when claims already
    fail and any IOX sent here is stuck. It should say to do it first, for example: ''Before the owner''s account
    takes real code, deploy a new contract with another signer and send no more IOX to this one.''; check `compare`:
    its line says ''there is no other check'', but line 24 also requires that the claim number is unused. Drop those
    words; no sentence of the card depends on them. (the card was edited after this answer)'
- who: reader-191, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: IOXDistribution: IOX claims need a signature of the deployer''s key, which nothing replaces,
    and claimants submit it. PQ-17 INFORMATIONAL, liveness, unfixed third-party (owner''s 2026-12-19 ruling). Dormant:
    it holds no IOX, and a transfer to it opens claims. Refuter disagreed on the action; corrected.'
- who: "reader-191"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. kept: IOXDistribution: IOX claims need a signature of the deployer's key, which nothing replaces, and claimants submit it. PQ-17 INFORMATIONAL, livenes"
  claims: "b4c1e993a83339e287b2051405bfb7e3613ed911b928a8809f6a731be89ca581"
related: []
---

## What happens

This contract pays IOX claims that carry a signature of its owner, the account that deployed it. It is dormant: it holds no IOX, but anyone can fund it. If the owner's account takes real code, claims revert: claimants cannot make it vouch, and no function replaces the key.

## Evidence

- [claim](https://etherscan.io/address/0x2906864bf60aa6e29d80c0ef09149c8cd78e8f96#code) reverts unless the signature recovers to the owner, which the constructor sets to the deployer.
- [The contract](https://etherscan.io/address/0x2906864bf60aa6e29d80c0ef09149c8cd78e8f96) holds no IOX at the block.

## Reviewer notes

### Mechanism

claim (lines 20-27) hashes a claim number, the amount and this address, recovers the signer with ecrecover (61) and requires it to equal owner (23, 65). It marks the claim number as used and pays the IOX. owner is written in the constructor (16) and nowhere else; the address is not a proxy. Claimants submit the signature and cannot make the owner's account vouch: third-party.

State: dormant. The balance is 0, and a claim fails on the token transfer until someone sends IOX here; there is no pause or date. The one call to claim found, of March 2018, failed (a lead from XATU), so no claim is known to have been paid. The owner is an account without code that has sent 28 transactions. It can call kill (30-33), which since 2024 only sends out ETH and leaves the code in place.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the recovered address alone is compared (line 65).
- Ruled out: a setter or upgrade for the key: owner has one write, in the constructor.
- Ruled out: closed for good: a transfer of IOX to the contract opens claims.
- Ruled out: an empty recovery that matches: owner is not the zero address.
- Ruled out: a signature relied on earlier and checked later: nothing here shows that a user gave something for a claim.
- Ruled out: a fixed gas amount: ecrecover is Solidity's built-in, which forwards all gas.
- Ruled out: tokens other than IOX were not read.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
