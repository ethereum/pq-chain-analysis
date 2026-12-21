---
id: policybook-ecb803f4-signed-shortcut-lost
format: 2
title: Uninitialized PolicyBook permit stops for holders whose accounts take real code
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
  address: '0xecb803f4bffb32798290b234c72cf88d0a103c15'
  name: PolicyBook
  code: verified
  code_url: https://etherscan.io/address/0xecb803f4bffb32798290b234c72cf88d0a103c15#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell future holders whose accounts will take real code to approve by direct call; permit stops working for
  them.
evidence_level: source
checks:
- id: code
  code: '0xecb803f4bffb32798290b234c72cf88d0a103c15'
  is: contract
  bytes: 24439
  says: the address holds the 24,439-byte PolicyBook contract code
  for:
  - notes
- id: slot0
  storage: '0xecb803f4bffb32798290b234c72cf88d0a103c15'
  slot: '0x0'
  is: 0
  says: 'storage slot 0 is zero: the initializer flag is unset'
  for:
  - evidence-2
  - what
- id: name
  call: '0xecb803f4bffb32798290b234c72cf88d0a103c15'
  fn: name()(string)
  is: ''
  says: 'the token name is empty: the initializer never ran'
  for:
  - evidence-2
  - what
- id: symbol
  call: '0xecb803f4bffb32798290b234c72cf88d0a103c15'
  fn: symbol()(string)
  is: ''
  says: 'the token symbol is empty: the initializer never ran'
  for:
  - evidence-2
  - what
- id: supply
  call: '0xecb803f4bffb32798290b234c72cf88d0a103c15'
  fn: totalSupply()(uint256)
  is: 0
  says: the token has no supply at this address
  for:
  - evidence-2
  - what
- id: epoch
  call: '0xecb803f4bffb32798290b234c72cf88d0a103c15'
  fn: epochStartTime()(uint256)
  is: 0
  says: 'epochStartTime is zero: the PolicyBook was never initialized'
  for:
  - notes
- id: fabric
  call: '0xecb803f4bffb32798290b234c72cf88d0a103c15'
  fn: policyBookFabricAddress()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: 'no policy book fabric is set: the wiring is unset'
  for:
  - evidence-2
  - what
- id: facade
  call: '0xecb803f4bffb32798290b234c72cf88d0a103c15'
  fn: policyBookFacade()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: 'no policy book facade is set: the wiring is unset'
  for:
  - evidence-2
  - what
- id: admin
  call: '0xecb803f4bffb32798290b234c72cf88d0a103c15'
  fn: policyBookAdmin()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: 'no policy book admin is set: the wiring is unset'
  for:
  - evidence-2
  - what
- id: liquidity
  call: '0xecb803f4bffb32798290b234c72cf88d0a103c15'
  fn: totalLiquidity()(uint256)
  is: 0
  says: 'totalLiquidity is zero: the policy book holds no liquidity'
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xecb803f4bffb32798290b234c72cf88d0a103c15'
  is: 0
  says: the address holds no ETH
  for:
  - notes
- id: init-fn
  selector: '0xecb803f4bffb32798290b234c72cf88d0a103c15'
  fn: __PolicyBook_init(address,uint8,string,string)
  says: the runtime code has the open initializer's selector
  for:
  - evidence-2
- id: permit-fn
  selector: '0xecb803f4bffb32798290b234c72cf88d0a103c15'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has the permit selector
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0xecb803f4bffb32798290b234c72cf88d0a103c15'
  fn: approve(address,uint256)
  says: the runtime code has the approve selector
  for:
  - evidence-1
  - what
- id: init-open
  call: '0xecb803f4bffb32798290b234c72cf88d0a103c15'
  fn: __PolicyBook_init(address,uint8,string,string)()
  args:
  - '0x0000000000000000000000000000000000000001'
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
  call: '0xecb803f4bffb32798290b234c72cf88d0a103c15'
  fn: injector()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the injector slot is zero
  for:
  - evidence-2
  - what
- id: set-injector-open
  call: '0xecb803f4bffb32798290b234c72cf88d0a103c15'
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
  bytecode: '0xecb803f4bffb32798290b234c72cf88d0a103c15'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - action
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xecb803f4bffb32798290b234c72cf88d0a103c15'
  has: 20c13b0b
  absent: true
  says: the code has no legacy ERC-1271 selector
  for:
  - what
- id: permit-body
  source: '0xecb803f4bffb32798290b234c72cf88d0a103c15'
  file: /contracts/tokens/erc20permit-upgradeable/ERC20PermitUpgradeable.sol
  lines:
  - 53
  - 84
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer and requires it to equal the holder
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xecb803f4bffb32798290b234c72cf88d0a103c15'
  file: /contracts/tokens/erc20permit-upgradeable/ERC20PermitUpgradeable.sol
  line: 79
  has: address signer = recover(hash, v, r, s);
  says: permit recovers the signer with its ECDSA helper
  for:
  - evidence-1
- id: ecrecover
  source: '0xecb803f4bffb32798290b234c72cf88d0a103c15'
  file: /contracts/tokens/erc20permit-upgradeable/ERC20PermitUpgradeable.sol
  line: 112
  has: address signer = ecrecover(hash, v, r, s);
  says: the helper calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: zero
  source: '0xecb803f4bffb32798290b234c72cf88d0a103c15'
  file: /contracts/tokens/erc20permit-upgradeable/ERC20PermitUpgradeable.sol
  line: 113
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: a zero recovery is rejected as an invalid signature
  for:
  - evidence-1
  - what
