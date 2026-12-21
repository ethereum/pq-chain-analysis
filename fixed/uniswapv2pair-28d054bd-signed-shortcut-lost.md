---
id: uniswapv2pair-28d054bd-signed-shortcut-lost
format: 2
title: LP token permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder who moves to real code loses only the signed permit; approve still works. No LP tokens exist
  yet.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x28d054bdca9b5c124eed23f65569f8677733138c'
  name: UniswapV2Pair
  code: verified
  code_url: https://etherscan.io/address/0x28d054bdca9b5c124eed23f65569f8677733138c#code
  copies: 4
  family: 151b459034f3f1d1fcaec15f395f16a1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP holders to approve spenders directly once their accounts take real code; permit then fails for them.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0x28d054bdca9b5c124eed23f65569f8677733138c'
  file: contracts/uniswapV2/UniswapV2ERC20.sol
  lines:
  - 113
  - 114
  has: recoveredAddress != address(0) && recoveredAddress == owner
  says: permit recovers the signer with ecrecover and requires it to be the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x28d054bdca9b5c124eed23f65569f8677733138c'
  file: contracts/uniswapV2/UniswapV2ERC20.sol
  lines:
  - 73
  - 76
  has: _approve(msg.sender, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x28d054bdca9b5c124eed23f65569f8677733138c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 function selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0x28d054bdca9b5c124eed23f65569f8677733138c'
  fn: totalSupply()(uint256)
  args: []
  is: 0
  says: no LP tokens exist at the block
  for:
  - evidence-3
  - justification
  - what
- id: reserves
  call: '0x28d054bdca9b5c124eed23f65569f8677733138c'
  fn: getReserves()(uint112,uint112,uint32)
  args: []
  is:
  - 0
  - 0
  - 0
  says: the pool has no reserves and has never been updated by a mint
  for:
  - evidence-3
  - what
- id: mint-open
  source: '0x28d054bdca9b5c124eed23f65569f8677733138c'
  file: contracts/uniswapV2/UniswapV2Pair.sol
  line: 127
  has: function mint(address to) external lock returns (uint256 liquidity)
  says: anyone can call mint to add liquidity; only the reentrancy lock guards it
  for:
  - what
- id: mint-to
  source: '0x28d054bdca9b5c124eed23f65569f8677733138c'
  file: contracts/uniswapV2/UniswapV2Pair.sol
  line: 146
  has: _mint(to, liquidity);
  says: LP tokens are minted to the liquidity provider, so they are users' own
  for:
  - whose
- id: gas-all
  bytecode: '0x28d054bdca9b5c124eed23f65569f8677733138c'
  has: 01e280820193601f1981019281900390910190855afa
  says: the recovery's STATICCALL forwards all remaining gas
  for:
  - notes
- id: no-proxy
  storage: '0x28d054bdca9b5c124eed23f65569f8677733138c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: token0
  call: '0x28d054bdca9b5c124eed23f65569f8677733138c'
  fn: token0()(address)
  args: []
  is: '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  says: the pair is initialized with USDC as token0
  for:
  - notes
- id: eth-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x28d054bdca9b5c124eed23f65569f8677733138c'
  is: 0
  says: the address holds no ETH
  for:
  - notes
- id: usdc-zero
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x28d054bdca9b5c124eed23f65569f8677733138c'
  is: 0
  says: the pool holds no USDC
  for:
  - notes
- id: token1-zero
  call: '0xb441859e44f19754ee79afa91b081620ddfe269f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x28d054bdca9b5c124eed23f65569f8677733138c'
  is: 0
  says: the pool holds none of token1
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-28d054bd, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-37, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A Uniswap V2 pair (verified code): permit accepts only recoveredAddress == owner, with no ERC-1271
    function; approve takes no signature. Re-rated from LOW to INFORMATIONAL PQ-19 on the same root issue: a holder
    whose account takes real code loses only permit. Dormant at the block (zero supply and reserves), though anyone
    can add liquidity. The refuter agreed.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (UniswapV2ERC20.sol:113-114) requires ecrecover == owner with no 1271 path while approve (:73-76) does the same act directly; supply and reserves read 0 on the node"
  claims: "b62df4429037bfa96b33d1f0e7fb9130ecd3056409ba9a294f7727bbe495c43c"
related: []
---

## What happens

This pool's LP token lets a holder approve a spender with an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses the permit only; an EIP-7702 delegation keeps working. The pool is empty: no LP tokens exist, though anyone can add liquidity.

## Evidence

- [permit](https://etherscan.io/address/0x28d054bdca9b5c124eed23f65569f8677733138c#code) recovers the signer with ecrecover and requires it to equal the owner named in the call.
- [approve](https://etherscan.io/address/0x28d054bdca9b5c124eed23f65569f8677733138c#code) sets the caller's own allowance and takes no signature.
- The [pool](https://etherscan.io/address/0x28d054bdca9b5c124eed23f65569f8677733138c#readContract) reports a total supply of zero and empty reserves.

## Reviewer notes

### Mechanism

permit (UniswapV2ERC20, lines 95-116) builds the EIP-712 digest, calls ecrecover and requires the result to be non-zero and equal to the owner named in the call, then sets that owner's allowance. No ERC-1271 path exists, so under EIP-8151 an owner whose account has real code cannot use permit; an EIP-7702 delegation still recovers. approve (lines 73-76) sets the same allowance for msg.sender with no signature, so the holder keeps the act by a direct call, and transfer and transferFrom need no signature either. The recovery forwards all remaining gas (GAS before STATICCALL), so nothing breaks with nobody migrating. At the block the pair is initialized (token0 USDC, token1 0xb441...269f) but has never had liquidity: totalSupply, reserves and blockTimestampLast are zero. mint (UniswapV2Pair, line 127) has no access control beyond the reentrancy lock, so anyone can add liquidity and LP tokens can exist later.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path: the selector 0x1626ba7e is absent from the runtime code and permit has no isValidSignature call (lines 95-116).
- Ruled out: a fixed gas amount: the recovery's STATICCALL takes GAS as its gas argument (bytecode ...90855afa), so the higher price does not break it with nobody migrating.
- Ruled out: a signature checked later (PQ-15): permit uses the signature in the same call that checks it.
- Ruled out: a proxy: the EIP-1967 implementation slot is empty and the code holds the verified UniswapV2Pair (name() is Sumero LP Token).
- Ruled out: the row's activity (1 transaction in 90 days, last 2026-10-27) disagrees with the dossier's use read (0 transactions); the card states no activity.
- Ruled out: the three other addresses running this code were not read; each is its own row. The study's family value (about $237) is theirs: this address holds no ETH, no USDC and none of token1.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
