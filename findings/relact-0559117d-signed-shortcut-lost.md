---
id: relact-0559117d-signed-shortcut-lost
format: 2
title: RELACT holders whose accounts take real code lose signed vote delegation
status: confirmed
severity: INFORMATIONAL
justification: Breaks only for a holder that moves its account to real code, and that holder can still delegate
  by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0559117dd429a13532c91cc84cda6e8b27eb8d5a'
  name: RELACT
  code: verified
  code_url: https://etherscan.io/address/0x0559117dd429a13532c91cc84cda6e8b27eb8d5a#code
  copies: 2
  family: bd2b6c3703d1d04a7f0e961dba231a70
  upgradeable: 'no'
  admin: '0xd15d017c7a86e9bf2f34e1c6ea1e9e95661b9e1b'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to delegate by a direct delegate() call once their accounts take real code; signed delegation
  stops working for them.
evidence_level: source
checks:
- id: name
  source: '0x0559117dd429a13532c91cc84cda6e8b27eb8d5a'
  file: RELACT.sol
  line: 498
  has: string private _name = "RELACT";
  says: the token's name is RELACT
  for:
  - what
- id: contract-decl
  source: '0x0559117dd429a13532c91cc84cda6e8b27eb8d5a'
  file: RELACT.sol
  line: 488
  has: contract RELACT is Context, IERC20, Ownable {
  says: the contract inherits no pause module
  for:
  - evidence-2
  - what
- id: direct
  source: '0x0559117dd429a13532c91cc84cda6e8b27eb8d5a'
  file: RELACT.sol
  line: 807
  has: function delegate(address delegatee) external {
  says: delegate is a public function with no modifier
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-self
  source: '0x0559117dd429a13532c91cc84cda6e8b27eb8d5a'
  file: RELACT.sol
  line: 808
  has: return _delegate(msg.sender, delegatee);
  says: delegate moves the caller's own votes, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bysig
  source: '0x0559117dd429a13532c91cc84cda6e8b27eb8d5a'
  file: RELACT.sol
  line: 820
  has: function delegateBySig(
  says: delegateBySig is the signed way to delegate
  for:
  - what
- id: bysig-ext
  source: '0x0559117dd429a13532c91cc84cda6e8b27eb8d5a'
  file: RELACT.sol
  lines:
  - 827
  - 829
  has: external
  says: delegateBySig is external with no modifier
  for:
  - what
- id: recover
  source: '0x0559117dd429a13532c91cc84cda6e8b27eb8d5a'
  file: RELACT.sol
  line: 856
  has: address signatory = ecrecover(digest, v, r, s);
  says: the signer is recovered with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: zero-guard
  source: '0x0559117dd429a13532c91cc84cda6e8b27eb8d5a'
  file: RELACT.sol
  line: 857
  has: 'require(signatory != address(0), "RELACT::delegateBySig: invalid signature");'
  says: an empty recovery reverts the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: guards
  source: '0x0559117dd429a13532c91cc84cda6e8b27eb8d5a'
  file: RELACT.sol
  lines:
  - 856
  - 860
  has: 'require(now <= expiry, "RELACT::delegateBySig: signature expired");'
  says: the signed path checks only the signer, its nonce and the deadline
  for:
  - what
- id: bysig-acts
  source: '0x0559117dd429a13532c91cc84cda6e8b27eb8d5a'
  file: RELACT.sol
  line: 860
  has: return _delegate(signatory, delegatee);
  says: a valid signature delegates the signer's votes
  for:
  - evidence-1
  - what
- id: bysig-sel
  selector: '0x0559117dd429a13532c91cc84cda6e8b27eb8d5a'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has delegateBySig
  for:
  - what
- id: delegate-sel
  selector: '0x0559117dd429a13532c91cc84cda6e8b27eb8d5a'
  fn: delegate(address)
  says: the deployed code has delegate
  for:
  - what
- id: no-1271
  selector: '0x0559117dd429a13532c91cc84cda6e8b27eb8d5a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an account through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0559117dd429a13532c91cc84cda6e8b27eb8d5a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy ERC-1271 selector either
  for:
  - evidence-1
  - what
- id: code
  code: '0x0559117dd429a13532c91cc84cda6e8b27eb8d5a'
  is: contract
  says: the address holds contract code at the block
  for:
  - what
- id: supply
  call: '0x0559117dd429a13532c91cc84cda6e8b27eb8d5a'
  fn: totalSupply()(uint256)
  args: []
  is: '50000000000000000000000'
  says: 50,000 tokens have been minted at this address, so it is set up and in use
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
- who: r-0559117d, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-116, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RELACT (50,000 supply): delegateBySig recovers with ecrecover only, delegate the direct twin,
    live. PQ-19 migration notice, INFORMATIONAL (was LOW), impact liveness. Refuter agreed; no corrections.'
- who: "reader-116"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig recovers with ecrecover (856-860), delegate direct (807-809); no modifier; supply 50,000 read"
  claims: "daa1af5857652b7cc35bf24200962a0970d1679ffaba7710efbdfc2a6aba8330"
related: []
---

## What happens

This RELACT token (50,000 minted) lets a holder delegate its votes by a direct call or by an ECDSA-signed message anyone can submit. A holder whose account takes real code loses the signed way; the direct call stays, and an EIP-7702 delegation keeps signing. No pause or switch guards either path.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x0559117dd429a13532c91cc84cda6e8b27eb8d5a#code) recovers the signer with ecrecover, rejects an empty result and never asks the account itself.
- [delegate](https://etherscan.io/address/0x0559117dd429a13532c91cc84cda6e8b27eb8d5a#code) does the same act for the caller, with no signature and no pause.

## Reviewer notes

### Mechanism

delegateBySig (RELACT.sol, lines 820-861) builds an EIP-712 digest over the name, chain id and this address, recovers the signer with the ecrecover precompile (line 856), requires a non-zero result (857), the signer's next nonce (858) and an unexpired deadline (859), then calls _delegate(signatory, delegatee) (860), which moves the signer's vote weight. Under EIP-8151 a signer whose account holds real code recovers to nothing and line 857 reverts. delegate (807-809) calls _delegate(msg.sender, delegatee) with no signature. Neither function has a modifier, and the contract inherits only Context, IERC20 and Ownable (line 488), so no pause or switch guards either path.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with real code: delegateBySig calls ecrecover directly and the runtime code has neither ERC-1271 selector.
- Ruled out: a guard that could make the signed path dormant: the only checks are the non-zero signer, the signer's own nonce and the deadline (lines 856-859), all chosen by the signer.
- Ruled out: a rated issue: the precompile is called with all gas by Solidity's ecrecover, and nobody else holds a signature this contract checks later.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
