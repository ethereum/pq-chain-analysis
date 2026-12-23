---
id: gala-d1d2eb1b-signed-shortcut-lost
format: 2
title: GALA permit stops for accounts that take real code
status: confirmed
severity: INFORMATIONAL
justification: Only an account that moves to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd1d2eb1b1e90b638588728b4130137d262c87cae'
  name: Gala
  code: verified
  code_url: https://etherscan.io/address/0x8d92a6812b3da2346883f0631910c96cb9c5a5f9#code
  proxy_of: '0x8d92a6812b3da2346883f0631910c96cb9c5a5f9'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 10691
  basis: held
activity: {}
impact: liveness
action: Tell GALA users whose accounts will take real code to call approve directly; permit stops for them.
evidence_level: source
checks:
- id: impl
  storage: '0xd1d2eb1b1e90b638588728b4130137d262c87cae'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000008d92a6812b3da2346883f0631910c96cb9c5a5f9'
  says: the proxy runs the Gala code at 0x8d92a681
  for:
  - evidence-2
  - what
- id: impl-today
  storage: '0xd1d2eb1b1e90b638588728b4130137d262c87cae'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000008d92a6812b3da2346883f0631910c96cb9c5a5f9'
  at: 26538999
  says: the proxy still runs the same implementation at block 26,538,999
  for:
  - what
- id: name
  call: '0xd1d2eb1b1e90b638588728b4130137d262c87cae'
  fn: name()(string)
  is: Gala
  says: the token's name is Gala
  for:
  - evidence-2
  - what
- id: symbol
  call: '0xd1d2eb1b1e90b638588728b4130137d262c87cae'
  fn: symbol()(string)
  is: GALA
  says: the token's symbol is GALA
  for:
  - what
- id: decimals
  call: '0xd1d2eb1b1e90b638588728b4130137d262c87cae'
  fn: decimals()(uint8)
  is: '8'
  says: the token has 8 decimals
  for:
  - evidence-2
- id: supply
  call: '0xd1d2eb1b1e90b638588728b4130137d262c87cae'
  fn: totalSupply()(uint256)
  is: '4608919488406124458'
  says: about 46.09 billion GALA are in supply
  for:
  - evidence-2
- id: not-paused
  call: '0xd1d2eb1b1e90b638588728b4130137d262c87cae'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - evidence-2
  - what
- id: not-paused-today
  call: '0xd1d2eb1b1e90b638588728b4130137d262c87cae'
  fn: paused()(bool)
  is: 'false'
  at: 26538999
  says: the token is not paused at block 26,538,999
  for:
  - what
- id: permit-wrap
  source: '0x8d92a6812b3da2346883f0631910c96cb9c5a5f9'
  file: contracts/Gala.sol
  lines:
  - 206
  - 210
  has: super.permit(_owner, _spender, _value, _deadline, _v, _r, _s);
  says: Gala's permit checks blocklist and pause, then runs the standard permit
  for:
  - evidence-1
  - what
- id: permit-recover
  source: '0x8d92a6812b3da2346883f0631910c96cb9c5a5f9'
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
  source: '0x8d92a6812b3da2346883f0631910c96cb9c5a5f9'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 74
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x8d92a6812b3da2346883f0631910c96cb9c5a5f9'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile, which EIP-8151 changes
  for:
  - what
- id: approve
  source: '0x8d92a6812b3da2346883f0631910c96cb9c5a5f9'
  file: contracts/Gala.sol
  lines:
  - 101
  - 109
  has: return super.approve(_spender, _value);
  says: Gala's approve checks blocklist and pause, then runs the standard approve
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-oz
  source: '0x8d92a6812b3da2346883f0631910c96cb9c5a5f9'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 143
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x8d92a6812b3da2346883f0631910c96cb9c5a5f9'
  has: 1626ba7e
  absent: true
  says: the implementation has no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x8d92a6812b3da2346883f0631910c96cb9c5a5f9'
  has: 20c13b0b
  absent: true
  says: the implementation has no legacy ERC-1271 selector
  for:
  - notes
- id: approve-call
  call: '0xd1d2eb1b1e90b638588728b4130137d262c87cae'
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
- id: approve-call-today
  call: '0xd1d2eb1b1e90b638588728b4130137d262c87cae'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '1'
  from: '0x000000000000000000000000000000000000dead'
  is: 'true'
  at: 26538999
  says: approve still works from a plain address at block 26,538,999
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d1d2eb1b, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review (Gala token, the in-use copy of the removed unused GalaV2 proxy). OpenZeppelin
    permit (ECDSA == owner, no ERC-1271) beside approve; pause and blocklist gate both alike; not paused. About
    46.09B GALA. INFORMATIONAL PQ-19, liveness. Refuter agreed with no objection.'
related: []
---

## What happens

The Gala token lets an account approve a spender by an ECDSA-signed permit that anyone can submit, or by calling approve. An account that takes real code loses permit; an EIP-7702 delegation keeps it, and approve keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x8d92a6812b3da2346883f0631910c96cb9c5a5f9#code) approves only if the ECDSA-recovered address is the owner; approve does the same for the caller.
- [Gala](https://etherscan.io/address/0xd1d2eb1b1e90b638588728b4130137d262c87cae#code) runs this code, with about 46.09 billion GALA in supply, and is not paused.

## Reviewer notes

### Mechanism

The proxy 0xd1d2eb1b (EIP-1967 slot -> Gala 0x8d92a681, UUPS: upgrades need UPGRADER_ROLE) runs Gala.permit (lines 195-211), which checks that neither owner nor spender is blocklisted and that the token is not paused, then calls ERC20PermitUpgradeable.permit: it builds the EIP-712 digest with the owner's nonce, recovers the signer with ECDSAUpgradeable.recover (line 71), requires it to equal the owner (line 72) and calls _approve(owner, spender, value) (line 74). ECDSAUpgradeable calls the ecrecover precompile with no fixed gas amount (line 152) and reverts on the zero address, so under EIP-8151 an owner whose account has real code gets a revert; an EIP-7702 delegation still recovers. Gala.approve (lines 101-110) has the same blocklist and pause checks and calls ERC20Upgradeable.approve, which sets the caller's allowance with no signature (lines 141-145). The token is not paused at the block or at block 26,538,999, and approve from a plain address succeeds at both. The admin's pause (lines 225-231) stops permit and approve alike.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit compares only with ECDSAUpgradeable.recover (line 71), and neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the implementation's runtime code.
- Ruled out: a fixed gas amount on the recovery: ECDSAUpgradeable uses the ecrecover builtin, which forwards no fixed gas amount; nothing breaks here without an account migrating.
- Ruled out: an unused implementation: this address is the proxy in use, with about 46.09 billion GALA in supply; the implementation 0x8d92a6812b3da2346883f0631910c96cb9c5a5f9 is used through this proxy.
- Ruled out: a pause that closes only one path: the pause and the blocklist gate permit and approve alike (lines 104-106, 206-208), and the token is not paused.
- Ruled out: conflict with filed cards: no filed card covers this address; the Gala Film and Gala Music cards are other contracts.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
