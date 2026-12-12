---
id: oracletoken-a1975d28-rotate-signer-before-migrating
format: 2
title: Dormant ORT token refuses trades once its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the owner's signing account takes real code, and the owner can replace that
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa1975d282fb861c77175eb31002251dc21d8d679'
  name: OracleToken
  code: verified
  code_url: https://etherscan.io/address/0xa1975d282fb861c77175eb31002251dc21d8d679#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6759a93330364a4fbb7f3c4c67874360881c1b0f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setAuthorizedSigner before the owner's account takes real code, if the vault authorizes
  this token again.
evidence_level: source
checks:
- id: here-before
  code: '0xa1975d282fb861c77175eb31002251dc21d8d679'
  is: empty
  at: 23659078
  says: no code here at block 23,659,078
  for:
  - notes
- id: here-at
  code: '0xa1975d282fb861c77175eb31002251dc21d8d679'
  is: contract
  bytes: 12105
  at: 23659079
  says: this OracleToken was deployed at block 23,659,079
  for:
  - notes
- id: here-owner
  call: '0xa1975d282fb861c77175eb31002251dc21d8d679'
  fn: owner()(address)
  is: '0x6759a93330364a4fbb7f3c4c67874360881c1b0f'
  says: the owner here is 0x6759a93330364a4fbb7f3c4c67874360881c1b0f
  for:
  - action
  - justification
  - what
- id: here-signer
  call: '0xa1975d282fb861c77175eb31002251dc21d8d679'
  fn: authorizedSigner()(address)
  is: '0x6759a93330364a4fbb7f3c4c67874360881c1b0f'
  says: the stored signer here is the owner's address
  for:
  - action
  - justification
  - what
- id: here-vault
  call: '0xa1975d282fb861c77175eb31002251dc21d8d679'
  fn: vault()(address)
  is: '0x6679877cc011a8a1b8dd8af6a23fb210c3dc269b'
  says: this token sends every trade's USDC to the vault 0x6679877cc011a8a1b8dd8af6a23fb210c3dc269b
  for:
  - notes
- id: vault-list
  call: '0x6679877cc011a8a1b8dd8af6a23fb210c3dc269b'
  data: '0xb1cbce87'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000005000000000000000000000000ff23afd044a967f83868ef4042d1affafde59be80000000000000000000000004573e51337145e983b3e56987584ef56d60d7dde00000000000000000000000052c2c29af849213d1d5f2a0143d5810bc38d39f5000000000000000000000000ae5b3cb3e3c664be504362c3c80c4acf0a40f8730000000000000000000000004782aceda23706af3226837537ab63c1f426fafd'
  says: the vault's authorized list (selector 0xb1cbce87) holds five other contracts, not this token
  for:
  - notes
- id: auth-here
  call: '0x6679877cc011a8a1b8dd8af6a23fb210c3dc269b'
  data: '0x9bc7c586000000000000000000000000a1975d282fb861c77175eb31002251dc21d8d679'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the vault's authorization flag (selector 0x9bc7c586, authorizedTokens(address)) is false for this address
  for:
  - what
- id: auth-copy
  call: '0x6679877cc011a8a1b8dd8af6a23fb210c3dc269b'
  data: '0x9bc7c58600000000000000000000000052c2c29af849213d1d5f2a0143d5810bc38d39f5'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the same flag is true for the later build 0x52c2c29af849213d1d5f2a0143d5810bc38d39f5
  for:
  - notes
- id: deposit-here
  call: '0x6679877cc011a8a1b8dd8af6a23fb210c3dc269b'
  data: '0xa3d11158000000000000000000000000a1975d282fb861c77175eb31002251dc21d8d6790000000000000000000000000000000000000000000000000000000000000001'
  from: '0xa1975d282fb861c77175eb31002251dc21d8d679'
  reverts_with: Not authorized
  says: depositToVault called by this address reverts with Not authorized
  for:
  - evidence-2
  - what
- id: withdraw-here
  call: '0x6679877cc011a8a1b8dd8af6a23fb210c3dc269b'
  data: '0x2b3712950000000000000000000000006759a93330364a4fbb7f3c4c67874360881c1b0f0000000000000000000000000000000000000000000000000000000000000001'
  from: '0xa1975d282fb861c77175eb31002251dc21d8d679'
  reverts_with: Not authorized
  says: withdrawToUser called by this address reverts with Not authorized
  for:
  - evidence-2
  - what
- id: withdraw-copy
  call: '0x6679877cc011a8a1b8dd8af6a23fb210c3dc269b'
  data: '0x2b3712950000000000000000000000006759a93330364a4fbb7f3c4c67874360881c1b0f0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x52c2c29af849213d1d5f2a0143d5810bc38d39f5'
  reverts_with: Not enough balance
  says: the same call by the authorized later build passes the authorization and stops only on the vault's empty
    balance
  for:
  - notes
