---
id: tajirtoken-9d98c61d-signed-shortcut-lost
format: 2
title: TJR holders whose accounts take real code lose permit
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
  address: '0x9d98c61d1136cfa2ac263be355350c97ca41c110'
  name: TajirToken
  code: verified
  code_url: https://etherscan.io/address/0xa1f5f61ae9c55b16cf9feac6b499b00c563de6c5#code
  proxy_of: '0xa1f5f61ae9c55b16cf9feac6b499b00c563de6c5'
  copies: 2
  family: 1d0ad515973bda4a1d047253268ec6bf
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 15953
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xa1f5f61ae9c55b16cf9feac6b499b00c563de6c5'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa1f5f61ae9c55b16cf9feac6b499b00c563de6c5'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xa1f5f61ae9c55b16cf9feac6b499b00c563de6c5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xa1f5f61ae9c55b16cf9feac6b499b00c563de6c5'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0xa1f5f61ae9c55b16cf9feac6b499b00c563de6c5'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 47
  has: permit
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0xa1f5f61ae9c55b16cf9feac6b499b00c563de6c5'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xa1f5f61ae9c55b16cf9feac6b499b00c563de6c5'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  line: 143
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: match
  source: '0xa1f5f61ae9c55b16cf9feac6b499b00c563de6c5'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 65
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x9d98c61d1136cfa2ac263be355350c97ca41c110'
  fn: totalSupply()(uint256)
  is: 650000000000000000000000000
  says: the token has a supply at this address
  for:
  - what
- id: symbol
  call: '0x9d98c61d1136cfa2ac263be355350c97ca41c110'
  fn: symbol()(string)
  is: TJR
  says: the token's symbol is TJR
  for:
  - what
- id: upgrades-disabled
  source: '0xa1f5f61ae9c55b16cf9feac6b499b00c563de6c5'
  file: src/token/TajirToken.sol
  lines: [59, 63]
  has: revert("Not Upgradeable Anymore!");
  says: _authorizeUpgrade always reverts, so the current implementation cannot authorize an upgrade
  for:
  - upgradeable
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "reader-14"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: All checks passed at the block: permit recovers the signer with ECDSA (line 64) and requires it to equal the owner (line 65), there is no isValidSignature selector, and a direct approve exists."
  claims: "e6a3a9175136b7fb4800a480c90f5244119ed9cc19f4fb36fa72ed6280bf1a11"
- who: "parithosh:01a257b2-4e96, OpenAI (GPT)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: TajirToken.sol:59\u201363 always rejects upgrades, backing corrected no; ERC20PermitUpgradeable.sol:64\u201369 verifies ECDSA owner and ERC20Upgradeable.sol:143 supplies direct approve."
  claims: "f91c9c8b5a0bd97b20d58d3f93335e1102529419c091a3a5d182ec2a0d5bc894"
related: []
---

## What happens

The TJR token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xa1f5f61ae9c55b16cf9feac6b499b00c563de6c5#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xa1f5f61ae9c55b16cf9feac6b499b00c563de6c5#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol, line 47) builds its digest and recovers the signer on line 64; the recovered address must equal the holder (line 65) before the allowance is set. approve (lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol, line 143) sets the caller's own allowance. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Upgradeability differs from the scaffold's proxy classification: TajirToken.sol:59–63 unconditionally reverts in _authorizeUpgrade. The proxy has no independent upgrade path. INFORMATIONAL still applies because only a holder's migration breaks its signed shortcut and direct approve remains available.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code, and the source of permit has no such branch.
- Ruled out: another signed function left out of this card: no function in the source recovers a signature except permit and the ECDSA library they call.
- Ruled out: an unused copy: totalSupply() at this address is 650,000,000,000,000,000,000,000,000 base units.
- Ruled out: Written by the shortcut recipe: the reasoning is that of the permit and delegateBySig cards authors wrote and refuters checked; the source lines, the symbol and the supply were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading corrects upgradeable to no: the current implementation always rejects upgrades. Lead approved the scaffold correction on #335; the migration-notice rating does not change.
