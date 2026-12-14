---
id: roycojuniortranche-107a1a7d-signed-shortcut-lost
format: 2
title: Royco sNUSD junior tranche holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x107a1a7dc7d8c7cf4832fb3476e8314ffa8be717'
  name: RoycoJuniorTranche
  project: royco
  code: verified
  code_url: https://etherscan.io/address/0xa4735dd2febd1337efbb174a327c070466ad2996#code
  proxy_of: '0xa4735dd2febd1337efbb174a327c070466ad2996'
  copies: 3
  family: b9b08c1d926fc63d70978df1da2d3e33
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: royco
  source: '0xa4735dd2febd1337efbb174a327c070466ad2996'
  file: src/tranches/RoycoJuniorTranche.sol
  line: 10
  has: Junior tranche implementation for Royco markets
  says: the verified source names Royco as the protocol
  for:
  - project
  - what
- id: name
  call: '0x107a1a7dc7d8c7cf4832fb3476e8314ffa8be717'
  fn: name()(string)
  is: Royco Junior Tranche - sNUSD
  says: the proxy's token is named Royco Junior Tranche - sNUSD
  for:
  - what
- id: symbol
  call: '0x107a1a7dc7d8c7cf4832fb3476e8314ffa8be717'
  fn: symbol()(string)
  is: RJT
  says: the token's symbol is RJT
  for:
  - what
- id: supply
  call: '0x107a1a7dc7d8c7cf4832fb3476e8314ffa8be717'
  fn: totalSupply()(uint256)
  is: 0
  says: the tranche has no supply at the block
  for:
  - what
- id: st-supply
  call: '0xc51135356fcb4722af1a8fef833610131865f6fe'
  fn: totalSupply()(uint256)
  is: 0
  says: the market's senior tranche has no supply at the block
  for:
  - notes
- id: recover
  source: '0xa4735dd2febd1337efbb174a327c070466ad2996'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0xa4735dd2febd1337efbb174a327c070466ad2996'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 65
  - 69
  has: if (signer != owner) { revert ERC2612InvalidSigner(signer, owner); } _approve(owner, spender, value);
  says: the recovered address must be the owner before the allowance is set
  for:
  - evidence-1
  - justification
  - what
- id: permit-call
  call: '0x107a1a7dc7d8c7cf4832fb3476e8314ffa8be717'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x0000000000000000000000000000000000000002'
  - 1
  - 2000000000
  - 27
  - '0xe8d51603c95b4eb49c12660288f43022dfab7a0a96b2aaa66dc72872623ef0e3'
  - '0x458694e8ad0b896b1ac03f0583738f5b783af7fa52da186a660326302c54e8e2'
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: []
  says: a permit signed by the named owner is accepted at the block
  for:
  - evidence-1
- id: permit-other-owner
  call: '0x107a1a7dc7d8c7cf4832fb3476e8314ffa8be717'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000002'
  - 1
  - 2000000000
  - 27
  - '0xe8d51603c95b4eb49c12660288f43022dfab7a0a96b2aaa66dc72872623ef0e3'
  - '0x458694e8ad0b896b1ac03f0583738f5b783af7fa52da186a660326302c54e8e2'
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  reverts_with: '0x4b800e46'
  says: a signature that recovers to another address is refused with ERC2612InvalidSigner
  for:
  - evidence-1
- id: no-1271
  bytecode: '0xa4735dd2febd1337efbb174a327c070466ad2996'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa4735dd2febd1337efbb174a327c070466ad2996'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: approve-src
  source: '0xa4735dd2febd1337efbb174a327c070466ad2996'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 147
  has: address owner = _msgSender(); _approve(owner, spender, value);
  says: approve sets the allowance of the address that sends the call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-call
  call: '0x107a1a7dc7d8c7cf4832fb3476e8314ffa8be717'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - 1
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: true
  says: a plain account approves by a direct call at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deposit-restricted
  source: '0xa4735dd2febd1337efbb174a327c070466ad2996'
  file: src/tranches/base/RoycoVaultTranche.sol
  lines:
  - 192
  - 204
  has: restricted whenNotPaused onlyCallerOrOperator(_controller)
  says: deposit runs only for callers the access manager allows, while the tranche is not paused
  for:
  - evidence-3
- id: deposit-role
  call: '0xee450ad3887d87aa6e021b99b81678471c5af90f'
  fn: getTargetFunctionRole(address,bytes4)(uint64)
  args:
  - '0x107a1a7dc7d8c7cf4832fb3476e8314ffa8be717'
  - '0xe4cca4b0'
  is: 15192588971413990205
  says: the access manager gives deposit on this tranche role 15192588971413990205
  for:
  - evidence-3
