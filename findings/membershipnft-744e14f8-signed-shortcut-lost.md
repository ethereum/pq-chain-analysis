---
id: membershipnft-744e14f8-signed-shortcut-lost
format: 2
title: Graveyard DAO holders whose accounts take real code lose delegation by signature
status: confirmed
severity: INFORMATIONAL
justification: Signed delegation stops for a holder whose account takes real code; delegating by a direct call keeps
  working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x744e14f8167cacb3081e129c027725abb1dc25d2'
  name: MembershipNFT
  code: verified
  code_url: https://etherscan.io/address/0x744e14f8167cacb3081e129c027725abb1dc25d2#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbe6a0fde9c38a2caef74b28b2d31d128953cc9a8'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 20
impact: liveness
action: Tell holders to delegate with a direct delegate() call from their account once it holds real code, not by
  signature.
evidence_level: source
checks:
- id: sig-recover
  source: '0x744e14f8167cacb3081e129c027725abb1dc25d2'
  file: Votes.sol
  lines:
  - 103
  - 120
  has: _delegate(signer, delegatee);
  says: delegateBySig recovers the signer with ECDSA and delegates that signer's votes
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x744e14f8167cacb3081e129c027725abb1dc25d2'
  file: ECDSA.sol
  lines:
  - 152
  - 155
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls ecrecover and rejects a zero result
  for:
  - what
- id: direct-delegate
  source: '0x744e14f8167cacb3081e129c027725abb1dc25d2'
  file: Votes.sol
  lines:
  - 95
  - 98
  has: _delegate(account, delegatee);
  says: delegate() delegates the caller's votes without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: voting-units
  source: '0x744e14f8167cacb3081e129c027725abb1dc25d2'
  file: ERC721Votes.sol
  lines:
  - 38
  - 40
  has: return balanceOf(account);
  says: a holder's voting units are its own NFT balance
  for:
  - what
  - whose
- id: name
  call: '0x744e14f8167cacb3081e129c027725abb1dc25d2'
  fn: name()(string)
  is: Graveyard DAO
  says: the token's on-chain name is Graveyard DAO
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-744e14f8, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Graveyard DAO MembershipNFT: delegateBySig (Votes.sol 103-120) is plain ecrecover, no ERC-1271;
    delegate() (95-98) works directly. PQ-19 notice, INFORMATIONAL (was LOW). Refuter agreed.'
- who: "reader-77"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig recovers with OZ ECDSA (Votes.sol 103-120); delegate (95-98) needs no signature; checks pass"
  claims: "33bd1d0833977e1dd308c33ae7b3bf8348b76ea95075a8d149951023b3a64f88"
- who: "skylenet:T-01a2645f-2eb8-7158-bd60-437e93290338, Anthropic Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig (Votes.sol 103-120) is the only recovery, ECDSA only; delegate() (95-98) for the caller; votes are NFT balance; no ETH held"
  claims: "33bd1d0833977e1dd308c33ae7b3bf8348b76ea95075a8d149951023b3a64f88"
- who: "skylenet:T-01a26608-2e5f-7085-9286-4aa73d0398a9, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig (Votes.sol 103-120) is the only signed path and recovers by ecrecover (ECDSA.sol 152); delegate() (95-98) acts for the caller; votes are the NFT balance; no ERC-1271 in the source"
  claims: "33bd1d0833977e1dd308c33ae7b3bf8348b76ea95075a8d149951023b3a64f88"
related: []
---

## What happens

This Graveyard DAO membership NFT counts a holder's tokens as votes once delegated. A holder can delegate by a signature anyone submits, recovered with ECDSA, or by calling delegate() directly. A holder whose account takes real code loses the signed path only; an EIP-7702 delegation keeps working.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x744e14f8167cacb3081e129c027725abb1dc25d2#code) recovers the signer with ECDSA and moves that signer's votes; delegate() does the same for the caller.

## Reviewer notes

### Mechanism

delegateBySig (Votes.sol, lines 103-120) checks the expiry, recovers the signer of an EIP-712 Delegation message with OpenZeppelin ECDSA.recover (ecrecover at ECDSA.sol line 152; a zero result reverts), consumes that signer's nonce and calls _delegate(signer, delegatee). delegate (lines 95-98) calls _delegate(msg.sender, delegatee) with no signature. Voting units are the holder's NFT balance (ERC721Votes.sol, line 39). Under EIP-8151 a holder whose account has real code recovers nothing, so delegateBySig reverts for it; delegate() from the account itself still works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: delegateBySig has none (Votes.sol lines 103-120).
- Ruled out: a fixed gas amount: ECDSA.recover calls ecrecover with all remaining gas (ECDSA.sol line 152).
- Ruled out: a proxy or upgrade: the tool reads no proxy and upgradeable no; the code is the only signed path in this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
