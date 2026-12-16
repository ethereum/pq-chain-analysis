---
id: userleveragepool-17d0c34c-signed-shortcut-lost
format: 2
title: UserLeveragePool permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; direct approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x17d0c34c2a2993a36e5fef0f2382c366bb7682be'
  name: UserLeveragePool
  code: verified
  code_url: https://etherscan.io/address/0x17d0c34c2a2993a36e5fef0f2382c366bb7682be#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts will take real code to call approve directly; permit stops working for them.
evidence_level: source
checks:
- id: code
  code: '0x17d0c34c2a2993a36e5fef0f2382c366bb7682be'
  is: contract
  bytes: 23869
  says: the address holds the 23,869-byte UserLeveragePool contract code
  for:
  - notes
- id: name
  call: '0x17d0c34c2a2993a36e5fef0f2382c366bb7682be'
  fn: name()(string)
  is: ''
  says: 'the token name is empty: the initializer never ran'
  for:
  - evidence-2
  - what
- id: symbol
  call: '0x17d0c34c2a2993a36e5fef0f2382c366bb7682be'
  fn: symbol()(string)
  is: ''
  says: 'the token symbol is empty: the initializer never ran'
  for:
  - evidence-2
  - what
- id: supply
  call: '0x17d0c34c2a2993a36e5fef0f2382c366bb7682be'
  fn: totalSupply()(uint256)
  is: 0
  says: the token has no supply at this address
  for:
  - evidence-2
  - what
- id: decimals
  call: '0x17d0c34c2a2993a36e5fef0f2382c366bb7682be'
  fn: decimals()(uint8)
  is: 0
  says: 'decimals is zero, not the 18 the ERC-20 initializer sets: the initializer never ran'
  for:
  - evidence-2
  - what
- id: epoch
  call: '0x17d0c34c2a2993a36e5fef0f2382c366bb7682be'
  fn: epochStartTime()(uint256)
  is: 0
  says: 'epochStartTime is zero: the pool was never initialized'
  for:
  - evidence-2
  - what
- id: last-dist
  call: '0x17d0c34c2a2993a36e5fef0f2382c366bb7682be'
  fn: lastDistributionEpoch()(uint256)
  is: 0
  says: 'lastDistributionEpoch is zero, not the 1 the initializer sets: the initializer never ran'
  for:
  - evidence-2
  - what
- id: maxcap
  call: '0x17d0c34c2a2993a36e5fef0f2382c366bb7682be'
  fn: maxCapacities()(uint256)
  is: 0
  says: 'maxCapacities is zero, not the 3,500,000e18 the initializer sets: the initializer never ran'
  for:
  - evidence-2
  - what
- id: a2
  call: '0x17d0c34c2a2993a36e5fef0f2382c366bb7682be'
  fn: a2_ProtocolConstant()(uint256)
  is: 0
  says: 'a2_ProtocolConstant is zero, not the 50 * PRECISION the initializer sets: the initializer never ran'
  for:
  - evidence-2
  - what
- id: admin
  call: '0x17d0c34c2a2993a36e5fef0f2382c366bb7682be'
  fn: policyBookAdmin()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: 'no policy book admin is set: the wiring is unset'
  for:
  - evidence-2
  - what
- id: stbl
  call: '0x17d0c34c2a2993a36e5fef0f2382c366bb7682be'
  fn: stblToken()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: 'the stablecoin token is unset: the wiring is unset'
  for:
  - evidence-2
  - what
- id: capital
  call: '0x17d0c34c2a2993a36e5fef0f2382c366bb7682be'
  fn: capitalPool()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: 'the capital pool is unset: the wiring is unset'
  for:
  - evidence-2
  - what
- id: liquidity
  call: '0x17d0c34c2a2993a36e5fef0f2382c366bb7682be'
  fn: totalLiquidity()(uint256)
  is: 0
  says: 'totalLiquidity is zero: the pool holds no liquidity'
  for:
  - evidence-2
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x17d0c34c2a2993a36e5fef0f2382c366bb7682be'
  is: 0
  says: the address holds no ETH
  for:
  - notes
