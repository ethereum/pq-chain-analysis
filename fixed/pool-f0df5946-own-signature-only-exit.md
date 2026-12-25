---
id: pool-f0df5946-own-signature-only-exit
format: 2
title: Cedex pool signed swaps stop for users whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: 'Breaks only for a signer with real code; the invoker sends and is the other side of it, so it calls that wallet first.'
category: migration-notice
pattern: PQ-16
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf0df5946886a5259b9271444da9827f23569dca3'
  name: Pool
  project: cedex
  code: verified
  code_url: https://etherscan.io/address/0x37ea729dc0d797853ddd6e7c74a0d39a9bb0643e#code
  proxy_of: '0x37ea729dc0d797853ddd6e7c74a0d39a9bb0643e'
  copies: 1
  upgradeable: 'yes'
  admin: '0xfa672a02e8667e9e96dd0b467173e2e320357c30'
value:
  usd: 7
  whose: users
  basis: held
activity: {}
impact: liveness
action: Upgrade the pool to ask signers whose accounts hold real code through ERC-1271, before their signed swaps
  start failing.
evidence_level: source
checks:
- id: invoker
  call: '0x37ea729dc0d797853ddd6e7c74a0d39a9bb0643e'
  fn: INVOKER()(address)
  is: '0xe843cb087948f883d4f2fed9931161d9d3ab47d7'
  says: the swap entries' fixed invoker address, read from the implementation at the block
  for:
  - notes
- id: only-invoker
  source: '0x37ea729dc0d797853ddd6e7c74a0d39a9bb0643e'
  file: contracts/pool/Pool.sol
  lines:
  - 104
  - 110
  has: msg.sender != INVOKER
  says: the swap entries revert unless the caller is the stored invoker
  for:
  - evidence-1
  - what
