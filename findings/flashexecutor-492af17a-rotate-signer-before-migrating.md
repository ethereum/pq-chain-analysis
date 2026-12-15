---
id: flashexecutor-492af17a-rotate-signer-before-migrating
format: 2
title: Order signer must be replaced before its account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Its signed orders stop verifying only if the signer's account moves to real code; the owner can replace
  the signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x492af17a5e127435abb60a443260b373ac92ecdd'
  name: FlashExecutor
  code: verified
  code_url: https://etherscan.io/address/0x492af17a5e127435abb60a443260b373ac92ecdd#code
  copies: 2
  family: 63bcd912e6fcc6974bc91973799ec7d3
  upgradeable: 'no'
  admin: '0x9c6f6731c40562a577218e798a4425474c3ee72a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Point setAuthorizedSigner at a new key before the signer's account moves to real code, as the owner.
evidence_level: source
checks:
- id: ecdsa
  source: '0x492af17a5e127435abb60a443260b373ac92ecdd'
  file: FlashExecutor.sol
  line: 267
  has: address rec = ecrecover(hash, v, r, s);
  says: isValidSignature recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x492af17a5e127435abb60a443260b373ac92ecdd'
  file: FlashExecutor.sol
  line: 268
  has: rec == authorizedSigner) ? ERC1271_MAGIC
  says: the ERC-1271 magic value is returned only when the recovered address is the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x492af17a5e127435abb60a443260b373ac92ecdd'
  file: FlashExecutor.sol
  line: 274
  has: function setAuthorizedSigner(address a) external onlyOwner { authorizedSigner = a; }
  says: the owner replaces the stored signer
  for:
  - action
  - evidence-2
  - justification
- id: onlyowner
  source: '0x492af17a5e127435abb60a443260b373ac92ecdd'
  file: FlashExecutor.sol
  line: 136
  has: modifier onlyOwner()    { if (msg.sender != owner) revert NotOwner(); _; }
  says: onlyOwner checks the caller only
  for:
  - action
  - evidence-2
- id: owner
  call: '0x492af17a5e127435abb60a443260b373ac92ecdd'
  fn: owner()(address)
  is: '0x9c6F6731c40562A577218E798a4425474c3ee72A'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - what
- id: signer
  call: '0x492af17a5e127435abb60a443260b373ac92ecdd'
  fn: authorizedSigner()(address)
  is: '0x9c6F6731c40562A577218E798a4425474c3ee72A'
  says: the stored signer is the owner's account
  for:
  - what
- id: ownercode
  code: '0x9c6f6731c40562a577218e798a4425474c3ee72a'
  is: empty
  says: the owner and signer account has no code
  for:
  - evidence-2
  - what
- id: ownernonce
  nonce: '0x9c6f6731c40562a577218e798a4425474c3ee72a'
  is: 29
  says: the owner account has sent 29 transactions
  for:
  - notes
- id: setok
  call: '0x492af17a5e127435abb60a443260b373ac92ecdd'
  data: '0xd279b0ca0000000000000000000000001111111111111111111111111111111111111111'
  from: '0x9c6f6731c40562a577218e798a4425474c3ee72a'
  is: 0x
  says: setAuthorizedSigner succeeds from the owner
  for:
  - action
  - evidence-2
  - justification
- id: setno
  call: '0x492af17a5e127435abb60a443260b373ac92ecdd'
  data: '0xd279b0ca0000000000000000000000001111111111111111111111111111111111111111'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: '0x30cd7471'
  says: setAuthorizedSigner reverts with NotOwner from any other address
  for:
  - action
