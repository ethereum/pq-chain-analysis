---
id: tlcpair-002043ea-signed-shortcut-lost
format: 2
title: TLC-USDT LP holders with real code lose permit; approve still works
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve stays open and nothing is
  locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x002043ead35d81b1f5847d8aad1d18ddef20389a'
  name: TlcPair
  code: bytecode
  code_url: https://etherscan.io/address/0x002043ead35d81b1f5847d8aad1d18ddef20389a#code
  copies: 2
  family: 36477a7e9fee38fb129a74747b37ce09
value:
  usd: 10
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before moving an account to real code, set allowances for this LP token with approve instead of permit.
evidence_level: source
checks:
- id: recover
  source: '0xd887f0837949310c0d174989b7145b83636fe731'
  file: TlcFactory.sol
  line: 132
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with the ecrecover precompile
  for:
  - evidence-1
  - what
- id: owner-eq
  source: '0xd887f0837949310c0d174989b7145b83636fe731'
  file: TlcFactory.sol
  line: 133
  has: 'require(recoveredAddress != address(0) && recoveredAddress == owner, ''TLC: INVALID_SIGNATURE'');'
  says: permit accepts only a signature whose recovered address is the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xd887f0837949310c0d174989b7145b83636fe731'
  file: TlcFactory.sol
  lines:
  - 105
  - 106
  has: _approve(msg.sender, spender, value);
  says: approve sets an allowance for the caller without a signature
  for:
  - action
  - justification
  - what
- id: pairsrc
  source: '0xd887f0837949310c0d174989b7145b83636fe731'
  file: TlcFactory.sol
  line: 221
  has: contract TlcPair is TlcERC20 {
  says: the pair contract inherits the LP token with permit
  for:
  - name
- id: create2
  source: '0xd887f0837949310c0d174989b7145b83636fe731'
  file: TlcFactory.sol
  lines:
  - 444
  - 447
  has: type(TlcPair).creationCode
  says: the factory deploys each pair from the TlcPair creation code with create2
  for:
  - evidence-2
  - name
  - what
- id: prorata
  source: '0xd887f0837949310c0d174989b7145b83636fe731'
  file: TlcFactory.sol
  line: 354
  has: amount0 = liquidity.mul(balance0) / _totalSupply;
  says: burn pays the reserves out pro rata to the LP holders
  for:
  - whose
- id: getpair
  call: '0xd887f0837949310c0d174989b7145b83636fe731'
  fn: getPair(address,address)(address)
  args:
  - '0xbb4b426dea349e1f7283ee36dbbb77b1eb6db1bf'
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: '0x002043ead35d81b1f5847d8aad1d18ddef20389a'
  says: the factory's pair for TLC and USDT is this address
  for:
  - evidence-2
  - name
  - what
- id: codehash
  call: '0xd887f0837949310c0d174989b7145b83636fe731'
  fn: pairCodeHash()(bytes32)
  is: '0x11d6e6cfc1ef60cab956f93049e5019c36e8e5bb3a1b2cf854e2bd6c019adf8d'
  says: the hash of the TlcPair creation code, from which this address's create2 address is computed
  for:
  - evidence-2
  - name
  - what
- id: revert-str
  bytecode: '0x002043ead35d81b1f5847d8aad1d18ddef20389a'
  has: 544c433a20494e56414c49445f5349474e4154555245
  says: 'the runtime code holds the permit revert string ''TLC: INVALID_SIGNATURE'''
  for:
  - evidence-2
- id: permit-sel
  selector: '0x002043ead35d81b1f5847d8aad1d18ddef20389a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code exposes permit
  for:
  - evidence-1
- id: no1271
  bytecode: '0x002043ead35d81b1f5847d8aad1d18ddef20389a'
  has: 1626ba7e
  absent: true
  says: the runtime code does not contain the ERC-1271 isValidSignature selector
  for:
  - what
- id: supply
  call: '0x002043ead35d81b1f5847d8aad1d18ddef20389a'
  fn: totalSupply()(uint256)
  is: '4522156321933'
  says: LP tokens are outstanding at the block
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-002043ea, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TlcPair permit: ecrecover only, approve stays open; PQ-19 INFORMATIONAL. Refuter agreed.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: getPair and pairCodeHash tie this address to the factory-verified TlcPair; permit accepts only ecrecover == owner (lines 132-133) and approve stays open (105-106); no ERC-1271 selector in the runtime. PQ-19 INFORMATIONAL fits; whose users backed by pro-rata burn and outstanding supply."
  claims: "82566ac8ff87d31c1be9eca0e33b9376a6659ab67b0feb146893d3011d271b7e"
related: []
---

## What happens

This TLC-USDT pool's LP token lets a holder approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code can no longer use permit; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://eth.blockscout.com/address/0xd887f0837949310c0d174989b7145b83636fe731?tab=contract) in the factory's verified pair code accepts a signature only if the recovered address is the owner.
- The [factory](https://eth.blockscout.com/address/0xd887f0837949310c0d174989b7145b83636fe731?tab=read_contract) maps TLC and USDT to this address, which it deploys from that pair code.

## Reviewer notes

### Mechanism

The address has no verified source of its own. The TLC factory (verified on Sourcify) creates pairs with create2 from type(TlcPair).creationCode (TlcFactory.sol lines 444-447); getPair(TLC, USDT) returns this address, and the create2 address computed from the factory, salt keccak(token0, token1) and pairCodeHash() equals it, so this address runs TlcPair. The runtime code also holds the revert string 'TLC: INVALID_SIGNATURE' and the permit selector. permit (lines 123-135) checks only the deadline the signer chose, recovers the EIP-712 digest with the bare ecrecover precompile and requires the recovered address to be non-zero and equal to owner, then sets the allowance. There is no pause, owner or ERC-1271 branch, so the signed path is live at the block. approve (lines 105-108) sets the same allowance for msg.sender without a signature. LP tokens are outstanding (totalSupply 4,522,156,321,933) and burn pays out reserves pro rata to LP holders (lines 354-355).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: permit calls ecrecover directly and the runtime code does not contain the ERC-1271 selector 0x1626ba7e.
- Ruled out: a rated finding: permit is checked in the same call that uses it; nobody else holds a signature that is checked later, and the precompile is called through Solidity's ecrecover, which forwards all available gas (no fixed gas amount).
- Ruled out: wrong code: the pair runs TlcPair, shown by getPair and by the create2 address computed from pairCodeHash().
- Ruled out: the other address of this code family (0xfd432595dcff5783c1acab91971daf4ad383219f) is a separate row and is not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
