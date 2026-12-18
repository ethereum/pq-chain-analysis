---
id: nya-38f9bf9d-signed-shortcut-lost
format: 2
title: Nya holders whose accounts take real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed ways, and only by moving its account to real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x38f9bf9dce51833ec7f03c9dc218197999999999'
  name: Nya
  code: verified
  code_url: https://etherscan.io/address/0x79ebc9a2ce02277a4b5b3a768b1c0a4ed75bd936#code
  proxy_of: '0x79ebc9a2ce02277a4b5b3a768b1c0a4ed75bd936'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit and delegateBySig stop once their account takes real code; approve and delegate
  keep working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x79ebc9a2ce02277a4b5b3a768b1c0a4ed75bd936'
  has: 1626ba7e
  absent: true
  says: the implementation code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x79ebc9a2ce02277a4b5b3a768b1c0a4ed75bd936'
  has: 20c13b0b
  absent: true
  says: the implementation code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x79ebc9a2ce02277a4b5b3a768b1c0a4ed75bd936'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the permit function
  for:
  - what
- id: delegatebysig-fn
  selector: '0x79ebc9a2ce02277a4b5b3a768b1c0a4ed75bd936'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has delegateBySig
  for:
  - what
- id: permit-recover
  source: '0x79ebc9a2ce02277a4b5b3a768b1c0a4ed75bd936'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x79ebc9a2ce02277a4b5b3a768b1c0a4ed75bd936'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 67
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - what
- id: sig-delegate
  source: '0x79ebc9a2ce02277a4b5b3a768b1c0a4ed75bd936'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  line: 176
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - what
- id: approve-body
  source: '0x79ebc9a2ce02277a4b5b3a768b1c0a4ed75bd936'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 155
  - 157
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance, no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-body
  source: '0x79ebc9a2ce02277a4b5b3a768b1c0a4ed75bd936'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  lines:
  - 157
  - 159
  has: address account = _msgSender();
  says: delegate acts for the caller, no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x38f9bf9dce51833ec7f03c9dc218197999999999'
  fn: totalSupply()(uint256)
  is: '1907694011319249918710199346201'
  says: the token has a supply at this address
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-38f9bf9d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-27, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Nya holders whose accounts take real code lose permit and signed delegation. The Nya token lets a
    holder approve a spender or choose a vote delegate with an ECDSA signature, or with a direct approve or delegate
    call. A holder whose account takes real code loses the signed paths; an EIP-7702 delegation keeps working. Filed
    INFORMATIONAL PQ-19 (signed-shortcut-lost), impact liveness, whose None. Refuter: agree.'
- who: "reader-27"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20PermitUpgradeable.sol:66-67) and delegateBySig (VotesUpgradeable.sol:176) recover with ECDSA, no ERC-1271; direct approve and delegate remain; no other card."
  claims: "aa678afb6d67945adf42e04be951563d35c57aeb15e2f295c9ab794dd6259aa1"
related: []
---

## What happens

The Nya token lets a holder approve a spender or choose a vote delegate with an ECDSA signature, or with a direct approve or delegate call. A holder whose account takes real code loses the signed paths; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x79ebc9a2ce02277a4b5b3a768b1c0a4ed75bd936#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x79ebc9a2ce02277a4b5b3a768b1c0a4ed75bd936#code) and delegate act for the caller without a signature.

## Reviewer notes

### Mechanism

This address is an ERC-1967 proxy of the Nya implementation (0x79ebc9a2...), a UUPS token that holds its own state here (supply, roles). permit (ERC20PermitUpgradeable.sol, line 49) recovers the signer with ECDSA.recover (line 66) and requires it to equal the owner (line 67) before _approve; delegateBySig (VotesUpgradeable.sol, line 165) recovers with ECDSA.recover (line 176) and delegates for the recovered signer. OpenZeppelin upgradeable 5.0.0 has no ERC-1271 branch: neither isValidSignature selector is in the implementation's code. approve (ERC20Upgradeable.sol, line 155) and delegate (VotesUpgradeable.sol, line 157) act for msg.sender. Under EIP-8151 the recovery returns nothing for an account with real code, so the signed paths refuse it; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the implementation code, and permit and delegateBySig call ECDSA.recover directly.
- Ruled out: an unused proxy: totalSupply() at this address is 1.9e30 base units, so the token has state here.
- Ruled out: another signed function: the only ECDSA recoveries in the source are permit and delegateBySig.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
