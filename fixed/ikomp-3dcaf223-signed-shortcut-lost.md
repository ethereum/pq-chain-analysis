---
id: ikomp-3dcaf223-signed-shortcut-lost
format: 2
title: IKOMP holders whose accounts take real code lose delegation by signature
status: candidate
severity: INFORMATIONAL
justification: Holders would lose only the signed shortcut; delegate does the same. No tokens exist yet.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3dcaf223844e2620382c69f401f58d4b7d03b407'
  name: IKOMP
  code: verified
  code_url: https://etherscan.io/address/0x3dcaf223844e2620382c69f401f58d4b7d03b407#code
  copies: 5
  family: 403e45766570c591fa36e12fd038a1df
  upgradeable: 'no'
  admin: '0x970b60dba33f73799ed8fb204a039b24f4a78af5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts will take real code to delegate by calling delegate, not by signature.
evidence_level: source
checks:
- id: sig-recover
  source: '0x3dcaf223844e2620382c69f401f58d4b7d03b407'
  file: IKOMP.sol
  line: 1066
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with ecrecover only
  for:
  - evidence-1
  - what
- id: sig-zero
  source: '0x3dcaf223844e2620382c69f401f58d4b7d03b407'
  file: IKOMP.sol
  line: 1067
  has: require(signatory != address(0)
  says: a recovery that returns nothing (zero) reverts
  for:
  - evidence-1
  - what
- id: sig-delegate
  source: '0x3dcaf223844e2620382c69f401f58d4b7d03b407'
  file: IKOMP.sol
  line: 1070
  has: return _delegate(signatory, delegatee);
  says: a valid signature delegates the signer's votes
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x3dcaf223844e2620382c69f401f58d4b7d03b407'
  file: IKOMP.sol
  lines:
  - 1017
  - 1018
  has: return _delegate(msg.sender, delegatee);
  says: delegate() does the same act for the caller with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: own-balance
  source: '0x3dcaf223844e2620382c69f401f58d4b7d03b407'
  file: IKOMP.sol
  line: 1136
  has: uint256 delegatorBalance = balanceOf(delegator);
  says: the votes moved are the delegator's own token balance
  for:
  - evidence-1
  - evidence-2
- id: supply
  call: '0x3dcaf223844e2620382c69f401f58d4b7d03b407'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no IKOMP exists at the block, so no holder has votes to delegate
  for:
  - justification
  - what
- id: owner
  call: '0x3dcaf223844e2620382c69f401f58d4b7d03b407'
  fn: owner()(address)
  args: []
  is: '0x970b60dba33f73799ed8fb204a039b24f4a78af5'
  says: the owner at the block, the only account that can mint
  for:
  - what
- id: f-owner-code
  code: '0x970b60dba33f73799ed8fb204a039b24f4a78af5'
  is: empty
  says: the owner is an account without code, presumed live
  for:
  - what
- id: mint
  source: '0x3dcaf223844e2620382c69f401f58d4b7d03b407'
  file: IKOMP.sol
  line: 960
  has: function mint(address _to, uint256 _amount) public onlyOwner {
  says: the owner can mint new tokens at any time
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3dcaf223, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-82, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: IKOMP: delegateBySig recovers with ecrecover only, beside delegate for the caller; no supply
    at the block, and the owner, an account without code, can mint, so it is dormant. Re-rated from LOW to INFORMATIONAL
    (PQ-19), a migration notice. The refuter agreed; no correction by the reader.'
- who: "reader-82"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig uses ecrecover only and rejects zero (sig-recover, sig-zero); delegate acts for the caller (direct); dormant at supply 0, code-less owner can mint (supply, f-owner-code)"
  claims: "fb0c2463702ada1bd539c38205693d34bcd777deee8becab19ebff65c0bc76e4"
related: []
---

## What happens

IKOMP lets a holder delegate its votes by calling delegate or by a signature submitted to delegateBySig. No tokens exist at the block; its owner, an account without code, can mint some. A holder whose account takes real code then loses only the signed way; an EIP-7702 delegation keeps working.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x3dcaf223844e2620382c69f401f58d4b7d03b407#code) recovers the signer with ecrecover, rejects a zero result and delegates that signer's votes.
- [delegate](https://etherscan.io/address/0x3dcaf223844e2620382c69f401f58d4b7d03b407#code) delegates the caller's own votes and takes no signature.

## Reviewer notes

### Mechanism

delegateBySig (lines 1030-1071) builds an EIP-712 digest over the delegatee, nonce and expiry, recovers the signer with ecrecover (line 1066), requires a non-zero result (1067), consumes the signer's nonce (1068), checks the expiry (1069) and calls _delegate(signatory, delegatee) (1070). _delegate (1132-1142) moves the delegator's own balance of votes to the new delegate. delegate(address) (1017-1018) does the same for msg.sender with no signature. Under EIP-8151 a signer with real code recovers nothing, so line 1067 reverts; the direct call stays open. Guards on the signed path are only the nonce, the expiry and the non-zero signer: no pause, flag or cap. State at block 26,438,999: totalSupply is 0, so no holder has votes to delegate; the token is dormant. owner() is 0x970b...8af5, an account with no code, presumed live; mint (line 960, onlyOwner) lets it create tokens and reopen the use of delegation at any time.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: the source has no isValidSignature.
- Ruled out: a gas amount fixed in the code: Solidity 0.6.12 ecrecover forwards all gas, and the scan found no constant.
- Ruled out: a failing real transaction: the dossier lists no replay and no recovery in the trace window.

### Questions

- Whose money would delegation concern if the owner mints IKOMP later? The supply is 0 at the block, so no holder can be named.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