- id: vault-owner
  call: '0x6679877cc011a8a1b8dd8af6a23fb210c3dc269b'
  fn: owner()(address)
  is: '0x6759a93330364a4fbb7f3c4c67874360881c1b0f'
  says: the vault's owner is the same account 0x6759a93330364a4fbb7f3c4c67874360881c1b0f
  for:
  - evidence-2
  - what
- id: sig-buy
  source: '0xa1975d282fb861c77175eb31002251dc21d8d679'
  file: contracts/oracleToken.sol
  line: 247
  has: require(ECDSA.recover(digest, signature) == authorizedSigner, "Invalid signature");
  says: a buy requires a quote signed by the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: sig-sell
  source: '0xa1975d282fb861c77175eb31002251dc21d8d679'
  file: contracts/oracleToken.sol
  line: 359
  has: require(ECDSA.recover(digest, signature) == authorizedSigner, "Invalid signature");
  says: a sell requires a quote signed by the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: buy-amm-above
  source: '0xa1975d282fb861c77175eb31002251dc21d8d679'
  file: contracts/oracleToken.sol
  line: 281
  has: vault.depositToVault(address(this), netUsdc);
  says: the AMM buy above the floor deposits into the vault
  for:
  - evidence-2
  - what
- id: buy-amm-below
  source: '0xa1975d282fb861c77175eb31002251dc21d8d679'
  file: contracts/oracleToken.sol
  line: 299
  has: vault.depositToVault(address(this), netUsdc);
  says: the AMM buy below the floor deposits into the vault
  for:
  - evidence-2
  - what
- id: buy-signed
  source: '0xa1975d282fb861c77175eb31002251dc21d8d679'
  file: contracts/oracleToken.sol
  line: 330
  has: vault.depositToVault(address(this), netUsdc);
  says: the signed-price buy deposits into the vault
  for:
  - evidence-2
  - what
- id: sell-amm
  source: '0xa1975d282fb861c77175eb31002251dc21d8d679'
  file: contracts/oracleToken.sol
  line: 399
  has: vault.withdrawToUser(msg.sender, usdcOut);
  says: the AMM sell pays out from the vault
  for:
  - evidence-2
  - what
- id: sell-signed
  source: '0xa1975d282fb861c77175eb31002251dc21d8d679'
  file: contracts/oracleToken.sol
  line: 427
  has: vault.withdrawToUser(msg.sender, usdcOut);
  says: the signed-price sell pays out from the vault
  for:
  - evidence-2
  - what
- id: supply
  call: '0xa1975d282fb861c77175eb31002251dc21d8d679'
  fn: totalSupply()(uint256)
  is: '0'
  says: no ORT of this address is outstanding
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa1975d282fb861c77175eb31002251dc21d8d679'
  is: '0'
  says: this address holds no ETH
  for:
  - notes
- id: usdc-here
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa1975d282fb861c77175eb31002251dc21d8d679'
  is: '0'
  says: this address holds no USDC
  for:
  - notes
- id: usdc-vault
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6679877cc011a8a1b8dd8af6a23fb210c3dc269b'
  is: '0'
  says: the vault holds no USDC
  for:
  - notes
- id: owner-code
  code: '0x6759a93330364a4fbb7f3c4c67874360881c1b0f'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the owner and signer account holds an EIP-7702 delegation, not real code
  for:
  - justification
  - what
- id: owner-nonce
  nonce: '0x6759a93330364a4fbb7f3c4c67874360881c1b0f'
  is: 292
  says: the owner account has sent 292 transactions by the block
  for:
  - justification
  - what
