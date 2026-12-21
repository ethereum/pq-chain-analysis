---
id: icecreamtoken-188a2525-signed-shortcut-lost
format: 2
title: IcecreamToken holders whose accounts take real code lose signed delegation
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses the signed delegation; calling delegate still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x188a252584aede69e3f2aaba8b123f86e218ccde'
  name: IcecreamToken
  code: verified
  code_url: https://etherscan.io/address/0x188a252584aede69e3f2aaba8b123f86e218ccde#code
  copies: 3
  family: e0dc5addcbc49667d8d9216b987210dc
  upgradeable: 'no'
  admin: '0x405c19822f552c1265dca54ab65dc5e3e540b588'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to call delegate themselves once their accounts take real code; their new signed delegations
  are refused.
evidence_level: source
checks:
- id: bysig
  source: '0x188a252584aede69e3f2aaba8b123f86e218ccde'
  file: IcecreamToken.sol
  lines:
  - 853
  - 860
  has: function delegateBySig(
  says: delegateBySig takes a delegatee, a nonce, an expiry and an ECDSA signature, and anyone can submit it
  for:
  - evidence-1
  - what
- id: recover
  source: '0x188a252584aede69e3f2aaba8b123f86e218ccde'
  file: IcecreamToken.sol
  lines:
  - 889
  - 893
  has: 'require(signatory != address(0), "SUSHI::delegateBySig: invalid signature");'
  says: the signer is recovered with ecrecover, an empty result reverts, and the recovered address's own votes are
    delegated
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x188a252584aede69e3f2aaba8b123f86e218ccde'
  file: IcecreamToken.sol
  lines:
  - 840
  - 842
  has: return _delegate(msg.sender, delegatee);
  says: delegate lets the caller delegate its own votes with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: own-votes
  source: '0x188a252584aede69e3f2aaba8b123f86e218ccde'
  file: IcecreamToken.sol
  lines:
  - 955
  - 965
  has: uint256 delegatorBalance = balanceOf(delegator);
  says: _delegate moves the delegator's own balance in votes
  for:
  - evidence-2
  - what
- id: supply
  call: '0x188a252584aede69e3f2aaba8b123f86e218ccde'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no ICECREAM exists at the block, so nobody has votes to delegate yet
  for:
  - what
- id: mint
  source: '0x188a252584aede69e3f2aaba8b123f86e218ccde'
  file: IcecreamToken.sol
  lines:
  - 783
  - 786
  has: function mint(address _to, uint256 _amount) public onlyOwner {
  says: only the owner can mint new ICECREAM
  for:
  - evidence-3
  - what
- id: f-owner
  call: '0x188a252584aede69e3f2aaba8b123f86e218ccde'
  fn: owner()(address)
  is: '0x405c19822f552c1265dca54ab65dc5e3e540b588'
  says: the owner at the block is a non-zero address
  for:
  - evidence-3
  - what
- id: owner-code
  code: '0x405c19822f552c1265dca54ab65dc5e3e540b588'
  is: empty
  says: the owner is a plain account, a live key that can call mint
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-188a2525, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: ''their signed delegations stop counting'' wrongly suggests delegations already made
    by signature are undone; delegates are stored (line 960) and stay. It should say: signatures they have not yet
    submitted are rejected once their accounts take real code; delegations already made stay in place.'
- who: reader-82, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: IcecreamToken: delegateBySig recovers with ecrecover only, beside delegate for the caller; no
    supply at the block, and the owner, an account without code, can mint, so it is dormant. Re-rated from LOW to
    INFORMATIONAL (PQ-19), a migration notice. The refuter disagreed with the action''s wording; the reader corrected
    it to say that new signed delegations are refused.'
- who: "reader-82"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig recovers with ecrecover (bysig, recover); delegate acts for the caller (direct); dormant at supply 0 and the code-less owner can mint (supply, mint, owner-code)"
  claims: "c2a9d898a6ab678b432448d57963ec1eac861ca42a78c64df1cea8f525a5e5e3"
related: []
---

## What happens

IcecreamToken is a voting token: a holder delegates its votes by calling delegate, or by a signed delegation anyone submits. A holder whose account takes real code loses the signed way only; an EIP-7702 delegation keeps working. No ICECREAM exists at the block: it is dormant until its owner mints.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x188a252584aede69e3f2aaba8b123f86e218ccde#code) recovers the signer with ecrecover and reverts when no address comes back.
- [delegate](https://etherscan.io/address/0x188a252584aede69e3f2aaba8b123f86e218ccde#code) moves the caller's own votes and takes no signature.
- [mint](https://etherscan.io/address/0x188a252584aede69e3f2aaba8b123f86e218ccde#code) lets the owner create tokens and is the only way new supply appears.

## Reviewer notes

### Mechanism

delegateBySig (lines 853-894) builds an EIP-712 digest of (delegatee, nonce, expiry), recovers the signer with ecrecover, requires a non-zero address, the signer's next nonce and an unexpired signature, then calls _delegate(signatory, delegatee). Under EIP-8151 a signer with real code recovers to nothing and the call reverts. delegate (lines 840-842) calls _delegate(msg.sender, delegatee) with no signature, so the same act stays open to the holder. _delegate (lines 955-965) moves the delegator's own balance in votes. No pause, owner gate or ERC-1271 path sits on either function. At the block totalSupply is 0, so no holder has votes yet; mint (lines 783-786) is onlyOwner, and owner() is 0x405c19822f552c1265dca54ab65dc5e3e540b588, a plain account with no code, so it can mint and restart the token.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the source has none.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards the gas it has; the scan found no constant.
- Ruled out: a proxy or implementation used alone: the address runs its own constructor-built token and is not upgradeable.
- Ruled out: a signature checked later: delegateBySig checks and uses it in the same call.

### Questions

- Whose money is at stake once the owner mints: who would receive ICECREAM (the owner itself, a MasterChef, its stakers)?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
