---
id: mixtoken-c810af1c-signed-shortcut-lost
format: 2
title: MIX holders whose accounts take real code lose delegation by signature
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way to delegate, and only by moving to real code; delegate still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc810af1caeda97825db4b7d85b7ab35ab107194e'
  name: MixToken
  code: verified
  code_url: https://etherscan.io/address/0xc810af1caeda97825db4b7d85b7ab35ab107194e#code
  copies: 2
  family: 15cc9867e690f3ded61db020ad51594b
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that delegateBySig stops once their account takes real code; a direct delegate call keeps working.
evidence_level: source
checks:
- id: recover
  source: '0xc810af1caeda97825db4b7d85b7ab35ab107194e'
  file: MixToken.sol
  line: 695
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match-signer
  source: '0xc810af1caeda97825db4b7d85b7ab35ab107194e'
  file: MixToken.sol
  lines:
  - 696
  - 699
  has: return _delegate(signatory, delegatee);
  says: the recovered address is the one whose votes are delegated, after the nonce and expiry checks
  for:
  - evidence-1
  - justification
  - what
- id: sig-fn
  source: '0xc810af1caeda97825db4b7d85b7ab35ab107194e'
  file: MixToken.sol
  line: 659
  has: function delegateBySig(
  says: delegateBySig is the signed entry; no modifier precedes its body
  for:
  - what
- id: delegate-body
  source: '0xc810af1caeda97825db4b7d85b7ab35ab107194e'
  file: MixToken.sol
  lines:
  - 646
  - 648
  has: return _delegate(msg.sender, delegatee);
  says: delegate delegates the caller's own votes without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-fn
  selector: '0xc810af1caeda97825db4b7d85b7ab35ab107194e'
  fn: delegate(address)
  says: the deployed code has the direct delegate function
  for:
  - evidence-2
  - justification
- id: no-1271
  bytecode: '0xc810af1caeda97825db4b7d85b7ab35ab107194e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc810af1caeda97825db4b7d85b7ab35ab107194e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: symbol
  call: '0xc810af1caeda97825db4b7d85b7ab35ab107194e'
  fn: symbol()(string)
  is: MIX
  says: the token's symbol is MIX
  for:
  - what
- id: supply
  call: '0xc810af1caeda97825db4b7d85b7ab35ab107194e'
  fn: totalSupply()(uint256)
  is: '0'
  says: no MIX exists at the block
  for:
  - what
- id: gov
  call: '0xc810af1caeda97825db4b7d85b7ab35ab107194e'
  fn: governance()(address)
  is: '0x20a468D30302C50a046d1A74191DD33689816309'
  says: the governance account at the block
  for:
  - what
- id: gov-code
  code: '0x20a468d30302c50a046d1a74191dd33689816309'
  is: empty
  says: the governance account has no code
  for:
  - notes
- id: gov-nonce
  nonce: '0x20a468d30302c50a046d1a74191dd33689816309'
  is: 19
  says: the governance account has sent 19 transactions
  for:
  - what
- id: set-minter
  source: '0xc810af1caeda97825db4b7d85b7ab35ab107194e'
  file: MixToken.sol
  lines:
  - 581
  - 584
  has: isMinter[_minter] = _status;
  says: governance can name a minter
  for:
  - what
- id: mint
  source: '0xc810af1caeda97825db4b7d85b7ab35ab107194e'
  file: MixToken.sol
  lines:
  - 587
  - 592
  has: _mint(_to, _amount);
  says: a minter can mint MIX
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-c810af1c, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-155, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Author and refuter agree: ECDSA-only signed path beside a direct call, a migration notice, INFORMATIONAL
    (was LOW).'
- who: "reader-155"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "72d26e93579571959b76df012af746aa580ccd8af86fc53fcd64a6846a27ccd4"
related: []
---

## What happens

MIX lets a holder delegate its votes by an ECDSA-signed message or by a direct delegate call. A holder whose account takes real code loses the signed way; an EIP-7702 delegation keeps working. The supply is zero, but its governance account can still add a minter.

## Evidence

- [delegateBySig](https://etherscan.io/address/0xc810af1caeda97825db4b7d85b7ab35ab107194e#code) recovers the signer with ecrecover and delegates that signer's votes; it never asks the account.
- [delegate](https://etherscan.io/address/0xc810af1caeda97825db4b7d85b7ab35ab107194e#code) delegates the caller's own votes without a signature.

## Reviewer notes

### Mechanism

delegateBySig (MixToken.sol, lines 659-700) builds an EIP-712 digest, recovers the signatory with ecrecover (line 695), requires it to be non-zero, its nonce to match and the expiry not passed, then calls _delegate for the recovered address (line 699). No guard (pause, role, flag) stands before the recovery. delegate (lines 646-648) calls _delegate for msg.sender with no signature. Under EIP-8151 ecrecover returns nothing for an account with real code, so such a holder's signatures are refused; a delegated EIP-7702 account still recovers. totalSupply is 0 at the block; governance (an account without code, nonce 19) can name a minter with setMinter (lines 581-584), and a minter can mint (lines 587-592), so the path can carry votes again.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the runtime code, and delegateBySig has no such branch.
- Ruled out: another signed function: ecrecover appears once in the source (line 695), in delegateBySig.
- Ruled out: the path closed for good: the supply is zero, but the governance account has no code and has sent 19 transactions, and setMinter lets it add a minter.
- Ruled out: a gas fault: ecrecover is called through Solidity with all remaining gas, no fixed amount.
- Ruled out: the other address that runs this code: not read here; this card is about this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
