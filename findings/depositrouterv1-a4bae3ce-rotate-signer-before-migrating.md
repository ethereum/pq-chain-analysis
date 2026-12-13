---
id: depositrouterv1-a4bae3ce-rotate-signer-before-migrating
format: 2
title: MVL deposit router's price signer must be replaced before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the price signer's account takes real code; the admin can then grant the role to a new
  key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa4bae3cefa30f6a263402d388261c611663b2683'
  name: DepositRouterV1
  code: verified
  code_url: https://etherscan.io/address/0x7bc0f968214457d2da59043b30690fe86ac61ab4#code
  proxy_of: '0x7bc0f968214457d2da59043b30690fe86ac61ab4'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 76
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Grant the price-signer role to a new key and revoke the old one before the backend's signing account takes
  real code.
evidence_level: source
checks:
- id: quote
  source: '0x7bc0f968214457d2da59043b30690fe86ac61ab4'
  file: contracts/DepositRouterV1.sol
  line: 525
  has: address signer = ECDSA.recover(_hashTypedDataV4(structHash), _quote.v, _quote.r, _quote.s);
  says: the quote's signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0x7bc0f968214457d2da59043b30690fe86ac61ab4'
  file: contracts/DepositRouterV1.sol
  line: 526
  has: if (!hasRole(PRICE_SIGNER_ROLE, signer)) revert ErrorsLib.InvalidSignature();
  says: the recovered signer must hold the price-signer role, else the deposit reverts
  for:
  - evidence-1
  - justification
  - what
- id: backend
  source: '0x7bc0f968214457d2da59043b30690fe86ac61ab4'
  file: contracts/DepositRouterV1.sol
  lines:
  - 32
  - 33
  has: the backend signs
  says: the team's backend holds the price-signer key
  for:
  - action
- id: keep
  source: '0x7bc0f968214457d2da59043b30690fe86ac61ab4'
  file: contracts/DepositRouterV1.sol
  lines:
  - 247
  - 252
  has: _sendMvlToDeposit(_agent, _quote.mvlAmount);
  says: a depositor's token stays in the router and the depositor is credited MVL from the reserve instead
  for:
  - whose
- id: fund
  source: '0x7bc0f968214457d2da59043b30690fe86ac61ab4'
  file: contracts/DepositRouterV1.sol
  lines:
  - 390
  - 392
  has: IERC20(mvlToken).safeTransferFrom(msg.sender, address(this), _amount);
  says: the admin funds the MVL reserve
  for:
  - whose
- id: sweep-src
  source: '0x7bc0f968214457d2da59043b30690fe86ac61ab4'
  file: contracts/DepositRouterV1.sol
  lines:
  - 449
  - 450
  has: IERC20(_token).safeTransfer(msg.sender, _amount);
  says: the admin can sweep any token the router holds
  for:
  - whose
- id: uups
  source: '0x7bc0f968214457d2da59043b30690fe86ac61ab4'
  file: contracts/DepositRouterV1.sol
  line: 593
  has: function _authorizeUpgrade(address) internal override onlyRole(Roles.UPGRADER_ROLE) {}
  says: holders of UPGRADER_ROLE can upgrade the proxy
  for:
  - upgradeable
- id: ps-holder
  call: '0xa4bae3cefa30f6a263402d388261c611663b2683'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x93cd68bd8b3b522c3202ac238e98b1c5f1b6e5b2b15d36fe64671b0411a44436'
  - '0xf8ba8d6e2fc83bd0426aed18856f331914da516a'
  is: true
  says: 0xf8ba8d6e holds the price-signer role
  for:
  - what
- id: ps-code
  code: '0xf8ba8d6e2fc83bd0426aed18856f331914da516a'
  is: empty
  says: the price-signer key's account has no code yet
  for:
  - what
- id: zero-role
  call: '0xa4bae3cefa30f6a263402d388261c611663b2683'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x93cd68bd8b3b522c3202ac238e98b1c5f1b6e5b2b15d36fe64671b0411a44436'
  - '0x0000000000000000000000000000000000000000'
  is: false
  says: an empty recovery does not hold the role
  for:
  - what
