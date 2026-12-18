---
id: launchpadsimplesale-2c09e7ba-escrow-signer
format: 2
title: Forged launchpad signature credits a free allocation to any wallet
status: confirmed
severity: LOW
justification: A forged signature records any allocation at price 0; only the owner can close escrow, with one setting.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-17
block: 26647000
contract:
  address: "0x2c09e7ba5dcfee3fc993ba941e621608d397b488"
  name: "LaunchpadSimpleSale"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2c09e7ba5dcfee3fc993ba941e621608d397b488#code
  proxy_of:
  copies: 2
  family: a47ad81877e092ef35a4e6746aaa1661
  upgradeable: "no"
  admin: "0x09f3d7290f3a785a6b1fc18f6caf7b9a5767df4d"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Close escrow by setting the signer to the zero address, or move the sale to a contract that verifies a post-quantum signature.
evidence_level: source
checks:
- id: recover
  source: "0x2c09e7ba5dcfee3fc993ba941e621608d397b488"
  file: contracts/LaunchpadSimpleSale.sol
  line: 53
  has: address recoveredSigner = ECDSA.recover(ECDSA.toEthSignedMessageHash(hash), _signature);
  says: escrow recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: hash
  source: "0x2c09e7ba5dcfee3fc993ba941e621608d397b488"
  file: contracts/LaunchpadSimpleSale.sol
  line: 52
  has: bytes32 hash = keccak256(abi.encode(_amount, _price, _nonce));
  says: the signature covers the caller-supplied amount, price and nonce
  for:
  - evidence-1
  - what
- id: match
  source: "0x2c09e7ba5dcfee3fc993ba941e621608d397b488"
  file: contracts/LaunchpadSimpleSale.sol
  line: 54
  has: if (recoveredSigner != signer || executed[hash])
  says: the recovered address must be the stored signer and the hash unused
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: "0x2c09e7ba5dcfee3fc993ba941e621608d397b488"
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: "0x2c09e7ba5dcfee3fc993ba941e621608d397b488"
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: signer
  call: "0x2c09e7ba5dcfee3fc993ba941e621608d397b488"
  fn: signer()(address)
  is: "0xdc696672a786947228bef1e1035f632b8cb39dbc"
  says: the stored signer is 0xdc69…9dbc
  for:
  - what
  - evidence-3
  - justification
- id: signer-code
  code: "0xdc696672a786947228bef1e1035f632b8cb39dbc"
  is: empty
  says: the signer has no code at the block
  for:
  - evidence-3
  - what
  - notes
- id: signer-nonce
  nonce: "0xdc696672a786947228bef1e1035f632b8cb39dbc"
  is: 0
  says: the signer has sent no transaction
  for:
  - notes
- id: owner
  call: "0x2c09e7ba5dcfee3fc993ba941e621608d397b488"
  fn: owner()(address)
  is: "0x09f3d7290f3a785a6b1fc18f6caf7b9a5767df4d"
  says: the owner is 0x09f3…df4d
  for:
  - admin
  - action
  - evidence-2
  - evidence-3
- id: owner-code
  code: "0x09f3d7290f3a785a6b1fc18f6caf7b9a5767df4d"
  is: empty
  says: the owner has no code
  for:
  - action
  - notes
- id: owner-nonce
  nonce: "0x09f3d7290f3a785a6b1fc18f6caf7b9a5767df4d"
  is: 8
  says: the owner has sent 8 transactions
  for:
  - notes
- id: setter
  source: "0x2c09e7ba5dcfee3fc993ba941e621608d397b488"
  file: contracts/LaunchpadSimpleSale.sol
  line: 42
  has: function setSigner(address _signer) external onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: public
  call: "0x2c09e7ba5dcfee3fc993ba941e621608d397b488"
  fn: isPublicSale()(bool)
  is: true
  says: the sale is public at the block
  for:
  - what
  - evidence-2
- id: cap
  call: "0x2c09e7ba5dcfee3fc993ba941e621608d397b488"
  fn: maxSellAmountPerAccount()(uint256)
  is: 0
  says: no per-account cap is set
  for:
  - what
  - evidence-2
- id: sold
  call: "0x2c09e7ba5dcfee3fc993ba941e621608d397b488"
  fn: soldAmount()(uint256)
  is: 4
  says: 4 units have been sold
  for:
  - evidence-2
  - notes
- id: payment
  call: "0x2c09e7ba5dcfee3fc993ba941e621608d397b488"
  fn: paymentToken()(address)
  is: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  says: the payment token is USDT
  for:
  - what
  - evidence-2
- id: usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: balanceOf(address)(uint256)
  args:
  - "0x2c09e7ba5dcfee3fc993ba941e621608d397b488"
  is: 140000
  says: the sale holds 0.14 USDT at the block
  for:
  - what
  - evidence-2
  - notes
- id: price
  source: "0x2c09e7ba5dcfee3fc993ba941e621608d397b488"
  file: contracts/LaunchpadSimpleSale.sol
  lines:
  - 58
  - 63
  has: uint256 total = _amount * _price;
  says: the caller-supplied price sets the payment, which is pulled from the caller
  for:
  - what
  - justification
  - evidence-1