- id: set-signer
  source: '0xa1975d282fb861c77175eb31002251dc21d8d679'
  file: contracts/oracleToken.sol
  lines:
  - 142
  - 146
  has: function setAuthorizedSigner(address _signer) external onlyOwner {
  says: setAuthorizedSigner, onlyOwner, replaces the signer
  for:
  - action
  - evidence-1
  - justification
- id: c52c2-before
  code: '0x52c2c29af849213d1d5f2a0143d5810bc38d39f5'
  is: empty
  at: 23659079
  says: no code at 0x52c2c29af849213d1d5f2a0143d5810bc38d39f5 at block 23,659,079, when this address was deployed
  for:
  - notes
- id: c52c2-at
  code: '0x52c2c29af849213d1d5f2a0143d5810bc38d39f5'
  is: contract
  bytes: 11882
  says: 0x52c2c29af849213d1d5f2a0143d5810bc38d39f5 holds an 11,882-byte contract at the block, other code than this
    address's 12,105 bytes
  for:
  - notes
- id: c52c2-name
  call: '0x52c2c29af849213d1d5f2a0143d5810bc38d39f5'
  fn: name()(string)
  is: ORT
  says: 0x52c2c29af849213d1d5f2a0143d5810bc38d39f5 is a token also named ORT
  for:
  - notes
- id: c52c2-owner
  call: '0x52c2c29af849213d1d5f2a0143d5810bc38d39f5'
  fn: owner()(address)
  is: '0x6759a93330364a4fbb7f3c4c67874360881c1b0f'
  says: 0x52c2c29af849213d1d5f2a0143d5810bc38d39f5 has the same owner
  for:
  - notes
- id: c52c2-signer
  call: '0x52c2c29af849213d1d5f2a0143d5810bc38d39f5'
  fn: authorizedSigner()(address)
  is: '0x6759a93330364a4fbb7f3c4c67874360881c1b0f'
  says: 0x52c2c29af849213d1d5f2a0143d5810bc38d39f5 has the same signer
  for:
  - notes
- id: c52c2-vault
  call: '0x52c2c29af849213d1d5f2a0143d5810bc38d39f5'
  fn: vault()(address)
  is: '0x6679877cc011a8a1b8dd8af6a23fb210c3dc269b'
  says: 0x52c2c29af849213d1d5f2a0143d5810bc38d39f5 uses the same vault
  for:
  - notes
- id: swap-buyer
  source: '0xa1975d282fb861c77175eb31002251dc21d8d679'
  file: contracts/oracleToken.sol
  line: 233
  has: require(trade.buyer == msg.sender, "Not buyer");
  says: a buy must be sent by the buyer the quote names
  for:
  - what
- id: swap-seller
  source: '0xa1975d282fb861c77175eb31002251dc21d8d679'
  file: contracts/oracleToken.sol
  line: 344
  has: require(trade.seller == msg.sender, "Not seller");
  says: a sell must be sent by the seller the quote names
  for:
  - what
- id: ecrecover
  source: '0xa1975d282fb861c77175eb31002251dc21d8d679'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 148
  - 151
  has: address signer = ecrecover(hash, v, r, s);
  says: OpenZeppelin ECDSA calls ecrecover and reports a zero recovery as InvalidSignature
  for:
  - evidence-1
  - what
- id: zero-revert
  source: '0xa1975d282fb861c77175eb31002251dc21d8d679'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 172
  - 173
  has: revert ECDSAInvalidSignature();
  says: InvalidSignature reverts with ECDSAInvalidSignature
  for:
  - what
- id: no1271
  selector: '0xa1975d282fb861c77175eb31002251dc21d8d679'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the token's code holds no ERC-1271 selector
  for:
  - what
- id: auth-set-owner
  call: '0x6679877cc011a8a1b8dd8af6a23fb210c3dc269b'
  data: '0x53fc838b000000000000000000000000a1975d282fb861c77175eb31002251dc21d8d6790000000000000000000000000000000000000000000000000000000000000001'
  from: '0x6759a93330364a4fbb7f3c4c67874360881c1b0f'
  is: 0x
  says: the vault's setter at selector 0x53fc838b (setAuthorizedToken(address,bool)) succeeds for this address when
    the owner calls it
  for:
  - action
  - evidence-2
  - what
- id: auth-set-other
  call: '0x6679877cc011a8a1b8dd8af6a23fb210c3dc269b'
  data: '0x53fc838b000000000000000000000000a1975d282fb861c77175eb31002251dc21d8d6790000000000000000000000000000000000000000000000000000000000000001'
  from: '0xa1975d282fb861c77175eb31002251dc21d8d679'
  reverts_with: '0x118cdaa7000000000000000000000000a1975d282fb861c77175eb31002251dc21d8d679'
  says: the same call from another address reverts with OwnableUnauthorizedAccount
  for:
  - what
- id: set-signer-owner
  call: '0xa1975d282fb861c77175eb31002251dc21d8d679'
  data: '0xd279b0ca000000000000000000000000a1975d282fb861c77175eb31002251dc21d8d679'
  from: '0x6759a93330364a4fbb7f3c4c67874360881c1b0f'
  is: 0x
  says: setAuthorizedSigner succeeds when the owner calls it
  for:
  - action
  - evidence-1
  - justification
- id: reserves
  call: '0xa1975d282fb861c77175eb31002251dc21d8d679'
  fn: ortReserveVirtual()(uint256)
  is: '0'
  says: the AMM's virtual ORT reserve is 0
  for:
  - notes
- id: amm-guard
  source: '0xa1975d282fb861c77175eb31002251dc21d8d679'
  file: contracts/oracleToken.sol
  line: 194
  has: require(ortReserveVirtual > 0, "Invalid reserves");
  says: AMM trades need a positive virtual reserve
  for:
  - notes
- id: set-reserves
  source: '0xa1975d282fb861c77175eb31002251dc21d8d679'
  file: contracts/oracleToken.sol
  lines:
  - 178
  - 183
  has: function setVirtualReserves(uint256 usdcRes, uint256 ortRes) external onlyOwner {
  says: the owner sets the virtual reserves
  for:
  - notes
- id: faucet
  source: '0xa1975d282fb861c77175eb31002251dc21d8d679'
  file: contracts/oracleToken.sol
  lines:
  - 443
  - 445
  has: _mint(msg.sender, 1_000_000 * TOKEN_SCALE);
  says: the owner's faucet mints ORT to the owner itself; it is not a trade
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-a1975d28-2, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ORT OracleToken 0xa197: buys and sells need a quote that ECDSA-recovers to the stored signer,
    the owner''s own account 0x6759 (EIP-7702-delegated); the owner can setAuthorizedSigner. Dormant: the vault
    0x6679 refuses this token (''Not authorized'') at the block, but the owner (also the vault owner) can re-authorize
    it with one call. The owner deployed later ORT builds that the vault authorizes (rows added/requeued). LOW ->
    INFORMATIONAL PQ-17, liveness. The removal first proposed was refused by the second refuter (the first had also
    objected before agreeing after I raised precedent); after the redo as a dormant notice the refuter agreed.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned checks confirm signer-only trades, dormant but restorable vault authorization, and owner-controlled signer rotation; no duplicate is listed."
  claims: "083f3e93c8621d23a44ee23116bd9b5e3ec2e6bea6e63e69e7030579de7b1b46"
related: []
---

## What happens

This ORT token sells ORT for USDC and buys it back only with a price quote signed by one stored key, the owner's own account. It is dormant: its vault refuses it, and the owner can authorize it again. If that account takes real code, quotes stop counting; an EIP-7702 delegation keeps working.

## Evidence

- [swapExactTokensForTokens](https://etherscan.io/address/0xa1975d282fb861c77175eb31002251dc21d8d679#code) requires ECDSA to recover the stored signer for every buy and sell; the owner can replace it with setAuthorizedSigner.
- [Every trade](https://etherscan.io/address/0xa1975d282fb861c77175eb31002251dc21d8d679#code) calls the vault 0x6679877c, which reverts "Not authorized" for this token; its owner, the same account, can authorize it.

## Reviewer notes

### Mechanism

swapExactTokensForTokens (oracleToken.sol 216-441) decodes a Trade or SellTrade, requires the caller to be the quote's buyer or seller (233, 344), and requires ECDSA.recover of the EIP-712 digest to equal authorizedSigner (247, 359). OpenZeppelin 5.1 ECDSA calls ecrecover and reverts ECDSAInvalidSignature on a zero recovery (ECDSA.sol 148-151, 172-173); there is no ERC-1271 path. authorizedSigner is the owner 0x6759a93330364a4fbb7f3c4c67874360881c1b0f, an account with an EIP-7702 delegation and 292 transactions; setAuthorizedSigner (142-146, onlyOwner) replaces it. Every buy branch calls vault.depositToVault (281, 299, 330) and every sell branch vault.withdrawToUser (399, 427). The unverified vault 0x6679877cc011a8a1b8dd8af6a23fb210c3dc269b reverts "Not authorized" for this token: its authorized list holds five other contracts, among them the later ORT build 0x52c2c29af849213d1d5f2a0143d5810bc38d39f5 with the same owner, signer and vault. The vault's owner is the same account, and its setter at selector 0x53fc838b succeeds for this token when the owner calls it. AMM trades (period "ex") also need virtual reserves, 0 at the block and set by the owner (setVirtualReserves); signed-price trades do not. Total supply is 0; the token holds no ETH or USDC, and the vault no USDC.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: the token's code has no isValidSignature selector and the check is ECDSA only (lines 247, 359).
- Ruled out: a direct path for the signer: a trade must be sent by the buyer or seller the quote names (lines 233, 344); the owner's faucet mints ORT to the owner and is not a trade for a user.
- Ruled out: path closed for good: the vault refuses this token at the block, but its owner, a live account, can authorize it again with one call, so the path is dormant.
- Ruled out: a retired copy: the owner deployed this token at block 23,659,079 and later builds such as 0x52c2c29af849213d1d5f2a0143d5810bc38d39f5 that the vault authorizes; since the owner can re-authorize this one, it is kept as a dormant notice. Those builds run other code and are rows of their own.
- Ruled out: breaks by itself: the recovery uses Solidity's ecrecover, which forwards all gas; no fixed gas amount.
- Ruled out: value: total supply 0, no ETH or USDC here and no USDC in the vault; other tokens were not checked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
