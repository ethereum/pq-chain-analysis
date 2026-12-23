---
id: metastablepool-063c6246-signed-shortcut-lost
format: 2
title: 'Unused IC-wsETH2-STABLE pool: permit stops for accounts that take real code'
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x063c624672e390363b25f0c6c68ad9067c34595b'
  name: MetaStablePool
  code: verified
  code_url: https://etherscan.io/address/0x063c624672e390363b25f0c6c68ad9067c34595b#code
  copies: 16
  family: db4a8a6afcb9c7ac12ee8ef0f9b31c89
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell liquidity providers that permit stops once their account takes real code; a direct approve call keeps
  working.
evidence_level: source
checks:
- id: code-here
  code: '0x063c624672e390363b25f0c6c68ad9067c34595b'
  is: contract
  bytes: 24548
  says: the code at this address is a 24,548-byte contract
  for:
  - notes
- id: src-meta
  source: '0x063c624672e390363b25f0c6c68ad9067c34595b'
  file: contracts/meta/MetaStablePool.sol
  line: 34
  has: contract MetaStablePool is StablePool, StableOracleMath, PoolPriceOracle
  says: the verified source at this address declares MetaStablePool
  for:
  - what
- id: lib-addr
  bytecode: '0x063c624672e390363b25f0c6c68ad9067c34595b'
  has: 469b58680774aac9ad66447efb4ef634756a2cc5
  says: the pool's runtime code holds the linked library address 0x469b
  for:
  - notes
- id: lib-code
  code: '0x469b58680774aac9ad66447efb4ef634756a2cc5'
  is: contract
  bytes: 2805
  says: the QueryProcessor library code runs there, 2,805 bytes
  for:
  - notes
- id: lib-src
  source: '0x063c624672e390363b25f0c6c68ad9067c34595b'
  file: '@balancer-labs/v2-pool-utils/contracts/oracle/QueryProcessor.sol'
  lines:
  - 27
  - 32
  has: as a linked library
  says: the library's own source calls it a linked library for the price oracle
  for:
  - notes
- id: lib-call
  source: '0x063c624672e390363b25f0c6c68ad9067c34595b'
  file: '@balancer-labs/v2-pool-utils/contracts/oracle/PoolPriceOracle.sol'
  line: 87
  has: return QueryProcessor.getInstantValue(_samples, variable, _getOracleIndex());
  says: the pool calls the library only for price-oracle queries
  for:
  - notes
- id: bpt-base
  source: '0x063c624672e390363b25f0c6c68ad9067c34595b'
  file: '@balancer-labs/v2-pool-utils/contracts/BasePool.sol'
  line: 49
  has: abstract contract BasePool is IBasePool, BasePoolAuthorization, BalancerPoolToken, TemporarilyPausable
  says: the pool inherits BalancerPoolToken, so the pool is its own LP token
  for:
  - what
- id: bpt-token
  source: '0x063c624672e390363b25f0c6c68ad9067c34595b'
  file: '@balancer-labs/v2-pool-utils/contracts/BalancerPoolToken.sol'
  line: 33
  has: contract BalancerPoolToken is ERC20, ERC20Permit
  says: the LP token inherits ERC20Permit
  for:
  - what
- id: permit-fn
  selector: '0x063c624672e390363b25f0c6c68ad9067c34595b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - what
- id: approve-fn
  selector: '0x063c624672e390363b25f0c6c68ad9067c34595b'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: permit-src
  source: '0x063c624672e390363b25f0c6c68ad9067c34595b'
  file: '@balancer-labs/v2-solidity-utils/contracts/openzeppelin/ERC20Permit.sol'
  line: 36
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x063c624672e390363b25f0c6c68ad9067c34595b'
  file: '@balancer-labs/v2-solidity-utils/contracts/openzeppelin/ERC20Permit.sol'
  line: 53
  has: address signer = ecrecover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x063c624672e390363b25f0c6c68ad9067c34595b'
  file: '@balancer-labs/v2-solidity-utils/contracts/openzeppelin/ERC20Permit.sol'
  line: 54
  has: _require((signer != address(0)) && (signer == owner), Errors.INVALID_SIGNATURE);
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: set-allow
  source: '0x063c624672e390363b25f0c6c68ad9067c34595b'
  file: '@balancer-labs/v2-solidity-utils/contracts/openzeppelin/ERC20Permit.sol'
  line: 57
  has: _approve(owner, spender, value);
  says: permit sets the allowance for the holder named in the call
  for:
  - evidence-1
