---
id: childvext-b2492e97-signed-shortcut-lost
format: 2
title: VEXT holders whose accounts take real code lose permit and delegateBySig
status: confirmed
severity: INFORMATIONAL
justification: Only gasless approvals and delegation stop, for holders who move to real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb2492e97a68a6e4b9e9a11b99f6c42e5accd38c7'
  name: ChildVext
  code: verified
  code_url: https://etherscan.io/address/0xa458f400e5fb141e13b33acd48056135fbb629b9#code
  proxy_of: '0xa458f400e5fb141e13b33acd48056135fbb629b9'
  copies: 1
  upgradeable: 'yes'
  admin: '0x8f5ba46b221f68a44e34dbe0ca6cbd54c36c0082'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders who plan to move their accounts to real code to use approve and delegate by direct call instead
  of signatures.
evidence_level: source
checks:
- id: symbol
  source: '0xa458f400e5fb141e13b33acd48056135fbb629b9'
  file: contracts/core/token/ChildVext.sol
  line: 20
  has: __OFTUpgradeable_init("Veloce", "VEXT", _lzEndpoint);
  says: the initializer names the token Veloce with symbol VEXT
  for:
  - what
- id: permit-recover
  source: '0xa458f400e5fb141e13b33acd48056135fbb629b9'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
- id: permit-owner
  source: '0xa458f400e5fb141e13b33acd48056135fbb629b9'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  lines:
  - 71
  - 74
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit requires the recovered signer to be the owner, then sets the owner's allowance
  for:
  - evidence-1
  - justification
  - what
- id: permit-guards
  source: '0xa458f400e5fb141e13b33acd48056135fbb629b9'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 65
  has: 'require(block.timestamp <= deadline, "ERC20Permit: expired deadline");'
  says: permit's only time guard is the signature's own deadline
  for:
  - what
- id: dbs-recover
  source: '0xa458f400e5fb141e13b33acd48056135fbb629b9'
  file: contracts/core/token/ERC20VotesUpgradeable.sol
  line: 275
  has: address signer = ECDSAUpgradeable.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - evidence-2
  - what
- id: dbs-delegate
  source: '0xa458f400e5fb141e13b33acd48056135fbb629b9'
  file: contracts/core/token/ERC20VotesUpgradeable.sol
  lines:
  - 285
  - 286
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates the recovered signer's votes after consuming its nonce
  for:
  - evidence-2
  - what
- id: approve-twin
  source: '0xa458f400e5fb141e13b33acd48056135fbb629b9'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 143
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance by direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegate-twin
  source: '0xa458f400e5fb141e13b33acd48056135fbb629b9'
  file: contracts/core/token/ERC20VotesUpgradeable.sol
  lines:
  - 259
  - 260
  has: _delegate(_msgSender(), delegatee);
  says: delegate delegates the caller's votes by direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xa458f400e5fb141e13b33acd48056135fbb629b9'
  has: 631626ba7e
  absent: true
  says: the implementation code never pushes the ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-shifted
  bytecode: '0xa458f400e5fb141e13b33acd48056135fbb629b9'
  has: 630b135d3f
  absent: true
  says: nor the selector's shifted form
  for:
  - what
- id: impl-slot
  storage: '0xb2492e97a68a6e4b9e9a11b99f6c42e5accd38c7'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000a458f400e5fb141e13b33acd48056135fbb629b9'
  says: the proxy's EIP-1967 implementation slot points to the ChildVext code
  for:
  - evidence-3
  - what
- id: name
  call: '0xb2492e97a68a6e4b9e9a11b99f6c42e5accd38c7'
  fn: name()(string)
  args: []
  is: Veloce
  says: the proxy is initialized, so the permit domain is set
  for:
  - evidence-3
  - what
- id: supply
  call: '0xb2492e97a68a6e4b9e9a11b99f6c42e5accd38c7'
  fn: totalSupply()(uint256)
  args: []
  is: '82117925569900207155195870'
  says: the proxy has tokens in supply, so holders use it
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r7-b2492e97, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-75, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Confirmed PQ-19 (ChildVext): permit and delegateBySig check ECDSA only; the refuter agreed and the
    card check accepted.'
- who: "reader-75"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (draft-ERC20PermitUpgradeable.sol:71-74) and delegateBySig (ERC20VotesUpgradeable.sol:275-286) are ECDSA-only, with approve and delegate as direct twins; impl slot, name and supply read at the block"
  claims: "696712bee22de90f0ff333f5f1a68076860d1e3cd8a4fec368aa67d6b95314b7"
related: []
---

## What happens

This VEXT token lets holders approve by permit and delegate votes by delegateBySig, both checked with ECDSA only; both are live. A holder whose account takes real code loses both; an EIP-7702 delegation keeps working, and approve and delegate stay open by direct call.

## Evidence

- [permit](https://etherscan.io/address/0xa458f400e5fb141e13b33acd48056135fbb629b9#code) recovers the signer with ECDSA and requires it to be the owner; approve sets the same allowance by direct call.
- [delegateBySig](https://etherscan.io/address/0xa458f400e5fb141e13b33acd48056135fbb629b9#code) delegates the votes of the address ECDSA recovers; delegate does the same for the caller.
- [The token](https://etherscan.io/address/0xb2492e97a68a6e4b9e9a11b99f6c42e5accd38c7) runs this code behind a proxy and is initialized, with tokens in supply.

## Reviewer notes

### Mechanism

permit (draft-ERC20PermitUpgradeable.sol 56-75) checks the deadline, uses the owner's nonce, recovers the signer with ECDSAUpgradeable.recover and requires it to equal owner, then calls _approve. delegateBySig (ERC20VotesUpgradeable.sol 266-287) checks expiry, recovers the signer, consumes its nonce and delegates its votes. Under EIP-8151 ecrecover returns nothing for an account with real code, so recover reverts for such a holder. approve (ERC20Upgradeable.sol 141-145) and delegate (ERC20VotesUpgradeable.sol 259-261) do the same acts for msg.sender. The proxy points to this implementation and is initialized; no pause or flag sits on either path, so both are live.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the library calls only ecrecover (ECDSAUpgradeable.sol 152) and the implementation code has no isValidSignature selector in either form.
- Ruled out: a pause or flag on the signed paths: permit checks only its deadline and nonce, and _approve writes the allowance with zero-address checks only.
- Ruled out: a locked asset: approve and delegate stay open to the same holder, so nothing is locked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
