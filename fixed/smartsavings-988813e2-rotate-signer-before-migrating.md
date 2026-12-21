---
id: smartsavings-988813e2-rotate-signer-before-migrating
format: 2
title: Savings deposits stop if the quote signer moves its account to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account moves to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x988813e2158d18e0bb0db1f7ddca63b055a4fc0f'
  name: SmartSavings
  code: verified
  code_url: https://etherscan.io/address/0x4ed8b9889f4f9d47fd04fe0987a26bf6df0e5ac6#code
  proxy_of: '0x4ed8b9889f4f9d47fd04fe0987a26bf6df0e5ac6'
  copies: 1
  upgradeable: 'yes'
  admin: '0xaa96baa2af77e33004ca03b46f6505aefebbfb98'
value:
  usd: 24
  whose: users
  basis: held
activity: {}
impact: liveness
action: Set a new signer with setSigner before moving the stored signer key's account to real code.
evidence_level: source
checks:
- id: impl
  storage: '0x988813e2158d18e0bb0db1f7ddca63b055a4fc0f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000004ed8b9889f4f9d47fd04fe0987a26bf6df0e5ac6'
  says: the proxy runs SmartSavings 0x4ed8b988
  for:
  - notes
- id: recover
  source: '0x4ed8b9889f4f9d47fd04fe0987a26bf6df0e5ac6'
  file: contracts/smart-savings/SmartSavings.sol
  line: 254
  has: return ECDSA.recover(hash, _signature) == signer;
  says: the quote's signature is recovered with ECDSA and compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: require
  source: '0x4ed8b9889f4f9d47fd04fe0987a26bf6df0e5ac6'
  file: contracts/smart-savings/SmartSavings.sol
  lines:
  - 140
  - 151
  has: '"Invalid signature"'
  says: every deposit reverts unless the signature check passes
  for:
  - evidence-1
  - evidence-3
  - what
- id: ozver
  source: '0x4ed8b9889f4f9d47fd04fe0987a26bf6df0e5ac6'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 2
  has: (last updated v5.0.0)
  says: the ECDSA library is OpenZeppelin 5.0.0
  for:
  - evidence-1
- id: oz-ecrecover
  source: '0x4ed8b9889f4f9d47fd04fe0987a26bf6df0e5ac6'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers with the ecrecover precompile only
  for:
  - evidence-1