- id: approve-src
  source: '0x063c624672e390363b25f0c6c68ad9067c34595b'
  file: '@balancer-labs/v2-solidity-utils/contracts/openzeppelin/ERC20.sol'
  line: 135
  has: function approve(address spender, uint256 amount) public virtual override returns (bool)
  says: approve is a direct call of the holder
  for:
  - evidence-2
- id: approve-allow
  source: '0x063c624672e390363b25f0c6c68ad9067c34595b'
  file: '@balancer-labs/v2-solidity-utils/contracts/openzeppelin/ERC20.sol'
  line: 136
  has: _approve(msg.sender, spender, amount);
  says: approve sets the caller's own allowance
  for:
  - action
  - evidence-2
  - justification
- id: no-1271
  bytecode: '0x063c624672e390363b25f0c6c68ad9067c34595b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x063c624672e390363b25f0c6c68ad9067c34595b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: name
  call: '0x063c624672e390363b25f0c6c68ad9067c34595b'
  fn: name()(string)
  is: IC-wsETH2-STABLE
  says: the pool token's name is IC-wsETH2-STABLE
  for:
  - what
- id: poolid
  call: '0x063c624672e390363b25f0c6c68ad9067c34595b'
  fn: getPoolId()(bytes32)
  is: '0x063c624672e390363b25f0c6c68ad9067c34595b000200000000000000000429'
  says: the Vault has this address registered as a two-token pool
  for:
  - what
- id: vault
  call: '0x063c624672e390363b25f0c6c68ad9067c34595b'
  fn: getVault()(address)
  is: '0xBA12222222228d8Ba445958a75a0704d566BF2C8'
  says: the pool's Vault is Balancer's
  for:
  - what
- id: supply
  call: '0x063c624672e390363b25f0c6c68ad9067c34595b'
  fn: totalSupply()(uint256)
  is: 0
  says: the LP token has no supply at the block
  for:
  - evidence-3
  - what
- id: pooltokens
  call: '0xba12222222228d8ba445958a75a0704d566bf2c8'
  fn: getPoolTokens(bytes32)(address[],uint256[],uint256)
  args:
  - '0x063c624672e390363b25f0c6c68ad9067c34595b000200000000000000000429'
  is:
  - - '0x5dA21D9e63F1EA13D34e48B7223bcc97e3ecD687'
    - '0xFe2e637202056d30016725477c5da089Ab0A043A'
  - - 0
    - 0
  - 0
  says: the Vault holds the two tokens for the pool with zero balances and no change block
  for:
  - evidence-3
  - what
- id: tok0
  call: '0x5da21d9e63f1ea13d34e48b7223bcc97e3ecd687'
  fn: symbol()(string)
  is: wsETH2
  says: the first pool token is wsETH2
  for:
  - evidence-3
  - what
- id: tok1
  call: '0xfe2e637202056d30016725477c5da089ab0a043a'
  fn: symbol()(string)
  is: sETH2
  says: the second pool token is sETH2
  for:
  - evidence-3
  - what
- id: paused
  call: '0x063c624672e390363b25f0c6c68ad9067c34595b'
  fn: getPausedState()(bool,uint256,uint256)
  is:
  - false
  - 1673399495
  - 1673399495
  says: the pool is not paused, with pause and buffer windows at 1673399495
  for:
  - notes
