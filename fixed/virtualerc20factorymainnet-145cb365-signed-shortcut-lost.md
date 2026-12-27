---
id: virtualerc20factorymainnet-145cb365-signed-shortcut-lost
format: 2
title: Habitat test token's permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit fails once a holder's account takes real code; approve still works, so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x145cb365772923b834678804e855661af0e1b749'
  name: VirtualERC20FactoryMainnet
  project: habitat
  code: verified
  code_url: https://etherscan.io/address/0x145cb365772923b834678804e855661af0e1b749#code
  copies: 5
  family: e88e104a3f2ddef1d9abd61cb063fdef
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Approve spenders with a direct approve call, not a signed permit, once an account holding this token takes
  real code.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0x145cb365772923b834678804e855661af0e1b749'
  file: src/rollup/contracts/ERC20BaseToken.sol
  line: 155
  has: require(ecrecover(digest, v, r, s) == owner, 'SIG');
  says: permit accepts the signature only when ecrecover returns the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x145cb365772923b834678804e855661af0e1b749'
  file: src/rollup/contracts/ERC20BaseToken.sol
  line: 156
  has: _approve(owner, spender, value);
  says: a valid permit approves a spender over the owner's own tokens
  for:
  - what
  - whose
- id: approve
  source: '0x145cb365772923b834678804e855661af0e1b749'
  file: src/rollup/contracts/ERC20BaseToken.sol
  lines:
  - 39
  - 42
  has: _approve(msg.sender, spender, amount);
  says: approve sets the caller's allowance by a direct call with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: name
  call: '0x145cb365772923b834678804e855661af0e1b749'
  fn: name()(string)
  is: _Test2
  says: the token at this address is named _Test2
  for:
  - what
- id: metaproxy
  bytecode: '0x145cb365772923b834678804e855661af0e1b749'
  has: 7362490e5e9f811f4b17083d3efa3198b27ff83da65af4
  says: the code delegatecalls a fixed address, 0x62490e5e…, written into it (an EIP-3448 MetaProxy with no upgrade
    path)
  for:
  - upgradeable
- id: impl
  code: '0x62490e5e9f811f4b17083d3efa3198b27ff83da6'
  is: contract
  says: the factory the proxy delegates to has code
  for:
  - notes
- id: team
  source: '0x145cb365772923b834678804e855661af0e1b749'
  file: src/rollup/contracts/mocks/VirtualERC20FactoryMainnet.sol
  line: 7
  has: Initial owner is the habitat rollup bridge.
  says: the verified source names Habitat's rollup bridge as the token's initial owner
  for:
  - project
- id: bridge-balance
  call: '0x145cb365772923b834678804e855661af0e1b749'
  fn: balanceOf(address)(uint256)
  args:
  - '0x96E471B5945373dE238963B4E032D3574be4d195'
  is: '0'
  says: the Habitat bridge that received the supply holds none of it at the block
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
- who: r-145cb365, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Habitat''s test token _Test2, a MetaProxy that always runs one factory''s code. permit takes only
    the holder''s ECDSA signature; approve stays open. PQ-19, INFORMATIONAL. The refuter agrees; no correction made.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the fixed implementation's permit recovers ECDSA only; approve is direct; the MetaProxy target is fixed in the bytecode: PQ-19, nothing locked."
  claims: "6b9667e03968ad2e09066fd6c41ed8d50786d48101e229f1d8bb5c588431171e"
related: []
---

## What happens

This Habitat test token (_Test2) lets a holder approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve stays open.

## Evidence

- [permit](https://etherscan.io/address/0x145cb365772923b834678804e855661af0e1b749#code) requires ecrecover of the signature to equal the owner, with no other way to check it.
- [approve](https://etherscan.io/address/0x145cb365772923b834678804e855661af0e1b749#code) sets the caller's allowance directly, with no signature.

## Reviewer notes

### Mechanism

The address is an EIP-3448 MetaProxy: its 374 bytes delegate every call to the fixed factory 0x62490e5e9f811f4b17083d3efa3198b27ff83da6 and append the token metadata (name _Test2, symbol _TEST2, decimals 1, supply 10,000 units). permit in ERC20BaseToken.sol (lines 96-157) builds the EIP-2612 digest, requires ecrecover(digest, v, r, s) == owner (line 155) and then calls _approve(owner, spender, value). approve (lines 39-42) sets the caller's allowance with no signature. Under EIP-8151 a holder whose account has real code recovers nothing, so permit reverts with SIG; approve, transfer and transferFrom are unaffected. The token was initialized (init minted the supply to the Habitat rollup bridge 0x96E471B5945373dE238963B4E032D3574be4d195), and that bridge holds none of it at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: permit has only the ecrecover comparison (line 155).
- Ruled out: a locked asset: approve (lines 39-42) gives the same allowance by a direct call, so a migrated holder loses only the signed shortcut.
- Ruled out: a gas fault: ecrecover is called by Solidity with all remaining gas, no fixed amount.
- Ruled out: the factory 0x62490e5e9f811f4b17083d3efa3198b27ff83da6 and other tokens created by it run the same logic with their own state; they are their own rows, not this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