- id: init-fn
  selector: '0x17d0c34c2a2993a36e5fef0f2382c366bb7682be'
  fn: __UserLeveragePool_init(uint8,string,string)
  says: the open initializer function is in the code
  for:
  - evidence-2
  - what
- id: permit-fn
  selector: '0x17d0c34c2a2993a36e5fef0f2382c366bb7682be'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function that recovers the holder's signature
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0x17d0c34c2a2993a36e5fef0f2382c366bb7682be'
  fn: approve(address,uint256)
  says: the code has a direct approve function beside permit
  for:
  - evidence-1
  - what
- id: init-open
  call: '0x17d0c34c2a2993a36e5fef0f2382c366bb7682be'
  fn: __UserLeveragePool_init(uint8,string,string)()
  args:
  - 0
  - x
  - y
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  says: an arbitrary address can call the initializer at the block
  for:
  - evidence-2
  - what
- id: injector-zero
  call: '0x17d0c34c2a2993a36e5fef0f2382c366bb7682be'
  fn: injector()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the injector slot is zero
  for:
  - evidence-2
  - what
- id: set-injector-open
  call: '0x17d0c34c2a2993a36e5fef0f2382c366bb7682be'
  fn: setInjector(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  says: an arbitrary address can call setInjector at the block
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x17d0c34c2a2993a36e5fef0f2382c366bb7682be'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x17d0c34c2a2993a36e5fef0f2382c366bb7682be'
  has: 20c13b0b
  absent: true
  says: the code has no legacy ERC-1271 selector
  for:
  - evidence-1
  - justification
  - what
- id: permit-body
  source: '0x17d0c34c2a2993a36e5fef0f2382c366bb7682be'
  file: contracts/tokens/erc20permit-upgradeable/ERC20PermitUpgradeable.sol
  lines:
  - 53
  - 84
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer and requires it to equal the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x17d0c34c2a2993a36e5fef0f2382c366bb7682be'
  file: contracts/tokens/erc20permit-upgradeable/ERC20PermitUpgradeable.sol
  line: 79
  has: address signer = recover(hash, v, r, s);
  says: permit recovers the signer with its ECDSA helper
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x17d0c34c2a2993a36e5fef0f2382c366bb7682be'
  file: contracts/tokens/erc20permit-upgradeable/ERC20PermitUpgradeable.sol
  line: 112
  has: address signer = ecrecover(hash, v, r, s);
  says: the helper calls the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: zero
  source: '0x17d0c34c2a2993a36e5fef0f2382c366bb7682be'
  file: contracts/tokens/erc20permit-upgradeable/ERC20PermitUpgradeable.sol
  line: 113
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: a zero recovery is rejected as an invalid signature
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x17d0c34c2a2993a36e5fef0f2382c366bb7682be'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 140
  - 143
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: init-body
  source: '0x17d0c34c2a2993a36e5fef0f2382c366bb7682be'
  file: contracts/UserLeveragePool.sol
  line: 87
  has: ) external override initializer {
  says: __UserLeveragePool_init is guarded only by the one-time initializer modifier
  for:
  - evidence-2
  - what
- id: init-nonce
  source: '0x17d0c34c2a2993a36e5fef0f2382c366bb7682be'
  file: contracts/UserLeveragePool.sol
  line: 91
  has: __ERC20Permit_init(fullSymbol);
  says: the initializer sets up ERC20 permit at this address
  for:
  - notes
- id: only-injector
  source: '0x17d0c34c2a2993a36e5fef0f2382c366bb7682be'
  file: contracts/abstract/AbstractDependant.sol
  line: 14
  has: 'require(_injector == address(0) || _injector == msg.sender, "Dependant: Not an injector");'
  says: setInjector and setDependencies are open while the injector is zero
  for:
  - evidence-2
  - what
- id: set-injector
  source: '0x17d0c34c2a2993a36e5fef0f2382c366bb7682be'
  file: contracts/abstract/AbstractDependant.sol
  lines:
  - 18
  - 24
  has: function setInjector(address _injector) external onlyInjectorOrZero {
  says: anyone can set the injector while it is zero
  for:
  - evidence-2
  - what
- id: set-deps
  source: '0x17d0c34c2a2993a36e5fef0f2382c366bb7682be'
  file: contracts/UserLeveragePool.sol
  lines:
  - 103
  - 106
  has: onlyInjectorOrZero
  says: setDependencies is open to the injector or while it is zero
  for:
  - evidence-2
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
- who: r-17d0c34c, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-133, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed; PQ-19 INFORMATIONAL notice: uninitialized UserLeveragePool at the block (empty
    name/symbol, zero supply and wiring, no ETH; __UserLeveragePool_init succeeds from any address and the zero
    injector leaves setInjector/setDependencies open, so anyone can initialize and wire it); permit recovers ECDSA
    and compares to owner with no ERC-1271 path; direct approve sets the same allowance; holder whose account takes
    real code loses permit; EIP-7702 delegation still works. No correction to the draft.'
- who: "reader-133"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 32 checks reproduce at block 26438999: UserLeveragePool is uninitialized with open __UserLeveragePool_init and zero injector, its ERC-2612 permit recovers ECDSA against owner with no ERC-1271 path, and direct approve works; PQ-19 INFORMATIONAL notice with dormancy stated is right."
  claims: "f237d3ea0a0635b0ff112ab3117d6e500ca3c7759b871a8177c82975fbd89c5a"
related: []
---

## What happens

This UserLeveragePool lets a holder approve a spender by ECDSA permit or direct approve. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it, and approve still works. It is uninitialized: no name, supply or wiring, and anyone can initialize and wire it.

## Evidence

- [permit](https://etherscan.io/address/0x17d0c34c2a2993a36e5fef0f2382c366bb7682be#code) recovers the signer with ECDSA and requires it to equal the holder; approve sets the caller's allowance directly.
- The [contract](https://etherscan.io/address/0x17d0c34c2a2993a36e5fef0f2382c366bb7682be#code) was never initialized: its name, supply and wiring are unset, and an arbitrary address can call __UserLeveragePool_init and setInjector.

## Reviewer notes

### Mechanism

UserLeveragePool is an OpenZeppelin upgradeable ERC-20 with a custom EIP-2612 permit. permit (contracts/tokens/erc20permit-upgradeable/ERC20PermitUpgradeable.sol lines 53-84) checks the deadline, hashes the permit over owner, spender, value, the owner's nonce and deadline, recovers the signer with recover (line 79), which calls the ecrecover precompile (line 112) and rejects a zero result (line 113). Line 80 requires signer == owner, then _approve sets the allowance. approve (@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol lines 140-143) sets _msgSender()'s allowance with no signature. The code has neither ERC-1271 selector. Under EIP-8151 ecrecover returns nothing for an account with real code, so permit reverts for that holder; an EIP-7702 delegation still recovers and approve keeps working. At block 26,438,999 the contract was never initialized: name and symbol are empty, totalSupply is 0, decimals is 0, epochStartTime is 0, policyBookAdmin, stblToken and capitalPool are zero, totalLiquidity is 0 and it holds no ETH. __UserLeveragePool_init (contracts/UserLeveragePool.sol lines 83-101) is external initializer, so an arbitrary address can initialize it (eth_call succeeds from 0xdead); the injector slot is zero, so setInjector and setDependencies (contracts/abstract/AbstractDependant.sol lines 11-24; UserLeveragePool.sol lines 103-106) are open to any caller until an injector is set.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the runtime code, and permit never calls the holder's account.
- Ruled out: a fixed gas amount on the recovery: the code calls the ecrecover precompile directly in recover with no gas argument, so it forwards all remaining gas.
- Ruled out: a zero recovery matching a zero holder: line 113 rejects a zero recovered address, and _approve rejects a zero owner.
- Ruled out: a closed path: the contract has no supply or admin, and anyone can still initialize and wire it; no holder exists at the block, so the notice applies once it is set up.
- Ruled out: another signed function: permit is the only signature recovery in the source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
