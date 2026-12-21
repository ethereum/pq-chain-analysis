---
id: s0taprotocol-2045e54a-signed-shortcut-lost
format: 2
title: s0tA holders whose accounts take real code lose permit and signed delegation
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
  address: '0x2045e54a5554b1bc379b4dd94754d2abc67d9a7c'
  name: S0taProtocol
  code: verified
  code_url: https://etherscan.io/address/0x2045e54a5554b1bc379b4dd94754d2abc67d9a7c#code
  copies: 2
  family: e80f1e965b5ebe9413ce6a9d077f4913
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
  bytecode: '0x2045e54a5554b1bc379b4dd94754d2abc67d9a7c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - evidence-2
  - what
- id: no-1271-legacy
  bytecode: '0x2045e54a5554b1bc379b4dd94754d2abc67d9a7c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - evidence-2
  - what
- id: permit-fn
  selector: '0x2045e54a5554b1bc379b4dd94754d2abc67d9a7c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x2045e54a5554b1bc379b4dd94754d2abc67d9a7c'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-3
  - justification
  - what
- id: permit-body
  source: '0x2045e54a5554b1bc379b4dd94754d2abc67d9a7c'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 42
  has: permit
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x2045e54a5554b1bc379b4dd94754d2abc67d9a7c'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x2045e54a5554b1bc379b4dd94754d2abc67d9a7c'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  line: 120
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-3
- id: match
  source: '0x2045e54a5554b1bc379b4dd94754d2abc67d9a7c'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 60
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: bysig-fn
  selector: '0x2045e54a5554b1bc379b4dd94754d2abc67d9a7c'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - what
- id: delegate-fn
  selector: '0x2045e54a5554b1bc379b4dd94754d2abc67d9a7c'
  fn: delegate(address)
  says: the code has a direct delegate
  for:
  - action
  - evidence-3
  - justification
  - what
- id: bysig-body
  source: '0x2045e54a5554b1bc379b4dd94754d2abc67d9a7c'
  file: lib/openzeppelin-contracts/contracts/governance/utils/Votes.sol
  line: 144
  has: delegateBySig
  says: delegateBySig is defined here
  for:
  - evidence-2
  - what
- id: bysig-recover
  source: '0x2045e54a5554b1bc379b4dd94754d2abc67d9a7c'
  file: lib/openzeppelin-contracts/contracts/governance/utils/Votes.sol
  line: 155
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bysig-acts
  source: '0x2045e54a5554b1bc379b4dd94754d2abc67d9a7c'
  file: lib/openzeppelin-contracts/contracts/governance/utils/Votes.sol
  line: 162
  has: _delegate(signer, delegatee);
  says: the votes delegated are the recovered signer's
  for:
  - evidence-2
  - what
- id: delegate-body
  source: '0x2045e54a5554b1bc379b4dd94754d2abc67d9a7c'
  file: lib/openzeppelin-contracts/contracts/governance/utils/Votes.sol
  line: 136
  has: delegate
  says: delegate is a direct call of the holder
  for:
  - action
  - evidence-3
- id: supply
  call: '0x2045e54a5554b1bc379b4dd94754d2abc67d9a7c'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000
  says: the token has a supply at this address
  for:
  - what
- id: symbol
  call: '0x2045e54a5554b1bc379b4dd94754d2abc67d9a7c'
  fn: symbol()(string)
  is: s0tA
  says: the token's symbol is s0tA
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "reader-14"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: The node and source checks settle it: permit and delegateBySig use ECDSA only, with no 1271 selector, and approve and delegate remain as direct calls. No other card exists for this address."
  claims: "322462c7c0ab3efcb61448b5e6c686736f09b6be0ce92f6e18b4bbb12cf3b936"
related: []
---

## What happens

The s0tA token lets a holder approve a spender and delegate its votes with an ECDSA signature, or with direct approve and delegate calls. A holder whose account takes real code can no longer use permit and delegateBySig; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x2045e54a5554b1bc379b4dd94754d2abc67d9a7c#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [delegateBySig](https://etherscan.io/address/0x2045e54a5554b1bc379b4dd94754d2abc67d9a7c#code) recovers the signer with ECDSA and delegates that signer's votes; the code never asks the signer's account.
- [approve and delegate](https://etherscan.io/address/0x2045e54a5554b1bc379b4dd94754d2abc67d9a7c#code) act for the caller and take no signature.

## Reviewer notes

### Mechanism

permit (lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol, line 42) builds its digest and recovers the signer on line 59; the recovered address must equal the holder (line 60) before the allowance is set. approve (lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol, line 120) sets the caller's own allowance. delegateBySig (lib/openzeppelin-contracts/contracts/governance/utils/Votes.sol, line 144) recovers the signer on line 155 and delegates that signer's votes on line 162. delegate (lib/openzeppelin-contracts/contracts/governance/utils/Votes.sol, line 136) delegates the caller's own votes. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code, and the source of permit and delegateBySig has no such branch.
- Ruled out: another signed function left out of this card: no function in the source recovers a signature except permit and delegateBySig and the ECDSA library they call.
- Ruled out: an unused copy: totalSupply() at this address is 1,000,000,000,000,000,000,000,000,000 base units.
- Ruled out: Written by the shortcut recipe: the reasoning is that of the permit and delegateBySig cards authors wrote and refuters checked; the source lines, the symbol and the supply were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
