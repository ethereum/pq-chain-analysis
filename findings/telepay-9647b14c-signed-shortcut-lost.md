---
id: telepay-9647b14c-signed-shortcut-lost
format: 2
title: TelePay owner's signed trading shortcut stops once its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The signed shortcut stops for an owner account with real code; the direct call does the same, so
  nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9647b14c71def559de3259dbfcf3eae82f59f1b6'
  name: TelePay
  code: verified
  code_url: https://etherscan.io/address/0x9647b14c71def559de3259dbfcf3eae82f59f1b6#code
  copies: 2
  family: aff9bf8ba83998f8682665060dcbf87e
  upgradeable: 'no'
  admin: '0xbbf2d509df8e365858cd683a15b8f9ad3608d8b5'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Call enableTrading directly if the owner account takes real code; the signed enableTradingWithPermit path
  then reverts.
evidence_level: source
checks:
- id: name
  call: '0x9647b14c71def559de3259dbfcf3eae82f59f1b6'
  fn: name()(string)
  is: TelePay
  says: the token's name is TelePay
  for:
  - what
- id: symbol
  call: '0x9647b14c71def559de3259dbfcf3eae82f59f1b6'
  fn: symbol()(string)
  is: PAY
  says: the token's symbol is PAY
  for:
  - what
