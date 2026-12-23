---
id: memelitoken-b44b7a48-signed-shortcut-lost
format: 2
title: Permit by signature is lost for accounts that take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit compares the recovered address with the owner; approve takes a spender and an amount.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb44b7a484cc1a202aca900aa3c3124979712b439'
  name: MEMELIToken
  code: verified
  code_url: https://etherscan.io/address/0xb44b7a484cc1a202aca900aa3c3124979712b439#code
  copies: 2
  family: 00008b0a0cc198862c40fe54ae62ec31
  upgradeable: 'no'
  admin: '0xb3bb8e43b04dd8da77245185482051a14adc7514'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: name-line
  source: '0xb44b7a484cc1a202aca900aa3c3124979712b439'
  file: contracts/MemeLisa.sol
  line: 14
  has: contract MEMELIToken is ERC20(
  says: the contract declaration line
  for:
  - name
- id: permit-header
  source: '0xb44b7a484cc1a202aca900aa3c3124979712b439'
  file: contracts/libraries/solmate/ERC20.sol
  line: 116
  has: function permit(
  says: permit is declared here
  for:
  - what
- id: permit-body
  source: '0xb44b7a484cc1a202aca900aa3c3124979712b439'
  file: contracts/libraries/solmate/ERC20.sol
  lines:
  - 116
  - 160
  has: ecrecover(
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - what
- id: match
  source: '0xb44b7a484cc1a202aca900aa3c3124979712b439'
  file: contracts/libraries/solmate/ERC20.sol
  line: 154
  has: recoveredAddress == owner
  says: the recovered address must equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: permit-act
  source: '0xb44b7a484cc1a202aca900aa3c3124979712b439'
  file: contracts/libraries/solmate/ERC20.sol
  line: 156
  has: allowance[recoveredAddress][spender] = value;
  says: permit sets the allowance of the recovered address
  for:
  - what
- id: deadline
  source: '0xb44b7a484cc1a202aca900aa3c3124979712b439'
  file: contracts/libraries/solmate/ERC20.sol
  line: 125
  has: require(deadline >= block.timestamp, "PERMIT_DEADLINE_EXPIRED");
  says: permit requires the deadline not to have passed
  for:
  - notes
- id: nonce
  source: '0xb44b7a484cc1a202aca900aa3c3124979712b439'
  file: contracts/libraries/solmate/ERC20.sol
  line: 143
  has: nonces[owner]++,
  says: permit uses and increments the owner's nonce
  for:
  - notes
- id: approve-header
  source: '0xb44b7a484cc1a202aca900aa3c3124979712b439'
  file: contracts/libraries/solmate/ERC20.sol
  line: 68
  has: function approve(address spender, uint256 amount)
  says: approve is declared with a spender and an amount
  for:
  - evidence-2
  - justification
  - what
- id: approve-act
  source: '0xb44b7a484cc1a202aca900aa3c3124979712b439'
  file: contracts/libraries/solmate/ERC20.sol
  line: 69
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's allowance
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0xb44b7a484cc1a202aca900aa3c3124979712b439'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xb44b7a484cc1a202aca900aa3c3124979712b439'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: permit-ok
  call: '0xb44b7a484cc1a202aca900aa3c3124979712b439'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x0000000000000000000000000000000000000002'
  - 1
  - 4102444800
  - 27
  - '0x8741a342c91073e49444087b1df114071c731adbb909f9428673d0f396e5dbc0'
  - '0x0cc40ba1bb692532c79eabacf11671ef8ae961fd0227a157f7405e3c0c73d436'
  is: []
  says: permit with a signature of a throwaway key over its own owner address returns
  for:
  - what
- id: permit-changed
  call: '0xb44b7a484cc1a202aca900aa3c3124979712b439'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x0000000000000000000000000000000000000002'
  - 2
  - 4102444800
  - 27
  - '0x8741a342c91073e49444087b1df114071c731adbb909f9428673d0f396e5dbc0'
  - '0x0cc40ba1bb692532c79eabacf11671ef8ae961fd0227a157f7405e3c0c73d436'
  reverts_with: INVALID_SIGNER
  says: the same call with a changed value reverts with INVALID_SIGNER
  for:
  - what
- id: permit-changed-stub
  call: '0xb44b7a484cc1a202aca900aa3c3124979712b439'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x0000000000000000000000000000000000000002'
  - 2
  - 4102444800
  - 27
  - '0x8741a342c91073e49444087b1df114071c731adbb909f9428673d0f396e5dbc0'
  - '0x0cc40ba1bb692532c79eabacf11671ef8ae961fd0227a157f7405e3c0c73d436'
  reverts_with: INVALID_SIGNER
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same changed call reverts with INVALID_SIGNER also when the owner address holds code that returns the
    ERC-1271 magic value
  for:
  - notes
- id: approve-direct
  call: '0xb44b7a484cc1a202aca900aa3c3124979712b439'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - 1
  from: '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  is: true
  says: the throwaway account's direct approve call returns true
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0xb44b7a48, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-138, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: Permit compares the recovered address with the owner; approve takes a spender
    and an amount.; the refuter was agree, with no objections.'
- who: "reader-138"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both halves are backed: permit (ERC20.sol 116-160) recovers with ecrecover and requires recoveredAddress == owner (line 154, own check); direct approve (68-69) sets the caller's allowance for the same act. MemeLisa.sol overrides neither and has no pause guard on them; permit-ok shows the path live (throwaway signature accepted), permit-changed/-stub show a bad signature reverts even with ERC-1271 owner code; no 1271 selector in bytecode. No duplicate."
  claims: "15af845b43b436a4f287ddb771a0b5ca76dd924ff93f6e2f919926f435dc2a78"
related: []
---

## What happens

This token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. Permit recovers the signer with ecrecover and requires it to equal the owner; the code holds no ERC-1271 selector. A signature from a throwaway key is accepted; a changed value reverts.

## Evidence

- [permit](https://etherscan.io/address/0xb44b7a484cc1a202aca900aa3c3124979712b439#code) recovers the signer with ecrecover and requires it to equal the owner.
- [approve](https://etherscan.io/address/0xb44b7a484cc1a202aca900aa3c3124979712b439#code) sets the caller's allowance from a spender and an amount.

## Reviewer notes

### Mechanism

permit-body and match: permit recovers an address and requires it to equal the owner before permit-act sets the allowance. deadline and nonce: permit requires the deadline not to have passed and increments the owner's nonce. permit-ok and permit-changed: a valid signature returns, a changed value reverts. permit-changed-stub: the same revert with owner code returning the magic value. approve-act and approve-direct: approve sets the caller's allowance.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: no-1271 and no-1271-legacy: neither isValidSignature selector is in the code.
- Ruled out: permit-changed-stub: a bad signature reverts the same way with and without owner code that returns the ERC-1271 magic value.
- Ruled out: Other addresses running this code were not read; this card is about this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
