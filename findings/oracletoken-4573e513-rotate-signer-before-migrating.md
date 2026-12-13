---
id: oracletoken-4573e513-rotate-signer-before-migrating
format: 2
title: Dormant ORT token refuses trades once its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the owner's signing account takes real code, and the owner can set a new signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4573e51337145e983b3e56987584ef56d60d7dde'
  name: OracleToken
  code: verified
  code_url: https://etherscan.io/address/0x4573e51337145e983b3e56987584ef56d60d7dde#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6759a93330364a4fbb7f3c4c67874360881c1b0f'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new signer with setAuthorizedSigner before moving the owner account 0x6759a93330364a4fbb7f3c4c67874360881c1b0f
  to real code.
evidence_level: executed
checks:
- id: before
  code: '0x4573e51337145e983b3e56987584ef56d60d7dde'
  is: empty
  at: 23660048
  says: no code at this address at block 23,660,048
  for:
  - notes
- id: deployed
  code: '0x4573e51337145e983b3e56987584ef56d60d7dde'
  is: contract
  bytes: 11882
  at: 23660049
  says: this token was deployed at block 23,660,049
  for:
  - notes
- id: name
  call: '0x4573e51337145e983b3e56987584ef56d60d7dde'
  fn: name()(string)
  is: ORT
  says: the token is named ORT
  for:
  - notes
- id: owner
  call: '0x4573e51337145e983b3e56987584ef56d60d7dde'
  fn: owner()(address)
  is: '0x6759a93330364a4fbb7f3c4c67874360881c1b0f'
  says: the owner is 0x6759a93330364a4fbb7f3c4c67874360881c1b0f
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x4573e51337145e983b3e56987584ef56d60d7dde'
  fn: authorizedSigner()(address)
  is: '0x6759a93330364a4fbb7f3c4c67874360881c1b0f'
  says: the stored signer is the owner's own account
  for:
  - action
  - justification
  - what
- id: signer-slot
  storage: '0x4573e51337145e983b3e56987584ef56d60d7dde'
  slot: '0x9'
  is: '0x0000000000000000000000006759a93330364a4fbb7f3c4c67874360881c1b0f'
  says: storage slot 9 holds the signer address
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
  - notes
- id: no1271
  selector: '0x4573e51337145e983b3e56987584ef56d60d7dde'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no1271-legacy
  bytecode: '0x4573e51337145e983b3e56987584ef56d60d7dde'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy ERC-1271 selector 0x20c13b0b either
  for:
  - evidence-1
  - what
- id: sell-ok
  call: '0x4573e51337145e983b3e56987584ef56d60d7dde'
  data: '0xd6ee0e650000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000020000000000000000000000004573e51337145e983b3e56987584ef56d60d7dde000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000016000000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000de0b6b3a76400000000000000000000000000000000000000000000000000000000000005f5e100000000000000000000000000000000000000000000000000000000174876e7ff6e6f000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000041daf8c5c0bdf856400f69e5f2bdcf56d0a18b2f934d18320613789bb422f0a7900796d897525ebf9da47553087e99f69fc625d732222b15a75e575becbc4a0a351c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x4573e51337145e983b3e56987584ef56d60d7dde':
      stateDiff:
        '0xf043c50fe795c69f30b8ff78b84032dc53a9d87ca283ae10a1dacfbb648e83ef': '0x00000000000000000000000000000000000000000000003635c9adc5dea00000'
        '0x0000000000000000000000000000000000000000000000000000000000000009': '0x00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: Not enough balance
  says: a sell quote signed by a test key passes the signature check once slot 9 holds that key, and stops at the
    vault's empty balance
  for:
  - evidence-1
  - what
- id: sell-bad
  call: '0x4573e51337145e983b3e56987584ef56d60d7dde'
  data: '0xd6ee0e650000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000020000000000000000000000004573e51337145e983b3e56987584ef56d60d7dde000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000016000000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000de0b6b3a76400000000000000000000000000000000000000000000000000000000000005f5e100000000000000000000000000000000000000000000000000000000174876e7ff6e6f000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000041daf8c5c0bdf856400f69e5f2bdcf56d0a18b2f934d18320613789bb422f0a7900796d897525ebf9da47553087e99f69fc625d732222b15a75e575becbc4a0a351c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x4573e51337145e983b3e56987584ef56d60d7dde':
      stateDiff:
        '0xf043c50fe795c69f30b8ff78b84032dc53a9d87ca283ae10a1dacfbb648e83ef': '0x00000000000000000000000000000000000000000000003635c9adc5dea00000'
  reverts_with: Invalid signature
  says: the same sell with the stored signer in slot 9 reverts with Invalid signature
  for:
  - evidence-1
  - what
