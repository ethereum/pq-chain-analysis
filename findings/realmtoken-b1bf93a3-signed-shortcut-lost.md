---
id: realmtoken-b1bf93a3-signed-shortcut-lost
format: 2
title: Permit signatures are recovered with ECDSA beside a direct approve
status: confirmed
severity: INFORMATIONAL
justification: permit recovers the signer with ecrecover and compares it with owner; a direct approve exists.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb1bf93a325bfdbdddca945f39921ade43d766635'
  name: RealmToken
  code: verified
  code_url: https://etherscan.io/address/0xb1bf93a325bfdbdddca945f39921ade43d766635#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: permit-head
  source: '0xb1bf93a325bfdbdddca945f39921ade43d766635'
  file: ERC20.sol
  line: 116
  has: function permit(
  says: the permit function is declared
  for:
  - what
- id: permit-body
  source: '0xb1bf93a325bfdbdddca945f39921ade43d766635'
  file: ERC20.sol
  lines:
  - 116
  - 160
  has: ecrecover(
  says: the permit function body recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: permit-cmp
  source: '0xb1bf93a325bfdbdddca945f39921ade43d766635'
  file: ERC20.sol
  line: 154
  has: recoveredAddress == owner
  says: the recovered address is required to equal owner
  for:
  - evidence-1
  - justification
  - what
- id: permit-deadline
  source: '0xb1bf93a325bfdbdddca945f39921ade43d766635'
  file: ERC20.sol
  line: 125
  has: require(deadline >= block.timestamp, "PERMIT_DEADLINE_EXPIRED");
  says: permit requires the deadline not to have passed
  for:
  - notes
- id: permit-nonce
  source: '0xb1bf93a325bfdbdddca945f39921ade43d766635'
  file: ERC20.sol
  line: 143
  has: nonces[owner]++
  says: permit hashes and increments the owner's nonce
  for:
  - notes
- id: approve-head
  source: '0xb1bf93a325bfdbdddca945f39921ade43d766635'
  file: ERC20.sol
  line: 68
  has: function approve(
  says: the approve function is declared
  for:
  - what
- id: approve-act
  source: '0xb1bf93a325bfdbdddca945f39921ade43d766635'
  file: ERC20.sol
  line: 69
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's allowance
  for:
  - evidence-2
  - justification
  - what
- id: no1271
  selector: '0xb1bf93a325bfdbdddca945f39921ade43d766635'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no isValidSignature(bytes32,bytes) selector
  for:
  - what
- id: supply
  call: '0xb1bf93a325bfdbdddca945f39921ade43d766635'
  fn: totalSupply()(uint256)
  is: 98633765966377929326190
  says: totalSupply() reads 98633765966377929326190
  for:
  - notes
- id: valid
  call: '0xb1bf93a325bfdbdddca945f39921ade43d766635'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x43Af7d8B242519Fb875e4456fBD3eFA6C70c8383'
  - '0x2222222222222222222222222222222222222222'
  - 1000
  - 4102444800
  - 28
  - '0xb4c35ebd0c02c28a4e920a8038429084f66a5bb494d5bb85bcf347751b324d90'
  - '0x6760b7895439f6973c118718e518490e9959d813610f0ccc9d4920bb8653bc08'
  is: ''
  says: permit with a valid signature of a throwaway key over value 1000 returns
  for:
  - what
- id: changed
  call: '0xb1bf93a325bfdbdddca945f39921ade43d766635'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x43Af7d8B242519Fb875e4456fBD3eFA6C70c8383'
  - '0x2222222222222222222222222222222222222222'
  - 1001
  - 4102444800
  - 28
  - '0xb4c35ebd0c02c28a4e920a8038429084f66a5bb494d5bb85bcf347751b324d90'
  - '0x6760b7895439f6973c118718e518490e9959d813610f0ccc9d4920bb8653bc08'
  reverts_with: INVALID_SIGNER
  says: the same call with value 1001 reverts INVALID_SIGNER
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
- who: r-0xb1bf93a3, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-138, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: permit recovers the signer with ecrecover and compares it with owner; a
    direct approve exists.; the refuter was agree, with no objections.'
- who: "reader-138"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover and requires recoveredAddress == owner (ERC20.sol:154), direct approve sets the caller's allowance (:69); valid permit returns at the block, so the path is live."
  claims: "7db4acc707f6793bfafa7dbdd7d808bbffeffdb24dc77b272a9df4e30048d8a4"
related: []
---

## What happens

Its permit function recovers the signer with ecrecover and requires the recovered address to equal owner. The runtime code has no isValidSignature selector. The caller's own approve function sets its allowance. A valid permit signature returns; a changed value reverts.

## Evidence

- [permit](https://etherscan.io/address/0xb1bf93a325bfdbdddca945f39921ade43d766635#code) recovers with ecrecover and requires the result to equal owner.
- [approve](https://etherscan.io/address/0xb1bf93a325bfdbdddca945f39921ade43d766635#code) sets the caller's allowance for the spender.

## Reviewer notes

### Mechanism

permit-body recovers the signer; permit-cmp compares it with owner; permit-deadline and permit-nonce are the guards read in the function; valid and changed show it runs for a valid signature and not for a changed value; supply reads the total supply; approve-act is the direct twin; no1271 shows no isValidSignature selector.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a pause guard: not claimed; the guards read are permit-deadline and permit-nonce, and valid shows the function returns for a valid signature (permit-body).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