- id: approve-body
  source: '0xecb803f4bffb32798290b234c72cf88d0a103c15'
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
  source: '0xecb803f4bffb32798290b234c72cf88d0a103c15'
  file: /contracts/PolicyBook.sol
  line: 181
  has: ) external override initializer {
  says: __PolicyBook_init is guarded only by the one-time initializer modifier
  for:
  - evidence-2
- id: init-nonce
  source: '0xecb803f4bffb32798290b234c72cf88d0a103c15'
  file: /contracts/PolicyBook.sol
  line: 183
  has: __ERC20Permit_init(fullSymbol);
  says: the initializer sets up ERC20 permit at this address
  for:
  - notes
- id: only-injector
  source: '0xecb803f4bffb32798290b234c72cf88d0a103c15'
  file: /contracts/abstract/AbstractDependant.sol
  line: 14
  has: 'require(_injector == address(0) || _injector == msg.sender, "Dependant: Not an injector");'
  says: setInjector and setDependencies are open while the injector is zero
  for:
  - evidence-2
  - what
- id: set-injector
  source: '0xecb803f4bffb32798290b234c72cf88d0a103c15'
  file: /contracts/abstract/AbstractDependant.sol
  lines:
  - 18
  - 24
  has: function setInjector(address _injector) external onlyInjectorOrZero {
  says: anyone can set the injector while it is zero
  for:
  - evidence-2
  - what
- id: set-deps
  source: '0xecb803f4bffb32798290b234c72cf88d0a103c15'
  file: /contracts/PolicyBook.sol
  lines:
  - 203
  - 207
  has: onlyInjectorOrZero
  says: setDependencies is open to the injector or while it is zero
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
- who: r-0xecb803f4, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-123, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A PolicyBook copy whose permit recovers the holder by ecreover with no ERC-1271 selector in the
    24,439-byte runtime code, beside a direct approve, so a holder whose account takes real code loses only the
    permit shortcut; an EIP-7702 delegation still recovers. PQ-19 (signed-shortcut-lost) re-rated LOW to INFORMATIONAL
    as a migration notice. Dormant, not closed: the contract is uninitialized at the block (slot 0, injector unset,
    empty name and supply) while __PolicyBook_init and setInjector succeed from an arbitrary address, so the notice
    applies once the copy is wired and used; no transaction or recovery exists for this address in the study''s
    tables, so the card rests on verified source and chain reads. A second PolicyBook deployment of the same source
    is already a filed card of its own, and this card covers only this address. Author and refuter agree; no correction
    was needed.'
- who: "reader-123"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Permit requires signer==holder via ecrecover, approve needs no signature, no ERC-1271 selector in code or source; node reads show it uninitialized with open init at the block."
  claims: "438b033179afa5b954c3fb71c60f27e7c6faebafcbdc17351dd96c00d722d3df"
related: []
---

## What happens

This PolicyBook lets a holder approve a spender by ECDSA permit or direct approve. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it, and approve still works. It is uninitialized: no name, supply or wiring, and anyone can initialize and wire it.

## Evidence

- [permit](https://etherscan.io/address/0xecb803f4bffb32798290b234c72cf88d0a103c15#code) recovers the signer with ECDSA and requires it to equal the holder; approve sets the caller's allowance directly.
- The [contract](https://etherscan.io/address/0xecb803f4bffb32798290b234c72cf88d0a103c15#code) was never initialized: its initializer flag, name, supply and wiring are unset, and an arbitrary address can call __PolicyBook_init and setInjector.

## Reviewer notes

### Mechanism

PolicyBook is an OpenZeppelin upgradeable ERC-20 with a custom EIP-2612 permit. permit (ERC20PermitUpgradeable.sol lines 53-84) checks the deadline, hashes the permit over owner, spender, value, the owner's nonce and deadline, recovers the signer with recover (line 79), which calls the ecrecover precompile (line 112) and rejects a zero result (line 113). Line 80 requires signer == owner, then _approve sets the allowance. approve (ERC20Upgradeable.sol lines 140-143) sets _msgSender()'s allowance with no signature. The code has neither ERC-1271 selector. Under EIP-8151 ecrecover returns nothing for an account with real code, so permit reverts for that holder; an EIP-7702 delegation still recovers and approve keeps working. At block 26,438,999 the contract was never initialized: slot 0 is zero, name and symbol are empty, totalSupply and epochStartTime are 0, policyBookFabricAddress, policyBookFacade and policyBookAdmin are zero, totalLiquidity is 0 and it holds no ETH. __PolicyBook_init (PolicyBook.sol lines 180-193) is external initializer, so an arbitrary address can initialize it (eth_call succeeds from 0xdead); the injector slot is zero, so setInjector and setDependencies (AbstractDependant.sol lines 11-24; PolicyBook.sol lines 203-207) are open to any caller until an injector is set.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the runtime code, and permit never calls the holder's account.
- Ruled out: a fixed gas amount on the recovery: recover calls the ecrecover precompile directly with no gas argument, so it forwards all remaining gas; nothing fails with nobody migrating.
- Ruled out: a zero recovery matching a zero owner: line 113 rejects a zero recovered address, and _approve rejects a zero owner.
- Ruled out: a signature rechecked later for a party that acted on it: permit checks and uses the signature in the same call, so this is a notice, not a rated recheck finding.
- Ruled out: a closed path: the wiring addresses are zero so no admin can act, and anyone can still initialize and wire it; no holder exists at the block, so the notice applies once it is set up.
- Ruled out: another signed function: permit is the only signature recovery in the verified source.
- Ruled out: code in other contracts: this contract deploys nothing and the recovery happens here.
- Ruled out: an implementation behind a proxy: the tool's reads found no proxy kind, no upgrade selectors and no dependents; this address was deployed to be initialized and used directly, and its never-initialized state is stated on the card.
- Ruled out: another copy: 0x0c112895bee8c38fb66612025d45bb8dfb72a60a, a second PolicyBook deployment of the same source, is its own row and not covered here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
