---
id: zortraxtoken-a5254c74-signed-shortcut-lost
format: 2
title: ZRXT holders whose accounts take real code lose permit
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
  address: '0xa5254c74ae79630987a34aedb8caa975cff88043'
  name: ZortraxToken
  code: verified
  code_url: https://etherscan.io/address/0xa5254c74ae79630987a34aedb8caa975cff88043#code
  copies: 1
  admin: '0x9ab11950de5f2603a7ced675197382feda91aeaf'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xa5254c74ae79630987a34aedb8caa975cff88043'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa5254c74ae79630987a34aedb8caa975cff88043'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xa5254c74ae79630987a34aedb8caa975cff88043'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xa5254c74ae79630987a34aedb8caa975cff88043'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0xa5254c74ae79630987a34aedb8caa975cff88043'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 44
  has: permit
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0xa5254c74ae79630987a34aedb8caa975cff88043'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xa5254c74ae79630987a34aedb8caa975cff88043'
  file: contracts/ZortraxToken.sol
  line: 639
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: approve-sets
  source: '0xa5254c74ae79630987a34aedb8caa975cff88043'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  line: 287
  has: '_allowances[owner][spender] = value;'
  says: the token's own approve sets the caller's allowance where permit sets it
  for:
  - action
  - evidence-2
  - notes
- id: match
  source: '0xa5254c74ae79630987a34aedb8caa975cff88043'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 62
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0xa5254c74ae79630987a34aedb8caa975cff88043'
  fn: totalSupply()(uint256)
  is: 380000000000000000000000000
  says: the token has a supply at this address
  for:
  - what
- id: symbol
  call: '0xa5254c74ae79630987a34aedb8caa975cff88043'
  fn: symbol()(string)
  is: ZRXT
  says: the token's symbol is ZRXT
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
  note: "tools/verify_card.py, another model, from --prepare: ZortraxToken.approve (contracts/ZortraxToken.sol:639) checks approvalsBlocked, then _approve writes _allowances (ERC20.sol:287); permit is overridden with the same check (line 660) and reaches the ..."
  claims: "de205add6fca9eed4ffe2461aa5cc32787095f821578fd214c1682664ed37d53"
related: []
---

## What happens

The ZRXT token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xa5254c74ae79630987a34aedb8caa975cff88043#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xa5254c74ae79630987a34aedb8caa975cff88043#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol, line 44) builds its digest and recovers the signer on line 61; the recovered address must equal the holder (line 62) before the allowance is set. approve (contracts/ZortraxToken.sol, line 639), the token's own approve, sets the caller's allowance on line 287 of @openzeppelin/contracts/token/ERC20/ERC20.sol, the allowance permit sets. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code, and the source of permit has no such branch.
- Ruled out: another signed function left out of this card: no function in the source recovers a signature except permit and the ECDSA library they call.
- Ruled out: an unused copy: totalSupply() at this address is 380,000,000,000,000,000,000,000,000 base units.
- Ruled out: Written by the shortcut recipe: the reasoning is that of the permit and delegateBySig cards authors wrote and refuters checked; the source lines, the symbol and the supply were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-08: second reading: approve now cites the function that runs at this address, not another body of it in the source.
