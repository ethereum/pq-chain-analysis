---
id: tychorouter-da892c98-entry-by-own-signature-only
format: 2
title: TychoRouter fee clients whose accounts take real code lose signed client fees
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a fee client moves its account to real code; its vault balance stays withdrawable.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xda892c989d07a18b5dd3f392d949f00df15c5736'
  name: TychoRouter
  code: verified
  code_url: https://etherscan.io/address/0xda892c989d07a18b5dd3f392d949f00df15c5736#code
  copies: 1
value:
  usd: 53
  whose: operator
  basis: held
activity:
  txs_90d: 7078
impact: liveness
action: Tell fee clients to name a fee receiver without real code before moving their fee account to real code.
evidence_level: source
checks:
- id: rec
  source: '0xda892c989d07a18b5dd3f392d949f00df15c5736'
  file: src/TychoRouter.sol
  line: 1354
  has: if (ECDSA.recover(digest, p.clientSignature) != p.clientFeeReceiver) {
  says: the client signature is recovered with ECDSA and must equal the fee receiver named
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cmp-arg
  source: '0xda892c989d07a18b5dd3f392d949f00df15c5736'
  file: src/TychoRouter.sol
  lines:
  - 1325
  - 1330
  has: if (p.clientFeeReceiver == address(0)) {
  says: a swap with no fee receiver skips the client signature
  for:
  - justification
- id: struct
  source: '0xda892c989d07a18b5dd3f392d949f00df15c5736'
  file: src/TychoRouter.sol
  lines:
  - 85
  - 91
  has: bytes clientSignature; // 65-byte EIP-712 ECDSA sig by clientFeeReceiver
  says: each call names its fee receiver and carries that receiver's ECDSA signature
  for:
  - action
  - what
- id: typehash
  source: '0xda892c989d07a18b5dd3f392d949f00df15c5736'
  file: src/TychoRouter.sol
  lines:
  - 119
  - 123
  has: '"ClientFee(uint16 clientFeeBps,address clientFeeReceiver,"'
  says: the signed terms include the fee, the receiver, the top-up cap and the swap
  for:
  - action
- id: contrib
  source: '0xda892c989d07a18b5dd3f392d949f00df15c5736'
  file: src/TychoRouter.sol
  line: 1252
  has: _debitVault(client, tokenOut, requiredContribution);
  says: a shortfall is paid from the client's vault balance
  for:
  - what
- id: oz-ecrecover
  source: '0xda892c989d07a18b5dd3f392d949f00df15c5736'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls ecrecover with no fixed gas amount
  for:
  - what
- id: no1271
  bytecode: '0xda892c989d07a18b5dd3f392d949f00df15c5736'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector in the router's code
  for:
  - evidence-1
  - what
- id: no1271l
  bytecode: '0xda892c989d07a18b5dd3f392d949f00df15c5736'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector in the router's code
  for:
  - evidence-1
  - what
- id: paused
  call: '0xda892c989d07a18b5dd3f392d949f00df15c5736'
  fn: paused()(bool)
  is: 'true'
  says: the router is paused at the block
  for:
  - evidence-2
  - what
- id: pause-log
  logs: '0xda892c989d07a18b5dd3f392d949f00df15c5736'
  topic: '0x62e78cea01bee320cd4e420270b5ea74000d11b0c9f74754ebdbfc544b05a258'
  from: 25988998
  to: 25988998
  count: 1
  says: the router logged Paused in block 25,988,998
  for:
  - evidence-2
  - what
- id: unpause-fn
  source: '0xda892c989d07a18b5dd3f392d949f00df15c5736'
  file: src/TychoRouter.sol
  line: 1082
  has: function unpause() external onlyRole(UNPAUSER_ROLE) {
  says: an UNPAUSER_ROLE holder can lift the pause
  for:
  - evidence-2
  - what
- id: unpauser
  call: '0xda892c989d07a18b5dd3f392d949f00df15c5736'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x427da25fe773164f88948d3e215c94b6554e2ed5e5f203a821c9f2f6131cf75a'
  - '0x0e27d232a79dd76fbcb17830f45374c6d45bc1cf'
  is: 'true'
  says: 0x0e27d232a79dd76fbcb17830f45374c6d45bc1cf holds UNPAUSER_ROLE
  for:
  - evidence-2
  - what
- id: safe-th
  call: '0x0e27d232a79dd76fbcb17830f45374c6d45bc1cf'
  fn: getThreshold()(uint256)
  is: '2'
  says: the unpauser is a Safe with threshold 2
  for:
  - evidence-2
- id: safe-ver
  call: '0x0e27d232a79dd76fbcb17830f45374c6d45bc1cf'
  fn: VERSION()(string)
  is: 1.4.1
  says: the unpauser runs Safe 1.4.1
  for:
  - evidence-2
- id: unpause-ok
  call: '0xda892c989d07a18b5dd3f392d949f00df15c5736'
  data: '0x3f4ba83a'
  from: '0x0e27d232a79dd76fbcb17830f45374c6d45bc1cf'
  is: 0x
  says: unpause sent by the Safe succeeds at the block
  for:
  - evidence-2
  - what
- id: withdraw-fn
  source: '0xda892c989d07a18b5dd3f392d949f00df15c5736'
  file: src/Vault.sol
  line: 155
  has: function withdraw(address token, uint256 amount) external nonReentrant {
  says: withdraw needs no signature and has no pause check
  for:
  - evidence-3
  - justification
- id: withdraw-bal
  source: '0xda892c989d07a18b5dd3f392d949f00df15c5736'
  file: src/Vault.sol
  line: 164
  has: uint256 balance = balanceOf(msg.sender, id);
  says: withdraw pays out the caller's own vault balance
  for:
  - evidence-3
  - justification
- id: withdraw-pay
  source: '0xda892c989d07a18b5dd3f392d949f00df15c5736'
  file: src/Vault.sol
  line: 175
  has: Address.sendValue(payable(msg.sender), amount);
  says: ETH is paid to the caller with no fixed gas amount
  for:
  - evidence-3
- id: fee-recv
  call: '0xc78e92de9eae8a406d138493cb8b9416b03d5451'
  fn: getRouterFeeReceiver()(address)
  is: '0xa5503d92ee16a78e602996ad362674dc49034a14'
  says: the router's fee calculator names 0xa5503d…4a14 as the router fee receiver
  for:
  - whose
- id: eth-held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xda892c989d07a18b5dd3f392d949f00df15c5736'
  is: '7422315682509946'
  says: the router holds 0.00742 ETH
  for:
  - whose
- id: eth-vault
  call: '0xda892c989d07a18b5dd3f392d949f00df15c5736'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0xa5503d92ee16a78e602996ad362674dc49034a14'
  - '1364068194842176056990105843868530818345537040110'
  is: '7422315682509946'
  says: all of it is the router fee receiver's vault ETH
  for:
  - whose
- id: usde-held
  call: '0x4c9edd5852cd905f086c759e8383e09bff1e68b3'
  fn: balanceOf(address)(uint256)
  args:
  - '0xda892c989d07a18b5dd3f392d949f00df15c5736'
  is: '13718342365860849835'
  says: the router holds 13.72 USDe, its top token
  for:
  - whose
- id: usde-vault
  call: '0xda892c989d07a18b5dd3f392d949f00df15c5736'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0xa5503d92ee16a78e602996ad362674dc49034a14'
  - '437426098194082895061803372304124391670360729779'
  is: '13718342365860849835'
  says: all of it is the router fee receiver's vault USDe
  for:
  - whose
- id: usdc-held
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xda892c989d07a18b5dd3f392d949f00df15c5736'
  is: '6525789'
  says: the router holds 6.53 USDC
  for:
  - whose
- id: usdc-vault
  call: '0xda892c989d07a18b5dd3f392d949f00df15c5736'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0xa5503d92ee16a78e602996ad362674dc49034a14'
  - '917551056842671309452305380979543736893630245704'
  is: '6525789'
  says: all of it is the router fee receiver's vault USDC
  for:
  - whose
- id: weth-held
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xda892c989d07a18b5dd3f392d949f00df15c5736'
  is: '2688550575619118'
  says: the router holds 0.00269 WETH
  for:
  - whose
- id: weth-vault
  call: '0xda892c989d07a18b5dd3f392d949f00df15c5736'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0xa5503d92ee16a78e602996ad362674dc49034a14'
  - '1097077688018008265106216665536940668749033598146'
  is: '2688550575619118'
  says: all of it is the router fee receiver's vault WETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-da892c98, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the header says whose funds not established; set value.whose to operator and back it:
    the router''s ETH (7,422,315,682,509,946 wei) and its USDe (13.718e18), USDC (6,525,789), USDT, WETH, WBTC,
    DAI and mUSD balances equal balanceOf(0xa5503d92ee16a78e602996ad362674dc49034a14, token) in the router''s vault,
    and the fee calculator 0xc78e92de9eae8a406d138493cb8b9416b03d5451 returns that address from getRouterFeeReceiver():
    about $47 of the $53 is the operator''s router-fee balance, none of it a  (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Reopened on the verifier''s rejection on #159 and refiled as entry-by-own-signature-only INFORMATIONAL
    PQ-21: the fee receiver named in a call must ECDSA-sign the fee terms to be admitted to client fees; withdraw
    frees vault balances by direct call, so nothing is locked (not PQ-16). Paused since 2026-09-16. whose operator.
    Ruled_out records the PQ-16 exclusion.'
related: []
---

## What happens

The router, paused since 16 September 2026 and reopenable by its unpauser Safe, takes a client fee or slippage top-up only when the named fee receiver signs the swap with ECDSA. If that receiver's account takes real code, such swaps revert; an EIP-7702 delegation keeps working.

## Evidence

- [_verifyClientSignature](https://etherscan.io/address/0xda892c989d07a18b5dd3f392d949f00df15c5736#code) recovers the client signature with ECDSA and requires the named fee receiver; no ERC-1271.
- [unpause](https://etherscan.io/address/0xda892c989d07a18b5dd3f392d949f00df15c5736#code): paused since block 25,988,998; its role holder, a Safe 1.4.1 with threshold 2, can lift the pause.
- [withdraw](https://etherscan.io/address/0xda892c989d07a18b5dd3f392d949f00df15c5736#code) pays a caller its own vault balance with no signature or pause check, so earned fees stay free.

## Reviewer notes

### Mechanism

Every swap entry (splitSwap, sequentialSwap, singleSwap and their vault and Permit2 forms, all whenNotPaused) first calls _verifyClientSignature (lines 1316-1357). With no fee receiver it returns without a signature (1325-1330). Otherwise it hashes the fee terms and the swap (EIP-712, typehash 119-123) and requires ECDSA.recover of clientSignature to equal clientFeeReceiver (1354), using Solidity ecrecover with all but 1/64 of the gas. The signature lets the router credit the client's fee and debit up to maxClientContribution from the client's vault to cover slippage (_debitVault, 1252). Under EIP-8151 a fee receiver whose account has real code no longer recovers, so every swap naming it reverts; the swapper can still swap with no client fee. The client's vault balance leaves by withdraw (Vault 155-178), keyed to msg.sender, not paused, paying ETH with all gas. The router was paused at block 25,988,998 (2026-09-16) by 0xed9a...8855; UNPAUSER_ROLE is held by Safe 0x0e27...c1cf, whose unpause call succeeds at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the Permit2 swaps of the old note: Permit2 checks the swapper's signature itself, and its code holds the ERC-1271 selector 0x1626ba7e, so this router adds no recovery there.
- Ruled out: a signed shortcut (the row's old root issue): no direct call gives a client its fee or top-up; the signature is required whenever a fee receiver is named, even when the receiver sends the swap itself (1325-1356).
- Ruled out: a stored signer: the recovered address is compared with the fee receiver named in each call, not a stored key.
- Ruled out: a fixed gas budget: OpenZeppelin ECDSA.recover uses Solidity ecrecover with all but 1/64 of the gas; the dossier lists no replays and no recoveries in the trace window.
- Ruled out: locked funds: a client's vault balance leaves by withdraw (msg.sender, no pause check, Address.sendValue); swaps without a client fee skip the signature.
- Ruled out: PQ-16 (own-signature-only exit): withdraw frees a client's vault balance by direct call with no signature, so nothing is locked; the fee receiver's own signature only admits it to client fees, which is PQ-21 (verifier on #159).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
