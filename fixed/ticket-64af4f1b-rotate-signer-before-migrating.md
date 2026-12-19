---
id: ticket-64af4f1b-rotate-signer-before-migrating
format: 2
title: 'Ticket: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'No signer is set yet. If the owner sets one, a signer with real code breaks claims; it can be replaced first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x64af4f1b9d0fc1a45e047c1f2010a3920152c1ae'
  name: Ticket
  code: verified
  code_url: https://etherscan.io/address/0x64af4f1b9d0fc1a45e047c1f2010a3920152c1ae#code
  copies: 1
  upgradeable: 'no'
  admin: '0xecbb05303a362d03250a5917ce8050a9f8507f0f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x64af4f1b9d0fc1a45e047c1f2010a3920152c1ae'
  file: Catddle/contracts/Ticket.sol
  line: 144
  has: return signedHash.recover(signature) == _signer;
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x64af4f1b9d0fc1a45e047c1f2010a3920152c1ae'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x64af4f1b9d0fc1a45e047c1f2010a3920152c1ae'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x64af4f1b9d0fc1a45e047c1f2010a3920152c1ae'
  file: Catddle/contracts/Ticket.sol
  line: 130
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-condition
  source: '0x64af4f1b9d0fc1a45e047c1f2010a3920152c1ae'
  file: 'Catddle/contracts/Ticket.sol'
  line: 142
  has: 'if (_signer == address(0)) revert InvalidSignerAddress();'
  says: 'A claim reverts while the stored signer is zero'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: signer-zero
  storage: '0x64af4f1b9d0fc1a45e047c1f2010a3920152c1ae'
  slot: 2
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'The stored signer is zero at the block'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: operator-condition
  source: '0x64af4f1b9d0fc1a45e047c1f2010a3920152c1ae'
  file: 'Catddle/contracts/Ticket.sol'
  line: 27
  has: 'require(msg.sender == operator, "Ticket: Only Operator");'
  says: 'Only the operator may call the claim'
  for:
  - what
  - notes
- id: operator-zero
  call: '0x64af4f1b9d0fc1a45e047c1f2010a3920152c1ae'
  fn: 'operator()(address)'
  is: '0x0000000000000000000000000000000000000000'
  says: 'No operator is set'
  for:
  - what
  - evidence-3
  - notes
- id: groups-empty
  storage: '0x64af4f1b9d0fc1a45e047c1f2010a3920152c1ae'
  slot: 1
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'No claim spots are set'
  for:
  - what
  - notes
- id: signer-setter
  source: '0x64af4f1b9d0fc1a45e047c1f2010a3920152c1ae'
  file: 'Catddle/contracts/Ticket.sol'
  lines:
  - 130
  - 131
  has: 'function setSigner(address signer_) public onlyOwner {'
  says: 'The owner can set the signer'
  for:
  - what
  - action
  - evidence-2
  - justification
  - notes
- id: operator-setter
  source: '0x64af4f1b9d0fc1a45e047c1f2010a3920152c1ae'
  file: 'Catddle/contracts/Ticket.sol'
  lines:
  - 114
  - 115
  has: 'function setOperator(address operator_) public onlyOwner {'
  says: 'The owner can set the operator'
  for:
  - what
  - evidence-2
  - notes
- id: groups-setter
  source: '0x64af4f1b9d0fc1a45e047c1f2010a3920152c1ae'
  file: 'Catddle/contracts/Ticket.sol'
  line: 118
  has: 'function setClaimGroups(uint256 numSlots) public onlyOwner {'
  says: 'The owner can set the claim spots'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x64af4f1b9d0fc1a45e047c1f2010a3920152c1ae'
  fn: 'owner()(address)'
  is: '0xecbb05303a362d03250a5917ce8050a9f8507f0f'
  says: 'The owner can reopen the path and replace the signer'
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0xecbb05303a362d03250a5917ce8050a9f8507f0f'
  is: 'empty'
  says: 'The owner has no code'
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0xecbb05303a362d03250a5917ce8050a9f8507f0f'
  min: 1
  says: 'The owner''s transaction count at the block'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _verify (Ticket.sol:144) compares an ECDSA-recovered address with stored _signer, no 1271 selector; setSigner (line 130) is onlyOwner and the owner is a live EOA."
  claims: "ddcacb30533dd1daca1f8ac8d6269c7b72089cbec11b005402c0da65320f47cc"
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verify (Ticket.sol:144) checks stored _signer, which is zero (slot 2); owner EOA can set signer, operator, groups (:114-131); no 1271"
  claims: "c1dd76a94905714be1ee5f1ca156d55de7af3eada8c41c996c28ceed048f748e"
related: []
---

## What happens

Ticket's allowlist claim, its only signed function, is dormant: no signer, operator or claim spots are set. The owner can set them; then claims need the stored signer's ECDSA signature, and fail if that signer takes real code. EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [claimAllowlistSpot](https://etherscan.io/address/0x64af4f1b9d0fc1a45e047c1f2010a3920152c1ae#code) reverts while the stored signer is zero, then checks an ECDSA signature against it.
- [setSigner, setOperator and setClaimGroups](https://etherscan.io/address/0x64af4f1b9d0fc1a45e047c1f2010a3920152c1ae#code) set the signer, operator and spots; only the owner can call them.
- The signer and operator are zero; the owner is [0xecbb…7f0f](https://etherscan.io/address/0xecbb05303a362d03250a5917ce8050a9f8507f0f), an account without code.

## Reviewer notes

### Mechanism

_verify (Catddle/contracts/Ticket.sol, line 137) recovers a signer on line 144 and tests it on line 144 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (Catddle/contracts/Ticket.sol, line 130) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: _signer (slot 2) is zero and _verify (line 142) reverts for it; operator() is zero, so onlyOperator (line 27) admits no caller, and _claimGroups (slot 1) is empty. The owner, an account without code that has sent transactions, can set all three with setSigner (line 130), setOperator and setClaimGroups; the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the unset signer, operator and claim spots and the owner's setters that open the claim; migration notice and rating stand.
