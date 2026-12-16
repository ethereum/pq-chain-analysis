---
id: cotoken-3e2182c6-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: permit recovers the owner with ECDSA and the direct approve is declared; an owner with code does
  not change the result.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3e2182c61d48c3ea5612034ed207d17f5afa861f'
  name: COToken
  code: verified
  code_url: https://etherscan.io/address/0x3e2182c61d48c3ea5612034ed207d17f5afa861f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x000021d3f5897b93d104de0c7601e419f5d7a3d4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x3e2182c61d48c3ea5612034ed207d17f5afa861f'
  file: ApeToken.sol
  has: contract COToken is
  says: the contract declaration line
  line: 8
  for:
  - name
- id: permit-head
  source: '0x3e2182c61d48c3ea5612034ed207d17f5afa861f'
  file: ApeToken.sol
  has: function permit(address owner, address spender, uint256 value, uint256 deadline, uint8 v, bytes32 r, bytes32
    s) public {
  says: the header line of permit
  line: 42
  for:
  - notes
- id: permit-body
  source: '0x3e2182c61d48c3ea5612034ed207d17f5afa861f'
  file: ApeToken.sol
  has: ECDSA.recover(digest, v, r, s)
  says: the whole permit body recovers the signer with ECDSA.recover
  lines:
  - 42
  - 58
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x3e2182c61d48c3ea5612034ed207d17f5afa861f'
  file: ApeToken.sol
  has: 'require(signer == owner, "COToken: invalid signature");'
  says: the recovered address is required to equal the owner argument
  line: 55
  for:
  - evidence-1
  - justification
  - what
- id: act
  source: '0x3e2182c61d48c3ea5612034ed207d17f5afa861f'
  file: ApeToken.sol
  has: _approve(owner, spender, value);
  says: permit approves the spender for the owner
  line: 57
  for:
  - what
- id: ecrecover
  source: '0x3e2182c61d48c3ea5612034ed207d17f5afa861f'
  file: ECDSA.sol
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recover calls ecrecover
  line: 67
  for:
  - what
- id: approve-head
  source: '0x3e2182c61d48c3ea5612034ed207d17f5afa861f'
  file: ERC20.sol
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) {
  says: the header line of the direct approve
  line: 129
  for:
  - justification
  - what
- id: approve-act
  source: '0x3e2182c61d48c3ea5612034ed207d17f5afa861f'
  file: ERC20.sol
  has: _approve(_msgSender(), spender, amount);
  says: the direct approve approves for the caller
  line: 130
  for:
  - what
- id: no-1271
  selector: '0x3e2182c61d48c3ea5612034ed207d17f5afa861f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code does not contain the ERC-1271 selector
  for:
  - what
- id: plain
  call: '0x3e2182c61d48c3ea5612034ed207d17f5afa861f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit with a bad signature reverts for an owner address with no code
  args:
  - '0x00000000000000000000000000000000000057a1'
  - '0x0000000000000000000000000000000000000002'
  - '1'
  - '99999999999'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'COToken: invalid signature'
  for:
  - what
- id: stub
  call: '0x3e2182c61d48c3ea5612034ed207d17f5afa861f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the same permit call reverts the same way when the owner address holds code that answers the ERC-1271 magic
    value
  args:
  - '0x00000000000000000000000000000000000057a1'
  - '0x0000000000000000000000000000000000000002'
  - '1'
  - '99999999999'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'COToken: invalid signature'
  override:
    '0x00000000000000000000000000000000000057a1':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - justification
  - what
- id: supply
  call: '0x3e2182c61d48c3ea5612034ed207d17f5afa861f'
  fn: totalSupply()(uint256)
  says: totalSupply reads 0
  is: '0'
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
- who: r-0x3e2182c6, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-135, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: permit recovers the owner with ECDSA and the direct approve is declared;
    an owner with code does not change the result.; the refuter was agree, with no objections.'
- who: "reader-135"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ApeToken.sol:42-58) recovers via ECDSA.recover/ecrecover and requires signer == owner; inherited ERC20.approve (129-130) is the direct twin; no-1271 absent, stub reverts the same."
  claims: "fc2068f4e65dbaff3310a829385f7a02cfe09e7e1ea9267278afbbb5fa5496e6"
related: []
---

## What happens

permit recovers a signer with ECDSA and requires it to equal the owner, then approves the spender. An owner address holding code that answers the ERC-1271 magic value does not change the revert. The direct approve is declared in the same token; totalSupply() reads 0.

## Evidence

- [permit](https://etherscan.io/address/0x3e2182c61d48c3ea5612034ed207d17f5afa861f#code) recovers the signer with ECDSA.recover and requires it to equal the owner.

## Reviewer notes

### Mechanism

Checks permit-body, compare, act and ecrecover show the path; approve-head and approve-act show the direct twin; plain and stub differ only by code at the owner address.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: no-1271 and stub show none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
