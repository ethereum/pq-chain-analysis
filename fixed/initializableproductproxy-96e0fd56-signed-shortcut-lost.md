---
id: initializableproductproxy-96e0fd56-signed-shortcut-lost
format: 2
title: LaunchSwap TLA/WETH LP holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x96e0fd56729a859ab2c4dec71d2d6a0e06685e93'
  name: InitializableProductProxy
  code: verified
  code_url: https://etherscan.io/address/0x4e6846d0916a2a404300dbfa432fdd77eab74cd0#code
  proxy_of: '0x4e6846d0916a2a404300dbfa432fdd77eab74cd0'
  copies: 1
  upgradeable: 'yes'
  admin: '0x7b35eefb02461139fbdf5b9ca2e4d0a82400d962'
value:
  usd: 52
  basis: held
activity: {}
impact: liveness
action: Tell liquidity providers that permit stops once their account takes real code; a direct approve call keeps
  working.
evidence_level: source
checks:
- id: permit-fn
  selector: '0x4e6846d0916a2a404300dbfa432fdd77eab74cd0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the pair logic has permit
  for:
  - what
- id: approve-fn
  selector: '0x4e6846d0916a2a404300dbfa432fdd77eab74cd0'
  fn: approve(address,uint256)
  says: the pair logic has a direct approve
  for:
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x4e6846d0916a2a404300dbfa432fdd77eab74cd0'
  has: 1626ba7e
  absent: true
  says: the logic holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4e6846d0916a2a404300dbfa432fdd77eab74cd0'
  has: 20c13b0b
  absent: true
  says: the logic holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-body
  source: '0x4e6846d0916a2a404300dbfa432fdd77eab74cd0'
  file: IOSwap/contracts/La.Exchange.sol
  line: 358
  has: function permit(address owner, address spender, uint value, uint deadline, uint8 v, bytes32 r, bytes32 s)
    external
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0x4e6846d0916a2a404300dbfa432fdd77eab74cd0'
  file: IOSwap/contracts/La.Exchange.sol
  lines:
  - 367
  - 368
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNATURE");
  says: permit recovers the signer with ecrecover and requires it to equal the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x4e6846d0916a2a404300dbfa432fdd77eab74cd0'
  file: IOSwap/contracts/La.Exchange.sol
  lines:
  - 340
  - 341
  has: _approve(msg.sender, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bad-sig
  call: '0x96e0fd56729a859ab2c4dec71d2d6a0e06685e93'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000002'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: INVALID_SIGNATURE
  says: permit at this address refuses a signature that does not recover to the owner
  for:
  - evidence-1
- id: supply
  call: '0x96e0fd56729a859ab2c4dec71d2d6a0e06685e93'
  fn: totalSupply()(uint256)
  is: '22360679774997896964091'
  says: 'the LP token has a supply at this address: it is in use'
  for:
  - what
- id: lp-name
  call: '0x96e0fd56729a859ab2c4dec71d2d6a0e06685e93'
  fn: name()(string)
  is: LaunchSwap Liquidity Provider Token
  says: the token's name is LaunchSwap Liquidity Provider Token
  for:
  - what
- id: token0
  call: '0x96e0fd56729a859ab2c4dec71d2d6a0e06685e93'
  fn: token0()(address)
  is: '0x080f0a3d6c0d074e40397f352a9e57ad5110a6a9'
  says: token0 is the TLA token
  for:
  - what
- id: token1
  call: '0x96e0fd56729a859ab2c4dec71d2d6a0e06685e93'
  fn: token1()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: token1 is WETH
  for:
  - what
- id: factory-slot
  storage: '0x96e0fd56729a859ab2c4dec71d2d6a0e06685e93'
  slot: '0x7a45a402e4cb6e08ebc196f20f66d5d30e67285a2a8aa80503fa409e727a4af1'
  is: '0x0000000000000000000000008ac54c56665130b47b9bbcd43766b5661b3f5ef5'
  says: the proxy's factory slot holds the LaunchSwap factory
  for:
  - evidence-3
  - proxy_of
- id: lookup
  source: '0x96e0fd56729a859ab2c4dec71d2d6a0e06685e93'
  file: InitializableProductProxy.sol
  lines:
  - 580
  - 590
  has: return IProxyFactory(factory_).productImplementation();
  says: the proxy asks its factory which logic to run
  for:
  - evidence-3
  - proxy_of
  - upgradeable
- id: impl
  call: '0x8ac54c56665130b47b9bbcd43766b5661b3f5ef5'
  fn: productImplementation()(address)
  is: '0x4e6846d0916a2a404300dbfa432fdd77eab74cd0'
  says: the factory names 0x4e6846d0 as the pairs' logic
  for:
  - evidence-3
  - proxy_of
- id: setter-ok
  call: '0x8ac54c56665130b47b9bbcd43766b5661b3f5ef5'
  fn: setProductImplementation(address)()
  args:
  - '0x4e6846d0916a2a404300dbfa432fdd77eab74cd0'
  from: '0x7b35eefb02461139fbdf5b9ca2e4d0a82400d962'
  is: ''
  says: 0x7b35eefb can set the pairs' logic
  for:
  - admin
  - evidence-3
  - upgradeable
- id: setter-forbidden
  call: '0x8ac54c56665130b47b9bbcd43766b5661b3f5ef5'
  fn: setProductImplementation(address)()
  args:
  - '0x4e6846d0916a2a404300dbfa432fdd77eab74cd0'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: FORBIDDEN
  says: another sender cannot set the pairs' logic
  for:
  - evidence-3
  - upgradeable
- id: fee-setter
  call: '0x8ac54c56665130b47b9bbcd43766b5661b3f5ef5'
  fn: feeToSetter()(address)
  is: '0x7b35eefb02461139fbdf5b9ca2e4d0a82400d962'
  says: the factory's feeToSetter is 0x7b35eefb
  for:
  - admin
  - evidence-3
- id: factory-admin
  storage: '0x8ac54c56665130b47b9bbcd43766b5661b3f5ef5'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000007b35eefb02461139fbdf5b9ca2e4d0a82400d962'
  says: the factory's EIP-1967 admin is 0x7b35eefb
  for:
  - admin
  - evidence-3
- id: admin-eoa
  code: '0x7b35eefb02461139fbdf5b9ca2e4d0a82400d962'
  is: empty
  says: the key that can change the logic is an account without code
  for:
  - admin
- id: dead-lp
  call: '0x96e0fd56729a859ab2c4dec71d2d6a0e06685e93'
  fn: balanceOf(address)(uint256)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  is: '22360679774997896964091'
  says: the burn address holds the whole LP supply
  for:
  - what
- id: mint-open
  source: '0x4e6846d0916a2a404300dbfa432fdd77eab74cd0'
  file: IOSwap/contracts/La.Exchange.sol
  line: 502
  has: function mint(address to) external lock returns (uint liquidity)
  says: anyone can mint LP tokens by adding liquidity
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-96e0fd56, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Author and refuter agree. One question stays open: every LP token is at the burn address, so whose
    the pool''s tokens are isn''t established. Eleven more live pairs of the factory 0x8ac54c56 run this code'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (La.Exchange.sol 367-368) recovers with ecrecover and requires the holder; approve needs no signature; the factory names this logic and 0x7b35eefb can change it; all LP sits at 0xdEaD."
  claims: "4f7b0cee1cae16bff4225c5db1bb58d4dc31d7046ad57141982f00b52d1a86fc"
related: []
---

## What happens

This LaunchSwap TLA/WETH pair's LP token takes an ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it. All LP tokens sit at the 0x…dEaD burn address; new liquidity would mint more.

## Evidence

- [permit](https://etherscan.io/address/0x4e6846d0916a2a404300dbfa432fdd77eab74cd0#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x4e6846d0916a2a404300dbfa432fdd77eab74cd0#code) sets the caller's own allowance without a signature.
- The pair runs the code its [factory](https://etherscan.io/address/0x8ac54c56665130b47b9bbcd43766b5661b3f5ef5#readProxyContract) names, which one key can change.

## Reviewer notes

### Mechanism

The address is an InitializableProductProxy: its fallback delegates to _implementation(), which reads the factory from slot eip1967.proxy.factory (0x8ac54c56) and, with an empty name slot, asks it productImplementation() (proxy source, lines 580-590); at the block that returns 0x4e6846d0, the LaunchSwapPair logic. permit (La.Exchange.sol, lines 358-370) builds an EIP-712 digest, recovers it with ecrecover (line 367) and requires the result to equal owner (line 368) before setting the allowance. approve (lines 340-343) sets the caller's own allowance with no signature. Neither ERC-1271 selector is in the logic's code. Under EIP-8151 the recovery gives no address for an account with real code, so such a holder's permit is refused; a 7702-delegated account still recovers. The factory's setProductImplementation succeeds from 0x7b35eefb (its feeToSetter and its EIP-1967 admin, an account without code) and reverts FORBIDDEN from another sender, so that key can point every pair at new logic.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for holders with code: neither isValidSignature selector is in the logic's code, and permit (lines 358-370) has no such branch.
- Ruled out: an unused address: totalSupply() is 22,360,679,774,997,896,964,091 and token0/token1 are TLA and WETH; it is allPairs(3) of the factory.
- Ruled out: a rated issue: no fixed gas is given to the precompile (Solidity's ecrecover forwards all gas), and nobody else holds a signature that is checked later.
- Ruled out: copies: the factory's allPairsLength() is 12 and all 12 pairs (0x96e0fd56, 0x0ea8fe2d, 0x0962aafe, 0xc9874573, 0x37a37a79, 0xfd05d0db, 0x64139102, 0xd05cc23b, 0xaf5459ea, 0x84f5ab76, 0xed29889e, 0xebfd09f2) have code hash 0xbaddfd74… and a non-zero totalSupply at the block; each is its own row. The row records copies 1; the reader may want 12 with a family.
- Ruled out: another signed function in this code: the only other ecrecover in the file is the OpenZeppelinUpgradesECDSA library, used by none of the pair's functions.
- Ruled out: a live permit user today: balanceOf(0x…dEaD) equals totalSupply, so no holder that can sign holds LP tokens at the block; mint (line 502) stays open to anyone who adds liquidity, so the path is not closed for good.

### Questions

- Whose is the pool's WETH and TLA (value.whose)? Every LP token (22,360,679,774,997,896,964,091) is held by 0x000000000000000000000000000000000000dEaD at the block, so no live holder can redeem it; the reader should decide between users (traders' liquidity) and another reading.

### History
- 2026-12-28: filed in fixed/, not triage/: PQ-19 is fixed by vouch, since the permit is the holder's own and nobody else loses (skylenet's reading on #6184; the census).

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