- id: zero
  call: '0x4573e51337145e983b3e56987584ef56d60d7dde'
  data: '0xd6ee0e650000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000020000000000000000000000004573e51337145e983b3e56987584ef56d60d7dde000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000016000000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000de0b6b3a76400000000000000000000000000000000000000000000000000000000000005f5e100000000000000000000000000000000000000000000000000000000174876e7ff6e6f000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x4573e51337145e983b3e56987584ef56d60d7dde':
      stateDiff:
        '0xf043c50fe795c69f30b8ff78b84032dc53a9d87ca283ae10a1dacfbb648e83ef': '0x00000000000000000000000000000000000000000000003635c9adc5dea00000'
  reverts_with: '0xf645eedf'
  says: a signature that recovers to zero reverts with the ECDSA library's ECDSAInvalidSignature()
  for:
  - what
- id: set-owner
  call: '0x4573e51337145e983b3e56987584ef56d60d7dde'
  data: '0xd279b0ca0000000000000000000000002222222222222222222222222222222222222222'
  from: '0x6759a93330364a4fbb7f3c4c67874360881c1b0f'
  is: 0x
  says: the owner can call setAuthorizedSigner
  for:
  - action
  - evidence-2
  - justification
- id: set-other
  call: '0x4573e51337145e983b3e56987584ef56d60d7dde'
  data: '0xd279b0ca0000000000000000000000002222222222222222222222222222222222222222'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x118cdaa70000000000000000000000001111111111111111111111111111111111111111'
  says: any other caller gets OwnableUnauthorizedAccount
  for:
  - evidence-2
  - justification
- id: vault
  call: '0x4573e51337145e983b3e56987584ef56d60d7dde'
  fn: vault()(address)
  is: '0x6679877cc011a8a1b8dd8af6a23fb210c3dc269b'
  says: the token pays into and out of the vault 0x6679877cc011a8a1b8dd8af6a23fb210c3dc269b
  for:
  - what
- id: auth
  call: '0x6679877cc011a8a1b8dd8af6a23fb210c3dc269b'
  data: '0x9bc7c5860000000000000000000000004573e51337145e983b3e56987584ef56d60d7dde'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the vault's authorizedTokens flag (selector 0x9bc7c586) is true for this token
  for:
  - what
- id: vault-pass
  call: '0x6679877cc011a8a1b8dd8af6a23fb210c3dc269b'
  data: '0x2b3712950000000000000000000000006759a93330364a4fbb7f3c4c67874360881c1b0f0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x4573e51337145e983b3e56987584ef56d60d7dde'
  reverts_with: Not enough balance
  says: a vault payout called by this token passes the authorization and stops only on the vault's empty balance
  for:
  - what
- id: vault-other
  call: '0x6679877cc011a8a1b8dd8af6a23fb210c3dc269b'
  data: '0x2b3712950000000000000000000000006759a93330364a4fbb7f3c4c67874360881c1b0f0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Not authorized
  says: the same payout from an unauthorized caller reverts with Not authorized
  for:
  - notes
- id: vault-owner
  call: '0x6679877cc011a8a1b8dd8af6a23fb210c3dc269b'
  fn: owner()(address)
  is: '0x6759a93330364a4fbb7f3c4c67874360881c1b0f'
  says: the vault's owner is the same account
  for:
  - notes
- id: supply
  call: '0x4573e51337145e983b3e56987584ef56d60d7dde'
  fn: totalSupply()(uint256)
  is: '0'
  says: no ORT of this token is outstanding
  for:
  - what
- id: usdc-here
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4573e51337145e983b3e56987584ef56d60d7dde'
  is: '0'
  says: this token holds no USDC
  for:
  - what
- id: usdc-vault
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6679877cc011a8a1b8dd8af6a23fb210c3dc269b'
  is: '0'
  says: the vault holds no USDC
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4573e51337145e983b3e56987584ef56d60d7dde'
  is: '0'
  says: this token holds no ETH
  for:
  - notes
- id: amm
  call: '0x4573e51337145e983b3e56987584ef56d60d7dde'
  fn: getAMMPrice()(uint256)
  reverts_with: Invalid reserves
  says: the virtual AMM reserves are unset, so the AMM pricing reverts
  for:
  - what
- id: usdc-res
  call: '0x4573e51337145e983b3e56987584ef56d60d7dde'
  fn: usdcReserveVirtual()(uint256)
  is: '0'
  says: the virtual USDC reserve is 0
  for:
  - what
- id: ort-res
  call: '0x4573e51337145e983b3e56987584ef56d60d7dde'
  fn: ortReserveVirtual()(uint256)
  is: '0'
  says: the virtual ORT reserve is 0
  for:
  - what
- id: faucet
  call: '0x4573e51337145e983b3e56987584ef56d60d7dde'
  fn: faucet()()
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x118cdaa70000000000000000000000001111111111111111111111111111111111111111'
  says: faucet is owner-only
  for:
  - notes
