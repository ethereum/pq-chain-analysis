---
id: contract-f4cfa62a-fixed-signer
format: 2
title: Empty pool's signed calls stop once its fixed signer takes real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, liquidity providers and traders lose the signed calls and cannot make it vouch.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf4cfa62aff5cf62954c072753acd260dac0dab91'
  code: bytecode
  code_url: https://etherscan.io/address/0xf4cfa62aff5cf62954c072753acd260dac0dab91#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa372e7f8ba1f0377667c8c52fea2bc3e271a0e68'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or redeploy the pool with a new signer; the code cannot replace
  it.
evidence_level: bytecode
checks:
- id: signer
  call: '0xf4cfa62aff5cf62954c072753acd260dac0dab91'
  fn: DESIGNATED_SIGNER()(address)
  is: '0x08938a61ba9523298dbcacee0cda5b371fb7f1f8'
  says: the pool names this address as its designated signer
  for:
  - whose
- id: immutable
  bytecode: '0xf4cfa62aff5cf62954c072753acd260dac0dab91'
  has: 61230582827f00000000000000000000000008938a61ba9523298dbcacee0cda5b371fb7f1f861360f56
  says: the signer is pushed as a code constant and passed to the verify routine at 0x360f
  for:
  - action
  - evidence-1
  - justification
  - what
- id: verify
  bytecode: '0xf4cfa62aff5cf62954c072753acd260dac0dab91'
  has: 9050816001600160a01b0316816001600160a01b031614611de257
  says: the verify routine compares the recovered address with the signer and continues only on a match
  for:
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0xf4cfa62aff5cf62954c072753acd260dac0dab91'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a STATICCALL to the ecrecover precompile with all remaining gas
  for:
  - what
- id: callers
  bytecode: '0xf4cfa62aff5cf62954c072753acd260dac0dab91'
  has: 61190160f01b
  says: EIP-712 digests are built before the signer check
  for:
  - what
- id: no-1271
  bytecode: '0xf4cfa62aff5cf62954c072753acd260dac0dab91'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: upgrade
  selector: '0xf4cfa62aff5cf62954c072753acd260dac0dab91'
  fn: upgradeTo(address)
  absent: true
  says: the pool has no upgradeTo function
  for:
  - action
  - justification
- id: signer-eoa
  code: '0x08938a61ba9523298dbcacee0cda5b371fb7f1f8'
  is: empty
  says: the signer has no code at the block
  for:
  - action
- id: supply
  call: '0xf4cfa62aff5cf62954c072753acd260dac0dab91'
  fn: totalSupply()(uint256)
  is: '0'
  says: no LP tokens exist at the block
  for:
  - what
  - whose
- id: weth-bal
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf4cfa62aff5cf62954c072753acd260dac0dab91'
  is: '0'
  says: the pool holds no WETH
  for:
  - what
- id: usdc-bal
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf4cfa62aff5cf62954c072753acd260dac0dab91'
  is: '0'
  says: the pool holds no USDC
  for:
  - what
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf4cfa62aff5cf62954c072753acd260dac0dab91'
  is: '0'
  says: the pool holds no ETH
  for:
  - what
- id: no-delegatecall
  bytecode: '0xf4cfa62aff5cf62954c072753acd260dac0dab91'
  has: 5af4
  absent: true
  says: no GAS DELEGATECALL sequence
  for:
  - notes
- id: not-halted
  call: '0xf4cfa62aff5cf62954c072753acd260dac0dab91'
  data: '0x26d9b5b3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: isTradeHalted() is false
  for:
  - notes
- id: sel-deposit
  selector: '0xf4cfa62aff5cf62954c072753acd260dac0dab91'
  fn: deposit(address,uint256[],uint256,uint256,uint256,(uint8,bytes32,bytes32),bytes)
  says: signed deposit exists
  for:
  - what
- id: sel-transmitdeposit
  selector: '0xf4cfa62aff5cf62954c072753acd260dac0dab91'
  fn: transmitAndDeposit(uint256[],uint256,uint256,uint256,(uint8,bytes32,bytes32),bytes)
  says: signed transmitAndDeposit exists
  for:
  - what
- id: sel-depositsingle
  selector: '0xf4cfa62aff5cf62954c072753acd260dac0dab91'
  fn: depositSingleAsset(address,address,uint256,uint256,uint256,uint256,(uint8,bytes32,bytes32),bytes)
  says: signed depositSingleAsset exists
  for:
  - what
- id: sel-withdrawsingle
  selector: '0xf4cfa62aff5cf62954c072753acd260dac0dab91'
  fn: withdrawSingleAsset(address,uint256,address,uint256,uint256,(uint8,bytes32,bytes32),bytes)
  says: signed withdrawSingleAsset exists
  for:
  - what
