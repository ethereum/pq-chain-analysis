---
id: fautor-d6c7bb85-signed-shortcut-lost
format: 2
title: Fautor token permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder that moves to real code loses permit and signed delegation but keeps approve and delegate;
  nothing locks.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd6c7bb8531295e88d364ea67d5d1acc7d3f87454'
  name: Fautor
  code: verified
  code_url: https://etherscan.io/address/0x807f7d9e85c4171b43fc080a865be0cfe80391e0#code
  proxy_of: '0x807f7d9e85c4171b43fc080a865be0cfe80391e0'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 66
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve and delegate directly instead of signing permits.
evidence_level: source
checks:
- id: name
  call: '0xd6c7bb8531295e88d364ea67d5d1acc7d3f87454'
  fn: name()(string)
  is: Fautor
  says: the token is named Fautor
  for:
  - what
- id: impl
  storage: '0xd6c7bb8531295e88d364ea67d5d1acc7d3f87454'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000807f7d9e85c4171b43fc080a865be0cfe80391e0'
  says: the proxy runs the Fautor implementation
  for:
  - evidence-3
- id: inherits
  source: '0x807f7d9e85c4171b43fc080a865be0cfe80391e0'
  file: contracts/fautor_token.sol
  line: 15
  has: ERC20PermitUpgradeable, ERC20VotesUpgradeable
  says: Fautor inherits OpenZeppelin's permit and votes extensions
  for:
  - what
- id: permit-recover
  source: '0x807f7d9e85c4171b43fc080a865be0cfe80391e0'
  file: https://github.com/OpenZeppelin/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: permit-match
  source: '0x807f7d9e85c4171b43fc080a865be0cfe80391e0'
  file: https://github.com/OpenZeppelin/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered signer must be the owner named in the call
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: permit-approve
  source: '0x807f7d9e85c4171b43fc080a865be0cfe80391e0'
  file: https://github.com/OpenZeppelin/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 74
  has: _approve(owner, spender, value);
  says: permit then sets the owner's allowance
  for:
  - evidence-1
- id: approve
  source: '0x807f7d9e85c4171b43fc080a865be0cfe80391e0'
  file: https://github.com/OpenZeppelin/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 141
  - 143
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance through the same routine, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: delegate-sig
  source: '0x807f7d9e85c4171b43fc080a865be0cfe80391e0'
  file: https://github.com/OpenZeppelin/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20VotesUpgradeable.sol
  lines:
  - 182
  - 189
  has: _delegate(signer, delegatee);
  says: delegateBySig recovers the signer with ECDSA and delegates its votes
  for:
  - evidence-2
  - justification
  - what
- id: delegate-direct
  source: '0x807f7d9e85c4171b43fc080a865be0cfe80391e0'
  file: https://github.com/OpenZeppelin/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20VotesUpgradeable.sol
  lines:
  - 166
  - 167
  has: _delegate(_msgSender(), delegatee);
  says: delegate lets the caller delegate its own votes without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecdsa-zero
  source: '0x807f7d9e85c4171b43fc080a865be0cfe80391e0'
  file: https://github.com/OpenZeppelin/openzeppelin-contracts-upgradeable/contracts/utils/cryptography/ECDSAUpgradeable.sol
  lines:
  - 139
  - 141
  has: if (signer == address(0)) {
  says: a recovery that returns nothing is an invalid signature
  for:
  - what
- id: approve-call
  call: '0xd6c7bb8531295e88d364ea67d5d1acc7d3f87454'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0x000000000000000000000000000000000000bEEF'
  is: true
  says: any account can call approve directly at the block
  for:
  - action
  - what
- id: supply
  call: '0xd6c7bb8531295e88d364ea67d5d1acc7d3f87454'
  fn: totalSupply()(uint256)
  is: '2500000000000000000000000000'
  says: 2.5 billion tokens exist at the block
  for:
  - evidence-3
  - whose
- id: paused
  call: '0xd6c7bb8531295e88d364ea67d5d1acc7d3f87454'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - evidence-3
- id: no-1271
  selector: '0x807f7d9e85c4171b43fc080a865be0cfe80391e0'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-d6c7bb85, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-42, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Fautor token proxy in use (implementation 0x807f7d9e, removed in batch 2 as not in use): permit
    and delegateBySig recover the signer with OpenZeppelin ECDSA, no ERC-1271; approve and delegate stay direct
    and the pause does not block them. A holder whose account takes real code loses only the signed paths. A migration
    notice: INFORMATIONAL PQ-19 (was LOW). Supply 2.5 billion. No corrections by the reader; refuter agreed.'
- who: "reader-42"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and delegateBySig recover via ECDSA (ERC20PermitUpgradeable:71-74, ERC20VotesUpgradeable:182-189) beside approve/delegate (141-143, 166-167); all checks ok, no 1271"
  claims: "cb6a32a374cc0c11799df86192bd1d7a51ac9bbcc149220c4a9208cd19f3ac28"
related: []
---

## What happens

The Fautor token lets a holder approve a spender by an ECDSA-signed permit or by calling approve, and delegate votes by signature or directly. A holder whose account takes real code loses both signed paths and keeps the direct calls; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x807f7d9e85c4171b43fc080a865be0cfe80391e0#code) recovers the signer with ECDSA and sets the allowance only if it is the owner; approve takes no signature.
- [delegateBySig](https://etherscan.io/address/0x807f7d9e85c4171b43fc080a865be0cfe80391e0#code) delegates the recovered signer's votes; delegate does the same for the caller.
- [The token](https://etherscan.io/address/0xd6c7bb8531295e88d364ea67d5d1acc7d3f87454#readProxyContract) has a supply of 2,500,000,000 and is not paused at the block.

## Reviewer notes

### Mechanism

The proxy delegates to Fautor, an OpenZeppelin upgradeable ERC20 with Permit and Votes. permit (ERC20PermitUpgradeable lines 71-74) recovers the EIP-712 Permit digest with ECDSAUpgradeable.recover, requires the signer to equal owner and calls _approve(owner, spender, value). approve (ERC20Upgradeable lines 141-143) calls the same _approve with the caller as owner, without a signature. delegateBySig (ERC20VotesUpgradeable lines 182-189) recovers the signer and delegates its votes; delegate (lines 166-167) does the same for the caller. ECDSAUpgradeable.recover uses Solidity's ecrecover (line 139), which forwards the available gas, and reverts when the result is zero (lines 140-141). Under EIP-8151 a holder whose account has real code recovers to nothing, so permit and delegateBySig revert for it; approve and delegate stay open. _approve and _delegate do not pass through the pause hook, and at the block paused() is false. At block 26,438,999 the EIP-1967 slot points to 0x807f7d9e85c4171b43fc080a865be0cfe80391e0 and totalSupply is 2.5 billion tokens.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the implementation has no isValidSignature(bytes32,bytes) selector, and permit compares the recovered address directly with the owner (line 72).
- Ruled out: a failure with nobody migrating: recovery goes through Solidity's ecrecover with the available gas; no fixed gas amount is in the source.
- Ruled out: an unused address: the proxy is initialized and in use, with a supply of 2.5 billion tokens at the block; the implementation itself was removed as not in use.
- Ruled out: a closed path: the token is not paused at the block, and the pause does not touch permit, approve or delegation.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
