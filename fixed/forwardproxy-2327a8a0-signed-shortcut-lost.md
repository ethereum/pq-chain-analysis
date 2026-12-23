---
id: forwardproxy-2327a8a0-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses the signed permit; its own approve call still stands.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2327a8a0bb927449967b73f68c766858ea87154d'
  name: ForwardProxy
  code: verified
  code_url: https://etherscan.io/address/0x3b65e10bcca20ada80bd736bd9c76e0d7a34aed3#code
  proxy_of: '0x3b65e10bcca20ada80bd736bd9c76e0d7a34aed3'
  copies: 3
  family: 141d54fbdcf3669f99e1238d14427035
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: 'Holders: approve spenders by a direct call before moving the account to real code.'
evidence_level: source
checks:
- id: impl
  storage: '0x2327a8a0bb927449967b73f68c766858ea87154d'
  slot: '0xf86c915dad5894faca0dfa067c58fdf4307406d255ed0a65db394f82b77f53d4'
  is: '0x0000000000000000000000003b65e10bcca20ada80bd736bd9c76e0d7a34aed3'
  says: the proxy's forwarding slot holds the address whose source is cited
  for:
  - proxy_of
- id: supply
  call: '0x2327a8a0bb927449967b73f68c766858ea87154d'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: total supply reads 1000000000000000000000000000
  for:
  - notes
- id: paused
  call: '0x2327a8a0bb927449967b73f68c766858ea87154d'
  fn: paused()(bool)
  is: false
  says: paused() reads false
  for:
  - notes
- id: phead
  source: '0x3b65e10bcca20ada80bd736bd9c76e0d7a34aed3'
  file: contracts/currency/ERC20Permit.sol
  line: 46
  has: function permit(
  says: the signed function's header
  for:
  - what
- id: pbody
  source: '0x3b65e10bcca20ada80bd736bd9c76e0d7a34aed3'
  file: contracts/currency/ERC20Permit.sol
  lines:
  - 46
  - 74
  has: ECDSA.recover(hash, v, r, s)
  says: the whole permit body recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: pcmp
  source: '0x3b65e10bcca20ada80bd736bd9c76e0d7a34aed3'
  file: contracts/currency/ERC20Permit.sol
  line: 71
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered signer must equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: papp
  source: '0x3b65e10bcca20ada80bd736bd9c76e0d7a34aed3'
  file: contracts/currency/ERC20Permit.sol
  line: 73
  has: _approve(owner, spender, value);
  says: a matching signature approves the spender for the owner
  for:
  - what
- id: pset
  source: '0x3b65e10bcca20ada80bd736bd9c76e0d7a34aed3'
  file: contracts/currency/ERC20.sol
  line: 385
  has: _allowances[owner][spender] = amount;
  says: _approve writes the allowance
  for:
  - what
- id: ahead
  source: '0x3b65e10bcca20ada80bd736bd9c76e0d7a34aed3'
  file: contracts/currency/ERC20.sol
  lines:
  - 159
  - 165
  has: function approve(address spender, uint256 amount)
  says: the holder's own approve function
  for:
  - action
  - what
- id: aact
  source: '0x3b65e10bcca20ada80bd736bd9c76e0d7a34aed3'
  file: contracts/currency/ERC20.sol
  line: 164
  has: _approve(msg.sender, spender, amount);
  says: approve calls _approve for the caller
  for:
  - action
  - what
- id: no1271
  bytecode: '0x3b65e10bcca20ada80bd736bd9c76e0d7a34aed3'
  has: 1626ba7e
  absent: true
  says: the selector 1626ba7e is absent from the implementation code
  for:
  - justification
  - what
- id: valid
  call: '0x2327a8a0bb927449967b73f68c766858ea87154d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  - '99999999999'
  - 28
  - '0x77cdff397f6ce56fdefb1fb4e1d51c8ed3916eb0365959dd7f423d2dd6641142'
  - '0x701bafe81f753a8c873019bb1647353c36e862680b0cc189c0def11298fb223d'
  is: []
  says: a permit signed by a throwaway owner's key is accepted
  for:
  - notes
- id: with
  call: '0x2327a8a0bb927449967b73f68c766858ea87154d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  - '99999999999'
  - 28
  - '0x77cdff397f6ce56fdefb1fb4e1d51c8ed3916eb0365959dd7f423d2dd6641142'
  - '0x701bafe81f753a8c873019bb1647353c36e862680b0cc189c0def11298fb223d'
  reverts_with: 'ERC20Permit: invalid signature'
  override:
    '0x1111111111111111111111111111111111111111':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: an owner given code that returns the ERC-1271 magic value is refused a signature that is not its own
  for:
  - what
- id: without
  call: '0x2327a8a0bb927449967b73f68c766858ea87154d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  - '99999999999'
  - 28
  - '0x77cdff397f6ce56fdefb1fb4e1d51c8ed3916eb0365959dd7f423d2dd6641142'
  - '0x701bafe81f753a8c873019bb1647353c36e862680b0cc189c0def11298fb223d'
  reverts_with: 'ERC20Permit: invalid signature'
  says: the same call without code at that owner is refused the same way
  for:
  - what
- id: direct
  call: '0x2327a8a0bb927449967b73f68c766858ea87154d'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: the owner's own approve call returns true
  for:
  - action
  - justification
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
- who: r-0x2327a8a0, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-117, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: A holder whose account takes real code loses the signed permit; its own
    approve call still stands.; the refuter was agree, with no objections.'
- who: "reader-117"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20Permit.sol:46-74) recovers via ECDSA.recover, requires signer == owner (l.71), approves (l.73); approve(msg.sender) twin l.164; 1626ba7e absent; valid/with/without read"
  claims: "62ccbe67f533f1ebb61411ef460edc700ce0b7e0dad798ffc3639164e7777813"
related: []
---

## What happens

Permit recovers the signer with ECDSA, requires it to equal the owner, then approves the spender. An owner holding ERC-1271 code is refused a signature that is not its own. The holder's own approve call returns true.

## Evidence

- [permit](https://etherscan.io/address/0x3b65e10bcca20ada80bd736bd9c76e0d7a34aed3#code) recovers the signer with ECDSA and requires it to equal the owner.

## Reviewer notes

### Mechanism

phead, pbody, pcmp and papp show permit recovering an ECDSA signer, comparing it with the owner and approving; pset shows the allowance write. impl shows which code the proxy forwards to. supply and paused read the state; valid shows a signature by the owner's key is accepted.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 branch: no1271 (selector absent), and with/without show the same refusal with and without ERC-1271 code at the owner.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
