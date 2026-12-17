---
id: launchpadsimplesale-2c09e7ba-escrow-signer
format: 2
title: Forged launchpad signature credits a free allocation to any wallet
status: candidate
severity: LOW
justification: A forged signature sets any amount at price 0, crediting a free allocation; the owner can replace the signer.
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
action: Replace the signer with setSigner, or verify escrow signatures with a post-quantum scheme.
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
sources:
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-17
  by: ai-assisted
  verdict: reported
reviews: []
related: [launchpadsimplesale-2c09e7ba-rotate-signer-before-migrating]
---

## What happens

LaunchpadSimpleSale records a buyer's allocation when escrow is called with an ECDSA signature over the amount, price and nonce. A quantum attacker who recovers the signer key could sign any amount at price 0 for their wallet, taking an allocation for free. The sale is public and holds 0.14 USDT.

## Evidence

- [escrow](https://etherscan.io/address/0x2c09e7ba5dcfee3fc993ba941e621608d397b488#code) recovers the signer with ECDSA over the amount, price and nonce, and credits the caller that amount.
- The [sale](https://etherscan.io/address/0x2c09e7ba5dcfee3fc993ba941e621608d397b488) is public with no per-account cap at block 26,647,000, has sold 4 units, and holds 0.14 USDT; the owner can replace the signer.
- The [signer](https://etherscan.io/address/0xdc696672a786947228bef1e1035f632b8cb39dbc) has no code and the owner is [0x09f3…df4d](https://etherscan.io/address/0x09f3d7290f3a785a6b1fc18f6caf7b9a5767df4d).

## Reviewer notes

### Mechanism

escrow (contracts/LaunchpadSimpleSale.sol, line 46) checks the public/whitelist gate and the per-account cap, then hashes the caller's arguments (line 52), recovers the signer with ECDSA.recover over the eth-signed hash (line 53) and requires the recovered address to equal the stored signer with an unused hash (lines 54-55). It then computes total = _amount * _price (line 58), pulls that paymentToken amount from the caller (line 63) and credits buyerBalance[msg.sender] += _amount (line 67), increasing soldAmount. Because the caller chooses _amount and _price and the signer signs both, a forged signature lets the attacker set price 0 and any amount, paying nothing and crediting themselves an unlimited buyerBalance (maxSellAmountPerAccount is 0). The contract does not pay tokens itself: getBuyerBalance (line 93) exposes the credited allocation for distribution outside this contract. setSigner (line 42) lets the owner 0x09f3…df4d replace the signer; setSalePrivate is not a guard because whitelist (line 14) is public. At the block the signer 0xdc69…9dbc has no code and nonce 0; the sale is public, holds 0.14 USDT, and has sold 4 units.

### Checks

- Header facts: this address alone, at block 26,647,000; 2 addresses run this code. value.usd is 0 because the sale holds no ETH or priced token worth a dollar at the block.
- Ruled out: an ERC-1271 or code-size path for a signer with code: neither selector is in the code, and escrow compares only the ECDSA.recover result with the stored signer.
- Ruled out: a check of the price outside the signature: the price is only a signed argument, and the contract pulls _amount * _price from the caller; a forged signer can choose 0.
- Ruled out: funds at stake in this contract: it holds 0.14 USDT; the value a forged signature grants is the buyerBalance allocation, read by getBuyerBalance.
- Ruled out: a closed sale: isPublicSale is true and the signer still signs for the public sale; the owner can replace the signer with setSigner.
- Family: 2 addresses run this code; 0xe2bf6573 is the other copy, also public with the same signer and no sales.

### History

- 2026-12-17: filed from discover task #3241 at block 26,647,000.