- id: cff23-owner
  call: '0xff23afd044a967f83868ef4042d1affafde59be8'
  fn: owner()(address)
  is: '0x6759a93330364a4fbb7f3c4c67874360881c1b0f'
  says: the build 0xff23afd044a967f83868ef4042d1affafde59be8 has the same owner
  for:
  - notes
- id: cff23-auth
  call: '0x6679877cc011a8a1b8dd8af6a23fb210c3dc269b'
  data: '0x9bc7c586000000000000000000000000ff23afd044a967f83868ef4042d1affafde59be8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the vault also authorizes 0xff23afd044a967f83868ef4042d1affafde59be8
  for:
  - notes
- id: c52c2-owner
  call: '0x52c2c29af849213d1d5f2a0143d5810bc38d39f5'
  fn: owner()(address)
  is: '0x6759a93330364a4fbb7f3c4c67874360881c1b0f'
  says: the build 0x52c2c29af849213d1d5f2a0143d5810bc38d39f5 has the same owner
  for:
  - notes
- id: c52c2-auth
  call: '0x6679877cc011a8a1b8dd8af6a23fb210c3dc269b'
  data: '0x9bc7c58600000000000000000000000052c2c29af849213d1d5f2a0143d5810bc38d39f5'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the vault also authorizes 0x52c2c29af849213d1d5f2a0143d5810bc38d39f5
  for:
  - notes
- id: ca197-auth
  call: '0x6679877cc011a8a1b8dd8af6a23fb210c3dc269b'
  data: '0x9bc7c586000000000000000000000000a1975d282fb861c77175eb31002251dc21d8d679'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the vault does not authorize the earlier build 0xa1975d282fb861c77175eb31002251dc21d8d679
  for:
  - notes