- id: setsigner
  source: '0x4ed8b9889f4f9d47fd04fe0987a26bf6df0e5ac6'
  file: contracts/smart-savings/SmartSavings.sol
  lines:
  - 280
  - 283
  has: function setSigner(address _signer) public onlyOwner {
  says: the owner can replace the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x988813e2158d18e0bb0db1f7ddca63b055a4fc0f'
  fn: owner()(address)
  is: '0xaa96baa2af77e33004ca03b46f6505aefebbfb98'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  nonce: '0xaa96baa2af77e33004ca03b46f6505aefebbfb98'
  is: 855
  says: the owner has a nonce of 855, so its key is live
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x988813e2158d18e0bb0db1f7ddca63b055a4fc0f'
  fn: signer()(address)
  is: '0x352440a736c576e89e9ccd11fa6e039eb1842cd2'
  says: the stored signer at the block is set
  for:
  - action
  - what
- id: signer-code
  code: '0x352440a736c576e89e9ccd11fa6e039eb1842cd2'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: signer-nonce
  nonce: '0x352440a736c576e89e9ccd11fa6e039eb1842cd2'
  is: 0
  says: 'the signer key has a nonce of 0: it signs off chain only'
  for:
  - notes
- id: allowed
  call: '0x988813e2158d18e0bb0db1f7ddca63b055a4fc0f'
  fn: allowTokenToProtocols(bytes32,address)(bool)
  args:
  - '0xe1bd637990df8ce65b6fdbfabb8975c69fab1433e18c412fd701f43ddd05665b'
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: true
  says: USDC is allowed for the protocol of a recent deposit (chain 1, 0xd6010ede)
  for:
  - what
- id: decimals
  call: '0x988813e2158d18e0bb0db1f7ddca63b055a4fc0f'
  fn: protocolTokenDecimals(bytes32)(uint256)
  args:
  - '0xe1bd637990df8ce65b6fdbfabb8975c69fab1433e18c412fd701f43ddd05665b'
  is: 18
  says: that protocol's token decimals are set, as deposits require
  for:
  - what
- id: cap-on
  call: '0x988813e2158d18e0bb0db1f7ddca63b055a4fc0f'
  fn: isDepositCapEnabled()(bool)
  is: true
  says: the deposit cap is enabled
  for:
  - what
- id: cap
  call: '0x988813e2158d18e0bb0db1f7ddca63b055a4fc0f'
  fn: depositCaps(bytes32)(uint256)
  args:
  - '0xe1bd637990df8ce65b6fdbfabb8975c69fab1433e18c412fd701f43ddd05665b'
  is: '2000000000000000000000'
  says: that protocol's cap is 2,000e18
  for:
  - what
- id: acc
  call: '0x988813e2158d18e0bb0db1f7ddca63b055a4fc0f'
  fn: accDepositAmounts(bytes32)(uint256)
  args:
  - '0xe1bd637990df8ce65b6fdbfabb8975c69fab1433e18c412fd701f43ddd05665b'
  is: '1088682717133840290076'
  says: 1,088.68e18 of the cap is used, so deposits still fit
  for:
  - what
- id: lasttx
  tx: '0x99e6038c7305a464b6aab4340f987d22d3a34839eee8ac0e95c15f40a14ef779'
  to: '0x988813e2158d18e0bb0db1f7ddca63b055a4fc0f'
  ok: true
  says: a deposit on 2024-08-21 succeeded
  for:
  - evidence-3
- id: ecrec
  call: '0x0000000000000000000000000000000000000001'
  data: '0xf531d4858af241599eb1a1fda0eab4c0cde298bc31647e21b2b020a166c69bc6000000000000000000000000000000000000000000000000000000000000001cb8f307318a67c3196bf47940409ba0dca05bae0dbeb6e12bfbcf1021d2743dc11f33dc6c64297b8f1cb002758c09cdfbd6f7525e0f3877b96cfd4bbcb1bcf169'
  is: '0x000000000000000000000000352440a736c576e89e9ccd11fa6e039eb1842cd2'
  says: that deposit's quote hash and signature recover the stored signer
  for:
  - evidence-3
- id: deposit-from
  source: '0x4ed8b9889f4f9d47fd04fe0987a26bf6df0e5ac6'
  file: contracts/smart-savings/SmartSavings.sol
  line: 161
  has: IERC20(_token).safeTransferFrom(msg.sender, address(this), _amount);
  says: deposits are paid in by the depositor
  for:
  - whose
- id: pool-eth-1
  call: '0x988813e2158d18e0bb0db1f7ddca63b055a4fc0f'
  fn: depositPools(bytes32,address)(uint256,uint256)
  args:
  - '0xe1bd637990df8ce65b6fdbfabb8975c69fab1433e18c412fd701f43ddd05665b'
  - '0x0000000000000000000000000000000000000000'
  is:
  - '6000000000000000'
  - '15645284093342346425'
  says: 0.006 ETH of deposits waits in the pool of protocol 0xd6010ede
  for:
  - whose
- id: pool-eth-2
  call: '0x988813e2158d18e0bb0db1f7ddca63b055a4fc0f'
  fn: depositPools(bytes32,address)(uint256,uint256)
  args:
  - '0x92abcb657a285a8b10aa9e6b987354ad4a1a01db2fc7a1b6c2dffd531724ea44'
  - '0x0000000000000000000000000000000000000000'
  is:
  - '4153636477157538'
  - '4153636477157538'
  says: 0.00415 ETH of deposits waits in the pool of protocol 0xa03cf1a7
  for:
  - whose
- id: pool-usdc
  call: '0x988813e2158d18e0bb0db1f7ddca63b055a4fc0f'
  fn: depositPools(bytes32,address)(uint256,uint256)
  args:
  - '0xe1bd637990df8ce65b6fdbfabb8975c69fab1433e18c412fd701f43ddd05665b'
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is:
  - '5020000'
  - '5024699174747863365'
  says: 5.02 USDC of deposits waits in the pool of protocol 0xd6010ede
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x988813e2158d18e0bb0db1f7ddca63b055a4fc0f'
  is: '10253636477157538'
  says: the proxy holds 0.01025 ETH, of which the pools account for 0.01015
  for:
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x988813e2158d18e0bb0db1f7ddca63b055a4fc0f'
  is: '5020000'
  says: the proxy holds 5.02 USDC, all of it in a deposit pool
  for:
  - whose
- id: withdraw
  source: '0x4ed8b9889f4f9d47fd04fe0987a26bf6df0e5ac6'
  file: contracts/smart-savings/SmartSavings.sol
  line: 386
  has: function rescueWithdraw(address _token, address _to) external onlyOwner {
  says: the owner can move the funds out without a signature, so nothing is locked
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
- who: reader-45, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SmartSavings UUPS proxy (copy of removed implementation 0x4ed8b988): every deposit needs a quote
    signed by the stored signer, recovered with OpenZeppelin 5.0 ECDSA, no ERC-1271; the live owner can replace
    it with setSigner; withdrawals need no signature. LOW to INFORMATIONAL migration notice (PQ-17); deposits open.
    Correction on the refuter''s objection: ''the last deposit'' is now ''a deposit'' (no check shows it was the
    last).'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: vaultDeposit recovers each quote with OZ 5.0 ECDSA and requires the stored signer (recover, require, ozver); the owner can setSigner (setsigner, owner); a 2024 deposit passed (lasttx, ecrec)"
  claims: "b26621ed93b86585ab18ad763a48d811bb68ae05d1f2f63b7613610dfcbe76bc"
related: []
---

## What happens

Every deposit into this savings vault needs a quote signed with ECDSA by one stored signer key; deposits are open at this block. If that key's account takes real code, deposits fail until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x4ed8b9889f4f9d47fd04fe0987a26bf6df0e5ac6#code) recovers each quote with OpenZeppelin 5.0 ECDSA and requires the stored signer, with no ERC-1271 path.
- The [owner](https://etherscan.io/address/0xaa96baa2af77e33004ca03b46f6505aefebbfb98), an account with a nonce of 855, can replace the signer with setSigner.
- A [deposit](https://etherscan.io/tx/0x99e6038c7305a464b6aab4340f987d22d3a34839eee8ac0e95c15f40a14ef779) passed the signature check.

## Reviewer notes

### Mechanism

vaultDeposit decodes the quote (validity window, token, exchange rate, protocol) and calls _vaultDeposit. Its modifiers require the token to be allowed for the protocol and, with the cap enabled, the deposit to stay under the protocol's cap. _vaultDeposit requires _isValidSignature (SmartSavings.sol lines 140-151), which hashes the quote with the chain id as an eth_sign message and compares ECDSA.recover (OpenZeppelin 5.0, ecrecover only) with the stored signer (line 254). setSigner (lines 280-283) is onlyOwner. Withdrawals (vaultWithdraw, onlyWithdrawer, line 197) and rescueWithdraw (onlyOwner, line 386) need no signature, so nothing is locked. The proxy's implementation slot points at SmartSavings 0x4ed8b988; _authorizeUpgrade is onlyOwner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: _isValidSignature calls only ECDSA.recover (line 254), and OpenZeppelin 5.0 ECDSA uses ecrecover alone (line 142).
- Ruled out: a direct deposit without a quote (patterns step 3): vaultDeposit is the only deposit function and always checks the signature, so the signer key holder has no direct call for the same act.
- Ruled out: a dormant path: at the block the protocol of a recent deposit (chain 1, 0xd6010ede) allows ETH, USDT and USDC, its token decimals are set (18), and the enabled cap of 2,000e18 has 1,088.68e18 used.
- Ruled out: a key already with code or unset: the signer 0x3524...2cd2 has no code and a nonce of 0 at the block; a 2024 deposit's signature recovers it through the precompile.
- Ruled out: funds locked: withdrawals by the withdrawer and the owner's rescueWithdraw need no signature.
- Ruled out: a gas effect with nobody migrating: the recovery goes through OpenZeppelin's ecrecover with all gas, no fixed gas amount.
- Ruled out: copies: the dossier lists none; this proxy is the address in use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