- id: lp-holder
  call: '0xee450ad3887d87aa6e021b99b81678471c5af90f'
  fn: hasRole(uint64,address)(bool,uint32)
  args:
  - 15192588971413990205
  - '0x77777cc68b333a2256b436d675e8d257699aa667'
  is:
  - true
  - 0
  says: 0x77777cc6… holds the deposit role with no delay
  for:
  - evidence-3
- id: admin-holder
  call: '0xee450ad3887d87aa6e021b99b81678471c5af90f'
  fn: hasRole(uint64,address)(bool,uint32)
  args:
  - 0
  - '0x77777cc68b333a2256b436d675e8d257699aa667'
  is:
  - true
  - 0
  says: 0x77777cc6… holds the access manager's admin role
  for:
  - evidence-3
- id: paused
  call: '0x107a1a7dc7d8c7cf4832fb3476e8314ffa8be717'
  fn: paused()(bool)
  is: false
  says: the tranche is not paused
  for:
  - evidence-3
- id: not-closed
  call: '0xee450ad3887d87aa6e021b99b81678471c5af90f'
  fn: isTargetClosed(address)(bool)
  args:
  - '0x107a1a7dc7d8c7cf4832fb3476e8314ffa8be717'
  is: false
  says: the access manager has not closed this tranche
  for:
  - evidence-3
- id: authority
  call: '0x107a1a7dc7d8c7cf4832fb3476e8314ffa8be717'
  fn: authority()(address)
  is: '0xee450ad3887d87aa6e021b99b81678471c5af90f'
  says: the tranche's access manager is 0xeE450aD3…
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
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
- who: r-107a1a7d, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RoycoJuniorTranche proxy 0x107a1a7d runs implementation 0xa4735dd2 (verified). OZ ERC20PermitUpgradeable
    permit recovers the signer with ECDSA and requires it to equal the owner. It has no ERC-1271 path (neither selector
    is in the code). A direct approve from a plain account returns true at block 26,438,999. Dormant: totalSupply
    is 0, and the senior tranche 0xc5113535 also has supply 0. Not paused, and the target is not closed. AccessManager
    0xee450ad3 gives deposit role 15192588971413990205, held by 0x77777cc6, which also holds admin role 0. A permit
    signed by key 1 succeeds in eth_call at the block. Upgrades are restricted by the AccessManager. INFORMATIONAL
    PQ-19 migration notice, impact liveness, whose null, project royco from source. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned-block checks confirm ECDSA-only permit and surviving direct approve, matching PQ-19; zero supply and open guards are documented, with no duplicate."
  claims: "5391ba075d9bbb9cb92265a081126e7ba410d223e5c8856946add3b59c9f01bd"
related: []
---

## What happens

RJT, the junior tranche share of a Royco sNUSD market, lets a holder approve a spender by an ECDSA-signed permit or by a direct approve call. A holder whose account takes real code loses permit; approve and an EIP-7702 delegation keep working. At block 26,438,999 it has no supply.

## Evidence

- [permit](https://etherscan.io/address/0xa4735dd2febd1337efbb174a327c070466ad2996#code) recovers the signer with ECDSA and reverts unless it is the named owner; no ERC-1271 path asks the account.
- [approve](https://etherscan.io/address/0xa4735dd2febd1337efbb174a327c070466ad2996#code) sets the allowance of the address that sends it; a call from a plain account returns true at the block.
- [deposit](https://etherscan.io/address/0xa4735dd2febd1337efbb174a327c070466ad2996#code) needs an access role; 0x77777cc6… holds it and the manager's admin role, and the tranche is not paused.

## Reviewer notes

### Mechanism

The proxy 0x107a1a7d… runs RoycoJuniorTranche from 0xa4735dd2…. permit (ERC20PermitUpgradeable, lines 47-70) builds the EIP-2612 digest, recovers the signer with ECDSA.recover (line 64), reverts with ERC2612InvalidSigner unless it equals the owner argument (lines 65-67), then sets the allowance. approve (ERC20Upgradeable, lines 143-147) sets the caller's own allowance. Under EIP-8151 ecrecover returns nothing for an account with real code, so its permits are refused; a delegated account still recovers. At block 26,438,999 the tranche has no supply and is not paused. deposit (RoycoVaultTranche, lines 192-204) is restricted by the access manager 0xeE450aD3…: its role 15192588971413990205 is held by 0x77777cc6…, which also holds the manager's admin role 0, and the target is not closed. The market's senior tranche 0xc5113535… also has no supply.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a holder with real code: neither isValidSignature selector is in the implementation's runtime code, and permit has no branch on the owner's code.
- Ruled out: a closed signed path: permit with a valid ECDSA signature succeeds in a call at the block, the tranche is not paused and its target is not closed at the access manager.
- Ruled out: an unused implementation: this proxy answers its own name, symbol and access manager at the block, and the deposit role and the manager's admin role each have a holder.
- Ruled out: a second signed path left out: permit is the only function in the source that recovers a signature.
- Ruled out: a missing direct path: approve from a plain account returns true at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
