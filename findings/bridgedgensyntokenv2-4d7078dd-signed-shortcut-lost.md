---
id: bridgedgensyntokenv2-4d7078dd-signed-shortcut-lost
format: 2
title: Gensyn AI token holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit and signed delegation stop for a holder with real code; direct approve and delegate still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4d7078ddd6ccfed2f85db5b7d3ff16828d378d48'
  name: BridgedGensynTokenV2
  project: gensyn
  code: verified
  code_url: https://etherscan.io/address/0x4c76eef3978565be207669ce09a7fcb634317f46#code
  proxy_of: '0x4c76eef3978565be207669ce09a7fcb634317f46'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit and signed delegation stop once their account takes real code; direct approve and
  delegate keep working.
evidence_level: source
checks:
- id: permit-recover
  source: '0x4c76eef3978565be207669ce09a7fcb634317f46'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-cmp
  source: '0x4c76eef3978565be207669ce09a7fcb634317f46'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 65
  - 66
  has: revert ERC2612InvalidSigner(signer, owner);
  says: permit reverts unless the recovered address equals the owner
  for:
  - evidence-1
  - what
- id: deleg-recover
  source: '0x4c76eef3978565be207669ce09a7fcb634317f46'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  lines:
  - 170
  - 177
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates the votes of the address recovered with ECDSA
  for:
  - action
  - justification
  - what
- id: approve
  source: '0x4c76eef3978565be207669ce09a7fcb634317f46'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 145
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: delegate
  source: '0x4c76eef3978565be207669ce09a7fcb634317f46'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  lines:
  - 151
  - 153
  has: _delegate(account, delegatee);
  says: delegate moves the caller's votes without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: team
  source: '0x4c76eef3978565be207669ce09a7fcb634317f46'
  file: src/GensynToken.sol
  line: 20
  has: '@author Gensyn'
  says: the verified source names Gensyn as its author
  for:
  - project
  - what
- id: supply
  call: '0x4d7078ddd6ccfed2f85db5b7d3ff16828d378d48'
  fn: totalSupply()(uint256)
  is: '443326211187420000000000000'
  says: 'the token is in use: holders own about 443.3 million AI'
  for:
  - what
  - whose
- id: no-1271
  bytecode: '0x4c76eef3978565be207669ce09a7fcb634317f46'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the implementation code
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-4d7078dd, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: it is advice for holders, not a step for the team; it should read ''Tell holders that
    permit and signed delegation stop once their account takes real code; direct approve and delegate keep working.''
    (the card was edited after this answer)'
- who: reader-54, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Read the card and the refuter''s attempts. Gensyn''s bridged AI token proxy (about 443.3 million
    AI held) runs OpenZeppelin permit and delegateBySig, both ECDSA-only, while approve and delegate act for the
    caller directly. It breaks only if a holder moves its own account to code, so the old LOW becomes an INFORMATIONAL
    migration notice. The refuter objected that the action spoke to holders rather than the team; I reworded it
    to tell the team to tell holders, and added the refuter''s bytecode check that the ERC-1271 selector is absent,
    which the draft only asserted. project gensyn rests on the token''s own source author line.'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: permit/delegateBySig recover via ECDSA and must equal the owner (ERC20PermitUpgradeable.sol:64-66, VotesUpgradeable.sol:170-177); no 1626ba7e in bytecode; direct approve/delegate remain"
  claims: "219374f38b53d1a9cb2a1e96107403a6da2314b7c9325fdfc604cbf1ed1bc5e2"
related: []
---

## What happens

Gensyn's bridged AI token lets a holder approve a spender or delegate votes with an ECDSA signature. Once a holder's account takes real code, those signatures stop working; an EIP-7702 delegation keeps working. The holder can still call approve and delegate directly.

## Evidence

- [permit](https://etherscan.io/address/0x4c76eef3978565be207669ce09a7fcb634317f46#code) recovers the signer with ECDSA and requires it to equal the owner; there is no ERC-1271 path.
- [approve and delegate](https://etherscan.io/address/0x4c76eef3978565be207669ce09a7fcb634317f46#code) act for the caller without a signature.

## Reviewer notes

### Mechanism

The proxy runs BridgedGensynTokenV2 (GensynToken with OpenZeppelin ERC20Permit and ERC20Votes). permit (ERC20PermitUpgradeable lines 47-70) recovers the EIP-712 digest with ECDSA.recover and reverts unless the result equals owner, then approves. delegateBySig (VotesUpgradeable lines 159-178) recovers the signer and delegates its votes. Under EIP-8151 the recovery returns nothing for an account with real code, so permit reverts and delegateBySig cannot act for that holder. approve (ERC20Upgradeable line 143-145) and delegate (VotesUpgradeable lines 151-153) act for msg.sender with no signature, so nothing is locked. The token is a UUPS proxy; DEFAULT_ADMIN_ROLE authorises upgrades.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: no isValidSignature or SignatureChecker in the verified source.
- Ruled out: an unused address: initializer version 3 and a total supply of about 443.3 million AI at the block.
- Ruled out: a rated issue: ECDSA.recover forwards all gas to the precompile, no fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
