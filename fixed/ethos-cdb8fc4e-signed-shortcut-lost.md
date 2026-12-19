---
id: ethos-cdb8fc4e-signed-shortcut-lost
format: 2
title: ETHOS holders whose accounts take real code lose permit and signed delegation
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
  address: '0xcdb8fc4ef27dfeaba9b31899a9d165398bf97b9e'
  name: Ethos
  code: verified
  code_url: https://etherscan.io/address/0x6d54498c29f5d7f9fb2591f9e286e18516bf10fd#code
  proxy_of: '0x6d54498c29f5d7f9fb2591f9e286e18516bf10fd'
  copies: 1
  upgradeable: 'yes'
  admin: '0x7279cd55633ced60a0cf2858f4f1e05a04c91705'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit and delegateBySig stop once their account takes real code; approve and delegate
  keep working.
evidence_level: source
checks:
- id: permit-recover
  source: '0x6d54498c29f5d7f9fb2591f9e286e18516bf10fd'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  lines:
  - 71
  - 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to equal the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x6d54498c29f5d7f9fb2591f9e286e18516bf10fd'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 74
  has: _approve(owner, spender, value);
  says: permit sets an allowance over the holder's own tokens
  for:
  - whose
- id: delegate-recover
  source: '0x6d54498c29f5d7f9fb2591f9e286e18516bf10fd'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  lines:
  - 161
  - 168
  has: _delegate(signer, delegatee);
  says: delegateBySig recovers the signer with ECDSA and delegates that signer's votes
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-body
  source: '0x6d54498c29f5d7f9fb2591f9e286e18516bf10fd'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 145
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: delegate-body
  source: '0x6d54498c29f5d7f9fb2591f9e286e18516bf10fd'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  lines:
  - 145
  - 147
  has: _delegate(_msgSender(), delegatee);
  says: delegate moves the caller's own votes without a signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: approve-fn
  selector: '0x6d54498c29f5d7f9fb2591f9e286e18516bf10fd'
  fn: approve(address,uint256)
  says: the running code has a direct approve
  for:
  - evidence-3
- id: delegate-fn
  selector: '0x6d54498c29f5d7f9fb2591f9e286e18516bf10fd'
  fn: delegate(address)
  says: the running code has a direct delegate
  for:
  - evidence-3
- id: no-1271
  bytecode: '0x6d54498c29f5d7f9fb2591f9e286e18516bf10fd'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x6d54498c29f5d7f9fb2591f9e286e18516bf10fd'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0xcdb8fc4ef27dfeaba9b31899a9d165398bf97b9e'
  fn: totalSupply()(uint256)
  is: '5000000000000000000000000000'
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: symbol
  call: '0xcdb8fc4ef27dfeaba9b31899a9d165398bf97b9e'
  fn: symbol()(string)
  is: ETHOS
  says: the token's symbol is ETHOS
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
- who: r-cdb8fc4e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ETHOS token proxy: permit and delegateBySig accept ECDSA only; approve and delegate stay open by
    direct call. Owner is a live EOA. INFORMATIONAL PQ-19, project left empty. Refuter agreed; no corrections.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and delegateBySig require ECDSAUpgradeable.recover's signer (Permit:71-72, Votes:161-168), no 1271 selector; approve and delegate act for msg.sender; no guard pauses them"
  claims: "197528d5b5803000e063a7e3d85b9cfc6bf94a8fe682a2874cf8dac5b1399983"
related: []
---

## What happens

The ETHOS token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call, and delegate votes by signature or by a direct call. A holder whose account takes real code loses both signed ways; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x6d54498c29f5d7f9fb2591f9e286e18516bf10fd#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [delegateBySig](https://etherscan.io/address/0x6d54498c29f5d7f9fb2591f9e286e18516bf10fd#code) delegates the votes of whichever address the ECDSA signature recovers.
- [approve and delegate](https://etherscan.io/address/0x6d54498c29f5d7f9fb2591f9e286e18516bf10fd#code) act for the caller without a signature.

## Reviewer notes

### Mechanism

The proxy runs the Ethos implementation (OpenZeppelin upgradeable ERC20 with Permit and Votes). permit (draft-ERC20PermitUpgradeable.sol, lines 56-74) recovers the signer with ECDSAUpgradeable.recover on line 71, requires it to equal owner on line 72, then sets owner's allowance on line 74. delegateBySig (ERC20VotesUpgradeable.sol, lines 152-168) recovers the signer on lines 161-166 and delegates that signer's votes. approve (ERC20Upgradeable.sol, lines 141-145) and delegate (ERC20VotesUpgradeable.sol, lines 145-147) do the same acts for msg.sender. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; ECDSAUpgradeable reverts on that. The Solidity ecrecover call forwards all gas, so nothing fails with nobody migrating.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the implementation's code, and permit and delegateBySig have no such branch.
- Ruled out: an unused proxy: totalSupply() at this address is 5,000,000,000 ETHOS (5e27 base units).
- Ruled out: a fixed gas amount for the recovery: the library uses Solidity's ecrecover, which forwards all remaining gas.
- Ruled out: other signed functions: no other function in the implementation's source recovers a signature; the owner-only mint, snapshot and upgrade paths use msg.sender.
- Ruled out: the owner key: owner() is 0x7279cd55633ced60a0cf2858f4f1e05a04c91705, an account without code with nonce 253; it gates upgrades and minting, not the signed paths.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