- id: sel-transmitselleth
  selector: '0xf4cfa62aff5cf62954c072753acd260dac0dab91'
  fn: transmitAndSellTokenForEth(address,uint256,uint256,uint256,address,(uint8,bytes32,bytes32),bytes)
  says: signed transmitAndSellTokenForEth exists
  for:
  - what
- id: recover-allgas
  bytecode: '0xf4cfa62aff5cf62954c072753acd260dac0dab91'
  has: 60019060a0016020604051602081039080840390855afa
  says: ecrecover STATICCALL to 0x01 forwards GAS (all remaining)
  for:
  - notes
- id: "who-sends"
  call: "0xf4cfa62aff5cf62954c072753acd260dac0dab91"
  data: "0x2b651a6c00000000000000000000000000000000000000000000000000000000000000aa00000000000000000000000000000000000000000000000000000000000000aa00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000aa000000000000000000000000000000000000000000000000000000000000001b1111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x00000000000000000000000000000000000000aa"
  reverts_with: "0x9a29b6fb"
  says: "any account can send swap: a plain one is stopped by a check on its input, not by who it is"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-f4cfa62a, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the signer check guards nine external functions (deposit, transmitAndDeposit, depositSingleAsset,
    withdrawSingleAsset, swap and its sell/transmit variants), not four; four is the number of internal call sites;
    action: left empty; it should say the key cannot be rotated in code, so the signer stays off real code or the
    team redeploys with a new signer (the card was edited after this answer)'
- who: reader-23, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Blade LP pool (same signer as the sibling pool 0x2e8625cb): the signed deposit, withdraw
    and swap functions build an EIP-712 digest and accept only a recovery equal to DESIGNATED_SIGNER 0x08938a61…f1f8,
    a code constant; no ERC-1271, no upgrade. Re-rated MEDIUM -> INFORMATIONAL PQ-17 (migration notice). Empty pool
    (0 LP, no WETH/USDC/ETH); owner is a live Safe. Candidate on bytecode evidence and the question whether it ever
    took a deposit. First draft was a question; the reader sent it back with the byte sequences and the second author
    traced them. Reader corrections from the refuter: the card now speaks of the signed external functions, not
    four call sites (refuter''s selector checks added), and gives an action.'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signed pool functions build an EIP-712 digest and compare ecrecover with the code constant 0x0893\u2026f1f8 (0x2a07); it is the only key constant, no ERC-1271, no upgrade"
  claims: "69190a5aa16a7829ced758ef7f2e79bb95f66f477895cf9f0ffc30d7e27f99ca"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: liquidity providers and traders hold the key's signature and lose the signed calls; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the b"
  claims: "5f44b5ae25df4042bcaa017bf9d518115e45195375207bbf0b2bcf5466db585e"
related: []
---

## What happens

Its signed deposit, withdraw and trade functions accept only a signature from one address fixed in its code. If that key's account takes real code, those calls revert. Liquidity providers and traders cannot make it vouch. At the block the pool has no LP tokens and holds no WETH, USDC or ETH.

## Evidence

- The pool's [runtime code](https://etherscan.io/address/0xf4cfa62aff5cf62954c072753acd260dac0dab91#code) pushes the signer as a constant and compares the recovered address with it.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. Four internal call sites, reached from the signed external functions (deposit, transmitAndDeposit, depositSingleAsset, withdrawSingleAsset and the swap variants), (0x1e31, 0x2045, 0x22cd, 0x25a8) jump to a routine at 0x2a01 that builds an EIP-712 digest (0x1901 prefix) and calls the verify routine at 0x360f with the signer 0x08938a61... pushed as a 32-byte constant (an immutable; no storage read). The verify routine recovers through an OpenZeppelin-style tryRecover (s bound 0x7fff...20a0; STATICCALL to precompile 0x01 with all remaining gas), compares the result with the signer (EQ, jump to 0x1de2 on match); on mismatch it rehashes the digest with tx.origin, recovers again, compares again and otherwise reverts with selector 0xa66e1918. There is no ERC-1271 call (selector 0x1626ba7e absent). The contract is not a proxy and has no upgrade path, so the signer cannot change. Amended text: liquidity providers and traders send the key's signature and lose the signed calls when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: selector 0x1626ba7e is absent from the runtime code.
- Ruled out: a fixed gas amount for the recovery: the precompile call forwards GAS, so the higher EIP-8151 cost alone does not break it.
- Ruled out: a pool in use: totalSupply is 0 at blocks 24,000,000, 25,000,000, 26,000,000 and 26,438,999 and the pool holds none of WETH, USDC or ETH; deposits between those blocks cannot be excluded without logs. The owner is a live 3-owner Safe.

### Questions

- Did this pool ever take a deposit or a swap (Transfer logs of its LP token, or swap events, from its deployment between blocks 23,000,000 and 24,000,000 to 26,438,999)? If never, the reader may prefer not-affected as a never-launched deployment.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
