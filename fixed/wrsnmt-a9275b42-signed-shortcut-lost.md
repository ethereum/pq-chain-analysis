---
id: wrsnmt-a9275b42-signed-shortcut-lost
format: 2
title: Permit by signature depends on ECDSA recovery of the owner
status: confirmed
severity: INFORMATIONAL
justification: The signed permit path compares an ECDSA-recovered address with the owner; the direct approve function
  is declared.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa9275b42ef106e24100ee57c136b400df3e29817'
  name: WrsNMT
  code: verified
  code_url: https://etherscan.io/address/0xa9275b42ef106e24100ee57c136b400df3e29817#code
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
- id: name-line
  source: '0xa9275b42ef106e24100ee57c136b400df3e29817'
  file: contracts/WrsNMT.sol
  line: 1042
  has: contract WrsNMT is ERC20Permit {
  says: the contract declaration
  for:
  - name
- id: permit-head
  source: '0xa9275b42ef106e24100ee57c136b400df3e29817'
  file: contracts/WrsNMT.sol
  line: 961
  has: function permit(address owner, address spender, uint256 value, uint256 deadline, uint8 v, bytes32 r, bytes32
    s) public virtual override {
  says: the permit function header
  for:
  - justification
  - what
- id: permit-body
  source: '0xa9275b42ef106e24100ee57c136b400df3e29817'
  file: contracts/WrsNMT.sol
  lines:
  - 961
  - 983
  has: _approve(owner, spender, value);
  says: the whole permit function ends by approving
  for:
  - evidence-1
- id: recover-call
  source: '0xa9275b42ef106e24100ee57c136b400df3e29817'
  file: contracts/WrsNMT.sol
  line: 978
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - justification
  - what
- id: ecrecover
  source: '0xa9275b42ef106e24100ee57c136b400df3e29817'
  file: contracts/WrsNMT.sol
  line: 750
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls ecrecover
  for:
  - what
- id: cmp
  source: '0xa9275b42ef106e24100ee57c136b400df3e29817'
  file: contracts/WrsNMT.sol
  line: 979
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: act
  source: '0xa9275b42ef106e24100ee57c136b400df3e29817'
  file: contracts/WrsNMT.sol
  line: 982
  has: _approve(owner, spender, value);
  says: permit approves the spender
  for:
  - evidence-1
  - what
- id: approve-head
  source: '0xa9275b42ef106e24100ee57c136b400df3e29817'
  file: contracts/WrsNMT.sol
  line: 456
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) {
  says: the direct approve header
  for:
  - justification
  - what
- id: approve-act
  source: '0xa9275b42ef106e24100ee57c136b400df3e29817'
  file: contracts/WrsNMT.sol
  line: 457
  has: _approve(_msgSender(), spender, amount);
  says: approve approves from the caller
  for:
  - justification
  - what
- id: no-1271
  bytecode: '0xa9275b42ef106e24100ee57c136b400df3e29817'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: supply
  call: '0xa9275b42ef106e24100ee57c136b400df3e29817'
  fn: totalSupply()(uint256)
  is: '0'
  says: totalSupply reads 0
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
- who: r-0xa9275b42, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-138, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: The signed permit path compares an ECDSA-recovered address with the owner;
    the direct approve function is declared.; the refuter was agree, with no objections.'
- who: "reader-138"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: permit header, whole-function, recover, owner comparison and _approve lines are source checks; ecrecover line 750 sits in ECDSA.recover(hash,v,r,s); direct approve header and _approve(_msgSender()) line are checked; selector 1626ba7e absent in bytecode; totalSupply reads 0 stated as a read. No live/dormant/closed claim is made. The source has no other signature path (no isValidSignature, no BySig)."
  claims: "f53155bff44e2efa6fc701e43f548167f1d8f07720664efdc7dfd65cce9c0429"
related: []
---

## What happens

The permit function recovers a signer with ECDSA, requires it to equal the owner, then approves the spender. The code holds no ERC-1271 selector. The direct approve function is declared and approves from the caller. totalSupply() reads 0.

## Evidence

- [permit](https://etherscan.io/address/0xa9275b42ef106e24100ee57c136b400df3e29817#code) compares the ECDSA-recovered address with the owner before approving.

## Reviewer notes

### Mechanism

permit-body is the whole permit function; recover-call and ecrecover show the recovery, cmp the comparison with the owner, act the approval; approve-head and approve-act show the direct twin; no-1271 shows the selector absent.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 selector in the bytecode: no-1271 reads it absent.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