- id: withdraw
  source: '0x492af17a5e127435abb60a443260b373ac92ecdd'
  file: FlashExecutor.sol
  lines:
  - 283
  - 292
  has: function withdrawETH(address payable to) external onlyOwner {
  says: the owner moves tokens and ETH out by direct calls
  for:
  - notes
- id: relayer
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: allowance(address,address)(uint256)
  args:
  - '0x492af17a5e127435abb60a443260b373ac92ecdd'
  - '0xc92e8bdf79f0507f65a392b0ab4667716bfe0110'
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: WETH has an unlimited allowance to the CoW vault relayer
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x492af17a5e127435abb60a443260b373ac92ecdd'
  is: '0'
  says: it holds no ETH
  for:
  - what
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x492af17a5e127435abb60a443260b373ac92ecdd'
  is: '0'
  says: it holds no WETH
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x492af17a5e127435abb60a443260b373ac92ecdd'
  is: '0'
  says: it holds no USDC
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x492af17a5e127435abb60a443260b373ac92ecdd'
  is: '0'
  says: it holds no USDT
  for:
  - what
- id: dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x492af17a5e127435abb60a443260b373ac92ecdd'
  is: '0'
  says: it holds no DAI
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-492af17a, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-110, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FlashExecutor: ERC-1271 isValidSignature approves CoW orders only when ecrecover returns the
    stored authorizedSigner (owner''s code-less account); owner can rotate with setAuthorizedSigner; owner moves
    funds without a signature, nothing locked. Migration notice, INFORMATIONAL (was LOW); candidate, other tokens
    and 90-day use unread. Refuter agrees.'
- who: "reader-110"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: isValidSignature compares ecrecover to the stored authorizedSigner (FlashExecutor.sol:267-268); setAuthorizedSigner is onlyOwner (:274); signer, owner and executor are the same code-less account (node)."
  claims: "a42a7d63709dfb12f857edd918e9884cd48be12ed49e676e9a014ad1922b8c3e"
related: []
---

## What happens

This arbitrage contract approves orders signed for it through ERC-1271: it recovers an ECDSA signature and compares it with one stored signer, the owner. If that account moves to real code, its signatures stop counting; an EIP-7702 delegation still works. It holds no ETH, WETH, USDC, USDT or DAI.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x492af17a5e127435abb60a443260b373ac92ecdd#code) accepts a signature only when ecrecover returns the stored authorizedSigner.
- [setAuthorizedSigner](https://etherscan.io/address/0x492af17a5e127435abb60a443260b373ac92ecdd#code) lets the owner, an account without code, replace that signer by a direct call.

## Reviewer notes

### Mechanism

isValidSignature (lines 257-269) takes a 65-byte signature, rejects high s, calls ecrecover and returns the ERC-1271 magic value only when the result is non-zero and equals authorizedSigner (slot 1). It is the contract's only signature check; the comment and approveVaultRelayer show it is meant to own CoW Protocol orders, whose settlement asks this function. At the block owner (immutable), executor (slot 0) and authorizedSigner (slot 1) are the same account 0x9c6f...e72a, which has no code and nonce 29. setAuthorizedSigner (line 274) is onlyOwner and checks msg.sender only, so the owner can replace the signer by a direct call, before or after its account moves to real code; a simulated call from the owner succeeds and one from another address reverts with NotOwner. The signed path has no flag, window or cap: an order needs only tokens held here and the relayer allowance, and WETH already carries an unlimited allowance to the CoW vault relayer. Owner functions withdraw, withdrawAll and withdrawETH (lines 283-292) move any token or ETH out without a signature, so nothing is locked if the signer stops counting.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 or code-size path for a signer with code: isValidSignature only compares the ecrecover result (lines 267-268).
- Ruled out: A fixed gas amount: the recovery is Solidity's ecrecover, which forwards all gas.
- Ruled out: Key unset: authorizedSigner is 0x9c6f...e72a, an account without code that has sent 29 transactions.
- Ruled out: Locked funds: the owner withdraws tokens and ETH by direct calls (lines 283-292), with no signature.
- Ruled out: Other addresses running this code are separate rows; this card speaks of this address only.

### Questions

- Which tokens other than ETH, WETH, USDC, USDT and DAI has this contract ever received, and does it hold any at the block?
- Has anything called this contract or settled a CoW order it signed in the 90 days to the block?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