- id: credit
  source: "0x2c09e7ba5dcfee3fc993ba941e621608d397b488"
  file: contracts/LaunchpadSimpleSale.sol
  line: 67
  has: buyerBalance[_msgSender()] += _amount;
  says: the caller is credited the signed amount as buyerBalance
  for:
  - what
  - evidence-1
  - justification
- id: whitelist
  source: "0x2c09e7ba5dcfee3fc993ba941e621608d397b488"
  file: contracts/ERC20/ERC20Whitelisted.sol
  line: 14
  has: function whitelist(address account) public {
  says: anyone can whitelist themselves, so the private-sale flag does not block a caller
  for:
  - notes
- id: balance
  source: "0x2c09e7ba5dcfee3fc993ba941e621608d397b488"
  file: contracts/LaunchpadSimpleSale.sol
  line: 93
  has: function getBuyerBalance(address _account)  public view virtual returns (uint256) {
  says: the credited buyerBalance is readable on chain
  for:
  - notes
- id: signer-slot
  storage: "0x2c09e7ba5dcfee3fc993ba941e621608d397b488"
  slot: 7
  is: "0x000000000000000000000000dc696672a786947228bef1e1035f632b8cb39dbc"
  says: slot 7 holds the signer the overrides below replace
  for:
  - what
  - notes
- id: forge-real
  call: "0x2c09e7ba5dcfee3fc993ba941e621608d397b488"
  data: "0xc28251e300000000000000000000000000000000000000000000d3c21bcecceda10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004d00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041041a06b6da66299d41449f1a1eb93b08ff57e4221b5b91a5ad150d09b0c9163f3da63fae6d8c2c1a5205b8582a8672d98035ac3c084b6412ddcb4d09d2d4d0141c00000000000000000000000000000000000000000000000000000000000000"
  from: "0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266"
  reverts_with: "0x356a4418"
  says: escrow of 10^24 units at price 0 signed by a test key reverts with WrongSignature against the real signer
  for:
  - what
  - evidence-1
- id: forge-test
  call: "0x2c09e7ba5dcfee3fc993ba941e621608d397b488"
  data: "0xc28251e300000000000000000000000000000000000000000000d3c21bcecceda10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004d00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041041a06b6da66299d41449f1a1eb93b08ff57e4221b5b91a5ad150d09b0c9163f3da63fae6d8c2c1a5205b8582a8672d98035ac3c084b6412ddcb4d09d2d4d0141c00000000000000000000000000000000000000000000000000000000000000"
  from: "0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266"
  override:
    "0x2c09e7ba5dcfee3fc993ba941e621608d397b488":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000007": "0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266"
  is: "0x"
  says: with the test key as signer the same call succeeds, crediting 10^24 units to a caller that pays nothing
  for:
  - what
  - justification
  - evidence-1
- id: close
  call: "0x2c09e7ba5dcfee3fc993ba941e621608d397b488"
  data: "0xc28251e300000000000000000000000000000000000000000000d3c21bcecceda10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004d00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041041a06b6da66299d41449f1a1eb93b08ff57e4221b5b91a5ad150d09b0c9163f3da63fae6d8c2c1a5205b8582a8672d98035ac3c084b6412ddcb4d09d2d4d0141c00000000000000000000000000000000000000000000000000000000000000"
  from: "0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266"
  override:
    "0x2c09e7ba5dcfee3fc993ba941e621608d397b488":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000007": "0x0000000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0x356a4418"
  says: with the signer set to the zero address the same call reverts, so setSigner(0) closes escrow
  for:
  - action
  - justification
  - evidence-2
  - what
- id: zero-refused
  source: "0x2c09e7ba5dcfee3fc993ba941e621608d397b488"
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 158
  - 159
  has: return (address(0), RecoverError.InvalidSignature);
  says: ECDSA.recover never returns the zero address, so no signature matches a zero signer
  for:
  - notes
  - action
  - justification
- id: copy-signer
  call: "0xe2bf6573f8ec691751b1e07b07df7231e585ca5b"
  fn: signer()(address)
  is: "0xdc696672a786947228bef1e1035f632b8cb39dbc"
  says: the other copy trusts the same signer
  for:
  - notes
- id: copy-public
  call: "0xe2bf6573f8ec691751b1e07b07df7231e585ca5b"
  fn: isPublicSale()(bool)
  is: true
  says: the other copy is a public sale
  for:
  - notes
- id: copy-sold
  call: "0xe2bf6573f8ec691751b1e07b07df7231e585ca5b"
  fn: soldAmount()(uint256)
  is: 0
  says: the other copy has sold nothing
  for:
  - notes
- id: withdraw
  source: "0x2c09e7ba5dcfee3fc993ba941e621608d397b488"
  file: contracts/LaunchpadSimpleSale.sol
  line: 74
  has: function withdrawAll(address _recipient) external onlyOwner {
  says: only the owner withdraws the payment token the sale holds
  for:
  - notes
- id: close-owner
  call: "0x2c09e7ba5dcfee3fc993ba941e621608d397b488"
  from: "0x09f3d7290f3a785a6b1fc18f6caf7b9a5767df4d"
  data: "0x6c19e7830000000000000000000000000000000000000000000000000000000000000000"
  is: "0x"
  says: the owner's setSigner to the zero address succeeds at the block
  for:
  - action
  - justification
  - evidence-2
- id: nonowner-setsigner
  call: "0x2c09e7ba5dcfee3fc993ba941e621608d397b488"
  data: "0x6c19e783000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266"
  from: "0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266"
  reverts_with: 'Ownable: caller is not the owner'
  says: setSigner from another account reverts
  for:
  - justification
  - action
- id: nonowner-withdraw
  call: "0x2c09e7ba5dcfee3fc993ba941e621608d397b488"
  data: "0xfa09e630000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266"
  from: "0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266"
  reverts_with: 'Ownable: caller is not the owner'
  says: withdrawAll from another account reverts
  for:
  - notes
- id: whitelist-anyone
  call: "0x2c09e7ba5dcfee3fc993ba941e621608d397b488"
  data: "0x9b19251a000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266"
  from: "0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266"
  is: "0x"
  says: any account can whitelist itself
  for:
  - notes
sources:
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-17
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: escrow (LaunchpadSimpleSale.sol:52-67) credits a signed amount at a signed price; forge-test passes with a test signer, public/cap 0 show it live, close and nonowner calls back the fix"
  claims: "f325c0ad7ccc53bb23c4c1b05008306b86e1a9e5e3fd7d4a41ace24dfa382fb2"
related: [launchpadsimplesale-2c09e7ba-rotate-signer-before-migrating]
---

## What happens

This sale records a buyer's allocation when escrow carries an ECDSA signature over the amount, price and nonce. A quantum attacker with the signer key could sign any amount at price 0 and record it for free. The sale holds 0.14 USDT, and only its owner can close escrow.

## Evidence

- [escrow](https://etherscan.io/address/0x2c09e7ba5dcfee3fc993ba941e621608d397b488#code) recovers the signer with ECDSA over the amount, price and nonce, and credits the caller that amount.
- The [sale](https://etherscan.io/address/0x2c09e7ba5dcfee3fc993ba941e621608d397b488) is public with no per-account cap at block 26,647,000, has sold 4 units, and holds 0.14 USDT; setting the signer to zero closes escrow.
- The [signer](https://etherscan.io/address/0xdc696672a786947228bef1e1035f632b8cb39dbc) has no code and the owner is [0x09f3…df4d](https://etherscan.io/address/0x09f3d7290f3a785a6b1fc18f6caf7b9a5767df4d).

## Reviewer notes

### Mechanism

escrow (contracts/LaunchpadSimpleSale.sol, line 46) checks the public/whitelist gate and the per-account cap, then hashes the caller's arguments (line 52), recovers the signer with ECDSA.recover over the eth-signed hash (line 53) and requires the recovered address to equal the stored signer with an unused hash (lines 54-55). It then computes total = _amount * _price (line 58), pulls that paymentToken amount from the caller (line 63) and credits buyerBalance[msg.sender] += _amount (line 67), increasing soldAmount. Because the caller chooses _amount and _price and the signer signs both, a forged signature lets the attacker set price 0 and any amount, paying nothing and crediting themselves an unlimited buyerBalance (maxSellAmountPerAccount is 0). getBuyerBalance (line 93) exposes the credited allocation. setSigner (line 42) lets the owner 0x09f3…df4d, and no other account, replace the signer; the zero address closes escrow, as ECDSA.recover refuses a zero recovery (ECDSA.sol 158-159) and the override call shows. setSalePrivate is not a guard: any account can call whitelist (line 14) for itself. At the block the signer 0xdc69…9dbc has no code and nonce 0; the sale is public, holds 0.14 USDT, and has sold 4 units.

### Checks

- Header facts: this address alone, at block 26,647,000; 2 addresses run this code. value.usd is 0 at the block; whose stays empty.
- ERC-1271: neither isValidSignature selector is in the code; escrow compares the ECDSA.recover result with the stored signer (line 54).
- Price: the contract pulls _amount * _price from the caller; a signed price of 0 passes at the block (forgery call).
- Forgery: with slot 7 overridden to a test key, escrow of 10^24 units at price 0 signed by that key succeeds; against the real signer it reverts with WrongSignature, as it does with the signer set to zero.
- Open: isPublicSale is true, maxSellAmountPerAccount is 0, and the forged escrow succeeds at the block.
- Impact: what a forged allocation takes depends on whoever honours getBuyerBalance. escrow pulls payments into the sale (line 63); withdrawAll from anyone but the owner reverts.
- Family: 2 addresses run this code; 0xe2bf6573 is the other copy, also public with the same signer and no sales.

### History

- 2026-12-17: filed from discover task #3241 at block 26,647,000.
- 2026-12-17: confirmed for #3272 by parithosh:01a25a43-beea; LOW kept, on the owner closing escrow by setting the signer to zero (step 2), not on rotating the key.
