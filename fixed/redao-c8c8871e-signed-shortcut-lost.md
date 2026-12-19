---
id: redao-c8c8871e-signed-shortcut-lost
format: 2
title: REDAO holders whose accounts take real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc8c8871e3afd9e069479ca25040c29715aced9a1'
  name: REDAO
  code: verified
  code_url: https://etherscan.io/address/0x8b68a6951df7ca5639f22847d09aebbb6e3c3185#code
  proxy_of: '0x8b68a6951df7ca5639f22847d09aebbb6e3c3185'
  copies: 1
  upgradeable: 'yes'
  admin: '0xb0e8088ce8a45f381a129ce8994ce7b590a0a117'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit and delegateBySig stop once their account takes real code; approve and delegate
  keep working.
evidence_level: source
checks:
- id: permit-recover
  source: '0x8b68a6951df7ca5639f22847d09aebbb6e3c3185'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  lines:
  - 62
  - 63
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to equal the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegate-recover
  source: '0x8b68a6951df7ca5639f22847d09aebbb6e3c3185'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  lines:
  - 148
  - 155
  has: _delegate(signer, delegatee);
  says: delegateBySig recovers the signer with ECDSA and delegates its votes
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x8b68a6951df7ca5639f22847d09aebbb6e3c3185'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 143
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-body
  source: '0x8b68a6951df7ca5639f22847d09aebbb6e3c3185'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  lines:
  - 132
  - 133
  has: _delegate(_msgSender(), delegatee);
  says: delegate moves the caller's own votes without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x8b68a6951df7ca5639f22847d09aebbb6e3c3185'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x8b68a6951df7ca5639f22847d09aebbb6e3c3185'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0xc8c8871e3afd9e069479ca25040c29715aced9a1'
  fn: totalSupply()(uint256)
  is: '300000000000000000000000000'
  says: 'the token has a supply at this proxy: it is in use here'
  for:
  - what
- id: symbol
  call: '0xc8c8871e3afd9e069479ca25040c29715aced9a1'
  fn: symbol()(string)
  is: REDAO
  says: the token's symbol is REDAO
  for:
  - what
- id: not-paused
  call: '0xc8c8871e3afd9e069479ca25040c29715aced9a1'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-c8c8871e, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-120, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Added row: REDAO token proxy (300M supply): permit and delegateBySig check ECDSA only, no ERC-1271;
    approve and delegate stay open; pause stops only transfers. PQ-19 INFORMATIONAL. Refuter agrees; no corrections.'
- who: "reader-120"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and delegateBySig recover with ECDSA only, no ERC-1271 selector; approve and delegate act for the caller; pause guards transfers only"
  claims: "690aede41453b7a708a8ea70f2147106f8803e642d5c61478881d6482bfb0973"
related: []
---

## What happens

The REDAO token lets a holder approve a spender or delegate votes with an ECDSA signature, or by a direct call. A holder whose account takes real code can no longer sign either; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x8b68a6951df7ca5639f22847d09aebbb6e3c3185#code) and delegateBySig recover the signer with ECDSA and never ask the holder's account.
- [approve and delegate](https://etherscan.io/address/0x8b68a6951df7ca5639f22847d09aebbb6e3c3185#code) act for the caller without a signature.

## Reviewer notes

### Mechanism

The proxy runs REDAO (OpenZeppelin upgradeable ERC20 with Permit and Votes). permit (draft-ERC20PermitUpgradeable.sol, lines 56-65) checks the deadline, consumes the owner's nonce, recovers the signer with ECDSAUpgradeable.recover (which calls ecrecover with all gas) and requires it to equal owner before _approve. delegateBySig (ERC20VotesUpgradeable.sol, lines 147-155) checks the expiry, recovers the signer and requires the nonce to match before _delegate. Pause guards only token transfers (_beforeTokenTransfer, whenNotPaused), not _approve or _delegate, and paused() is false at the block. approve (ERC20Upgradeable.sol, lines 141-145) and delegate (ERC20VotesUpgradeable.sol, lines 132-134) do the same acts for msg.sender. Under EIP-8151 the recovery returns no address for an account with real code, so its permit and delegation signatures are refused; the direct calls stay open.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the implementation's code.
- Ruled out: an unused address: totalSupply() at this proxy is 300,000,000 REDAO (18 decimals) and its EIP-1967 slot names the implementation.
- Ruled out: a pause closing the signed path: paused() is false at the block, and the pause guards only transfers, not permit or delegateBySig.
- Ruled out: a fixed gas amount for the recovery: ECDSAUpgradeable.recover uses the ecrecover builtin, which forwards all gas.
- Ruled out: other signed functions: the source recovers signatures only in permit and delegateBySig.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
