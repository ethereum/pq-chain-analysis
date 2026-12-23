---
id: leveragedstablepairliquidity-0bbf3f21-signed-shortcut-lost
format: 2
title: Share holders whose accounts take real code lose permit on this strategy
status: confirmed
severity: INFORMATIONAL
justification: A holder that moves to real code loses its signed approval; approve from its own account still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0bbf3f211b1b3de022bbb3e3691f0d60e9f8f1eb'
  name: LeveragedStablePairLiquidity
  code: verified
  code_url: https://etherscan.io/address/0x0bbf3f211b1b3de022bbb3e3691f0d60e9f8f1eb#code
  copies: 1
  upgradeable: 'no'
  admin: '0x89c56bd7ed04a22d87f9532eee457afedc74a26f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell share holders whose accounts take real code to call approve directly, as permit stops accepting their
  signatures.
evidence_level: source
checks:
- id: inherits
  source: '0x0bbf3f211b1b3de022bbb3e3691f0d60e9f8f1eb'
  file: src/BaseLeveragedStablePairLiquidity.sol
  lines:
  - 29
  - 33
  has: ERC20,
  says: the strategy's share token is Solady's ERC20
  for:
  - what
- id: permit-recover
  source: '0x0bbf3f211b1b3de022bbb3e3691f0d60e9f8f1eb'
  file: lib/solady/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit recovers the signer with the ecrecover precompile, forwarding all gas
  for:
  - evidence-1
  - justification
  - what
- id: permit-compare
  source: '0x0bbf3f211b1b3de022bbb3e3691f0d60e9f8f1eb'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 454
  - 457
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit reverts unless the recovered address is the owner of the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-selector
  selector: '0x0bbf3f211b1b3de022bbb3e3691f0d60e9f8f1eb'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code exposes permit
  for:
  - what
- id: approve
  source: '0x0bbf3f211b1b3de022bbb3e3691f0d60e9f8f1eb'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 198
  - 203
  has: mstore(0x00, caller())
  says: approve writes the allowance of the caller itself, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x0bbf3f211b1b3de022bbb3e3691f0d60e9f8f1eb'
  fn: totalSupply()(uint256)
  args: []
  is: 0
  says: no shares exist at the block
  for:
  - evidence-3
  - what
- id: refliq
  call: '0x0bbf3f211b1b3de022bbb3e3691f0d60e9f8f1eb'
  fn: referenceLiquidity()(uint128)
  args: []
  is: 0
  says: the strategy holds no reference liquidity at the block
  for:
  - evidence-3
  - what
- id: initial
  source: '0x0bbf3f211b1b3de022bbb3e3691f0d60e9f8f1eb'
  file: src/LeveragedStablePairLiquidity.sol
  line: 89
  has: function initialDeposit() external onlyOwner
  says: the owner opens the strategy with the first deposit
  for:
  - what
- id: owner
  call: '0x0bbf3f211b1b3de022bbb3e3691f0d60e9f8f1eb'
  fn: owner()(address)
  args: []
  is: '0x89c56bd7ed04a22d87f9532eee457afedc74a26f'
  says: the owner at the block is a non-zero address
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
- who: r-0bbf3f21, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-149, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: LeveragedStablePairLiquidity: Solady permit accepts only ECDSA, beside a direct approve: PQ-19, INFORMATIONAL.
    Dormant at the block (zero supply and reference liquidity), but its owner can still open it with initialDeposit.
    Refuter agreed.'
- who: "reader-149"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit needs ecrecover == owner (Solady ERC20.sol:448-457, no override in src/) and approve stays open for caller (198-203); totalSupply 0, owner set, dormant path stated"
  claims: "b2ce7edbb01c9c98749b7644f1f3e70b7d2311b1fa6507b84739589d74d4effb"
related: []
---

## What happens

Its shares are an ERC-20 whose permit sets an allowance on the holder's ECDSA signature. A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation keeps permit. No shares exist at the block; the owner can still open the strategy with a first deposit.

## Evidence

- [permit](https://etherscan.io/address/0x0bbf3f211b1b3de022bbb3e3691f0d60e9f8f1eb#code) recovers the signer with ecrecover and reverts unless it is the allowance's owner.
- [approve](https://etherscan.io/address/0x0bbf3f211b1b3de022bbb3e3691f0d60e9f8f1eb#code) sets the caller's own allowance without a signature.
- [totalSupply](https://etherscan.io/address/0x0bbf3f211b1b3de022bbb3e3691f0d60e9f8f1eb#code) is 0 at the block: no shares have been issued.

## Reviewer notes

### Mechanism

LeveragedStablePairLiquidity inherits BaseLeveragedStablePairLiquidity, which inherits Solady ERC20 for its share token. The project's sources do not override permit. Solady permit builds the EIP-712 digest, calls the ecrecover precompile with all remaining gas, and reverts with InvalidPermit unless the recovered address equals owner; then it bumps the nonce and stores the allowance. Under EIP-8151 a holder whose account has real code recovers nothing, so its permit reverts; approve, which writes the allowance for msg.sender without any signature, stays open, so the act itself is not lost. Shares are minted only by initialDeposit (onlyOwner) and addLiquidity. At block 26,438,999 totalSupply and referenceLiquidity are 0, so no holder exists yet; the owner read at the block is a non-zero address and can call initialDeposit, after which anyone can add liquidity and hold shares.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none; it compares the ecrecover result with owner only (ERC20.sol lines 448-457).
- Ruled out: a fixed gas amount: the precompile call forwards gas() (line 448), so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: unused implementation: the address is not a proxy and no proxy or dependent is listed for it; it is a standalone strategy that is dormant (no shares) but that its owner can open.
- Ruled out: an override of permit in the project's own sources: none in src/.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
