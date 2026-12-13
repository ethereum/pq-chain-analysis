---
id: ageurnameable-1a7e4e63-signed-shortcut-lost
format: 2
title: EURA permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1a7e4e63778b4f12a199c062f3efdd288afcbce8'
  name: AgEURNameable
  project: angle
  code: verified
  code_url: https://etherscan.io/address/0xc3ef7ed4f97450ae8da2473068375788bdeb5c5c#code
  proxy_of: '0xc3ef7ed4f97450ae8da2473068375788bdeb5c5c'
  copies: 1
  upgradeable: 'yes'
  admin: '0x1d941ef0d3bba4ad67dbfbcee5262f4cee53a32b'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell EURA holders whose accounts will take real code to call approve directly; permit stops for them.
evidence_level: source
checks:
- id: impl
  storage: '0x1a7e4e63778b4f12a199c062f3efdd288afcbce8'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000c3ef7ed4f97450ae8da2473068375788bdeb5c5c'
  says: the proxy runs the AgEURNameable code at 0xc3ef7ed4
  for:
  - evidence-2
  - what
- id: name
  call: '0x1a7e4e63778b4f12a199c062f3efdd288afcbce8'
  fn: name()(string)
  is: EURA (previously agEUR)
  says: the token's name is EURA (previously agEUR)
  for:
  - evidence-2
- id: symbol
  call: '0x1a7e4e63778b4f12a199c062f3efdd288afcbce8'
  fn: symbol()(string)
  is: EURA
  says: the token's symbol is EURA
  for:
  - what
- id: supply
  call: '0x1a7e4e63778b4f12a199c062f3efdd288afcbce8'
  fn: totalSupply()(uint256)
  is: '1300968812054613665752255'
  says: about 1,300,969 EURA are in supply, held by its holders
  for:
  - evidence-2
  - whose
- id: permit
  source: '0xc3ef7ed4f97450ae8da2473068375788bdeb5c5c'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  lines:
  - 71
  - 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit requires the ECDSA-recovered address to be the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xc3ef7ed4f97450ae8da2473068375788bdeb5c5c'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 74
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's own allowance for the spender
  for:
  - evidence-1
  - what
  - whose
- id: ecrecover
  source: '0xc3ef7ed4f97450ae8da2473068375788bdeb5c5c'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 171
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile, which EIP-8151 changes
  for:
  - what
- id: approve
  source: '0xc3ef7ed4f97450ae8da2473068375788bdeb5c5c'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 145
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-call
  call: '0x1a7e4e63778b4f12a199c062f3efdd288afcbce8'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '1'
  from: '0x000000000000000000000000000000000000dead'
  is: 'true'
  says: a plain address can call approve directly at the block
  for:
  - justification
  - what
- id: no-1271
  bytecode: '0xc3ef7ed4f97450ae8da2473068375788bdeb5c5c'
  has: 1626ba7e
  absent: true
  says: the implementation has no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xc3ef7ed4f97450ae8da2473068375788bdeb5c5c'
  has: 20c13b0b
  absent: true
  says: the implementation has no legacy ERC-1271 selector
  for:
  - notes
- id: team
  source: '0xc3ef7ed4f97450ae8da2473068375788bdeb5c5c'
  file: contracts/agToken/nameable/AgEURNameable.sol
  line: 8
  has: '@author Angle Labs, Inc.'
  says: 'the verified source names the team: Angle Labs'
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-1a7e4e63, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EURA (agEUR) proxy, implementation 0xc3ef7ed4: OpenZeppelin permit accepts only an ECDSA signature,
    no ERC-1271; direct approve still works. Breaks only if a holder moves to real code. LOW to INFORMATIONAL, PQ-19
    migration notice. Project angle from the verified source. Refuter agrees.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: permit requires ECDSA-recovered signer == owner (draft-ERC20PermitUpgradeable.sol:71-72) and bytecode lacks ERC-1271; approve (ERC20Upgradeable.sol:141-145) uses msg.sender and succeeds: PQ-19 fits."
  claims: "4abe28d10e9ae382ad416577065dd010790317559e17db380fb9c73a34d15b15"
related: []
---

## What happens

The EURA token lets a holder approve a spender by an ECDSA signature that anyone can submit. A holder whose account takes real code loses this signed path; an EIP-7702 delegation keeps it, and approve keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xc3ef7ed4f97450ae8da2473068375788bdeb5c5c#code) approves only if the ECDSA-recovered address is the owner; approve does the same for the caller.
- [EURA](https://etherscan.io/address/0x1a7e4e63778b4f12a199c062f3efdd288afcbce8#code) runs this code, with about 1,300,969 EURA in supply.

## Reviewer notes

### Mechanism

The proxy 0x1a7e4e63 (EIP-1967 slot -> AgEURNameable 0xc3ef7ed4) inherits OpenZeppelin ERC20PermitUpgradeable. permit (draft-ERC20PermitUpgradeable.sol lines 56-75) checks the deadline, builds the EIP-712 digest with the owner's nonce, recovers the signer with ECDSAUpgradeable.recover (line 71), requires signer == owner (line 72) and calls _approve(owner, spender, value) (line 74). ECDSAUpgradeable.tryRecover calls the ecrecover builtin (line 171) with no fixed gas amount and rejects the zero address (line 172), so under EIP-8151 a holder whose account has real code gets a revert; an EIP-7702 delegation still recovers. The direct equivalent is ERC20Upgradeable.approve (lines 141-145), which uses msg.sender; a call of approve from a plain address succeeds at the block. The token's name is EURA (previously agEUR), symbol EURA, total supply 1,300,968.81 EURA.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit compares only with ECDSA recovery (line 72), and neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the implementation's runtime code.
- Ruled out: a fixed gas amount on the recovery: OpenZeppelin ECDSA uses the ecrecover builtin (line 171), which forwards no fixed gas amount; nothing breaks here without a holder migrating.
- Ruled out: an unused address: this is the EURA proxy in use, with 1,300,968.81 EURA in supply; the implementation 0xc3ef7ed4 is used through it.
- Ruled out: other signed paths: AgEUR and AgEURNameable add no other signature check; mint, burn and minter functions are gated by minter, treasury or governor roles, not signatures.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
