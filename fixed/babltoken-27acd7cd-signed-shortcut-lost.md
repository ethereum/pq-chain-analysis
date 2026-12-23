---
id: babltoken-27acd7cd-signed-shortcut-lost
format: 2
title: BABL holders whose accounts take real code lose signed vote delegation
status: confirmed
severity: INFORMATIONAL
justification: Only signed delegation stops, and only for a holder that moves to real code; direct delegation stays
  open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x27acd7cd11e09ad4b687310cdcd134427459c6f6'
  name: BABLToken
  project: babylon-finance
  code: verified
  code_url: https://etherscan.io/address/0x27acd7cd11e09ad4b687310cdcd134427459c6f6#code
  copies: 3
  family: 9b68837159ddd1fb14246ae1cdeaf515
  upgradeable: 'no'
  admin: '0x040cc3af8455f3c34d1df1d2a305e047a062bebf'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell BABL holders to delegate votes with a direct delegate call before moving their accounts to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x27acd7cd11e09ad4b687310cdcd134427459c6f6'
  file: contracts/token/VoteToken.sol
  line: 127
  has: signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with the bare ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: delegator
  source: '0x27acd7cd11e09ad4b687310cdcd134427459c6f6'
  file: contracts/token/VoteToken.sol
  lines:
  - 130
  - 135
  has: return _delegate(signatory, delegatee);
  says: the recovered address must hold tokens and is the account whose votes are delegated
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: nonce-expiry
  source: '0x27acd7cd11e09ad4b687310cdcd134427459c6f6'
  file: contracts/token/VoteToken.sol
  lines:
  - 132
  - 134
  has: require(block.timestamp <= expiry
  says: the only other guards are the signer's own nonce and the signature's expiry
  for:
  - what
- id: direct
  source: '0x27acd7cd11e09ad4b687310cdcd134427459c6f6'
  file: contracts/token/VoteToken.sol
  lines:
  - 93
  - 95
  has: return _delegate(msg.sender, delegatee);
  says: delegate lets the caller delegate its own votes with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x27acd7cd11e09ad4b687310cdcd134427459c6f6'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000'
  says: the token has 1,000,000 BABL in supply at the block
  for:
  - what
- id: has-holder
  call: '0x27acd7cd11e09ad4b687310cdcd134427459c6f6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x040cc3af8455f3c34d1df1d2a305e047a062bebf'
  is: '0'
  says: the owner holds none of the supply, so the votes belong to other holders
  for:
  - whose
- id: team
  source: '0x27acd7cd11e09ad4b687310cdcd134427459c6f6'
  file: contracts/token/VoteToken.sol
  line: 2
  has: Copyright 2021 Babylon Finance.
  says: the verified source names Babylon Finance as its author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-27acd7cd, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-75, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BABLToken (verified, Babylon Finance VoteToken): delegateBySig recovers the signer with bare
    ecrecover in both branches, with no ERC-1271 or code-size path, and delegate does the same act by a direct call.
    A holder whose account takes real code loses only signed delegation: PQ-19, INFORMATIONAL (was LOW). Live at
    the block: no pause or window guards the path, and 1,000,000 BABL are in supply. The project name comes from
    the verified source''s own copyright line. Refuter agreed, no objection; no correction.'
- who: "reader-75"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig recovers the delegator with bare ecrecover (VoteToken.sol:125-135) and delegate (VoteToken.sol:93-95) does the same act directly; no pause or window guards _delegate"
  claims: "526edbfe1e15ad66ddfd600ecb0b5c48c162e7961beb6a7ed9bfc91060f4205e"
- who: "skylenet:T-01a263f0-012f-7646-b6a4-3f878c728e2b, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig recovers the delegator with bare ecrecover (VoteToken.sol:127), delegate does the same act directly (:93), and 1e24 raw at 18 decimals is the stated 1,000,000 BABL"
  claims: "526edbfe1e15ad66ddfd600ecb0b5c48c162e7961beb6a7ed9bfc91060f4205e"
related: []
---

## What happens

BABL lets a token holder delegate its votes by an ECDSA signature that anyone submits, or by calling delegate itself. A holder whose account takes real code can no longer delegate by signature; an EIP-7702 delegation keeps working. No pause or deadline closes the signed path.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x27acd7cd11e09ad4b687310cdcd134427459c6f6#code) recovers the signer with ecrecover and delegates that signer's votes.
- [delegate](https://etherscan.io/address/0x27acd7cd11e09ad4b687310cdcd134427459c6f6#code) does the same for the caller with no signature.

## Reviewer notes

### Mechanism

delegateBySig (VoteToken.sol lines 109-136) builds the EIP-712 Delegation digest, optionally wraps it in the Ethereum Signed Message prefix, and calls ecrecover directly (lines 125, 127). The recovered address is the delegator: it must hold a balance (line 130), be non-zero (131), match its nonce (132-133) and sign before expiry (134); then _delegate(signatory, delegatee) moves its votes (135). There is no ERC-1271 call and no code-size branch. Under EIP-8151 ecrecover returns nothing for an account with real code, so the signatory is zero, which holds no balance, and the call reverts. delegate (lines 93-95) calls _delegate(msg.sender, delegatee) with no signature, so a holder whose account has real code can still delegate by calling it. _delegate (lines 223-231) has no modifier; no pause or window guards either function. At the block the total supply is 1,000,000 BABL and the owner is an account without code.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path or code-size branch for signers with code: delegateBySig has none (lines 109-136).
- Ruled out: a fixed gas amount for the recovery: the scan finds no constant gas, and the code uses Solidity's built-in ecrecover, which forwards the available gas.
- Ruled out: a pause or transfer lock on the signed path: disableTokensTransfers gates transfers only; _delegate has no modifier.
- Ruled out: a permit or other signed path in this code: delegateBySig is the only recovery.
- Ruled out: an implementation used only by proxies: the address is not a proxy target in the dossier and has its own supply of 1,000,000 tokens, none held by the owner.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
