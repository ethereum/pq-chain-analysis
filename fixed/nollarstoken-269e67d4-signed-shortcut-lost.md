---
id: nollarstoken-269e67d4-signed-shortcut-lost
format: 2
title: NOLA holders whose accounts take real code lose permit and signed delegation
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
  address: '0x269e67d4bca85d71240355065b05d9fd1bf3217b'
  name: NollarsToken
  code: verified
  code_url: https://etherscan.io/address/0x269e67d4bca85d71240355065b05d9fd1bf3217b#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc763dc0accb2007477e05e60758d9d0b148930c3'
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
  bytecode: '0x269e67d4bca85d71240355065b05d9fd1bf3217b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - evidence-2
  - what
- id: no-1271-legacy
  bytecode: '0x269e67d4bca85d71240355065b05d9fd1bf3217b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - evidence-2
  - what
- id: permit-fn
  selector: '0x269e67d4bca85d71240355065b05d9fd1bf3217b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x269e67d4bca85d71240355065b05d9fd1bf3217b'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-3
  - justification
  - what
- id: permit-body
  source: '0x269e67d4bca85d71240355065b05d9fd1bf3217b'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 49
  has: permit
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x269e67d4bca85d71240355065b05d9fd1bf3217b'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x269e67d4bca85d71240355065b05d9fd1bf3217b'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  line: 136
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-3
- id: match
  source: '0x269e67d4bca85d71240355065b05d9fd1bf3217b'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 65
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: bysig-fn
  selector: '0x269e67d4bca85d71240355065b05d9fd1bf3217b'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - what
- id: delegate-fn
  selector: '0x269e67d4bca85d71240355065b05d9fd1bf3217b'
  fn: delegate(address)
  says: the code has a direct delegate
  for:
  - action
  - evidence-3
  - justification
  - what
- id: bysig-body
  source: '0x269e67d4bca85d71240355065b05d9fd1bf3217b'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  line: 146
  has: delegateBySig
  says: delegateBySig is defined here
  for:
  - evidence-2
  - what
- id: bysig-recover
  source: '0x269e67d4bca85d71240355065b05d9fd1bf3217b'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  line: 155
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bysig-acts
  source: '0x269e67d4bca85d71240355065b05d9fd1bf3217b'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  line: 162
  has: _delegate(signer, delegatee);
  says: the votes delegated are the recovered signer's
  for:
  - evidence-2
  - what
- id: delegate-body
  source: '0x269e67d4bca85d71240355065b05d9fd1bf3217b'
  file: contracts/NollarsToken.sol
  line: 187
  has: delegate
  says: delegate is a direct call of the holder
  for:
  - action
  - evidence-3
- id: delegate-sets
  source: '0x269e67d4bca85d71240355065b05d9fd1bf3217b'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  line: 214
  has: '_delegates[delegator] = delegatee;'
  says: the token's own delegate sets the caller's delegate where delegateBySig sets it
  for:
  - action
  - evidence-3
  - notes
- id: supply
  call: '0x269e67d4bca85d71240355065b05d9fd1bf3217b'
  fn: totalSupply()(uint256)
  is: 15000000000000000000000000
  says: the token has a supply at this address
  for:
  - what
- id: symbol
  call: '0x269e67d4bca85d71240355065b05d9fd1bf3217b'
  fn: symbol()(string)
  is: NOLA
  says: the token's symbol is NOLA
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
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: NollarsToken.delegate (contracts/NollarsToken.sol:187) only adds a wrong-chain event, then super.delegate reaches _delegate, which writes _delegates (ERC20Votes.sol:214) as delegateBySig does. dele..."
  claims: "b65993ead9d592501468640abfec5c723e62bb20ace22bbec2ffcfdff594cbb7"
related: []
---

## What happens

The NOLA token lets a holder approve a spender and delegate its votes with an ECDSA signature, or with direct approve and delegate calls. A holder whose account takes real code can no longer use permit and delegateBySig; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x269e67d4bca85d71240355065b05d9fd1bf3217b#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [delegateBySig](https://etherscan.io/address/0x269e67d4bca85d71240355065b05d9fd1bf3217b#code) recovers the signer with ECDSA and delegates that signer's votes; the code never asks the signer's account.
- [approve and delegate](https://etherscan.io/address/0x269e67d4bca85d71240355065b05d9fd1bf3217b#code) act for the caller and take no signature.

## Reviewer notes

### Mechanism

permit (@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol, line 49) builds its digest and recovers the signer on line 64; the recovered address must equal the holder (line 65) before the allowance is set. approve (@openzeppelin/contracts/token/ERC20/ERC20.sol, line 136) sets the caller's own allowance. delegateBySig (@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol, line 146) recovers the signer on line 155 and delegates that signer's votes on line 162. delegate (contracts/NollarsToken.sol, line 187), the token's own delegate, sets the caller's delegate on line 214 of @openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol, the delegate delegateBySig sets. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code, and the source of permit and delegateBySig has no such branch.
- Ruled out: another signed function left out of this card: no function in the source recovers a signature except permit and delegateBySig and the ECDSA library they call.
- Ruled out: an unused copy: totalSupply() at this address is 15,000,000,000,000,000,000,000,000 base units.
- Ruled out: Written by the shortcut recipe: the reasoning is that of the permit and delegateBySig cards authors wrote and refuters checked; the source lines, the symbol and the supply were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-08: second reading: delegate now cites the function that runs at this address, not another body of it in the source.
