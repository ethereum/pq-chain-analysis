---
id: frozen-26325429-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder who moves to real code loses permit; the direct approve call is unchanged.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x26325429250a2a12d92f065ab02c42533bbae247'
  name: Frozen
  code: verified
  code_url: https://etherscan.io/address/0x26325429250a2a12d92f065ab02c42533bbae247#code
  copies: 29
  family: 65b3379cde97b0c721778d1ae57ee518
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Approve spenders by calling approve directly, not permit, before moving an account to real code.
evidence_level: source
checks:
- id: name
  call: '0x26325429250a2a12d92f065ab02c42533bbae247'
  fn: name()(string)
  is: Frozen
  says: the token name reads Frozen
  for:
  - name
- id: contract-line
  source: '0x26325429250a2a12d92f065ab02c42533bbae247'
  file: contract-cb371e74c0.sol
  line: 10
  has: contract Frozen is ERC20, ERC20Permit, Ownable {
  says: the contract is declared as Frozen
  for:
  - name
- id: supply
  call: '0x26325429250a2a12d92f065ab02c42533bbae247'
  fn: totalSupply()(uint256)
  is: '420000000000000000000000000000000'
  says: total supply reads this value
  for:
  - what
- id: permit-head
  source: '0x26325429250a2a12d92f065ab02c42533bbae247'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 44
  has: function permit(
  says: the permit function header
  for:
  - what
- id: permit-body
  source: '0x26325429250a2a12d92f065ab02c42533bbae247'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 44
  - 67
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: the whole permit function recovers the signer with the ECDSA library
  for:
  - evidence-1
  - what
- id: permit-cmp
  source: '0x26325429250a2a12d92f065ab02c42533bbae247'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 62
  has: if (signer != owner) {
  says: permit reverts when the recovered signer differs from the owner
  for:
  - evidence-1
  - justification
  - what
- id: permit-apr
  source: '0x26325429250a2a12d92f065ab02c42533bbae247'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 66
  has: _approve(owner, spender, value);
  says: permit then approves the spender
  for:
  - evidence-1
  - what
- id: ecdsa-rec
  source: '0x26325429250a2a12d92f065ab02c42533bbae247'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 154
  - 158
  has: tryRecover(hash, v, r, s);
  says: the library recover function calls tryRecover
  for:
  - what
- id: ecdsa-try
  source: '0x26325429250a2a12d92f065ab02c42533bbae247'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: tryRecover calls ecrecover
  for:
  - what
- id: no1271
  selector: '0x26325429250a2a12d92f065ab02c42533bbae247'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the ERC-1271 selector is absent from the runtime code
  for:
  - what
- id: approve-head
  source: '0x26325429250a2a12d92f065ab02c42533bbae247'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  line: 132
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: the direct approve function header
  for:
  - action
  - evidence-2
  - what
- id: approve-act
  source: '0x26325429250a2a12d92f065ab02c42533bbae247'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  line: 134
  has: _approve(owner, spender, value);
  says: approve calls _approve with the caller as owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sell-head
  source: '0x26325429250a2a12d92f065ab02c42533bbae247'
  file: contract-cb371e74c0.sol
  line: 29
  has: function sellTokens(
  says: the sellTokens function header
  for:
  - evidence-3
  - what
- id: sell-body
  source: '0x26325429250a2a12d92f065ab02c42533bbae247'
  file: contract-cb371e74c0.sol
  lines:
  - 29
  - 46
  has: _validatePermit(_msgSender(), amount, deadline, v, r, s);
  says: the whole sellTokens function validates a signature with the caller as owner
  for:
  - evidence-3
  - what
- id: val-body
  source: '0x26325429250a2a12d92f065ab02c42533bbae247'
  file: contract-cb371e74c0.sol
  lines:
  - 61
  - 74
  has: require(recoveredAddress == owner, "Invalid permit");
  says: the whole _validatePermit function recovers a signature and requires it to equal the owner argument
  for:
  - what
- id: val-rec
  source: '0x26325429250a2a12d92f065ab02c42533bbae247'
  file: contract-cb371e74c0.sol
  line: 71
  has: address recoveredAddress = digest.recover(v, r, s);
  says: _validatePermit recovers the signer with the ECDSA library
  for:
  - evidence-3
  - what
- id: approve-owner
  source: '0x26325429250a2a12d92f065ab02c42533bbae247'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  line: 133
  has: address owner = _msgSender();
  says: approve takes the caller as owner
  for:
  - evidence-2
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
- who: r-0x26325429, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-117, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: A holder who moves to real code loses permit; the direct approve call is
    unchanged.; the refuter was agree, with no objections.'
- who: "reader-117"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20Permit.sol:44-67) recovers via ECDSA.recover and reverts if signer != owner; approve uses _msgSender(); selector 1626ba7e absent; sellTokens cited only as a separate fact."
  claims: "843630bb2e318a6c66a311d890fbba118cb161f0233adafd61b7942f8c60f11d"
related: []
---

## What happens

permit recovers the signer with ECDSA and requires it to equal the owner, then approves. The holder's own approve call approves for the caller. An account with real code loses permit. sellTokens also recovers a signer that must equal the caller. Total supply is 420000000000000000000000000000000.

## Evidence

- [permit](https://etherscan.io/address/0x26325429250a2a12d92f065ab02c42533bbae247#code) recovers with ECDSA, compares the signer with the owner, then calls _approve.
- [approve](https://etherscan.io/address/0x26325429250a2a12d92f065ab02c42533bbae247#code) calls _approve with the caller as owner.
- [sellTokens](https://etherscan.io/address/0x26325429250a2a12d92f065ab02c42533bbae247#code) passes the caller to _validatePermit, which recovers a signer.

## Reviewer notes

### Mechanism

permit-body, ecdsa-rec and ecdsa-try show the recovery; permit-cmp the comparison with the owner; permit-apr the approval. approve-head, approve-owner and approve-act show the direct call. sell-body, val-rec and val-body show sellTokens recovering a signer and comparing it with the caller. no1271 shows the ERC-1271 selector absent from the runtime.

### Checks

- Header facts: this address alone, at block 26,438,999; 29 addresses run this code.
- Ruled out: an ERC-1271 branch: no1271 reads the selector absent from the runtime code

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
