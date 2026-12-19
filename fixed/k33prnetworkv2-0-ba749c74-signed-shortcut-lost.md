---
id: k33prnetworkv2-0-ba749c74-signed-shortcut-lost
format: 2
title: K33PR holders whose accounts take real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xba749c748078a7a58a402d2f012b534de3bfb9b8'
  name: K33prNetworkV2_0
  code: verified
  code_url: https://etherscan.io/address/0xba749c748078a7a58a402d2f012b534de3bfb9b8#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit and delegateBySig stop once their account takes real code; a direct approve and
  delegate call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xba749c748078a7a58a402d2f012b534de3bfb9b8'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - evidence-2
  - what
- id: no-1271-legacy
  bytecode: '0xba749c748078a7a58a402d2f012b534de3bfb9b8'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - evidence-2
  - what
- id: permit-fn
  selector: '0xba749c748078a7a58a402d2f012b534de3bfb9b8'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xba749c748078a7a58a402d2f012b534de3bfb9b8'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-3
  - justification
  - what
- id: permit-body
  source: '0xba749c748078a7a58a402d2f012b534de3bfb9b8'
  file: K33prNetworkV2_0.sol
  line: 1377
  has: permit
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0xba749c748078a7a58a402d2f012b534de3bfb9b8'
  file: K33prNetworkV2_0.sol
  line: 1380
  has: address signatory = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xba749c748078a7a58a402d2f012b534de3bfb9b8'
  file: K33prNetworkV2_0.sol
  line: 1360
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-3
- id: match
  source: '0xba749c748078a7a58a402d2f012b534de3bfb9b8'
  file: K33prNetworkV2_0.sol
  line: 1382
  has: 'require(signatory == owner, "permit: unauthorized");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: bysig-fn
  selector: '0xba749c748078a7a58a402d2f012b534de3bfb9b8'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - what
- id: delegate-fn
  selector: '0xba749c748078a7a58a402d2f012b534de3bfb9b8'
  fn: delegate(address)
  says: the code has a direct delegate
  for:
  - action
  - evidence-3
  - justification
  - what
- id: bysig-body
  source: '0xba749c748078a7a58a402d2f012b534de3bfb9b8'
  file: K33prNetworkV2_0.sol
  line: 609
  has: delegateBySig
  says: delegateBySig is defined here
  for:
  - evidence-2
  - what
- id: bysig-recover
  source: '0xba749c748078a7a58a402d2f012b534de3bfb9b8'
  file: K33prNetworkV2_0.sol
  line: 612
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bysig-acts
  source: '0xba749c748078a7a58a402d2f012b534de3bfb9b8'
  file: K33prNetworkV2_0.sol
  line: 616
  has: _delegate(signatory, delegatee);
  says: the votes delegated are the recovered signer's
  for:
  - evidence-2
  - what
- id: delegate-body
  source: '0xba749c748078a7a58a402d2f012b534de3bfb9b8'
  file: K33prNetworkV2_0.sol
  line: 596
  has: delegate
  says: delegate is a direct call of the holder
  for:
  - action
  - evidence-3
- id: supply
  call: '0xba749c748078a7a58a402d2f012b534de3bfb9b8'
  fn: totalSupply()(uint256)
  is: 400000000000000000000000
  says: the token has a supply at this address
  for:
  - what
- id: symbol
  call: '0xba749c748078a7a58a402d2f012b534de3bfb9b8'
  fn: symbol()(string)
  is: K33PR
  says: the token's symbol is K33PR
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
- who: "reader-13"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: permit (lines 1380-1382) and delegateBySig (612-616) use only ecrecover and have no 1271 path; approve (1360) and delegate (596) still work for the caller."
  claims: "30622641d58c248b65fbfb5763a36f9654941d07674ca275ec1ddfc1d275d6a9"
related: []
---

## What happens

The K33PR token lets a holder approve a spender and delegate its votes with an ECDSA signature, or with direct approve and delegate calls. A holder whose account takes real code can no longer use permit and delegateBySig; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xba749c748078a7a58a402d2f012b534de3bfb9b8#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [delegateBySig](https://etherscan.io/address/0xba749c748078a7a58a402d2f012b534de3bfb9b8#code) recovers the signer with ECDSA and delegates that signer's votes; the code never asks the signer's account.
- [approve and delegate](https://etherscan.io/address/0xba749c748078a7a58a402d2f012b534de3bfb9b8#code) act for the caller and take no signature.

## Reviewer notes

### Mechanism

permit (K33prNetworkV2_0.sol, line 1377) builds its digest and recovers the signer on line 1380; the recovered address must equal the holder (line 1382) before the allowance is set. approve (K33prNetworkV2_0.sol, line 1360) sets the caller's own allowance. delegateBySig (K33prNetworkV2_0.sol, line 609) recovers the signer on line 612 and delegates that signer's votes on line 616. delegate (K33prNetworkV2_0.sol, line 596) delegates the caller's own votes. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code, and the source of permit and delegateBySig has no such branch.
- Ruled out: another signed function left out of this card: no function in the source recovers a signature except permit and delegateBySig and the ECDSA library they call.
- Ruled out: an unused copy: totalSupply() at this address is 400,000,000,000,000,000,000,000 base units.
- Ruled out: Written by the shortcut recipe: the reasoning is that of the permit and delegateBySig cards authors wrote and refuters checked; the source lines, the symbol and the supply were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
