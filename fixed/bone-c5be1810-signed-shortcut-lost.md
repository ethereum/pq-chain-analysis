---
id: bone-c5be1810-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose permit and signed delegation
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
  address: '0xc5be1810491304be6cd72e642f0cd701312e8608'
  name: BONE
  code: verified
  code_url: https://etherscan.io/address/0xc5be1810491304be6cd72e642f0cd701312e8608#code
  copies: 1
  upgradeable: 'no'
  admin: '0x00f39aeb52cccd1f62f3dc4be30f00ab85597615'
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
  bytecode: '0xc5be1810491304be6cd72e642f0cd701312e8608'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - evidence-2
  - what
- id: no-1271-legacy
  bytecode: '0xc5be1810491304be6cd72e642f0cd701312e8608'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - evidence-2
  - what
- id: permit-fn
  selector: '0xc5be1810491304be6cd72e642f0cd701312e8608'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xc5be1810491304be6cd72e642f0cd701312e8608'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-3
  - justification
  - what
- id: permit-body
  source: '0xc5be1810491304be6cd72e642f0cd701312e8608'
  file: BONE.sol
  line: 4047
  has: permit
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0xc5be1810491304be6cd72e642f0cd701312e8608'
  file: BONE.sol
  line: 4062
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xc5be1810491304be6cd72e642f0cd701312e8608'
  file: BONE.sol
  line: 3749
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-3
- id: approve-sets
  source: '0xc5be1810491304be6cd72e642f0cd701312e8608'
  file: BONE.sol
  line: 3931
  has: '_allowances[owner][spender] = amount;'
  says: the token's own approve sets the caller's allowance where permit sets it
  for:
  - action
  - evidence-3
  - notes
- id: match
  source: '0xc5be1810491304be6cd72e642f0cd701312e8608'
  file: BONE.sol
  line: 4063
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: bysig-fn
  selector: '0xc5be1810491304be6cd72e642f0cd701312e8608'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - what
- id: delegate-fn
  selector: '0xc5be1810491304be6cd72e642f0cd701312e8608'
  fn: delegate(address)
  says: the code has a direct delegate
  for:
  - action
  - evidence-3
  - justification
  - what
- id: bysig-body
  source: '0xc5be1810491304be6cd72e642f0cd701312e8608'
  file: BONE.sol
  line: 4228
  has: delegateBySig
  says: delegateBySig is defined here
  for:
  - evidence-2
  - what
- id: bysig-recover
  source: '0xc5be1810491304be6cd72e642f0cd701312e8608'
  file: BONE.sol
  line: 4237
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bysig-acts
  source: '0xc5be1810491304be6cd72e642f0cd701312e8608'
  file: BONE.sol
  line: 4244
  has: _delegate(signer, delegatee);
  says: the votes delegated are the recovered signer's
  for:
  - evidence-2
  - what
- id: delegate-body
  source: '0xc5be1810491304be6cd72e642f0cd701312e8608'
  file: BONE.sol
  line: 4221
  has: delegate
  says: delegate is a direct call of the holder
  for:
  - action
  - evidence-3
- id: supply
  call: '0xc5be1810491304be6cd72e642f0cd701312e8608'
  fn: totalSupply()(uint256)
  is: 10000000000
  says: the token has a supply at this address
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
  note: "tools/verify_card.py, another model, from --prepare: the card cited ERC721.approve (BONE.sol:2825), a contract BONE does not inherit; the approve that runs is ERC20.approve (line 3749), whose _approve writes _allowances (line 3931) as permit does (li..."
  claims: "4a15b289c44dd4e14a9f8e4d109710e929f4ad37ec5f6a48472512d61244c9a1"
related: []
---

## What happens

This token lets a holder approve a spender and delegate its votes with an ECDSA signature, or with direct approve and delegate calls. A holder whose account takes real code can no longer use permit and delegateBySig; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xc5be1810491304be6cd72e642f0cd701312e8608#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [delegateBySig](https://etherscan.io/address/0xc5be1810491304be6cd72e642f0cd701312e8608#code) recovers the signer with ECDSA and delegates that signer's votes; the code never asks the signer's account.
- [approve and delegate](https://etherscan.io/address/0xc5be1810491304be6cd72e642f0cd701312e8608#code) act for the caller and take no signature.

## Reviewer notes

### Mechanism

permit (BONE.sol, line 4047) builds its digest and recovers the signer on line 4062; the recovered address must equal the holder (line 4063) before the allowance is set. approve (BONE.sol, line 3749), the token's own approve, sets the caller's allowance on line 3931, the allowance permit sets. delegateBySig (BONE.sol, line 4228) recovers the signer on line 4237 and delegates that signer's votes on line 4244. delegate (BONE.sol, line 4221) delegates the caller's own votes. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code, and the source of permit and delegateBySig has no such branch.
- Ruled out: another signed function left out of this card: no function in the source recovers a signature except permit and delegateBySig and the ECDSA library they call.
- Ruled out: an unused copy: totalSupply() at this address is 10,000,000,000 base units.
- Ruled out: Written by the shortcut recipe: the reasoning is that of the permit and delegateBySig cards authors wrote and refuters checked; the source lines, the symbol and the supply were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-08: second reading: approve now cites the function that runs at this address, not another body of it in the source.
