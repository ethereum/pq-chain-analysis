---
id: yuzuilpv3-c9854f2a-signed-shortcut-lost
format: 2
title: yzSyrup holders whose accounts take real code lose permit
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
  address: '0xc9854f2af89d4d26837004d1e154bd3c3c1009b1'
  name: YuzuILPV3
  code: verified
  code_url: https://etherscan.io/address/0x577c202011dd122bcb0ad1bf4a71e01e9f999b68#code
  proxy_of: '0x577c202011dd122bcb0ad1bf4a71e01e9f999b68'
  copies: 7
  family: f00d4fd6cc48925c32f4af4fea440dff
  upgradeable: 'yes'
  admin: '0xc3e56dcbacbaa9030c2da2988652a41b8defafe6'
value:
  usd: 270
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x577c202011dd122bcb0ad1bf4a71e01e9f999b68'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x577c202011dd122bcb0ad1bf4a71e01e9f999b68'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x577c202011dd122bcb0ad1bf4a71e01e9f999b68'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x577c202011dd122bcb0ad1bf4a71e01e9f999b68'
  fn: approve(address,uint256)
  says: the implementation has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x577c202011dd122bcb0ad1bf4a71e01e9f999b68'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 49
  has: permit
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0x577c202011dd122bcb0ad1bf4a71e01e9f999b68'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x577c202011dd122bcb0ad1bf4a71e01e9f999b68'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 67
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x577c202011dd122bcb0ad1bf4a71e01e9f999b68'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  line: 149
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: symbol
  call: '0xc9854f2af89d4d26837004d1e154bd3c3c1009b1'
  fn: symbol()(string)
  is: yzSyrup
  says: this address's token symbol is yzSyrup
  for:
  - what
- id: supply-before
  call: '0xc9854f2af89d4d26837004d1e154bd3c3c1009b1'
  fn: totalSupply()(uint256)
  at: 26200000
  is: '5994699041966549212342848'
  says: the supply at block 26,200,000
  for:
  - what
- id: supply
  call: '0xc9854f2af89d4d26837004d1e154bd3c3c1009b1'
  fn: totalSupply()(uint256)
  is: '5140484016624662294867515'
  says: 'the supply differs at block 26,438,999: the token is in use here'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "reader-53"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA.recover and requires signer == owner (ERC20PermitUpgradeable.sol:66-67), no ERC-1271 path; direct approve (ERC20Upgradeable.sol:149) remains, so PQ-19 fits."
  claims: "38bc016865f43dd1ae1ab2a663bed52668f69b80d6a1bc3bdb2f576b7c15ef07"
related: []
---

## What happens

The yzSyrup token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. Its supply moved between blocks 26,200,000 and 26,438,999.

## Evidence

- [permit](https://etherscan.io/address/0x577c202011dd122bcb0ad1bf4a71e01e9f999b68#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x577c202011dd122bcb0ad1bf4a71e01e9f999b68#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (ERC20PermitUpgradeable.sol, line 49) builds its digest and recovers the signer on line 66 with OpenZeppelin ECDSA (contracts 5.1.0); the recovered address must equal the holder (line 67) before the allowance is set. approve (ERC20Upgradeable.sol, line 149) sets the caller's own allowance. Neither isValidSignature selector is in the code, so the holder's account is never asked. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the implementation's code, and permit has no such branch (lines 49-72).
- Ruled out: an unused copy: this address's supply moved between blocks 26,200,000 and 26,438,999, and its name and symbol are yzSyrup, a different deployment from the yzCash card of the same code.
- Ruled out: another signed function: the only recover call in the source tree of the token is permit's (line 66).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
