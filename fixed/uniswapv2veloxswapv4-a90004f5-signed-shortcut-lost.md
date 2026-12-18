---
id: uniswapv2veloxswapv4-a90004f5-signed-shortcut-lost
format: 2
title: VeloxSwap sellers whose accounts take real code lose signed strategies
status: confirmed
severity: INFORMATIONAL
justification: Signed strategies stop working once a seller's account takes real code; the seller can still swap
  directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa90004f54ac2dd76d6b357101628a9b2731a1632'
  name: UniswapV2VeloxSwapV4
  label: 'Velox: Router'
  code: verified
  code_url: https://etherscan.io/address/0xa90004f54ac2dd76d6b357101628a9b2731a1632#code
  copies: 2
  family: ed68c693814ef98b6d367af49a439d06
  admin: '0xd938d21215e66ec0767ea6404d3639b27c30871c'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Tell sellers that signed strategies fail once their accounts take real code, and that they can still swap
  directly.
evidence_level: source
checks:
- id: admin
  source: '0xa90004f54ac2dd76d6b357101628a9b2731a1632'
  file: UniswapV2VeloxSwapV4.sol
  line: 1051
  has: override hasAdminRole public returns (uint256 amountOut) {
  says: the signed swap is callable only by an account with the admin role
  for:
  - what
- id: recover
  source: '0xa90004f54ac2dd76d6b357101628a9b2731a1632'
  file: UniswapV2VeloxSwapV4.sol
  lines:
  - 1027
  - 1028
  has: require(signer == signedData.seller,"Invalid signature");
  says: the strategy hash is recovered with ECDSA and must recover to the seller named in it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: zero
  source: '0xa90004f54ac2dd76d6b357101628a9b2731a1632'
  file: UniswapV2VeloxSwapV4.sol
  lines:
  - 845
  - 846
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: ECDSA.recover uses ecrecover and reverts when it returns nothing
  for:
  - action
  - justification
  - what
- id: pull
  source: '0xa90004f54ac2dd76d6b357101628a9b2731a1632'
  file: UniswapV2VeloxSwapV4.sol
  line: 1123
  has: doTransferIn(signedData.tokenInAddress, signedData.seller, signedData.tokenInAmount)
  says: the swap pulls the seller's own tokens through its allowance
  for:
  - evidence-1
  - what
- id: gasreq
  source: '0xa90004f54ac2dd76d6b357101628a9b2731a1632'
  file: UniswapV2VeloxSwapV4.sol
  line: 1141
  has: 'require(gasFundingTokenAddress != address(0), ''VELOXSWAP: GAS_FUNDING_ADDRESS_NOT_FOUND'');'
  says: every swap requires a gas funding token to be set
  for:
  - evidence-2
  - what
- id: capreq
  source: '0xa90004f54ac2dd76d6b357101628a9b2731a1632'
  file: UniswapV2VeloxSwapV4.sol
  line: 967
  has: require(lifetimeGasWithrawn < maxLifetimeGasWithdrawl,
  says: the gas charge after each swap must stay below the lifetime cap
  for:
  - evidence-2
  - what
- id: setgas
  source: '0xa90004f54ac2dd76d6b357101628a9b2731a1632'
  file: UniswapV2VeloxSwapV4.sol
  line: 929
  has: function setGasFundingTokenAddress(address tokenAddress) external onlyOwner {
  says: the owner can set the gas funding token
  for:
  - evidence-2
- id: setcap
  source: '0xa90004f54ac2dd76d6b357101628a9b2731a1632'
  file: UniswapV2VeloxSwapV4.sol
  line: 888
  has: function setMaxLifetimeGasWithdrawl(uint _maxLifetimeGasWithdrawl) public onlyOwner {
  says: the owner can set the lifetime gas cap
  for:
  - evidence-2
- id: gastoken
  call: '0xa90004f54ac2dd76d6b357101628a9b2731a1632'
  fn: getGasFundingTokenAddress()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no gas funding token is set at the block
  for:
  - evidence-2
  - what
- id: cap
  call: '0xa90004f54ac2dd76d6b357101628a9b2731a1632'
  fn: maxLifetimeGasWithdrawl()(uint256)
  is: '0'
  says: the lifetime gas cap is zero at the block
  for:
  - evidence-2
  - what
- id: owner
  call: '0xa90004f54ac2dd76d6b357101628a9b2731a1632'
  fn: owner()(address)
  is: '0xd938d21215e66ec0767ea6404d3639b27c30871c'
  says: the owner at the block
  for:
  - what
- id: ownernonce
  nonce: '0xd938d21215e66ec0767ea6404d3639b27c30871c'
  min: 65
  says: the owner has sent transactions, so it is a live key
  for:
  - what
- id: bypass
  storage: '0xa90004f54ac2dd76d6b357101628a9b2731a1632'
  slot: '0x6'
  is: 0
  says: slot 6 packs the gas funding token and bypassSignatures; it is zero, so bypassSignatures is false and signatures
    are checked
  for:
  - notes
- id: fee
  source: '0xa90004f54ac2dd76d6b357101628a9b2731a1632'
  file: UniswapV2VeloxSwapV4.sol
  lines:
  - 1205
  - 1206
  has: keep difference in contract address
  says: the seller gets the output minus the fee; the fee stays at this address
  for:
  - whose
- id: withdraw
  source: '0xa90004f54ac2dd76d6b357101628a9b2731a1632'
  file: UniswapV2VeloxSwapV4.sol
  lines:
  - 951
  - 952
  has: function withdrawToken(address token, uint256 amount) onlyOwner override external {
  says: only the owner can withdraw tokens held at this address
  for:
  - whose
- id: uni
  selector: '0x7a250d5630b4cf539739df2c5dacb4c659f2488d'
  fn: swapExactTokensForTokens(uint256,uint256,address[],address,uint256)
  says: the Uniswap V2 router lets a holder swap its own tokens by a direct call
  for:
  - action
  - justification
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
- who: r-a90004f5, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: what this address holds at rest is fee revenue only the owner can withdraw (withdrawToken,
    line 951; fee kept per line 1205): value.whose should be operator, not users; the author''s ''bypass'' check
    reads slot 7, which is the executedStrategies mapping root; bypassSignatures is packed with the gas token in
    slot 6 (zero, so the conclusion holds) (the card was edited after this answer)'
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: UniswapV2VeloxSwapV4 router (verified): an admin relayer swaps a seller''s tokens only when the
    seller''s ECDSA signature recovers to that seller, no ERC-1271 path; a seller with real code can still swap
    directly on an exchange: migration notice, INFORMATIONAL (PQ-19), down from the study''s LOW. Dormant (gas funding
    token unset, cap zero) but the live owner can set both. The refuter objected that whose is the operator''s (only
    the kept swap fee stays, withdrawable by the owner) and that the bypass check read slot 7 instead of slot 6;
    both corrected, with source checks for the fee and withdrawToken, and resubmitted (accepted).'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ECDSA.recover must equal signedData.seller (lines 1027-1028, 845-846); gas token and cap are zero at the block; the owner can set them; direct swaps stay open on Uniswap V2"
  claims: "f5eac85d7125e593c11cc0b6abfaf3daa34bef6cce166ceeb530753aab0de096"
related: []
---

## What happens

This router swaps a seller's tokens for an admin relayer only if the seller signed the strategy with ECDSA. A seller whose account takes real code loses this; an EIP-7702 delegation still works, and direct swaps stay open. It is dormant: its owner has set no gas token and no gas cap.

## Evidence

- [sellExactTokensForTokens](https://etherscan.io/address/0xa90004f54ac2dd76d6b357101628a9b2731a1632#code) requires the recovered signer to be the seller (line 1028) before it pulls the seller's tokens.
- The [contract](https://etherscan.io/address/0xa90004f54ac2dd76d6b357101628a9b2731a1632#readContract) has no gas funding token and a zero gas cap at this block, so every strategy reverts until the owner sets them.

## Reviewer notes

### Mechanism

Both sellExactTokensForTokens overloads (lines 1043-1087) are hasAdminRole (line 778). The 7-argument one calls _decodeAndDedupe, which decodes the seller's strategy and, unless bypassSignatures is set, recovers the EIP-712 hash with ECDSA.recover (line 845 ecrecover, line 846 rejects address zero) and requires the signer to equal signedData.seller (line 1028). swapTokens then runs prepareSwap: validateInput requires gasFundingTokenAddress to be set (line 1141), doTransferIn pulls the seller's tokens through its allowance (line 1123), the router swaps, and _fundGasCost pulls the gas cost from the seller, requiring lifetimeGasWithrawn to stay below maxLifetimeGasWithdrawl (line 967). Under EIP-8151 a seller with real code makes ecrecover return nothing, ECDSA.recover reverts, and the strategy fails. At the block the gas funding token is zero and the cap is zero, so every strategy reverts already; the owner, an EOA with nonce 65, can set both (setGasFundingTokenAddress line 929, setMaxLifetimeGasWithdrawl line 888). The contract holds no ETH and the tool priced no tokens. Sellers' tokens only pass through during a swap; what stays at the address is the per-swap fee (lines 1205-1206), which only the owner can withdraw (withdrawToken, lines 951-952).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path or a code-size branch for sellers with code: _decodeAndDedupe recovers with ECDSA only (lines 1011-1028).
- Ruled out: own-signature-only-exit: the contract holds no user funds; the seller's tokens stay in its own account and it can swap them directly, for example on the Uniswap V2 router.
- Ruled out: a direct path inside this contract: both swap functions need the admin role; the owner can switch signature checks off with setBypassSignature (line 891), which is false at the block (storage slot 6, which packs the gas funding token and bypassSignatures, is zero).
- Ruled out: breaks-by-itself: the recovery uses Solidity's ecrecover, which forwards all gas; no fixed gas amount.
- Ruled out: path-closed: the path is dormant, not closed: the owner is a live EOA and can set the gas token and cap.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
