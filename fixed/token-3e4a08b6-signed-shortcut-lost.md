---
id: token-3e4a08b6-signed-shortcut-lost
format: 2
title: Headline token holders whose accounts take real code lose signed delegation
status: confirmed
severity: INFORMATIONAL
justification: Signed delegation stops for holders whose accounts take real code; a direct delegate call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3e4a08b6da666d7c239221e4429340975ec09c48'
  name: Token
  code: verified
  code_url: https://etherscan.io/address/0xaed75d1e5c1821e2ec29d5d24b794b13c34c5d63#code
  proxy_of: '0xaed75d1e5c1821e2ec29d5d24b794b13c34c5d63'
  copies: 1
  upgradeable: 'yes'
  admin: '0x41a27ae22e4fe934524e5643683a261537f52725'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders to delegate with a direct delegate() call from their own account once it takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xaed75d1e5c1821e2ec29d5d24b794b13c34c5d63'
  file: src/lib/token/ERC721Votes.sol
  line: 167
  has: address recoveredAddress = ecrecover(digest, _v, _r, _s);
  says: delegateBySig recovers the signer of the delegation with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xaed75d1e5c1821e2ec29d5d24b794b13c34c5d63'
  file: src/lib/token/ERC721Votes.sol
  line: 170
  has: if (recoveredAddress == address(0) || recoveredAddress != _from) revert INVALID_SIGNATURE();
  says: the recovered address must be the delegating holder, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0xaed75d1e5c1821e2ec29d5d24b794b13c34c5d63'
  file: src/lib/token/ERC721Votes.sol
  lines:
  - 133
  - 135
  has: _delegate(msg.sender, _to);
  says: delegate() lets the caller delegate its own votes with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: moves-votes
  source: '0xaed75d1e5c1821e2ec29d5d24b794b13c34c5d63'
  file: src/lib/token/ERC721Votes.sol
  line: 192
  has: _moveDelegateVotes(prevDelegate, _to, balanceOf(_from));
  says: a delegation moves the holder's own votes to the new delegate
  for:
  - what
  - whose
- id: name
  call: '0x3e4a08b6da666d7c239221e4429340975ec09c48'
  fn: name()(string)
  is: Headline
  says: the token at this address is named Headline
  for:
  - what
- id: supply
  call: '0x3e4a08b6da666d7c239221e4429340975ec09c48'
  fn: totalSupply()(uint256)
  is: '359'
  says: 359 tokens exist at the block, so the token is in use
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3e4a08b6, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL (PQ-19): the Headline DAO token (verified ERC721Votes) accepts
    delegateBySig only when ecrecover returns the delegator, with no ERC-1271 path; direct delegate works. 359 tokens.
    Refuter agreed; no corrections.'
- who: "reader-77"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "63840b299cb9a0c005b5a486d4ef74935db7552c1a0c348b2ee2fb48049ed73a"
related: []
---

## What happens

The Headline DAO token lets a holder delegate its votes with an ECDSA signature that anyone submits. A holder whose account takes real code can no longer delegate this way; an EIP-7702 delegation keeps working. The same holder can still call delegate() directly.

## Evidence

- [delegateBySig](https://etherscan.io/address/0xaed75d1e5c1821e2ec29d5d24b794b13c34c5d63#code) recovers the signer with ecrecover and requires it to equal the delegating holder.
- [delegate](https://etherscan.io/address/0xaed75d1e5c1821e2ec29d5d24b794b13c34c5d63#code) does the same delegation for the caller, with no signature.

## Reviewer notes

### Mechanism

The proxy runs the Nouns Builder style Token implementation. delegateBySig (ERC721Votes.sol, lines 144-174) builds an EIP-712 digest over the holder, the delegate, the holder's nonce and a deadline, recovers it with ecrecover (line 167) and reverts unless the result equals _from (line 170); it then calls _delegate(_from, _to), which moves the holder's votes (balanceOf) to the new delegate (lines 179-193). delegate(address) (lines 133-135) calls _delegate(msg.sender, _to) with no signature. Under EIP-8151 ecrecover returns nothing for a holder whose account has real code, so the signed path reverts for that holder while the direct call stays open. Nothing is locked: votes and tokens move as before. The token is in use at the block: name() is Headline and totalSupply() is 359.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: delegateBySig has none (lines 144-174), it only compares the ecrecover result with _from.
- Ruled out: a fixed gas amount for the recovery: the Solidity ecrecover builtin forwards the available gas, so nothing breaks with nobody migrating.
- Ruled out: a signature another party holds and acts on later: the signature is checked and used in the same call, so this is a notice, not a rated finding.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
