---
id: spectoken-adf7c355-signed-shortcut-lost
format: 2
title: SPEC holders whose accounts take real code lose permit and signed delegation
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
  address: '0xadf7c35560035944e805d98ff17d58cde2449389'
  name: SpecToken
  code: verified
  code_url: https://etherscan.io/address/0x947a111bcc4b07facd27c8ae049fa4d9b989e230#code
  proxy_of: '0x947a111bcc4b07facd27c8ae049fa4d9b989e230'
  copies: 1
  upgradeable: 'yes'
  admin: '0x42bd4cd20e19d529f62b1609cf9303909e1596a1'
value:
  usd: 18
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit and delegateBySig stop once their account takes real code; direct approve and delegate
  keep working.
evidence_level: source
checks:
- id: name
  call: '0xadf7c35560035944e805d98ff17d58cde2449389'
  fn: name()(string)
  is: Spectral Token
  says: the proxy is the Spectral Token
  for:
  - what
- id: supply
  call: '0xadf7c35560035944e805d98ff17d58cde2449389'
  fn: totalSupply()(uint256)
  is: '100000000000000000000000000'
  says: 100,000,000 SPEC (18 decimals) are outstanding at the block
  for:
  - what
- id: not-paused
  call: '0xadf7c35560035944e805d98ff17d58cde2449389'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - what
- id: transfers
  logs: '0xadf7c35560035944e805d98ff17d58cde2449389'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26437000
  to: 26438999
  count: 3
  says: SPEC moved 3 times in the 2,000 blocks before the block
  for:
  - notes
- id: impl
  storage: '0xadf7c35560035944e805d98ff17d58cde2449389'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000947a111bcc4b07facd27c8ae049fa4d9b989e230'
  says: the proxy runs SpecToken at the block
  for:
  - evidence-1
  - evidence-2
  - evidence-3
  - what
- id: permit-sel
  selector: '0x947a111bcc4b07facd27c8ae049fa4d9b989e230'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - what
- id: bysig-sel
  selector: '0x947a111bcc4b07facd27c8ae049fa4d9b989e230'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - what
- id: permit-recover
  source: '0x947a111bcc4b07facd27c8ae049fa4d9b989e230'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x947a111bcc4b07facd27c8ae049fa4d9b989e230'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the owner named in the call
  for:
  - evidence-1
  - what
- id: permit-set
  source: '0x947a111bcc4b07facd27c8ae049fa4d9b989e230'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 74
  has: _approve(owner, spender, value);
  says: a valid permit sets the holder's allowance
  for:
  - evidence-1
- id: approve-direct
  source: '0x947a111bcc4b07facd27c8ae049fa4d9b989e230'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 143
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: bysig-recover
  source: '0x947a111bcc4b07facd27c8ae049fa4d9b989e230'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  line: 182
  has: address signer = ECDSAUpgradeable.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bysig-acts
  source: '0x947a111bcc4b07facd27c8ae049fa4d9b989e230'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  line: 189
  has: _delegate(signer, delegatee);
  says: the votes delegated are the recovered signer's
  for:
  - evidence-2
- id: delegate-direct
  source: '0x947a111bcc4b07facd27c8ae049fa4d9b989e230'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  lines:
  - 166
  - 167
  has: _delegate(_msgSender(), delegatee);
  says: delegate delegates the caller's own votes with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: ecdsa-zero
  source: '0x947a111bcc4b07facd27c8ae049fa4d9b989e230'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 139
  - 142
  has: return (address(0), RecoverError.InvalidSignature);
  says: a recovery that returns no address is an error, which recover turns into a revert
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x947a111bcc4b07facd27c8ae049fa4d9b989e230'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x947a111bcc4b07facd27c8ae049fa4d9b989e230'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-adf7c355, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Proxy row added in this review (Spectral SPEC, implementation 0x947a111b removed): permit and
    delegateBySig ECDSA only beside approve and delegate; 100M SPEC, in use. INFORMATIONAL PQ-19, liveness, whose
    not established. Refuter agreed.'
related: []
---

## What happens

The Spectral token lets holders of its 100,000,000 SPEC approve a spender and delegate votes by ECDSA signature (permit, delegateBySig) or by direct approve and delegate calls. A holder whose account takes real code can no longer use the signed ways; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x947a111bcc4b07facd27c8ae049fa4d9b989e230#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [delegateBySig](https://etherscan.io/address/0x947a111bcc4b07facd27c8ae049fa4d9b989e230#code) recovers the signer with ECDSA, reverts on a zero result and delegates that signer's votes.
- [approve and delegate](https://etherscan.io/address/0x947a111bcc4b07facd27c8ae049fa4d9b989e230#code) act for the caller and take no signature.

## Reviewer notes

### Mechanism

The address is an ERC-1967 (UUPS) proxy whose implementation slot holds SpecToken at the block; owner() is 0x42bd4cd2...96a1, and _authorizeUpgrade is onlyOwner. SpecToken overrides neither permit nor the votes functions (it adds a vesting whitelist, a staking address, pause and timestamp clock). permit (ERC20PermitUpgradeable 56-75) builds the EIP-712 digest with the owner's nonce, recovers the signer with ECDSAUpgradeable.recover (71), requires it to equal the owner named in the call (72) and sets that owner's allowance (74). approve (ERC20Upgradeable 141-145) sets the caller's own allowance with no signature. delegateBySig (ERC20VotesUpgradeable 173-190) recovers the signer (182), uses the signer's nonce and delegates the signer's votes (189); delegate (166-168) delegates the caller's own votes. ecrecover (ECDSAUpgradeable 139) returning zero is an error that recover turns into a revert. Under EIP-8151 a holder whose account has real code recovers to nothing, so its permit and delegateBySig revert; approve and delegate from the account itself keep working. The token is not paused at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector (0x1626ba7e, 0x20c13b0b) is in the implementation's runtime code, and permit and delegateBySig have no such branch.
- Ruled out: another signed function: SpecToken.sol has no recovery of its own; its owner functions check msg.sender.
- Ruled out: a fixed gas amount on the recovery: ECDSAUpgradeable uses Solidity's plain ecrecover, which sets no fixed gas amount.
- Ruled out: something that breaks with nobody migrating: this row was added in review and the dossier lists no replay or traced recovery.
- Ruled out: the held value as the exposure: the tool's figure is what the token address itself holds; holders' balances make up the 100,000,000 SPEC, and nothing of theirs is locked since approve and delegate stay open.
- Ruled out: the implementation 0x947a111bcc4b07facd27c8ae049fa4d9b989e230 as its own row: removed in review as never initialized; this proxy is where holders' balances live.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
