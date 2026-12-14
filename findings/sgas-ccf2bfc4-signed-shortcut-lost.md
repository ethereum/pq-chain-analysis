---
id: sgas-ccf2bfc4-signed-shortcut-lost
format: 2
title: Staked GAS holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xccf2bfc49abb818f978579be2713e8e49da7982a'
  name: sGAS
  code: verified
  code_url: https://etherscan.io/address/0xccf2bfc49abb818f978579be2713e8e49da7982a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell sGAS holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xccf2bfc49abb818f978579be2713e8e49da7982a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xccf2bfc49abb818f978579be2713e8e49da7982a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xccf2bfc49abb818f978579be2713e8e49da7982a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - what
- id: approve-fn
  selector: '0xccf2bfc49abb818f978579be2713e8e49da7982a'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: permit-body
  source: '0xccf2bfc49abb818f978579be2713e8e49da7982a'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 389
  - 469
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0xccf2bfc49abb818f978579be2713e8e49da7982a'
  file: lib/solady/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit calls the ecrecover precompile with all the gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xccf2bfc49abb818f978579be2713e8e49da7982a'
  file: lib/solady/src/tokens/ERC20.sol
  line: 454
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: the recovered address must be the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xccf2bfc49abb818f978579be2713e8e49da7982a'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 186
  - 215
  has: function approve(address spender, uint256 amount)
  says: approve sets the caller's own allowance
  for:
  - action
  - evidence-2
  - justification
  - what
- id: stake
  source: '0xccf2bfc49abb818f978579be2713e8e49da7982a'
  file: src/sGAS.sol
  lines:
  - 71
  - 84
  has: function stake(uint256 gasAmount) external nonReentrant returns (uint256 sharesAmount) {
  says: stake has no access guard and mints shares to the caller
  for:
  - what
- id: name
  call: '0xccf2bfc49abb818f978579be2713e8e49da7982a'
  fn: name()(string)
  is: Staked GAS
  says: the token's name is Staked GAS
  for:
  - what
- id: supply
  call: '0xccf2bfc49abb818f978579be2713e8e49da7982a'
  fn: totalSupply()(uint256)
  is: '0'
  says: no sGAS exists at the block
  for:
  - what
- id: pooled
  call: '0xccf2bfc49abb818f978579be2713e8e49da7982a'
  fn: totalPooledGas()(uint256)
  is: '0'
  says: no GAS is staked at the block
  for:
  - what
- id: market
  call: '0xccf2bfc49abb818f978579be2713e8e49da7982a'
  fn: market()(address)
  is: '0x64eE26272314adc205A2C05C2feF77B271f1123B'
  says: the market is set, so setMarket cannot run again
  for:
  - notes
- id: market-staking
  call: '0x64ee26272314adc205a2c05c2fef77b271f1123b'
  fn: stakingContract()(address)
  is: '0xCcf2bFc49abb818f978579bE2713E8E49Da7982A'
  says: the GAS market names this address its staking contract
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
- who: r-ccf2bfc4, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Staked GAS (sGAS) at 0xccf2bfc4 is a non-upgradeable Solady ERC20 with no owner. permit calls
    the ecrecover precompile with all gas and reverts unless the recovered address is the holder. It has no ERC-1271
    branch, and neither isValidSignature selector is in the code. approve does the same act by a direct call. At
    block 26438999 totalSupply and totalPooledGas are 0, so no sGAS exists. stake has no guard, so anyone can stake
    GAS and receive shares. market() is 0x64ee...123b, which names this address as its stakingContract. setMarket
    can run only once and market is already set. Live but unused. INFORMATIONAL migration notice, PQ-19: a holder
    whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. The refuter
    agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified permit recovery and direct approve establish PQ-19; permit remains available at zero supply, pinned reads confirm the stated state, and no duplicate is listed."
  claims: "b87cb79864a31707bfd46ba795fc8bae54f12392791d149ef4bfb6c8d42b7d2b"
related: []
---

## What happens

The Staked GAS (sGAS) token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. No sGAS exists at the block; anyone can stake GAS to get some.

## Evidence

- [permit](https://etherscan.io/address/0xccf2bfc49abb818f978579be2713e8e49da7982a#code) calls the ecrecover precompile and reverts unless the result is the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0xccf2bfc49abb818f978579be2713e8e49da7982a#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

sGAS is a Solady ERC20 that mints shares to whoever stakes the GAS token (src/sGAS.sol, lines 71-84) and burns them on unstake. permit (lib/solady/src/tokens/ERC20.sol, line 389) builds the EIP-712 digest and calls the ecrecover precompile with all gas (line 448); the recovered address must equal the holder (line 454), else it reverts with InvalidPermit before the nonce and allowance are written. When the precompile returns nothing, the holder is compared with the digest and the call reverts. permit checks no balance or supply (lines 389-469), so it can set an allowance for an account that holds no sGAS. approve (line 186) sets the caller's own allowance with no signature. Neither isValidSignature selector is in the code. At the block totalSupply and totalPooledGas are zero, so no account holds sGAS; stake has no guard, so any GAS holder can get shares. The GAS market 0x64ee...123b names this address its staking contract and is set as its market.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the code, and permit has no such branch (lines 389-469).
- Ruled out: another signed function: no function in the source recovers a signature except permit.
- Ruled out: a closed path: permit checks no balance or supply (lines 389-469), and stake (src/sGAS.sol, lines 71-84) is open to anyone, so the signed path stays live.
- Ruled out: a rated issue: the recovery forwards all gas, and no party holds a signature that the contract checks later; nothing breaks with nobody migrating.
- Ruled out: an upgrade or admin path: the scaffold read no proxy slots and no owner; setMarket can run only while market is unset, and market is set.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