- id: src-swap
  source: '0x4573e51337145e983b3e56987584ef56d60d7dde'
  file: contracts/oracleToken.sol
  has: function swapExactTokensForTokens(
  says: buys and sells go through swapExactTokensForTokens
  line: 206
  for:
  - what
- id: src-buypath
  source: '0x4573e51337145e983b3e56987584ef56d60d7dde'
  file: contracts/oracleToken.sol
  has: if (path[0] == address(usdc) && path[1] == address(this)) {
  says: the USDC to ORT path is a buy
  line: 220
  for:
  - what
- id: src-buyer
  source: '0x4573e51337145e983b3e56987584ef56d60d7dde'
  file: contracts/oracleToken.sol
  has: require(trade.buyer == msg.sender, "Not buyer");
  says: a buy must be sent by the buyer the quote names
  line: 223
  for:
  - notes
- id: src-sig-buy
  source: '0x4573e51337145e983b3e56987584ef56d60d7dde'
  file: contracts/oracleToken.sol
  has: require(ECDSA.recover(digest, signature) == authorizedSigner, "Invalid signature");
  says: a buy requires a quote whose ECDSA recovery equals the stored signer
  line: 237
  for:
  - evidence-1
  - what
- id: src-buy-vault
  source: '0x4573e51337145e983b3e56987584ef56d60d7dde'
  file: contracts/oracleToken.sol
  has: vault.depositToVault(address(this), netUsdc);
  says: the signed-price buy deposits the buyer's USDC into the vault
  line: 320
  for:
  - notes
- id: src-sellpath
  source: '0x4573e51337145e983b3e56987584ef56d60d7dde'
  file: contracts/oracleToken.sol
  has: else if (path[0] == address(this) && path[1] == address(usdc)) {
  says: the ORT to USDC path is a sell
  line: 331
  for:
  - what
- id: src-seller
  source: '0x4573e51337145e983b3e56987584ef56d60d7dde'
  file: contracts/oracleToken.sol
  has: require(trade.seller == msg.sender, "Not seller");
  says: a sell must be sent by the seller the quote names
  line: 334
  for:
  - notes
- id: src-sig-sell
  source: '0x4573e51337145e983b3e56987584ef56d60d7dde'
  file: contracts/oracleToken.sol
  has: require(ECDSA.recover(digest, signature) == authorizedSigner, "Invalid signature");
  says: a sell requires a quote whose ECDSA recovery equals the stored signer
  line: 349
  for:
  - evidence-1
  - what
- id: src-sell-vault
  source: '0x4573e51337145e983b3e56987584ef56d60d7dde'
  file: contracts/oracleToken.sol
  has: vault.withdrawToUser(msg.sender, usdcOut);
  says: the signed-price sell pays the seller from the vault
  line: 417
  for:
  - notes
- id: src-set
  source: '0x4573e51337145e983b3e56987584ef56d60d7dde'
  file: contracts/oracleToken.sol
  has: function setAuthorizedSigner(address _signer) external onlyOwner {
  says: the owner replaces the signer with any nonzero address
  lines:
  - 132
  - 136
  for:
  - action
  - evidence-2
  - justification
- id: src-owner
  source: '0x4573e51337145e983b3e56987584ef56d60d7dde'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  has: revert OwnableUnauthorizedAccount(_msgSender());
  says: onlyOwner reverts for any caller other than the owner
  lines:
  - 63
  - 67
  for:
  - evidence-2
  - justification
- id: src-zero
  source: '0x4573e51337145e983b3e56987584ef56d60d7dde'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  has: if (signer == address(0)) {
  says: a zero recovery is marked InvalidSignature
  lines:
  - 148
  - 151
  for:
  - what
- id: src-zero-revert
  source: '0x4573e51337145e983b3e56987584ef56d60d7dde'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  has: revert ECDSAInvalidSignature();
  says: and the library reverts with ECDSAInvalidSignature()
  line: 173
  for:
  - what
- id: recover
  bytecode: '0x4573e51337145e983b3e56987584ef56d60d7dde'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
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
- who: r-4573e513, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ORT OracleToken build 0x4573 (added in review): buys and sells need a quote ECDSA-signed by the
    stored signer, the owner 0x6759 (EIP-7702-delegated), who can setAuthorizedSigner. Dormant: no ORT outstanding,
    no USDC in the token or the vault, AMM reserves 0; the vault still authorizes it, so the owner restarts it by
    signing quotes (simulated). INFORMATIONAL PQ-17, liveness. The refuter objected that the card read as live;
    the author reworded it as dormant with checks, and the refuter then agreed.'
- who: "reader-60"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source requires the replaceable signer's ECDSA quotes for trades; pinned checks confirm dormancy, vault authorization and owner rotation, with no duplicate finding."
  claims: "ddf66d0858a32f0109fee42f7d2d2d1a9afec6867e58a6c0a6f339936f12b1ab"
related: []
---

## What happens

This ORT token is dormant: no ORT outstanding, no USDC in it or its vault, no AMM reserves. Trades need ECDSA quotes from its signer, the owner's own account, so the owner can restart it; the vault still authorizes it. If that account takes real code, quotes fail; EIP-7702 delegation still works.

## Evidence

- [swapExactTokensForTokens](https://etherscan.io/address/0x4573e51337145e983b3e56987584ef56d60d7dde#code) requires each quote's ECDSA recovery to equal the stored signer; it has no ERC-1271 call.
- [setAuthorizedSigner](https://etherscan.io/address/0x4573e51337145e983b3e56987584ef56d60d7dde#code) lets only the owner 0x6759a93330364a4fbb7f3c4c67874360881c1b0f replace the signer.

## Reviewer notes

### Mechanism

swapExactTokensForTokens (lines 206-431) takes USDC-to-ORT as a buy (220) and ORT-to-USDC as a sell (331). Each decodes a Trade or SellTrade quote and a signature, requires the caller to be the quote's buyer or seller (223, 334), hashes the quote under EIP-712 (domain OracleToken, version 1, this address) and requires the OpenZeppelin ECDSA recovery to equal authorizedSigner, else Invalid signature (237, 349). A signed buy deposits USDC into the vault 0x6679877c (320); a signed sell pays from it (417). The vault authorizes this token: its payout called by this token stops only on the vault's empty balance, while an outsider gets Not authorized. Simulations on this address: a sell quote signed by a test key passes once slot 9 holds that key and stops at the vault's empty balance; with the stored signer it fails with Invalid signature; a signature recovering zero, what EIP-8151 returns for a signer with real code, reverts with ECDSAInvalidSignature(). authorizedSigner is the owner 0x6759a933, an account with an EIP-7702 delegation and 292 transactions; setAuthorizedSigner (132-136, onlyOwner) replaces it. At the block no ORT is outstanding, the token holds no ETH and no USDC, the vault holds no USDC, and the AMM reserves are unset (getAMMPrice reverts Invalid reserves), so only the signed-price path runs.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: neither isValidSignature selector is in the code.
- Ruled out: a direct call for the same act: a trade must be sent by the buyer or seller the quote names (lines 223, 334); faucet is owner-only and mints to the owner, not a user trade.
- Ruled out: a retired copy: the vault authorizes this token at the block and a payout it requests passes the authorization, so its signed trades are open; the same owner's builds 0xff23afd044a967f83868ef4042d1affafde59be8 and 0x52c2c29af849213d1d5f2a0143d5810bc38d39f5 are also authorized and are rows of their own.
- Ruled out: the earlier build 0xa1975d282fb861c77175eb31002251dc21d8d679: the vault does not authorize it; it is filed on its own.
- Ruled out: breaks by itself: the recovery forwards all gas to the precompile; no fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