- id: erc20
  source: '0x9647b14c71def559de3259dbfcf3eae82f59f1b6'
  file: TelePay.sol
  line: 527
  has: contract TelePay is ERC20, Ownable {
  says: TelePay is an ERC-20 token with an Ownable owner
  for:
  - what
- id: permit-body
  source: '0x9647b14c71def559de3259dbfcf3eae82f59f1b6'
  file: TelePay.sol
  lines:
  - 638
  - 670
  has: function enableTradingWithPermit(uint8 v, bytes32 r, bytes32 s) external {
  says: the signed entry point exists and any caller may submit a signature
  for:
  - evidence-1
  - what
- id: recover
  source: '0x9647b14c71def559de3259dbfcf3eae82f59f1b6'
  file: TelePay.sol
  line: 665
  has: address sender = ecrecover(digest, v, r, s);
  says: enableTradingWithPermit recovers the signer with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: require
  source: '0x9647b14c71def559de3259dbfcf3eae82f59f1b6'
  file: TelePay.sol
  line: 666
  has: require(sender == owner(), "Invalid signature");
  says: the recovered address must equal owner() or the call reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-flags
  source: '0x9647b14c71def559de3259dbfcf3eae82f59f1b6'
  file: TelePay.sol
  lines:
  - 668
  - 669
  has: tradingActive = true; swapEnabled = true;
  says: the signed path sets tradingActive and swapEnabled to true
  for:
  - evidence-2
- id: direct-enable
  source: '0x9647b14c71def559de3259dbfcf3eae82f59f1b6'
  file: TelePay.sol
  lines:
  - 633
  - 636
  has: function enableTrading() external onlyOwner { tradingActive = true; swapEnabled = true; }
  says: enableTrading sets the same two flags and only the owner can call it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0x9647b14c71def559de3259dbfcf3eae82f59f1b6'
  file: TelePay.sol
  lines:
  - 32
  - 35
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: the onlyOwner modifier requires the caller to be the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x9647b14c71def559de3259dbfcf3eae82f59f1b6'
  fn: owner()(address)
  is: '0xbbf2D509df8e365858Cd683a15b8F9AD3608d8b5'
  says: owner() at the block is 0xbbf2D509df8e365858Cd683a15b8F9AD3608d8b5
  for:
  - action
- id: owner-code
  code: '0xbbf2d509df8e365858cd683a15b8f9ad3608d8b5'
  is: empty
  says: the owner account has no code at the block
  for:
  - action
  - justification
  - what
- id: owner-nonce
  nonce: '0xbbf2d509df8e365858cd683a15b8f9ad3608d8b5'
  is: 13
  says: the owner account has sent transactions
  for:
  - action
- id: trading-active
  call: '0x9647b14c71def559de3259dbfcf3eae82f59f1b6'
  fn: tradingActive()(bool)
  is: true
  says: trading is already enabled at the block
  for:
  - justification
  - what
- id: swap-enabled
  call: '0x9647b14c71def559de3259dbfcf3eae82f59f1b6'
  fn: swapEnabled()(bool)
  is: true
  says: swap is already enabled at the block
  for:
  - justification
  - what
- id: no-1271
  bytecode: '0x9647b14c71def559de3259dbfcf3eae82f59f1b6'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x9647b14c71def559de3259dbfcf3eae82f59f1b6'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
  for:
  - what
- id: code-size
  code: '0x9647b14c71def559de3259dbfcf3eae82f59f1b6'
  is: contract
  bytes: 21960
  says: this address holds contract code of 21,960 bytes
  for:
  - notes
- id: proxy-slot
  storage: '0x9647b14c71def559de3259dbfcf3eae82f59f1b6'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0'
  says: the EIP-1967 implementation slot is empty, so this address is not a proxy
  for:
  - notes
- id: sel-permit
  selector: '0x9647b14c71def559de3259dbfcf3eae82f59f1b6'
  fn: enableTradingWithPermit(uint8,bytes32,bytes32)
  says: the runtime code has the signed enableTradingWithPermit function
  for:
  - evidence-1
- id: sel-direct
  selector: '0x9647b14c71def559de3259dbfcf3eae82f59f1b6'
  fn: enableTrading()
  says: the runtime code has the direct enableTrading function
  for:
  - evidence-2
- id: update-swap
  source: '0x9647b14c71def559de3259dbfcf3eae82f59f1b6'
  file: TelePay.sol
  lines:
  - 724
  - 726
  has: function updateSwapEnabled(bool enabled) external onlyOwner { swapEnabled = enabled; }
  says: the owner can set swapEnabled false or true directly with updateSwapEnabled
  for:
  - notes
- id: direct-works
  call: '0x9647b14c71def559de3259dbfcf3eae82f59f1b6'
  fn: enableTrading()()
  from: '0xbbf2d509df8e365858cd683a15b8f9ad3608d8b5'
  is: []
  says: enableTrading succeeds from the owner at the block
  for:
  - notes
- id: sig-invalid
  call: '0x9647b14c71def559de3259dbfcf3eae82f59f1b6'
  fn: enableTradingWithPermit(uint8,bytes32,bytes32)()
  args:
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Invalid signature
  says: a signature that does not recover to the owner reverts with Invalid signature
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 makes ecrecover return nothing for an account with real code, except an EIP-7702 delegation
  for:
  - justification
  - what
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9647b14c71def559de3259dbfcf3eae82f59f1b6'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
- id: held-self
  call: '0x9647b14c71def559de3259dbfcf3eae82f59f1b6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9647b14c71def559de3259dbfcf3eae82f59f1b6'
  is: '192319999999999999999999'
  says: the contract holds a balance of its own unpriced PAY token
  for:
  - notes
- id: supply
  call: '0x9647b14c71def559de3259dbfcf3eae82f59f1b6'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000'
  says: the token's total supply is 1,000,000 PAY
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
- who: r-9647b14c-1, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-129, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: TelePay 0x9647b14c: enableTradingWithPermit (TelePay.sol 638-670) builds an EIP-712 digest, recovers
    with ecrecover (665) and requires sender == owner() (666), then sets tradingActive and swapEnabled (668-669);
    enableTrading (633-636) sets the same flags under onlyOwner (32-35), so the owner can do the same act by direct
    call — the row moves from rotate-signer-before-migrating to signed-shortcut-lost (PQ-19, INFORMATIONAL). At
    the block owner() is 0xbbf2d509df8e365858cd683a15b8f9ad3608d8b5 (no code, nonce 13), tradingActive and swapEnabled
    are both true, totalSupply 1,000,000 PAY, 0 ETH. No ERC-1271 selector; ecrecover forwards all gas. Refuter agreed;
    card check accepted.'
- who: "reader-129"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds from the re-run checks at block 26,438,999: enableTradingWithPermit (TelePay.sol 638-670) recovers with ecrecover (665) and requires sender == owner() (666), setting tradingActive and swapEnabled (668-669); enableTrading (633-636) sets the same two flags under onlyOwner (32-35), so the owner keeps the same act by direct call; no ERC-1271 selector exists. owner() 0xbbf2d509... has no code (nonce 13), tradingActive and swapEnabled are true, and ecrecover forwards all gas. Pattern PQ-19 signed-shortcut-lost INFORMATIONAL fits (the old PQ-17 root issue was wrong); no other finding for this address."
  claims: "fcf5ffa29710a57c1700553786de91eb6d1e49de3bc65100beb7ba07a76389ab"
related: []
---

## What happens

TelePay is an ERC-20 token; its owner enables trading by direct call or by an ECDSA signature, and trading is already enabled at the block. Under EIP-8151 the signed path stops working once the owner account takes real code; the direct call still works, and an EIP-7702 delegation keeps working.

## Evidence

- [enableTradingWithPermit](https://etherscan.io/address/0x9647b14c71def559de3259dbfcf3eae82f59f1b6#code) recovers the signer with ecrecover and requires it to equal the owner.
- [enableTrading](https://etherscan.io/address/0x9647b14c71def559de3259dbfcf3eae82f59f1b6#code) sets the same two flags and requires the caller to be the owner.

## Reviewer notes

### Mechanism

enableTradingWithPermit (TelePay.sol lines 638-670) builds an EIP-712 digest and recovers the signer with ecrecover (line 665); require(sender == owner()) (line 666) rejects any other address, and lines 668-669 set tradingActive and swapEnabled to true. enableTrading (lines 633-636) sets the same two flags under onlyOwner (modifier lines 32-35), so the owner can do the same act by a direct call. At block 26,438,999 owner() returns 0xbbf2D509df8e365858Cd683a15b8F9AD3608d8b5, an account with no code and nonce 13, and tradingActive and swapEnabled are both true. Under EIP-8151 ecrecover returns nothing when the recovered address has real code (an EIP-7702 delegation still recovers), so enableTradingWithPermit reverts for an owner account with real code while enableTrading stays open to the owner. Since the holder can still do the same act by a direct call, this is a signed shortcut lost, not a signer that must be rotated.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: neither isValidSignature selector is in the runtime code and the source has no call to the owner account.
- Ruled out: another signed function: ecrecover appears once in the source, at line 665 in enableTradingWithPermit.
- Ruled out: an unused implementation or another copy: this address holds 21,960 bytes of contract code, the EIP-1967 implementation slot is empty, its own state answers owner(), tradingActive() and totalSupply(), and the verified source is the token contract itself; the card is about this address alone.
- Ruled out: the signed path closed for good: enableTradingWithPermit is in the runtime code and the owner is a live account with no code (nonce 13), so the signed path works today; tradingActive and swapEnabled are already true at the block, updateSwapEnabled can set swapEnabled false, and the owner can set it true again by direct call.
- Ruled out: a signer that must be rotated: the owner can still do the same act by calling enableTrading directly, so this is the signed-shortcut pattern, not a rotation.
- Ruled out: a gas limit fixed in the code: ecrecover is called directly at line 665 with no gas argument, so the call forwards all remaining gas.
- Ruled out: a signature another party already holds: the signature is checked and used in the same call.
- Ruled out: something failing at activation with nobody migrating: no replay exists in the dossier and the ecrecover call is plain, so the signed path works for an owner with no code.
- Ruled out: a live loss or locked funds: tradingActive and swapEnabled are already true at the block, and either path only sets these two flags; the contract holds no ETH and no priced tokens, only a balance of its own unpriced PAY token.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
