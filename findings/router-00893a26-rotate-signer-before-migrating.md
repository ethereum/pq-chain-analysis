---
id: router-00893a26-rotate-signer-before-migrating
format: 2
title: Swap router stops if its backend signer moves its account to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00893a26a3b95920bd6a84130c9d69231f2241ae'
  name: Router
  project: infrared
  code: verified
  code_url: https://etherscan.io/address/0x00893a26a3b95920bd6a84130c9d69231f2241ae#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb0217656a8160fa6d601c95844a73173237decfe'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 18
impact: liveness
action: Set a new backend signer with setSigner before the current signer's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x00893a26a3b95920bd6a84130c9d69231f2241ae'
  file: src/Router.sol
  line: 589
  has: ECDSA.tryRecoverCalldata(digest, auth.signature)
  says: the swap authorization is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x00893a26a3b95920bd6a84130c9d69231f2241ae'
  file: src/Router.sol
  lines:
  - 591
  - 592
  has: recovered == active) || (previousValid && recovered == previous)
  says: only the active signer, or the previous one inside its grace window, is accepted
  for:
  - evidence-1
  - justification
  - what
- id: grace
  source: '0x00893a26a3b95920bd6a84130c9d69231f2241ae'
  file: src/Router.sol
  line: 125
  has: uint256 public constant MAX_SIGNER_GRACE = 1 hours;
  says: the previous signer stays valid for at most one hour
  for:
  - what
- id: gate
  source: '0x00893a26a3b95920bd6a84130c9d69231f2241ae'
  file: src/Router.sol
  line: 1053
  has: _verifyAuthorization(_swapStructHash(params, msg.sender, auth.nonce, auth.expiry), auth);
  says: swap checks the backend authorization before anything else
  for:
  - what
- id: setsigner
  source: '0x00893a26a3b95920bd6a84130c9d69231f2241ae'
  file: src/Router.sol
  lines:
  - 427
  - 439
  has: function setSigner(address newSigner, uint256 graceSeconds) external onlyOwner
  says: the owner replaces the signer with setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x00893a26a3b95920bd6a84130c9d69231f2241ae'
  fn: owner()(address)
  is: '0xb0217656a8160fa6d601c95844a73173237decfe'
  says: the owner that can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: threshold
  call: '0xb0217656a8160fa6d601c95844a73173237decfe'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner is a Safe that needs 2 signatures
  for:
  - evidence-2
- id: owners
  call: '0xb0217656a8160fa6d601c95844a73173237decfe'
  fn: getOwners()(address[])
  is:
  - '0x0d9d1cc3edfea290d13ba894433a15e8d4ec5ebe'
  - '0xe9994b65915f9206f7806986dc0087fffcc82343'
  - '0x51d523277b4c6a6d20abe789258950a2059254b1'
  says: the Safe has 3 owners
  for:
  - evidence-2
- id: signer
  call: '0x00893a26a3b95920bd6a84130c9d69231f2241ae'
  fn: signer()(address)
  is: '0x9eced7435c3eba9f1c5ca01732729e56061c4c02'
  says: a backend signer is set
  for:
  - action
  - what
- id: unpaused
  call: '0x00893a26a3b95920bd6a84130c9d69231f2241ae'
  fn: paused()(bool)
  is: 'false'
  says: swaps are not paused
  for:
  - what
- id: team
  source: '0x00893a26a3b95920bd6a84130c9d69231f2241ae'
  file: src/Router.sol
  line: 27
  has: User-facing entry point for the Infrared execution layer
  says: the verified source names Infrared as the router's project
  for:
  - project
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-00893a26, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: Infrared Router swaps need the stored backend signer; owner 2-of-3 Safe
    can setSigner; project from Router.sol line 27; refuter agrees'
- who: "reader-77"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Swap router stops if its backend signer moves its account to real code: all 11 checks hold on the node; the signer comparison and its remaining path are read from the cited code; no other card covers"
  claims: "64096b44dcdeb17d4a1731d232c6f0c2af52102be020704995983422ec2816dd"
related: []
---

## What happens

Infrared's router runs a user's swap only with an ECDSA authorization from its stored backend signer, or the previous one in a grace window of up to an hour. If the signer's account takes real code, every swap reverts until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x00893a26a3b95920bd6a84130c9d69231f2241ae#code) recovers the authorization with ECDSA and accepts it only from the active or previous signer.
- The [owner](https://etherscan.io/address/0xb0217656a8160fa6d601c95844a73173237decfe), a 2-of-3 Safe, can replace the signer with setSigner.

## Reviewer notes

### Mechanism

swap, swapMulti, swapPermit2 and swapMultiPermit2 (all whenNotPaused) call _verifyAuthorization first (lines 577-596): it checks the expiry window (at most one hour ahead), requires an active signer or a previous signer inside previousSignerValidUntil, recovers the EIP-712 digest with ECDSA.tryRecoverCalldata, and accepts only recovered == signer or recovered == previousSigner within its grace. There is no ERC-1271 branch. setSigner (lines 427-441, onlyOwner) installs a new key and can keep the old one for up to MAX_SIGNER_GRACE, one hour. revokeSigner (owner or liquidator) clears both keys; swaps then revert SignerNotSet until the owner calls setSigner. pause and unpause are onlyOwner. State: signer 0x9eced743...4c02 (no code, nonce 0, presumed live), previousSigner unset, not paused, owner a Safe 1.4.1 with threshold 2 of 3 owners, pendingOwner unset, liquidator 0x85a0b172...b8ba (an account without code). The signer is a backend hot key (source comment, lines 44-46), so the team holds it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: _verifyAuthorization has none (lines 589-592).
- Ruled out: a user swap without the backend's authorization: swapRouterFunds and transferRouterFunds skip it, but only the owner or the liquidator can call them and they move the router's own balances (lines 1173-1210).
- Ruled out: a rated issue: the recovery goes through OpenZeppelin ECDSA with all gas forwarded, and the signature is checked at the moment the user acts, not rechecked after another party relied on it.
- Ruled out: a closed path: the router is not paused and a signer is set; a pause or revokeSigner could stop swaps, and the owner can lift either with unpause or setSigner.
- Ruled out: replays: the family's one replay did not run under EIP-8151 (insufficient sender balance), so no executed evidence.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
