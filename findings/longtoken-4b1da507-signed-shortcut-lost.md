---
id: longtoken-4b1da507-signed-shortcut-lost
format: 2
title: LONG holders whose accounts take real code lose delegateBySig
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; delegate still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4b1da507c0a6d6eca4a56265a03c7e362de17099'
  name: LongToken
  code: verified
  code_url: https://etherscan.io/address/0x4b1da507c0a6d6eca4a56265a03c7e362de17099#code
  copies: 2
  family: 2a197d8d7b1d2c410ff94ba763125a9a
  upgradeable: 'no'
  admin: '0x0f2ffeeb5296c33834c015cbbe65df1de8fb454d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that delegateBySig stops once their account takes real code; a direct delegate call keeps working.
evidence_level: source
checks:
- id: recover
  source: '0x4b1da507c0a6d6eca4a56265a03c7e362de17099'
  file: LongToken.sol
  line: 907
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig-call
  source: '0x4b1da507c0a6d6eca4a56265a03c7e362de17099'
  file: LongToken.sol
  line: 911
  has: return _delegate(signatory, delegatee);
  says: the recovered signer's votes are delegated
  for:
  - evidence-1
  - justification
  - what
- id: direct-body
  source: '0x4b1da507c0a6d6eca4a56265a03c7e362de17099'
  file: LongToken.sol
  lines:
  - 858
  - 859
  has: return _delegate(msg.sender, delegatee);
  says: delegate delegates the caller's own votes without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sig-fn
  selector: '0x4b1da507c0a6d6eca4a56265a03c7e362de17099'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - what
- id: direct-fn
  selector: '0x4b1da507c0a6d6eca4a56265a03c7e362de17099'
  fn: delegate(address)
  says: the code has a direct delegate
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x4b1da507c0a6d6eca4a56265a03c7e362de17099'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4b1da507c0a6d6eca4a56265a03c7e362de17099'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0x4b1da507c0a6d6eca4a56265a03c7e362de17099'
  fn: totalSupply()(uint256)
  is: '0'
  says: no LONG exists at the block
  for:
  - evidence-3
  - what
- id: mint
  source: '0x4b1da507c0a6d6eca4a56265a03c7e362de17099'
  file: LongToken.sol
  line: 801
  has: function mint(address _to, uint256 _amount) public onlyOwner {
  says: only the owner mints
  for:
  - notes
- id: owner
  call: '0x4b1da507c0a6d6eca4a56265a03c7e362de17099'
  fn: owner()(address)
  is: '0x0f2ffeeb5296c33834c015cbbe65df1de8fb454d'
  says: the owner at the block
  for:
  - notes
- id: owner-code
  code: '0x0f2ffeeb5296c33834c015cbbe65df1de8fb454d'
  is: contract
  says: the owner is a contract
  for:
  - notes
- id: owner-token
  call: '0x0f2ffeeb5296c33834c015cbbe65df1de8fb454d'
  fn: long()(address)
  is: '0x4b1da507c0a6d6eca4a56265a03c7e362de17099'
  says: the owner contract names this address as its token
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4b1da507, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the confirmed card leaves value.whose empty with no check behind it; it should state whose
    (the holders'' own votes, users; nothing held, totalSupply 0) with a check in its for, or stay a candidate (the
    card was edited after this answer)'
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: delegateBySig is ECDSA-only, direct delegate open. The refuter''s
    one objection (whose unbacked on a confirmed card) is resolved: whose left empty with a question, card a candidate.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "dbeaf275cda8aa5e56292ec8eb6bb8d42a1cb4fab26d13f1163f60d62a8f6b13"
related: []
---

## What happens

LongToken lets a holder delegate votes by a direct delegate call or an ECDSA-signed delegateBySig. A holder whose account takes real code loses the signed way; an EIP-7702 delegation keeps working. The path is open but dormant: the token has no supply at this block.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x4b1da507c0a6d6eca4a56265a03c7e362de17099#code) recovers the signer with ecrecover and delegates for it; the code never asks the holder's account.
- [delegate](https://etherscan.io/address/0x4b1da507c0a6d6eca4a56265a03c7e362de17099#code) delegates the caller's own votes without a signature.
- [totalSupply](https://etherscan.io/address/0x4b1da507c0a6d6eca4a56265a03c7e362de17099#readContract) is zero: no LONG has been minted, so no votes move yet.

## Reviewer notes

### Mechanism

delegateBySig (LongToken.sol, line 871) builds an EIP-712 digest and recovers the signer with ecrecover (line 907); it requires a non-zero address, the signer's nonce and an unexpired deadline, then delegates the signer's votes (line 911). delegate (lines 858-859) does the same for msg.sender with no signature. Nothing calls the holder's account: neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. totalSupply is 0 at the block; mint (line 801) is owner-only, and the owner is a contract whose long() returns this token.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for holders with code: neither isValidSignature selector is in the code, and delegateBySig has no such branch (lines 871-912).
- Ruled out: another signed function: delegateBySig is the only ecrecover in the source.
- Ruled out: a path closed for good: delegateBySig has no pause or owner guard; the supply is zero, but the owner contract, which names this token as long(), can still mint.
- Ruled out: a failure under EIP-8151 alone: the recovery is a plain ecrecover with all gas forwarded, and the dossier lists no replays or recoveries for this code.
- Ruled out: an unused address: the owner contract names this address as its token; the second address of the code family is not listed in the dossier and is not judged here.

### Questions

- Whose money is at stake (value.whose)? Nothing is held at block 26,438,999: totalSupply is 0 and the address holds no ETH, so no check shows whether users, the operator or both rely on it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
