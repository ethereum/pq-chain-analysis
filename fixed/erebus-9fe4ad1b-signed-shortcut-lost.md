---
id: erebus-9fe4ad1b-signed-shortcut-lost
format: 2
title: Erebus holders whose accounts take real code lose permit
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
  address: '0x9fe4ad1ba6993012cd457e2c39f867f45dbfd8fc'
  name: Erebus
  code: verified
  code_url: https://etherscan.io/address/0x9fe4ad1ba6993012cd457e2c39f867f45dbfd8fc#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc00d70d6141b9074b4c2e4b6b6b30c3e367b9c65'
value:
  usd: 998
  basis: held
activity:
  txs_90d: 66
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: recover
  source: '0x9fe4ad1ba6993012cd457e2c39f867f45dbfd8fc'
  file: contracts/ERC451.sol
  line: 493
  has: recovered != owner_
  says: permit requires the ECDSA-recovered address to equal the holder; the holder's account is never asked
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-fn
  selector: '0x9fe4ad1ba6993012cd457e2c39f867f45dbfd8fc'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x9fe4ad1ba6993012cd457e2c39f867f45dbfd8fc'
  fn: approve(address,uint256)
  says: the deployed code has a direct approve
  for:
  - evidence-2
  - justification
  - what
- id: approve-body
  source: '0x9fe4ad1ba6993012cd457e2c39f867f45dbfd8fc'
  file: contracts/ERC451.sol
  line: 345
  has: allowance[msg.sender][spender_] = value_;
  says: the direct call sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x9fe4ad1ba6993012cd457e2c39f867f45dbfd8fc'
  has: 1626ba7e
  absent: true
  says: the deployed code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x9fe4ad1ba6993012cd457e2c39f867f45dbfd8fc'
  has: 20c13b0b
  absent: true
  says: the deployed code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: name
  call: '0x9fe4ad1ba6993012cd457e2c39f867f45dbfd8fc'
  fn: name()(string)
  is: Erebus
  says: the deployed token is named Erebus, as in the verified source
  for:
  - what
- id: supply
  call: '0x9fe4ad1ba6993012cd457e2c39f867f45dbfd8fc'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9fe4ad1b, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-32, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Erebus holders whose accounts take real code lose permit. Erebus lets a holder approve a spender
    with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer
    use permit; an EIP-7702 delegation keeps working. Filed INFORMATIONAL PQ-19 (signed-shortcut-lost), impact liveness,
    whose None. Refuter: agree.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover result to equal holder (ERC451.sol:493), no ERC-1271, direct approve at line 345; checks pass, no duplicate."
  claims: "dcd69e3ab9b63852340863c44289331dc1aded0ecfabd4c916f5de6dec7c1ef2"
related: []
---

## What happens

Erebus lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x9fe4ad1ba6993012cd457e2c39f867f45dbfd8fc#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [erc20Approve](https://etherscan.io/address/0x9fe4ad1ba6993012cd457e2c39f867f45dbfd8fc#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (contracts/ERC451.sol, line 462) builds the EIP-2612 digest and recovers the signer with ecrecover on line 478; the recovered address must be non-zero and equal the holder (line 493) before the allowance is set. approve (line 326) sends an ERC-20 amount to erc20Approve (line 343), which sets the caller's own allowance (line 345) with no signature. Neither isValidSignature selector is in the deployed code and the source has no branch that asks the holder's account. Under EIP-8151 the recovery returns no address for an account with real code, so permit is refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for holders with code: neither isValidSignature selector is in the deployed code, and permit has no such branch (lines 462-498).
- Ruled out: another signed function: ecrecover appears once in the source, in permit (line 478).
- Ruled out: an unused contract: the token has a supply at this address and the deployed name() matches the verified source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