- id: paused
  call: '0xa4bae3cefa30f6a263402d388261c611663b2683'
  fn: paused()(bool)
  is: false
  says: the router is not paused
  for:
  - what
- id: usdc-allowed
  call: '0xa4bae3cefa30f6a263402d388261c611663b2683'
  fn: isAllowedToken(address)(bool)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: true
  says: USDC deposits are allowed
  for:
  - what
- id: eth-allowed
  call: '0xa4bae3cefa30f6a263402d388261c611663b2683'
  fn: isAllowedToken(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: true
  says: ETH deposits are allowed
  for:
  - what
- id: reserve
  call: '0xa849eaae994fb86afa73382e9bd88c2b6b18dc71'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa4bae3cefa30f6a263402d388261c611663b2683'
  is: 19918520916172120914935949
  says: the router holds an MVL reserve for conversions
  for:
  - what
- id: usdc-bal
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa4bae3cefa30f6a263402d388261c611663b2683'
  is: 76500000
  says: the router holds 76.5 USDC
  for:
  - notes
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa4bae3cefa30f6a263402d388261c611663b2683'
  is: 0
  says: the router holds no ETH
  for:
  - notes
- id: grant
  selector: '0x7bc0f968214457d2da59043b30690fe86ac61ab4'
  fn: grantRole(bytes32,address)
  says: the code has grantRole
  for:
  - action
  - justification
  - what
- id: revoke
  selector: '0x7bc0f968214457d2da59043b30690fe86ac61ab4'
  fn: revokeRole(bytes32,address)
  says: the code has revokeRole
  for:
  - action
- id: sweep
  selector: '0x7bc0f968214457d2da59043b30690fe86ac61ab4'
  fn: adminWithdraw(address,uint256)
  says: the compiled code has the admin token sweep
  for:
  - notes
- id: sweep-eth
  selector: '0x7bc0f968214457d2da59043b30690fe86ac61ab4'
  fn: adminWithdrawETH(uint256)
  says: the compiled code has the admin ETH sweep
  for:
  - notes
- id: auth-sel
  selector: '0x7bc0f968214457d2da59043b30690fe86ac61ab4'
  fn: depositTokenWithAuthorizationAndQuote(address,(address,address,uint256,uint256,uint256,bytes32,uint8,bytes32,bytes32),(uint256,uint256,uint256,uint256,uint8,bytes32,bytes32))
  says: the deposit by USDC authorization with a signed quote is in the code
  for:
  - evidence-2
- id: role-admin
  call: '0xa4bae3cefa30f6a263402d388261c611663b2683'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x93cd68bd8b3b522c3202ac238e98b1c5f1b6e5b2b15d36fe64671b0411a44436'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the default admin role administers the price-signer role
  for:
  - action
  - justification
  - what
- id: admin-role
  call: '0xa4bae3cefa30f6a263402d388261c611663b2683'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x7d427d0eac2dc57f0211d5f4429ecd5550e0fc35'
  is: true
  says: 0x7d427d0e holds the default admin role
  for:
  - action
  - justification
  - what
- id: upgrader-role
  call: '0xa4bae3cefa30f6a263402d388261c611663b2683'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x189ab7a9244df0848122154315af71fe140f3db0fe014031783b0946b8c9d2e3'
  - '0x7d427d0eac2dc57f0211d5f4429ecd5550e0fc35'
  is: true
  says: 0x7d427d0e holds UPGRADER_ROLE
  for:
  - upgradeable
- id: admin-code
  code: '0x7d427d0eac2dc57f0211d5f4429ecd5550e0fc35'
  is: empty
  says: the admin is an account without code
  for:
  - justification
  - what
- id: tx
  tx: '0x17afe1421829cf82fbd9328db3d018ed9e7e2d35a168c5729e4b2e314f2e2c5f'
  to: '0xa4bae3cefa30f6a263402d388261c611663b2683'
  ok: true
  says: a call to the router's quote-based USDC deposit succeeded
  for:
  - evidence-2
- id: cap-usdc
  call: '0xa4bae3cefa30f6a263402d388261c611663b2683'
  fn: maxDeposit(address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: 0
  says: no per-agent cap on USDC deposits
  for:
  - what
- id: cap-eth
  call: '0xa4bae3cefa30f6a263402d388261c611663b2683'
  fn: maxDeposit(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 0
  says: no per-agent cap on ETH deposits
  for:
  - what
- id: age
  call: '0xa4bae3cefa30f6a263402d388261c611663b2683'
  fn: maxPriceAge()(uint256)
  is: 1800
  says: a quote may live up to 30 minutes
  for:
  - what
- id: ps-nonce
  nonce: '0xf8ba8d6e2fc83bd0426aed18856f331914da516a'
  is: 0
  says: the price-signer key has sent no transaction
  for:
  - notes
- id: admin-nonce
  nonce: '0x7d427d0eac2dc57f0211d5f4429ecd5550e0fc35'
  is: 15
  says: the admin has sent transactions
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-a4bae3ce, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-41, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agreed: INFORMATIONAL PQ-17, liveness; quoted deposits live on one price-signer key, the
    admin can grant the role to a new key.'
- who: "reader-41"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verifyPriceQuote (DepositRouterV1.sol:525-526) needs a PRICE_SIGNER_ROLE ECDSA signer; role held by 0xf8ba8d6e, admin-granted; not paused, tokens allowed, reserve funded"
  claims: "e26883b48819e0ceedf2ced7be8f1311f0783bb8357a7b8d3d43c2d4bd072968"
related: []
---

## What happens

This router credits USDC and ETH deposits in MVL on a quote signed by a price-signer key; it is live, not paused, and both tokens are allowed. If that key's account takes real code, these deposits stop; an EIP-7702 delegation keeps working, and the admin can grant the role to a new key.

## Evidence

- [_verifyPriceQuote](https://etherscan.io/address/0x7bc0f968214457d2da59043b30690fe86ac61ab4#code) recovers the quote's signer with ECDSA and reverts unless it holds the price-signer role.
- [A USDC deposit with a signed quote](https://etherscan.io/tx/0x17afe1421829cf82fbd9328db3d018ed9e7e2d35a168c5729e4b2e314f2e2c5f) went through this router.

## Reviewer notes

### Mechanism

The proxy runs DepositRouterV1 (UUPS). depositTokenWithQuote, depositETHWithQuote, depositTokenWithAuthorizationAndQuote, depositTokenWithPermitAndQuote and depositTokenWithPermit2AndQuote all call _verifyPriceQuote (lines 513-529), which recovers the EIP-712 quote signer with OpenZeppelin ECDSA.recover (line 525) and requires hasRole(PRICE_SIGNER_ROLE, signer) (line 526). Under EIP-8151 a signer account with real code recovers nothing: ECDSA.recover reverts or the zero address fails the role check, so every quote-based deposit reverts. Guards at the block: paused() false (pause/unpause by DEFAULT_ADMIN_ROLE); USDC and ETH allowed (setAllowedToken, admin); maxDeposit 0 for both, so no cap; maxPriceAge 1800 s (setMaxPriceAge, admin); MVL reserve 19918520916172120914935949 wei-units (18 decimals) left for conversions, refilled by fundMvlReserve. The price-signer role's admin is DEFAULT_ADMIN_ROLE, held by 0x7d427d0e, an account without code that also holds UPGRADER_ROLE (gates _authorizeUpgrade, line 593); it can grantRole and revokeRole. The signer key 0xf8ba8d6e holds the role, has no code and has sent no transaction (it signs off chain, per the contract's comment that the backend signs).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for the price signer: _verifyPriceQuote uses ECDSA.recover only (lines 525-526).
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA calls the ecrecover builtin, which forwards all gas.
- Ruled out: locked funds: withdraw() (lines 377-382) returns an agent's MVL without any quote, and adminWithdraw / adminWithdrawETH let the admin sweep tokens and ETH; the router holds 76.5 USDC (76500000 units) and the MVL reserve, no ETH.
- Ruled out: depositMVLWithSig (lines 187-188) accepts only an agent's own ECDSA signature for MVL deposits; that is a separate signed-shortcut issue (depositMVL and depositMVLWithSignature, which falls back to ERC-1271, remain), not folded here.
- Ruled out: copies: the dossier lists none; the ETH and USDC paths are the ones the role gates.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
