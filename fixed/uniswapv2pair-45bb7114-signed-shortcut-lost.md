---
id: uniswapv2pair-45bb7114-signed-shortcut-lost
format: 2
title: 'Unused Uniswap V2 pair: holders whose accounts take real code would lose permit'
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code; approve sets the same allowance, and
  no LP token exists.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x45bb7114ebc385afc4f04dd0adb2c77cbcb8b3ad'
  name: UniswapV2Pair
  code: verified
  code_url: https://etherscan.io/address/0x45bb7114ebc385afc4f04dd0adb2c77cbcb8b3ad#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: If the deployer initializes this pair and gives its address code answering feeTo(), tell LP holders moving
  to real code to use approve.
evidence_level: source
checks:
- id: recover
  source: '0x45bb7114ebc385afc4f04dd0adb2c77cbcb8b3ad'
  file: UniswapV2Pair.sol
  line: 214
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ecrecover
  for:
  - evidence-1
  - what
- id: permit
  source: '0x45bb7114ebc385afc4f04dd0adb2c77cbcb8b3ad'
  file: UniswapV2Pair.sol
  lines:
  - 214
  - 216
  has: 'require(recoveredAddress != address(0) && recoveredAddress == owner, ''UniswapV2: INVALID_SIGNATURE'');'
  says: permit reverts unless the recovered address is non-zero and is the owner named in the call, then sets that
    owner's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: approve
  source: '0x45bb7114ebc385afc4f04dd0adb2c77cbcb8b3ad'
  file: UniswapV2Pair.sol
  lines:
  - 187
  - 190
  has: _approve(msg.sender, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x45bb7114ebc385afc4f04dd0adb2c77cbcb8b3ad'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0x45bb7114ebc385afc4f04dd0adb2c77cbcb8b3ad'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - evidence-1
  - what
- id: token0
  call: '0x45bb7114ebc385afc4f04dd0adb2c77cbcb8b3ad'
  fn: token0()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: token0 is unset
  for:
  - evidence-3
  - what
- id: token1
  call: '0x45bb7114ebc385afc4f04dd0adb2c77cbcb8b3ad'
  fn: token1()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: token1 is unset
  for:
  - evidence-3
  - what
- id: supply
  call: '0x45bb7114ebc385afc4f04dd0adb2c77cbcb8b3ad'
  fn: totalSupply()(uint256)
  is: '0'
  says: no LP token exists
  for:
  - evidence-3
  - justification
  - what
- id: factory
  call: '0x45bb7114ebc385afc4f04dd0adb2c77cbcb8b3ad'
  fn: factory()(address)
  is: '0x25BbC351a6bF171b32fF9b1f2cd653331F9e8C8C'
  says: factory is 0x25BbC351a6bF171b32fF9b1f2cd653331F9e8C8C
  for:
  - evidence-3
- id: ctor
  source: '0x45bb7114ebc385afc4f04dd0adb2c77cbcb8b3ad'
  file: UniswapV2Pair.sol
  line: 337
  has: factory = msg.sender;
  says: the constructor sets factory to the deployer
  for:
  - notes
- id: deployer-code
  code: '0x25bbc351a6bf171b32ff9b1f2cd653331f9e8c8c'
  is: empty
  says: the deployer address has no code
  for:
  - notes
- id: deployer-nonce
  nonce: '0x25bbc351a6bf171b32ff9b1f2cd653331f9e8c8c'
  is: 61
  says: the deployer address's nonce is 61
  for:
  - notes
- id: deployer-nonce-before
  nonce: '0x25bbc351a6bf171b32ff9b1f2cd653331f9e8c8c'
  is: 60
  at: 23634120
  says: the deployer address's nonce was 60 at block 23,634,120
  for:
  - notes
- id: deployer-nonce-last
  nonce: '0x25bbc351a6bf171b32ff9b1f2cd653331f9e8c8c'
  is: 61
  at: 23634121
  says: the deployer address's nonce was 61 at block 23,634,121
  for:
  - notes
- id: deploy-before
  code: '0x45bb7114ebc385afc4f04dd0adb2c77cbcb8b3ad'
  is: empty
  at: 23479924
  says: the pair had no code at block 23,479,924
  for:
  - notes
- id: deploy-after
  code: '0x45bb7114ebc385afc4f04dd0adb2c77cbcb8b3ad'
  is: contract
  at: 23479925
  says: the pair has code at block 23,479,925
  for:
  - notes
- id: init-src
  source: '0x45bb7114ebc385afc4f04dd0adb2c77cbcb8b3ad'
  file: UniswapV2Pair.sol
  lines:
  - 341
  - 345
  has: 'require(msg.sender == factory, ''UniswapV2: FORBIDDEN'');'
  says: initialize sets token0 and token1 and only the factory address can call it
  for:
  - action
  - evidence-3
- id: init-deployer
  call: '0x45bb7114ebc385afc4f04dd0adb2c77cbcb8b3ad'
  data: '0x485cc95500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002'
  from: '0x25BbC351a6bF171b32fF9b1f2cd653331F9e8C8C'
  is: 0x
  says: initialize succeeds when called from the deployer address
  for:
  - notes
- id: init-other
  call: '0x45bb7114ebc385afc4f04dd0adb2c77cbcb8b3ad'
  data: '0x485cc95500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002'
  reverts_with: 'UniswapV2: FORBIDDEN'
  says: initialize reverts for any other caller
  for:
  - evidence-3
- id: mint-now
  call: '0x45bb7114ebc385afc4f04dd0adb2c77cbcb8b3ad'
  fn: mint(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000001'
  reverts: true
  says: mint reverts at the block
  for:
  - notes
- id: mintfee-src
  source: '0x45bb7114ebc385afc4f04dd0adb2c77cbcb8b3ad'
  file: UniswapV2Pair.sol
  line: 365
  has: address feeTo = IUniswapV2Factory(factory).feeTo();
  says: _mintFee calls feeTo() on the factory address
  for:
  - action
- id: mint-calls-fee
  source: '0x45bb7114ebc385afc4f04dd0adb2c77cbcb8b3ad'
  file: UniswapV2Pair.sol
  line: 392
  has: bool feeOn = _mintFee(_reserve0, _reserve1);
  says: mint calls _mintFee
  for:
  - action
- id: mint-set-tokens
  call: '0x45bb7114ebc385afc4f04dd0adb2c77cbcb8b3ad'
  fn: mint(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000001'
  override:
    '0x45bb7114ebc385afc4f04dd0adb2c77cbcb8b3ad':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
        '0x0000000000000000000000000000000000000000000000000000000000000007': '0x000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  reverts: true
  says: with token0 and token1 set (WETH and USDC), mint still reverts while the deployer address has no code
  for:
  - action
- id: mint-with-fee-code
  call: '0x45bb7114ebc385afc4f04dd0adb2c77cbcb8b3ad'
  fn: mint(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000001'
  override:
    '0x45bb7114ebc385afc4f04dd0adb2c77cbcb8b3ad':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
        '0x0000000000000000000000000000000000000000000000000000000000000007': '0x000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
    '0x25bbc351a6bf171b32ff9b1f2cd653331f9e8c8c':
      code: '0x60206000f3'
  reverts_with: ds-math-sub-underflow
  says: with tokens set and code at the deployer address that answers feeTo() with zero, mint gets past feeTo()
    and fails on the empty deposit
  for:
  - action
- id: recover-gas
  bytecode: '0x45bb7114ebc385afc4f04dd0adb2c77cbcb8b3ad'
  has: 855afa
  says: the code holds DUP6 GAS STATICCALL, the precompile call sent all remaining gas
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
- who: r-45bb7114, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: initializing alone brings no LP holders; mint and burn call feeTo() on the codeless deployer
    and revert, so the card should say LP tokens can exist only if the deployer initializes the pair and also gives
    its address code (an EIP-7702 delegation) answering feeTo() (the card was edited after this answer)'
- who: reader-60, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Uniswap V2 pair (never initialized): permit checks only an ECDSA signature against the owner
    named in the call, and approve stays open. Dormant: token0, token1 and totalSupply are 0. LOW -> INFORMATIONAL
    PQ-19, liveness. The refuter objected to the action: initializing is not enough, because mint and burn call
    feeTo() on the factory, which is the deployer''s address with no code. The reader agreed and rewrote the action:
    the deployer must initialize the pair and give its address code that answers feeTo(). The action now cites checks
    mintfee-src, mint-calls-fee, mint-set-tokens and mint-with-fee-code.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source confirms permit uses ecrecover while approve survives; pinned checks establish zero LP supply, dormant status and deployer-controlled reopening, with no duplicate."
  claims: "3fed4d15d592b9b3c0a91ef9ced980d36923a0be78a52903f7e83cbad79d2180"
related: []
---

## What happens

This Uniswap V2 pair lets an LP holder approve a spender by a signed permit or by calling approve. It was never initialized: no tokens are set and no LP token exists, so permit has no balance to approve today. A holder whose account takes real code would lose permit only; approve keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x45bb7114ebc385afc4f04dd0adb2c77cbcb8b3ad#code) recovers the signer with ecrecover and requires it to be the owner named in the call; no ERC-1271 check.
- [approve](https://etherscan.io/address/0x45bb7114ebc385afc4f04dd0adb2c77cbcb8b3ad#code) sets the caller's own allowance with no signature.
- [initialize](https://etherscan.io/address/0x45bb7114ebc385afc4f04dd0adb2c77cbcb8b3ad#code) is open only to the deployer; token0, token1 and the LP supply are still zero.

## Reviewer notes

### Mechanism

permit (lines 205-217) checks the deadline, builds the EIP-712 digest with the owner's nonce, recovers the signer with ecrecover (line 214), requires it to be non-zero and equal to the owner named in the call (line 215), then sets that owner's allowance. Under EIP-8151 an owner whose account holds real code recovers to nothing, so its permit reverts; an EIP-7702 delegation still recovers. Neither ERC-1271 selector is in the code. approve (lines 187-190) sets the caller's own allowance with no signature, so the act stays open by a direct call. State at the block: factory() is 0x25BbC351a6bF171b32fF9b1f2cd653331F9e8C8C, which the constructor sets to the deployer (line 337); that address has no code, and its nonce went from 60 to 61 at block 23,634,121 and is 61 at the block. The pair has code since block 23,479,925. token0, token1 and totalSupply are zero: the pair was never initialized and no LP token exists, so the signed path is live (only a deadline guards it) but dormant. mint reverts today. Reopening: initialize (lines 341-345) succeeds when called from the deployer and reverts for anyone else. With tokens set, mint still reverts at factory.feeTo() (line 365, reached from line 392) while the deployer address has no code; with code that answers feeTo() at that address, mint gets past that call and fails only on the empty deposit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature(bytes32,bytes) nor isValidSignature(bytes,bytes) is in the code.
- Ruled out: a fixed gas amount on the recovery: the only STATICCALL without a code-size guard (the precompile call) takes GAS right before it, so it gets all remaining gas.
- Ruled out: a closed path: the deployer address can still call initialize, so the card states the dormancy instead of removing the row.
- Ruled out: other addresses running this code: of the deployer's CREATE addresses for nonces 0 to 60, eight hold code and only this one has this code hash; the dossier lists no copies.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
