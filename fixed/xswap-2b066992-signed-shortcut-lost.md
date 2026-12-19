---
id: xswap-2b066992-signed-shortcut-lost
format: 2
title: XSwap holders whose accounts take real code lose delegation by signature
status: confirmed
severity: INFORMATIONAL
justification: Only a signed shortcut is lost; a holder can still delegate its votes by calling delegate itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2b06699232d3166c5e5e9eaa50d0f84e6401ad19'
  name: XSwap
  code: verified
  code_url: https://etherscan.io/address/0x2b06699232d3166c5e5e9eaa50d0f84e6401ad19#code
  copies: 3
  family: 74b3b468559ea7e5b0645e1bccff198a
  upgradeable: 'no'
  admin: '0xc67e125abe01204964a49d6edbc6596fca8ad51e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to delegate by calling delegate from their own account once it has real code.
evidence_level: source
checks:
- id: sig
  source: '0x2b06699232d3166c5e5e9eaa50d0f84e6401ad19'
  file: XSwap.sol
  lines:
  - 908
  - 912
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with ecrecover and delegates for it
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x2b06699232d3166c5e5e9eaa50d0f84e6401ad19'
  file: XSwap.sol
  lines:
  - 859
  - 861
  has: return _delegate(msg.sender, delegatee);
  says: delegate lets the holder delegate by a direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x2b06699232d3166c5e5e9eaa50d0f84e6401ad19'
  file: XSwap.sol
  line: 802
  has: function mint(address _to, uint256 _amount) public onlyOwner
  says: the owner can mint tokens
  for:
  - what
- id: supply
  call: '0x2b06699232d3166c5e5e9eaa50d0f84e6401ad19'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens exist at the block
  for:
  - what
- id: owner
  call: '0x2b06699232d3166c5e5e9eaa50d0f84e6401ad19'
  fn: owner()(address)
  is: '0xc67e125abe01204964a49d6edbc6596fca8ad51e'
  says: the owner is set
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2b066992-sign, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-43, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: delegateBySig (lines 872-913) builds the EIP-712 digest, recovers the signatory with ecrecover,
    checks nonce and expiry, and calls _delegate(signatory, delegatee). delegate (lines 859-861) calls _delegate(msg.sender,
    delegatee) with no signature. mint (line 802) is onlyOwner; the owner at the block is an account with an EIP-7702
    delegation. INFORMATIONAL PQ-19 (was LOW), as the author found and the refuter agrees.'
- who: "reader-43"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source checks pass: delegateBySig uses bare ecrecover with no ERC-1271 path, and delegate(msg.sender) stays open, so PQ-19 INFORMATIONAL fits."
  claims: "977982fb673508f23cbc387f4901aa9fadc7c95eeb3f1c45546c67d0ba922bd7"
related: []
---

## What happens

XSwap is a voting token that lets a holder delegate its votes with an ECDSA signature or by calling delegate directly. A holder whose account takes real code can no longer delegate by signature; an EIP-7702 delegation keeps working. No XSwap tokens exist at the block, and the owner can mint more.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x2b06699232d3166c5e5e9eaa50d0f84e6401ad19#code) recovers the signer with ecrecover and delegates its votes; [delegate](https://etherscan.io/address/0x2b06699232d3166c5e5e9eaa50d0f84e6401ad19#code) does the same for the caller.

## Reviewer notes

### Mechanism

delegateBySig (lines 872-913) builds the EIP-712 digest, recovers the signatory with ecrecover, checks nonce and expiry, and calls _delegate(signatory, delegatee). delegate (lines 859-861) calls _delegate(msg.sender, delegatee) with no signature. mint (line 802) is onlyOwner; the owner at the block is an account with an EIP-7702 delegation.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path: delegateBySig has none (lines 908-912).
- Ruled out: a fixed gas amount: ecrecover is the Solidity builtin, which forwards all gas.
- Ruled out: a closed path: the total supply is zero, but the owner can mint (line 802).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
