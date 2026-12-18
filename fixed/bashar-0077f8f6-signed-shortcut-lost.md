---
id: bashar-0077f8f6-signed-shortcut-lost
format: 2
title: BASHAR token holders whose accounts take real code lose permit and delegateBySig
status: confirmed
severity: INFORMATIONAL
justification: Only holders who move to real code lose the signed path; approve and delegate stay open to them.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0077f8f6235178866f5f6273f5263cdcd3c88e01'
  name: Bashar
  code: verified
  code_url: https://etherscan.io/address/0xde558999861b4b4efe655ea481363fd3ede2dec6#code
  proxy_of: '0xde558999861b4b4efe655ea481363fd3ede2dec6'
  copies: 2
  family: 3f8ddd082ab7abdc43d7356a01688707
  upgradeable: 'yes'
  admin: '0xdb164e09f86f54e4c9a41120647d6a40f0d8ec5a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that move to real code to call approve and delegate directly; an EIP-7702 delegation keeps
  permit working.
evidence_level: source
checks:
- id: name
  call: '0x0077f8f6235178866f5f6273f5263cdcd3c88e01'
  fn: name()(string)
  args: []
  is: BASHAR DAO
  says: the proxy answers as the BASHAR DAO token
  for:
  - what
- id: supply
  call: '0x0077f8f6235178866f5f6273f5263cdcd3c88e01'
  fn: totalSupply()(uint256)
  args: []
  is: '19630000000000000000000000000000'
  says: the token has a supply of 19.63 trillion tokens at the block
  for:
  - notes
- id: not-paused
  call: '0x0077f8f6235178866f5f6273f5263cdcd3c88e01'
  fn: paused()(bool)
  args: []
  is: false
  says: transfers and approvals are not paused at the block
  for:
  - notes
- id: permit
  source: '0xde558999861b4b4efe655ea481363fd3ede2dec6'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  lines:
  - 63
  - 64
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signature with ECDSA and requires it to be the owner's
  for:
  - evidence-1
  - justification
  - what
- id: delegate-sig
  source: '0xde558999861b4b4efe655ea481363fd3ede2dec6'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  lines:
  - 156
  - 163
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates the votes of the address ECDSA recovers
  for:
  - evidence-2
  - justification
  - what
- id: approve
  source: '0xde558999861b4b4efe655ea481363fd3ede2dec6'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 138
  - 139
  has: _approve(_msgSender(), spender, amount);
  says: approve sets an allowance for the caller without a signature
  for:
  - action
  - justification
  - what
- id: delegate
  source: '0xde558999861b4b4efe655ea481363fd3ede2dec6'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  lines:
  - 140
  - 141
  has: _delegate(_msgSender(), delegatee);
  says: delegate delegates the caller's votes without a signature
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
- who: r-0077f8f6, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-149, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Bashar (BASHAR DAO token, ERC-1967 proxy of 0xde558999): permit and delegateBySig accept only ECDSA,
    beside direct approve and delegate: PQ-19, INFORMATIONAL. Live at the block: not paused, supply 19.63 trillion,
    owner a live account that can upgrade. whose empty ($0). Refuter agreed; no corrections.'
- who: "reader-149"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (draft-ERC20PermitUpgradeable.sol:63-64) and delegateBySig (ERC20VotesUpgradeable.sol:156-163) are ECDSA-only with no ERC-1271; approve and delegate stay direct; paused() false"
  claims: "33b8056d12e2753ae02da483fea124cb880827f1aeeccb861186bafc20815730"
related: []
---

## What happens

The BASHAR DAO token lets a holder approve a spender with a permit and delegate votes with delegateBySig, both signed with ECDSA. A holder whose account takes real code loses both signed paths; approve and delegate by a direct call still work.

## Evidence

- [permit](https://etherscan.io/address/0xde558999861b4b4efe655ea481363fd3ede2dec6#code) requires the ECDSA-recovered signer to equal the owner; no ERC-1271 path.
- [delegateBySig](https://etherscan.io/address/0xde558999861b4b4efe655ea481363fd3ede2dec6#code) delegates the votes of whichever address ECDSA recovers.

## Reviewer notes

### Mechanism

The proxy runs Bashar, an OpenZeppelin upgradeable ERC20 with Permit, Votes and VotesComp. permit (draft-ERC20PermitUpgradeable, lines 48-67) recovers the EIP-712 signature with ECDSA and requires signer == owner, then calls _approve. delegateBySig (ERC20VotesUpgradeable, lines 147-164) recovers the signer and delegates that signer's votes. Under EIP-8151 a holder whose account has real code gets no recovery, so permit reverts and delegateBySig cannot recover that holder; an EIP-7702 delegation still recovers. approve (ERC20Upgradeable, lines 138-141) and delegate (ERC20VotesUpgradeable, lines 140-142) do the same acts for msg.sender without a signature. At the block the token is live: not paused (Bashar exposes no pause function), supply 19,630,000,000,000 BASHAR, owner an EOA that can upgrade the code (_authorizeUpgrade, line 96).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit and delegateBySig have none, and isValidSignature appears nowhere in the verified source.
- Ruled out: a dormant or closed path: paused() is false at the block and the contract exposes no function that calls _pause.
- Ruled out: a break with nobody migrating: the code forwards all gas to the recovery through ECDSA.recover, and no fixed gas amount appears on the signed paths.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
