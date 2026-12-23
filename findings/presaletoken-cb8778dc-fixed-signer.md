---
id: presaletoken-cb8778dc-fixed-signer
format: 2
title: Promo bonus purchases stop if the fixed system key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the fixed system key takes real code; buyers lose the promo bonus and cannot make
  it vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcb8778dcb646d861adc1c6dd06e6d60a680511a6'
  name: PreSaleToken
  code: verified
  code_url: https://etherscan.io/address/0xcb8778dcb646d861adc1c6dd06e6d60a680511a6#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new sale contract with a new system key before the signer's account takes real code; no function
  replaces it.
evidence_level: source
checks:
- id: recover
  source: '0xcb8778dcb646d861adc1c6dd06e6d60a680511a6'
  file: PreSaleToken.sol
  line: 421
  has: return ecrecover(prefixedHash, v, r, s);
  says: recover hashes the signed-message prefix and calls ecrecover alone
  for:
  - evidence-1
  - justification
  - what
- id: promo-hash
  source: '0xcb8778dcb646d861adc1c6dd06e6d60a680511a6'
  file: PreSaleToken.sol
  line: 498
  has: getPromoBonusHashing(msg.sender, _bonus, nonces[msg.sender])
  says: the promo digest binds the caller, the bonus and the caller's nonce
  for:
  - evidence-1
  - what
- id: buy-check
  source: '0xcb8778dcb646d861adc1c6dd06e6d60a680511a6'
  file: PreSaleToken.sol
  line: 501
  has: require(recover(hashedTx, _sig) == systemAddress);
  says: buyDkl accepts only a signature that recovers to systemAddress
  for:
  - evidence-1
  - justification
  - what