- id: pause-src
  source: '0x063c624672e390363b25f0c6c68ad9067c34595b'
  file: '@balancer-labs/v2-solidity-utils/contracts/helpers/TemporarilyPausable.sol'
  lines:
  - 86
  - 96
  has: Once the Buffer Period expires, this function reverts unconditionally
  says: after the windows end the pool's setPaused reverts
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-063c6246, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-63, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PQ-19, INFORMATIONAL: this address runs Balancer v2 MetaStablePool code (24,548 bytes; the IC-wsETH2-STABLE
    pool over wsETH2/sETH2), not the QueryProcessor the old claim named: that 2,805-byte library is delegatecalled
    for price-oracle queries. The pool''s own LP token has an ECDSA-only permit (one ecrecover, no ERC-1271 selector
    in the code) beside a direct approve that writes the same allowance, so only the signed shortcut is lost, by
    the holder moving its own account to real code. The pool is empty at the block (totalSupply 0, Vault balances
    zero, ETH 0, lastChangeBlock 0) but not paused and still initializable (an INIT join returns 1e18 of each token),
    so the card says it is unused rather than speaking as if it were running. The refuter agreed with no objection.
    One header fact is the tool''s and I left it: copies 16 names the linked library''s family (db4a8a6) rather
    than this address''s own MetaStablePool family (14 addresses, fdb82b23), which is the trap LESSONS records from
    #645; I report it on the task rather than editing a fact the scaffold read.'
- who: "reader-63"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover and requires the holder (ERC20Permit.sol 53-54), approve sets the same allowance directly (ERC20.sol 135), and the pool is empty at the block (supply 0, Vault balances 0)."
  claims: "36d948d807592fc0b86a03f539529171e00df0ad719d541d2a0058cefb0026fb"
related: []
---

## What happens

The IC-wsETH2-STABLE pool is a Balancer pool for wsETH2 and sETH2; its LP token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. It has no LP supply and no balances.

## Evidence

- [permit](https://etherscan.io/address/0x063c624672e390363b25f0c6c68ad9067c34595b#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x063c624672e390363b25f0c6c68ad9067c34595b#code) sets the caller's own allowance without a signature.
- The [Balancer Vault](https://etherscan.io/address/0xBA12222222228d8Ba445958a75a0704d566BF2C8#readContract) holds no wsETH2 or sETH2 for this pool, and the pool token has no supply.

## Reviewer notes

### Mechanism

Read from the verified source at this address. The runtime code is the MetaStablePool contract (24,548 bytes): BasePool inherits BalancerPoolToken, which inherits ERC20Permit, so the pool is its own LP token. permit (ERC20Permit.sol, lines 36-58) checks the deadline, hashes the EIP-2612 permit with the holder's nonce, recovers the signer with ecrecover (line 53), requires it to equal the holder named in the call (line 54) and sets the allowance (line 57). approve (ERC20.sol, line 135) sets msg.sender's allowance with no signature. Neither ERC-1271 selector is in the runtime code. The QueryProcessor code is a linked library the pool calls at 0x469b58680774aac9ad66447efb4ef634756a2cc5 for its price oracle only (QueryProcessor.sol, lines 27-32; PoolPriceOracle.sol, line 87); it recovers no signature. State at the block: totalSupply is 0, the Vault's balances for poolId 0x063c624672e390363b25f0c6c68ad9067c34595b000200000000000000000429 are 0 with lastChangeBlock 0, so no join, swap or exit has run; the pool is not paused and its own pause and buffer windows ended on 2023-01-11, after which setPaused reverts unconditionally (TemporarilyPausable.sol, lines 86-96).

### Checks

- Header facts: this address alone, at block 26,438,999; 16 addresses run this code.
- Ruled out: the QueryProcessor code is what runs here: the code at this address is the verified MetaStablePool (24,548 bytes) and QueryProcessor is a linked library at 0x469b... (2,805 bytes) that the pool calls for price-oracle queries; its code recovers no signature.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code, and permit's source has no branch that asks the holder's account.
- Ruled out: a second signed function left out of the card: the verified source recovers a signature in one place only (ERC20Permit.sol, line 53, inside permit); no other function in the source calls ecrecover.
- Ruled out: a fixed gas amount on the recovery: permit calls ecrecover with no gas argument (ERC20Permit.sol, line 53), so it forwards all gas; the study's tables hold no replay of this code.
- Ruled out: an address in use with liquidity: totalSupply, the Vault's balances for the pool and its last change block are all 0, so no LP exists and no join, swap or exit has run; the pool is not paused, so a later join would create holders for whom the permit path applies.
- Ruled out: the copies: the row groups this address with 15 others under the QueryProcessor library code; 13 other addresses run this MetaStablePool code and each is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
