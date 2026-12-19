---
id: concretetoken-0a092e54-signed-shortcut-lost
format: 2
title: Concrete Token permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0a092e544da31150b439a1aaa1a3a2214a867f46'
  name: ConcreteToken
  code: verified
  code_url: https://etherscan.io/address/0x433ca6f78bb69796c5208b427c419aad33aa0098#code
  proxy_of: '0x433ca6f78bb69796c5208b427c419aad33aa0098'
  copies: 1
  upgradeable: 'yes'
  admin: '0x4d6f1603753e05cfdec95f5b6ad25a032722f27e'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell CT holders whose accounts will take real code to call approve directly; permit stops working for them.
evidence_level: source
checks:
- id: impl
  storage: '0x0a092e544da31150b439a1aaa1a3a2214a867f46'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000433ca6f78bb69796c5208b427c419aad33aa0098'
  says: the proxy runs the ConcreteToken code at 0x433ca6f7
  for:
  - evidence-2
  - what
- id: name
  call: '0x0a092e544da31150b439a1aaa1a3a2214a867f46'
  fn: name()(string)
  is: Concrete Token
  says: the token's name is Concrete Token
  for:
  - what
- id: symbol
  call: '0x0a092e544da31150b439a1aaa1a3a2214a867f46'
  fn: symbol()(string)
  is: CT
  says: the token's symbol is CT
  for:
  - what
- id: supply
  call: '0x0a092e544da31150b439a1aaa1a3a2214a867f46'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: 1,000,000,000 CT are in supply, held by its holders
  for:
  - evidence-2
  - whose
- id: permit
  source: '0x433ca6f78bb69796c5208b427c419aad33aa0098'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 66
  - 69
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit reverts unless the ECDSA-recovered address is the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x433ca6f78bb69796c5208b427c419aad33aa0098'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 71
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's own allowance for the spender
  for:
  - evidence-1
  - what
  - whose
- id: ecrecover
  source: '0x433ca6f78bb69796c5208b427c419aad33aa0098'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile, which EIP-8151 changes
  for:
  - what
- id: approve
  source: '0x433ca6f78bb69796c5208b427c419aad33aa0098'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 150
  - 153
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-call
  call: '0x0a092e544da31150b439a1aaa1a3a2214a867f46'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '1'
  from: '0x000000000000000000000000000000000000dead'
  is: 'true'
  says: a plain address can call approve directly at the block
  for:
  - what
- id: no-1271
  bytecode: '0x433ca6f78bb69796c5208b427c419aad33aa0098'
  has: 1626ba7e
  absent: true
  says: the implementation has no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x433ca6f78bb69796c5208b427c419aad33aa0098'
  has: 20c13b0b
  absent: true
  says: the implementation has no legacy ERC-1271 selector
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
- who: r-0a092e54, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-54, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Read the card and the refuter''s attempts. Concrete Token (CT), an upgradeable proxy with 1,000,000,000
    CT in supply, accepts permit only from the owner''s ECDSA signature, with neither ERC-1271 selector in its implementation,
    while approve works by a direct call; the contract''s other functions are role-gated and recover no signature.
    It breaks only if a holder moves its own account to code, so the old LOW becomes an INFORMATIONAL migration
    notice. project stays empty: no check names the team. The refuter agreed.'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: permit recovers only by ECDSA and reverts unless signer==owner (ERC20PermitUpgradeable.sol:66-69), no ERC-1271 selector in bytecode, and approve stays open: PQ-19 fits"
  claims: "5477372908f79e58aeb47aa7e531bf72c809847db16d8d3b995dc34ac33097c5"
related: []
---

## What happens

Concrete Token (CT) lets a holder approve a spender by an ECDSA signature that anyone can submit. A holder whose account takes real code loses this signed path; an EIP-7702 delegation keeps it, and approve keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x433ca6f78bb69796c5208b427c419aad33aa0098#code) approves only if the ECDSA-recovered address is the owner; approve does the same for the caller.
- [Concrete Token](https://etherscan.io/address/0x0a092e544da31150b439a1aaa1a3a2214a867f46#code) runs this code, with 1,000,000,000 CT in supply.

## Reviewer notes

### Mechanism

The proxy 0x0a092e54 (EIP-1967 slot -> ConcreteToken 0x433ca6f7) runs OpenZeppelin ERC20PermitUpgradeable.permit: it checks the deadline, builds the EIP-712 digest with the owner's nonce, recovers the signer with ECDSA.recover (line 66) and reverts unless it equals owner (line 67), then _approve(owner, spender, value) (line 71). ECDSA.recover calls the ecrecover builtin with no fixed gas amount (ECDSA.sol line 148) and reverts on the zero address, so under EIP-8151 an owner whose account has real code gets a revert; an EIP-7702 delegation still recovers. The direct equivalent is ERC20Upgradeable.approve (lines 150-154), which sets the caller's allowance; a call from a plain address returns true at the block. ConcreteToken adds mint (MINTER_ROLE), initializeV2 and a UUPS upgrade gated by DEFAULT_ADMIN_ROLE; none of them touches a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit compares only with ECDSA.recover (lines 66-67), and neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the implementation's runtime code.
- Ruled out: a fixed gas amount on the recovery: OpenZeppelin ECDSA uses the ecrecover builtin, which forwards no fixed gas amount; nothing breaks here without an account migrating.
- Ruled out: an unused address: this proxy is initialized and in use, with 1,000,000,000 CT in supply (equal to its cap); the implementation 0x433ca6f7 is used through it.
- Ruled out: other signed paths: ConcreteToken's own functions (mint, initializeV2, _authorizeUpgrade) are role-gated by msg.sender and recover no signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
