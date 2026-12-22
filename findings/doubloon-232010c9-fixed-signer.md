---
id: doubloon-232010c9-fixed-signer
format: 2
title: Doubloon claims stop if the fixed verifier's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the verifier's account takes real code; the contract has no way to replace that key.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x232010c99154071fb31184bb9aa620b3319c2608'
  name: Doubloon
  code: verified
  code_url: https://etherscan.io/address/0x232010c99154071fb31184bb9aa620b3319c2608#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1a8d1fe3b0b7aadafc45054b50732874adb28756'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Let users claim what they are owed before the verifier's account takes real code; the contract cannot replace
  that key.
evidence_level: source
checks:
- id: compare
  source: '0x232010c99154071fb31184bb9aa620b3319c2608'
  file: Doubloon.sol
  line: 1435
  has: return verifier == messageHash.toEthSignedMessageHash().recover(sig);
  says: the claim's signature must recover by ECDSA to verifier, with no ERC-1271 branch
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x232010c99154071fb31184bb9aa620b3319c2608'
  file: Doubloon.sol
  lines:
  - 711
  - 714
  has: address signer = ecrecover(hash, v, r, s);
  says: the signer is recovered with ecrecover, and an empty result is an invalid signature
  for:
  - evidence-1
  - justification
  - what
- id: caller
  source: '0x232010c99154071fb31184bb9aa620b3319c2608'
  file: Doubloon.sol
  lines:
  - 1432
  - 1434
  has: abi.encodePacked(amount, msg.sender, nonce)
  says: the signed message names the caller, so each user sends the claim made out to them
  for:
  - evidence-1
  - what
- id: mint
  source: '0x232010c99154071fb31184bb9aa620b3319c2608'
  file: Doubloon.sol
  lines:
  - 1417
  - 1422
  has: _mint(msg.sender, amount);
  says: claim reverts when the check fails and otherwise mints the amount to its caller
  for:
  - evidence-1
  - what
  - whose
- id: guards
  source: '0x232010c99154071fb31184bb9aa620b3319c2608'
  file: Doubloon.sol
  lines:
  - 1412
  - 1415
  has: if (amount + totalSupply() > maxSupplyCap) revert MAX_SUPPLY_EXCEEDED();
  says: claim needs the contract unpaused, room below the cap and the caller's next nonce
  for:
  - evidence-3
  - what
- id: set
  source: '0x232010c99154071fb31184bb9aa620b3319c2608'
  file: Doubloon.sol
  lines:
  - 1383
  - 1393
  has: verifier = verifier_;
  says: the constructor sets verifier and mints 70% of the initial cap
  for:
  - action
  - evidence-2
  - what
- id: body
  source: '0x232010c99154071fb31184bb9aa620b3319c2608'
  file: Doubloon.sol
  lines:
  - 1395
  - 1437
  has: function unpause() public onlyOwner {
  says: 'every function the contract adds after its constructor: pause, unpause, burn, claim and _verifyClaim; none
    writes verifier'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: verifier
  call: '0x232010c99154071fb31184bb9aa620b3319c2608'
  fn: verifier()(address)
  is: '0x3ad97de69b7242f9e378f874625190680c280570'
  says: the verifier at the block
  for:
  - evidence-2
  - justification
- id: verifiercode
  code: '0x3ad97de69b7242f9e378f874625190680c280570'
  is: empty
  says: the verifier's account has no code at the block
  for:
  - evidence-2
  - justification
- id: paused
  call: '0x232010c99154071fb31184bb9aa620b3319c2608'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - evidence-3
  - what
- id: supply
  call: '0x232010c99154071fb31184bb9aa620b3319c2608'
  fn: totalSupply()(uint256)
  is: 3714444050000000000000000000
  says: about 3.71 billion tokens (18 decimals) exist at the block
  for:
  - evidence-3
  - what
- id: cap
  call: '0x232010c99154071fb31184bb9aa620b3319c2608'
  fn: maxSupplyCap()(uint256)
  is: 5000000000000000000000000000
  says: the supply cap is 5 billion tokens at the block
  for:
  - evidence-3
  - what
- id: used
  tx: '0x498f571a53a22d38ef410775b244bf27d2fdd6fc02e4a64338e1c3af7896c5b3'
  to: '0x232010c99154071fb31184bb9aa620b3319c2608'
  ok: true
  says: a claim of September 2024 went through
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-232010c9, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-191, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: Doubloon: token claims need a signature of a verifier key set at deployment, and users submit
    it. PQ-17 INFORMATIONAL, liveness, unfixed third-party (owner''s 2026-12-19 ruling). Claims are open, last used
    in September 2024. Refuter agreed.'
- who: "reader-191"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. kept: Doubloon: token claims need a signature of a verifier key set at deployment, and users submit it. PQ-17 INFORMATIONAL, liveness, unfixed third-pa"
  claims: "f7d4aa2c41258c6fb6b3391382e4671cd94fe62365e902fa183bde3fa43bc28c"
related: []
---

## What happens

Doubloon mints tokens to a user who submits a claim signed by one verifier key, fixed at deployment. If that key's account takes real code, claims fail, and the users who send them cannot make it vouch. Claims are open; one was made in September 2024. An EIP-7702 delegation keeps working.

## Evidence

- [claim](https://etherscan.io/address/0x232010c99154071fb31184bb9aa620b3319c2608#code) mints to its caller after an ECDSA check that the verifier signed the amount, the caller and a nonce.
- The [verifier](https://etherscan.io/address/0x3ad97de69b7242f9e378f874625190680c280570) is written in the constructor alone; it is an account without code at the block.
- Claims are [open](https://etherscan.io/address/0x232010c99154071fb31184bb9aa620b3319c2608#readContract): the contract is not paused, and 3.71 billion of at most 5 billion tokens exist.

## Reviewer notes

### Mechanism

claim(amount, nonce, sig) (Doubloon.sol, lines 1408-1425) requires the contract unpaused, amount plus supply within maxSupplyCap and the caller's next nonce. _verifyClaim (1427-1436) hashes amount, msg.sender and nonce with the eth_sign prefix, recovers with OpenZeppelin ECDSA and compares with verifier. _mint then credits msg.sender. verifier (slot 7) is written at line 1388 in the constructor alone, and the contract is not a proxy. If the verifier's account has real code, ecrecover returns nothing, recover reverts and no claim passes, unless that account vouches in the same transaction. The caller is the user named in the signature, who does not control the verifier's code. The path is live at the block: not paused, with about 1.29 billion tokens of room below the cap. It has been used: the constructor mints 70% of the initial cap (3.5 billion at today's cap, more if burns had lowered the cap), burn lowers supply and cap by the same amount, and claim is the one other mint, so at least 214 million tokens came from claims. Tokens already claimed are plain ERC-20 balances; moving them needs no verifier signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path: _verifyClaim has none (lines 1427-1436).
- Ruled out: a setter or an upgrade: the contract's own functions are pause, unpause, burn, claim and _verifyClaim; none writes verifier, and the code is not a proxy.
- Ruled out: a mint without a signature: the owner's functions are pause, unpause and the ownership ones; _mint is called in the constructor and in claim alone.
- Ruled out: a closed path: paused() is false and the supply is below the cap; the owner can pause and unpause.
- Ruled out: an unset key or one already in code: verifier is 0x3ad9...0570, with no code at the block.
- Ruled out: a fixed gas amount: ecrecover is the Solidity built-in, which forwards the gas left.
- Ruled out: not established: who holds the verifier key, and whether it still signs. The latest claim found is in block 20,686,837 (a lead from XATU).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