- id: buy-src
  source: '0xcb8778dcb646d861adc1c6dd06e6d60a680511a6'
  file: PreSaleToken.sol
  lines:
  - 491
  - 526
  has: function buyDkl(uint16 _bonus, bytes _sig) external payable {
  says: buyDkl is the promo purchase function and only compares the recovered address
  for:
  - evidence-1
  - justification
  - what
- id: slot15-read
  bytecode: '0xcb8778dcb646d861adc1c6dd06e6d60a680511a6'
  has: 5b600f54604080516020601f
  says: the buyDkl body reads storage slot 15, where systemAddress is stored
  for:
  - evidence-1
  - what
- id: buy-works
  call: '0xcb8778dcb646d861adc1c6dd06e6d60a680511a6'
  fn: buyDkl(uint16,bytes)()
  args:
  - 1000
  - '0xa9f7b934175f4b05d6be3047ac66f8d96362b5d4cdda909e07bdf40ba4ad84de62140ab3a077b367634fe23674bab73606065a164cf0fdc889abb383765851491b'
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  override:
    '0xcb8778dcb646d861adc1c6dd06e6d60a680511a6':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000c': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x0000000000000000000000000000000000000000000000000000000000000009': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x000000000000000000000000000000000000000000000000000000000000000f': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: 0x
  says: with slot 15 set to a test key and the sale open, buyDkl accepts that key's signature
  for:
  - evidence-1
  - what
- id: ctor
  source: '0xcb8778dcb646d861adc1c6dd06e6d60a680511a6'
  file: PreSaleToken.sol
  line: 387
  has: systemAddress = _systemAddress;
  says: the constructor sets systemAddress at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: system
  call: '0xcb8778dcb646d861adc1c6dd06e6d60a680511a6'
  fn: systemAddress()(address)
  is: '0x315fb673a6fa8720cf0341795faad602061d1267'
  says: the system key stored at the block
  for:
  - action
  - evidence-2
  - what
- id: system-code
  code: '0x315fb673a6fa8720cf0341795faad602061d1267'
  is: empty
  says: the system key's account has no code at the block
  for:
  - action
  - evidence-2
- id: system-nonce
  nonce: '0x315fb673a6fa8720cf0341795faad602061d1267'
  is: 998
  says: the system key has sent transactions
  for:
  - action
- id: no-setter
  selector: '0xcb8778dcb646d861adc1c6dd06e6d60a680511a6'
  fn: setSystemAddress(address)
  absent: true
  says: no setSystemAddress selector is in the runtime code
  for:
  - action
  - evidence-2
  - justification
- id: no-store
  bytecode: '0xcb8778dcb646d861adc1c6dd06e6d60a680511a6'
  has: 600f55
  absent: true
  says: the runtime code has no PUSH1 0x0f;SSTORE sequence for slot 15
  for:
  - action
  - evidence-2
  - justification
- id: preend-src
  source: '0xcb8778dcb646d861adc1c6dd06e6d60a680511a6'
  file: PreSaleToken.sol
  line: 493
  has: require(!preSaleEnd);
  says: buyDkl reverts while the sale is ended
  for:
  - evidence-3
  - what
- id: sale-ended
  call: '0xcb8778dcb646d861adc1c6dd06e6d60a680511a6'
  fn: preSaleEnd()(bool)
  is: true
  says: the sale is ended at the block
  for:
  - evidence-3
  - what
- id: reopen-src
  source: '0xcb8778dcb646d861adc1c6dd06e6d60a680511a6'
  file: PreSaleToken.sol
  lines:
  - 443
  - 445
  has: function setPreSaleEnd(bool _end) external onlyCLevel
  says: setPreSaleEnd flips the sale flag and only a C-level key may call it
  for:
  - evidence-3
  - what
- id: onlyclevel
  source: '0xcb8778dcb646d861adc1c6dd06e6d60a680511a6'
  file: PreSaleToken.sol
  lines:
  - 172
  - 179
  has: msg.sender == cooAddress ||
  says: the C-level check accepts cooAddress, ceoAddress or cfoAddress
  for:
  - evidence-3
  - what
- id: ceo
  call: '0xcb8778dcb646d861adc1c6dd06e6d60a680511a6'
  fn: ceoAddress()(address)
  is: '0x7aeaf9c8a62caf79c60b0eeb1e57eaefc140a5ca'
  says: the CEO address at the block
  for:
  - evidence-3
  - what
- id: cfo
  call: '0xcb8778dcb646d861adc1c6dd06e6d60a680511a6'
  fn: cfoAddress()(address)
  is: '0x5425a1ca8b650ccfe0620fd10fe6e3dc46f0211d'
  says: the CFO address at the block
  for:
  - evidence-3
  - what
- id: coo
  call: '0xcb8778dcb646d861adc1c6dd06e6d60a680511a6'
  fn: cooAddress()(address)
  is: '0xd75c77816c83537a6bb97819398fc2694e2e1478'
  says: the COO address at the block
  for:
  - evidence-3
  - what
- id: ceo-code
  code: '0x7aeaf9c8a62caf79c60b0eeb1e57eaefc140a5ca'
  is: empty
  says: the CEO account has no code at the block
  for:
  - evidence-3
  - what
- id: cfo-code
  code: '0x5425a1ca8b650ccfe0620fd10fe6e3dc46f0211d'
  is: empty
  says: the CFO account has no code at the block
  for:
  - evidence-3
  - what
- id: coo-code
  code: '0xd75c77816c83537a6bb97819398fc2694e2e1478'
  is: empty
  says: the COO account has no code at the block
  for:
  - evidence-3
  - what
- id: ceo-nonce
  nonce: '0x7aeaf9c8a62caf79c60b0eeb1e57eaefc140a5ca'
  is: 296
  says: the CEO key has sent transactions
  for:
  - evidence-3
  - what
- id: cfo-nonce
  nonce: '0x5425a1ca8b650ccfe0620fd10fe6e3dc46f0211d'
  is: 1
  says: the CFO key has sent transactions
  for:
  - evidence-3
  - what
- id: coo-nonce
  nonce: '0xd75c77816c83537a6bb97819398fc2694e2e1478'
  is: 70
  says: the COO key has sent transactions
  for:
  - evidence-3
  - what
- id: reopen-ceo
  call: '0xcb8778dcb646d861adc1c6dd06e6d60a680511a6'
  fn: setPreSaleEnd(bool)()
  args:
  - false
  from: '0x7aeaf9c8a62caf79c60b0eeb1e57eaefc140a5ca'
  is: 0x
  says: the CEO key can call setPreSaleEnd(false) at the block, reopening the sale
  for:
  - evidence-3
  - what
- id: reopen-cfo
  call: '0xcb8778dcb646d861adc1c6dd06e6d60a680511a6'
  fn: setPreSaleEnd(bool)()
  args:
  - false
  from: '0x5425a1ca8b650ccfe0620fd10fe6e3dc46f0211d'
  is: 0x
  says: the CFO key can call setPreSaleEnd(false) at the block, reopening the sale
  for:
  - evidence-3
  - what
- id: reopen-coo
  call: '0xcb8778dcb646d861adc1c6dd06e6d60a680511a6'
  fn: setPreSaleEnd(bool)()
  args:
  - false
  from: '0xd75c77816c83537a6bb97819398fc2694e2e1478'
  is: 0x
  says: the COO key can call setPreSaleEnd(false) at the block, reopening the sale
  for:
  - evidence-3
  - what
- id: fallback
  source: '0xcb8778dcb646d861adc1c6dd06e6d60a680511a6'
  file: PreSaleToken.sol
  lines:
  - 459
  - 483
  has: function() external payable {
  says: the payable fallback buys with no signature
  for:
  - what
- id: fallback-bonus
  source: '0xcb8778dcb646d861adc1c6dd06e6d60a680511a6'
  file: PreSaleToken.sol
  line: 475
  has: amount.add(amount.mul(bonus).div(10000))
  says: the fallback adds the stored bonus to the purchase
  for:
  - what
- id: bonus-default
  source: '0xcb8778dcb646d861adc1c6dd06e6d60a680511a6'
  file: PreSaleToken.sol
  line: 346
  has: uint16 public bonus = 880;
  says: the stored fallback bonus is 880 of 10,000, 8.8%
  for:
  - what
- id: no-1271
  selector: '0xcb8778dcb646d861adc1c6dd06e6d60a680511a6'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 isValidSignature(bytes32,bytes) selector
  for:
  - notes
- id: no-1271-legacy
  selector: '0xcb8778dcb646d861adc1c6dd06e6d60a680511a6'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the contract has no legacy isValidSignature(bytes,bytes) selector
  for:
  - notes
- id: no-upgrade
  selector: '0xcb8778dcb646d861adc1c6dd06e6d60a680511a6'
  fn: upgradeTo(address)
  absent: true
  says: the contract has no upgradeTo selector
  for:
  - notes
- id: impl-slot
  storage: '0xcb8778dcb646d861adc1c6dd06e6d60a680511a6'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is zero at the block
  for:
  - notes
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcb8778dcb646d861adc1c6dd06e6d60a680511a6'
  is: '0'
  says: the contract holds 0 ETH at the block
  for:
  - notes
- id: token-zero
  call: '0xcb8778dcb646d861adc1c6dd06e6d60a680511a6'
  fn: token()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the token address is the zero address at the block
  for:
  - notes
- id: valid-token
  source: '0xcb8778dcb646d861adc1c6dd06e6d60a680511a6'
  file: PreSaleToken.sol
  lines:
  - 391
  - 394
  has: require(token != address(0));
  says: sendDekla and withdrawDekla revert while the token address is zero
  for:
  - notes
- id: set-token
  source: '0xcb8778dcb646d861adc1c6dd06e6d60a680511a6'
  file: PreSaleToken.sol
  lines:
  - 433
  - 438
  has: function setTokenAddress(address _token, bytes _sig) external onlyCLevel
  says: a C-level key with another C-level signature can set the token
  for:
  - notes
- id: signed-clevel
  source: '0xcb8778dcb646d861adc1c6dd06e6d60a680511a6'
  file: PreSaleToken.sol
  lines:
  - 210
  - 227
  has: signer == cooAddress ||
  says: the C-level paths compare the recovered signer with ceoAddress, cfoAddress or cooAddress
  for:
  - notes
- id: set-ceo
  source: '0xcb8778dcb646d861adc1c6dd06e6d60a680511a6'
  file: PreSaleToken.sol
  lines:
  - 242
  - 258
  has: ceoAddress = _newCEO;
  says: setCEO replaces the CEO key with another C-level key's signature
  for:
  - notes
- id: sold-token
  call: '0xcb8778dcb646d861adc1c6dd06e6d60a680511a6'
  fn: soldToken()(uint256)
  is: '120358000000000000000000'
  says: the sale recorded soldToken 120358000000000000000000 raw units at the block
  for:
  - notes
- id: price
  call: '0xcb8778dcb646d861adc1c6dd06e6d60a680511a6'
  fn: deklaTokenPrice()(uint256)
  is: '23731064495870'
  says: the price was changed from its initial value at the block
  for:
  - notes
- id: total-token
  call: '0xcb8778dcb646d861adc1c6dd06e6d60a680511a6'
  fn: totalToken()(uint256)
  is: '60000000000000000000000000'
  says: the sale total is 60000000000000000000000000 raw units
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 rejects real code at a recovered account unless its own code vouches; a 7702 delegation
    is accepted
  for:
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cb8778dc, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-200, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PresaleToken 0xcb8778dc: buyDkl hashes msg.sender with the bonus and nonce, recovers with ecrecover
    and requires the fixed systemAddress set only in the constructor (no setter, no upgrade). The sale is dormant
    at the block (preSaleEnd true, buyDkl reverts) but the live ceo, cfo and coo EOAs can call setPreSaleEnd(false)
    to reopen it; the fallback buys without a signature. Migration notice (PQ-17, INFORMATIONAL, impact liveness,
    unfixed third-party): if the system key''s account takes real code, buyers who submit its promo vouchers lose
    the bonus while the signer loses nothing; the signed hash names msg.sender so the signer cannot send the buyer''s
    voucher. Fix: keep the system account free of real code, or redeploy with a replaceable signer, before it takes
    real code. Author and refuter agree; no correction.'
- who: "reader-200"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checks pass: buyDkl recovers ecrecover over msg.sender, bonus and nonce to the constructor-fixed system key, sale ended but C-level can reopen; buyers lose, third-party"
  claims: "afddd419207ebfee8f20d7820bc4677a7f8568a175ed0eb7862ef5c980d7112d"
related: []
---

## What happens

buyDkl gives a promo bonus for a systemAddress signature, a key fixed at deployment. Real code at that account makes its signature recover nothing, so buyDkl reverts; a 7702 delegation works. The sale is ended; ceo, cfo or coo can reopen it. Buyers lose the bonus; the fallback needs no signature.

## Evidence

- [buyDkl](https://etherscan.io/address/0xcb8778dcb646d861adc1c6dd06e6d60a680511a6#code) hashes the caller, bonus and nonce, recovers the signer with ecrecover and requires systemAddress.
- The [system key](https://etherscan.io/address/0x315fb673a6fa8720cf0341795faad602061d1267) has no code at the block; the constructor sets it and no function writes it.
- The [sale](https://etherscan.io/address/0xcb8778dcb646d861adc1c6dd06e6d60a680511a6#code) is ended at the block; the ceo, cfo and coo accounts can call setPreSaleEnd.

## Reviewer notes

### Mechanism

buyDkl (lines 491-526) hashes keccak256(bytes4(0x486A0F2F), msg.sender, _bonus, nonces[msg.sender]) (line 498), prefixes it with '\x19Ethereum Signed Message:\n32' and recovers with ecrecover alone (lines 401-422), requiring the result to equal systemAddress (line 501). systemAddress is written only in the constructor (line 387) in slot 15; buyDkl reads slot 15 and the runtime has no SSTORE to it. buyDkl credits deklaTokenOf[msg.sender] with the purchase plus _bonus (5% to 15%, lines 496, 516-522); the payable fallback (lines 459-483) adds the stored bonus 880 (8.8%, line 346) with no signature. At block 26,438,999 preSaleEnd is true, so buyDkl reverts at line 493; setPreSaleEnd (lines 443-445) is onlyCLevel (lines 172-179), callable by ceoAddress, cfoAddress or cooAddress, EOAs with nonces 296, 1 and 70. With real code at systemAddress, ecrecover returns empty output and line 501 fails; a 7702 delegation still recovers. The buyer sends the call and the contract only compares the recovered address, so the buyer cannot make the signer's account vouch; the signer loses nothing.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: neither isValidSignature selector is in the runtime code; line 501 compares the recovered address directly with systemAddress.
- Ruled out: Fixed gas: recover forwards all remaining gas to ecrecover (line 421).
- Ruled out: Direct path: the payable fallback (lines 459-483) buys without a signature but adds only the stored bonus 880 (8.8%).
- Ruled out: Path state: preSaleEnd is true at the block, so buyDkl reverts (line 493); ceoAddress, cfoAddress and cooAddress are EOAs with nonces 296, 1 and 70, and setPreSaleEnd(false) from each succeeds. The path is dormant, not closed.
- Ruled out: Replacing the key: systemAddress is written only in the constructor (line 387); no setter selector exists, the runtime has no SSTORE to slot 15, the EIP-1967 implementation slot is zero and there is no upgradeTo selector.
- Ruled out: C-level paths: signedCLevel (lines 210-227) compares the signer with ceoAddress, cfoAddress or cooAddress, which setCEO/setCFO/setCOO can replace with another C-level signature; a rotation issue of its own.
- Ruled out: Use: soldToken is 120,358 DKL and deklaTokenPrice is 23,731,064,495,870 wei, not the initializer 22,590,000,000,000, so the sale ran. The contract holds 0 ETH; token() is the zero address, so sendDekla reverts at validToken (lines 391-394).
- Ruled out: Amended EIP-8151: recover forwards all gas, so the warm price changes nothing; a vouch needs the signer's own code to run first, which the buyer cannot make it do. The signer loses nothing; the buyers lose the promo bonus (third-party).
- Ruled out: Other copies: the dossier lists none; this address alone runs the code.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