- id: recover
  source: '0x37ea729dc0d797853ddd6e7c74a0d39a9bb0643e'
  file: contracts/pool/Pool.sol
  lines:
  - 223
  - 238
  has: params.signer != _recoverSigner(
  says: the signed swap requires the signature to recover to the signer the order names, over a per-signer nonce,
    and reverts otherwise
  for:
  - evidence-1
  - justification
  - what
- id: pull
  source: '0x37ea729dc0d797853ddd6e7c74a0d39a9bb0643e'
  file: contracts/pool/Pool.sol
  lines:
  - 325
  - 325
  has: IERC20(tokenIn).safeTransferFrom(signer, INVOKER, amountIn);
  says: a passing token swap pulls the signer's tokens to the invoker
  for:
  - what
- id: ether-spend
  source: '0x37ea729dc0d797853ddd6e7c74a0d39a9bb0643e'
  file: contracts/pool/Pool.sol
  lines:
  - 362
  - 362
  has: _decreaseEtherAllowance(signer, amountIn);
  says: a passing ether-to-token swap spends the signer's deposited ether allowance
  for:
  - what
- id: deposit
  source: '0x37ea729dc0d797853ddd6e7c74a0d39a9bb0643e'
  file: contracts/pool/Pool.sol
  lines:
  - 138
  - 143
  has: $.etherAllowances[msg.sender] += msg.value;
  says: ether enters the pool as an allowance credited to the depositor's own address
  for:
  - evidence-2
  - whose
- id: no-receive
  source: '0x37ea729dc0d797853ddd6e7c74a0d39a9bb0643e'
  file: contracts/pool/Pool.sol
  lines:
  - 97
  - 99
  has: revert PoolNotReceiveNativeToken();
  says: direct native transfers to the pool are refused
  for:
  - evidence-2
  - whose
- id: refund
  source: '0x37ea729dc0d797853ddd6e7c74a0d39a9bb0643e'
  file: contracts/pool/Pool.sol
  lines:
  - 149
  - 152
  has: Address.sendValue(payable(msg.sender), amount);
  says: a depositor's own ether allowance pays back on a direct call with no signature
  for:
  - evidence-3
  - justification
- id: precompile
  source: '0x37ea729dc0d797853ddd6e7c74a0d39a9bb0643e'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the plain precompile call with all remaining gas, no fixed gas amount
  for:
  - what
- id: no-erc1271
  bytecode: '0x37ea729dc0d797853ddd6e7c74a0d39a9bb0643e'
  has: 1626ba7e
  absent: true
  says: the implementation's runtime code nowhere holds the final ERC-1271 acceptance selector
  for:
  - notes
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf0df5946886a5259b9271444da9827f23569dca3'
  is: 4016411319576525
  says: the pool holds 0.004016411319576525 ETH at the block
  for:
  - evidence-2
  - whose
- id: ethusd
  call: '0x5f4ec3df9cbd43714fe2740f5e3616155c5b8419'
  fn: latestAnswer()(int256)
  is: 180456000258
  says: the ether price feed read 1804.56 at the block, which puts the ether held near the recorded 7 dollar value
  for:
  - notes
- id: admin-owner
  call: '0xfa672a02e8667e9e96dd0b467173e2e320357c30'
  fn: owner()(address)
  is: '0xe79393c805334f317b7bf9ec781a16ca7894479b'
  says: the proxy's admin contract names this owner for upgrades at the block
  for:
  - action
- id: proxy-upgrade
  source: '0xf0df5946886a5259b9271444da9827f23569dca3'
  file: '@openzeppelin/contracts/proxy/transparent/TransparentUpgradeableProxy.sol'
  lines:
  - 93
  - 103
  has: ITransparentUpgradeableProxy.upgradeToAndCall.selector
  says: the proxy takes an implementation change only through its admin's upgradeToAndCall
  for:
  - action
- id: author
  source: '0x37ea729dc0d797853ddd6e7c74a0d39a9bb0643e'
  file: contracts/pool/Pool.sol
  line: 15
  has: '@author Cedex'
  says: the pool's verified source names its author, Cedex
  for:
  - project
- id: invoker-nonce
  nonce: '0xe843cb087948f883d4f2fed9931161d9d3ab47d7'
  is: 406
  says: the invoker account had sent 406 transactions by the block, beside the census's 236 counted recoveries
  for:
  - notes
- id: "pays"
  source: "0x37ea729dc0d797853ddd6e7c74a0d39a9bb0643e"
  file: "contracts/pool/Pool.sol"
  line: 325
  has: "IERC20(tokenIn).safeTransferFrom(signer, INVOKER, amountIn);"
  says: "the signer's tokens go to the invoker"
  for:
  - what
  - justification
- id: "pays-out"
  source: "0x37ea729dc0d797853ddd6e7c74a0d39a9bb0643e"
  file: "contracts/pool/Pool.sol"
  line: 333
  has: "IERC20(tokenOut).safeTransferFrom(INVOKER, recipient, amountOut);"
  says: "the invoker pays the bought tokens itself"
  for:
  - notes
- id: "amended-text"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 recovers an account with real code when its own code vouched earlier in the transaction"
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f0df5946, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-176, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A token pool with signed swaps, verified source at the block: the swap path recovers the order''s
    signer with plain ECDSA, compares it with the signer named in the order, and only the fixed invoker address
    (a plain key with no code) submits. PQ-16, INFORMATIONAL migration notice, impact liveness, users'' funds: a
    signer whose account takes real code stops swapping, while its tokens and deposited ether stay refundable by
    direct call. unfixed: no-vouch - the invoker''s single transaction cannot run the signer''s wallet first, so
    no vouch can form; the census''s third-party reading corrected on the same grounds as the ZeroStock card. The
    refuter agreed with no objections: no ERC-1271 selector in the implementation, the invoker holds no code, the
    admin owner is live, and the about-7-dollar value is depositors'' ether. Open: which priced token the pool holds
    (all four named tokens read zero), and whether the invoker submitted swaps between the census''s last counted
    recovery at block 24599103 and the block.'
- who: "reader-176"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The invoker gate, the plain-ECDSA recovery against the order's named signer and the signature-free refund path settle the card from verified source."
  claims: "a8f2e0ce0894b44c7efe53cc14ff1eb6bdf9cec840596af63e190369448f6908"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the invoker sends the call and is the other side of it, so it calls the signer's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The invoker sends the call and is the other side of it, so by the sender ruling it can call the signer's wallet first: covered."
  claims: "43a83cadb22a396f0203780e1269bbbf9a85af17e0e273c26b09526be9f1c769"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: only-invoker and pull show the stored invoker takes the signer's tokens as the other side of the swap, so it loses it when the signature fails: covered"
  claims: "43a83cadb22a396f0203780e1269bbbf9a85af17e0e273c26b09526be9f1c769"
related: []
---

## What happens

The pool fills a user's signed swap: only the invoker submits it, takes the signer's tokens and pays out its own. The invoker is the other side of the swap and loses it if the signature fails, so it can call the signer's wallet first, which vouches.

## Evidence

- [swapFromExact](https://etherscan.io/address/0xf0df5946886a5259b9271444da9827f23569dca3#code) requires the caller to be the fixed invoker and the signature to recover to the signer the order names.
- [The pool](https://etherscan.io/address/0xf0df5946886a5259b9271444da9827f23569dca3) holds 0.004016411319576525 ETH, the ether users deposited for its swaps; direct native transfers are refused.
- [decreaseEtherAllowance](https://etherscan.io/address/0xf0df5946886a5259b9271444da9827f23569dca3#code) sends a caller's own deposit back on a direct call, with no signature needed.

## Reviewer notes

### Mechanism

swapFromExact and swapToExact on the implementation (0x37ea729dc0d797853ddd6e7c74a0d39a9bb0643e) behind the proxy are the entries that move a user's funds; both carry onlyInvoker (msg.sender must equal the immutable INVOKER, 0xe843cb087948f883d4f2fED9931161D9D3AB47D7 at the block). params.signer must equal _recoverSigner(...): keccak256 over the order's type hash plus a per-signer nonce, the typed-data hash over the fixed domain separator, then ECDSA.recover(r, vs) - the plain ecrecover precompile call with all remaining gas; a zero recovery or a mismatch reverts. A passing swap: _swapTokenToToken pulls tokenIn from the signer to the INVOKER by transferFrom and pays the output from the invoker's allowance; _swapEtherToToken decreases the signer's etherAllowances and forwards the ether to the INVOKER. Ether enters only via increaseEtherAllowance (credits msg.sender) or as swap msg.value that is forwarded out; receive() reverts, so the 0.004016411319576525 ETH held is user deposits. decreaseEtherAllowance/resetEtherAllowance pay a caller's own allowance back by direct call. The proxy's admin 0xfa672a02e8667e9e96dd0b467173e2e320357c30 is a ProxyAdmin whose owner() at the block is 0xE79393C805334F317b7Bf9EC781a16cA7894479b. withdrawToInvoker(address[]) sends the pool's token balances to the INVOKER. The invoker sends the call and is the other side of it, so it loses by a failure and can call the signer's wallet first, whose code vouches.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for signers with code: none in the source, and the final ERC-1271 selector is absent from the runtime code.
- Ruled out: A fixed gas amount at the recovery: the call is the plain precompile call with all remaining gas.
- Ruled out: A signature re-checked after another party acted on it: the signature is verified and consumed in the same call that moves the funds.
- Ruled out: A second way to move a user's funds without the signature: deposits pay back only to the depositor by direct call, and a user's tokens leave their wallet only by the signed swaps.
- Ruled out: A sender-gas-limit failure: the dossier lists no replayed transaction for this address.
- Ruled out: Other copies of the code: the tool's facts list none.

### Questions

- Whether the invoker still submitted swaps between the census's last counted recovery (block 24,599,103) and this block: a log read of the pool's swap event would settle it.
- Which token the pool holds beside ether (one priced token is counted): the four tokens named in the source hold zero at the block; finding it needs a transfer-log read.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5008: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
