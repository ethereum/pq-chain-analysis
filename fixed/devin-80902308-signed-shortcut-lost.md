---
id: devin-80902308-signed-shortcut-lost
format: 2
title: DEVIN owner's signed trading shortcut stops once its account takes real code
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
  address: '0x80902308fea1d980c815276e72f271035bd2b6fb'
  name: DEVIN
  code: verified
  code_url: https://etherscan.io/address/0x80902308fea1d980c815276e72f271035bd2b6fb#code
  copies: 1
  upgradeable: 'no'
  admin: '0x00ca1b1561ee4cf536eabb3c8c815cbe45044a06'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call enableTrading directly if the owner account takes real code; the signed enableTradingWithPermit path
  then reverts.
evidence_level: source
checks:
- id: symbol
  call: '0x80902308fea1d980c815276e72f271035bd2b6fb'
  fn: symbol()(string)
  is: DEVIN
  says: the token's symbol is DEVIN
  for:
  - what
- id: token-name
  call: '0x80902308fea1d980c815276e72f271035bd2b6fb'
  fn: name()(string)
  is: Cognition AI
  says: the token's name is Cognition AI
  for:
  - what
- id: recover
  source: '0x80902308fea1d980c815276e72f271035bd2b6fb'
  file: DEVIN.sol
  line: 675
  has: address sender = ecrecover(digest, v, r, s);
  says: enableTradingWithPermit recovers the signer with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: require
  source: '0x80902308fea1d980c815276e72f271035bd2b6fb'
  file: DEVIN.sol
  line: 676
  has: require(sender == owner(), "Invalid signature");
  says: the recovered address must equal owner() or the call reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-body
  source: '0x80902308fea1d980c815276e72f271035bd2b6fb'
  file: DEVIN.sol
  lines:
  - 648
  - 680
  has: function enableTradingWithPermit(uint8 v, bytes32 r, bytes32 s) external {
  says: the signed entry point exists and any caller may submit a signature
  for:
  - evidence-1
  - what
- id: permit-flags
  source: '0x80902308fea1d980c815276e72f271035bd2b6fb'
  file: DEVIN.sol
  lines:
  - 678
  - 679
  has: tradingActive = true; swapEnabled = true;
  says: the signed path sets the same two flags as enableTrading
  for:
  - notes
- id: direct-enable
  source: '0x80902308fea1d980c815276e72f271035bd2b6fb'
  file: DEVIN.sol
  lines:
  - 643
  - 646
  has: function enableTrading() external onlyOwner { tradingActive = true; swapEnabled = true; }
  says: enableTrading sets the same two flags and only the owner can call it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0x80902308fea1d980c815276e72f271035bd2b6fb'
  file: DEVIN.sol
  lines:
  - 32
  - 35
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: the onlyOwner modifier requires the caller to be the owner
  for:
  - evidence-2
  - what
- id: owner
  call: '0x80902308fea1d980c815276e72f271035bd2b6fb'
  fn: owner()(address)
  is: '0x00cA1b1561eE4cF536eAbB3C8c815cBe45044a06'
  says: owner() at the block is 0x00cA1b1561eE4cF536eAbB3C8c815cBe45044a06
  for:
  - notes
- id: owner-code
  code: '0x00ca1b1561ee4cf536eabb3c8c815cbe45044a06'
  is: empty
  says: the owner account has no code at the block
  for:
  - justification
  - what
- id: owner-nonce
  nonce: '0x00ca1b1561ee4cf536eabb3c8c815cbe45044a06'
  is: 9
  says: the owner account has sent transactions
  for:
  - notes
- id: trading-active
  call: '0x80902308fea1d980c815276e72f271035bd2b6fb'
  fn: tradingActive()(bool)
  is: true
  says: trading is already enabled at the block
  for:
  - what
- id: swap-enabled
  call: '0x80902308fea1d980c815276e72f271035bd2b6fb'
  fn: swapEnabled()(bool)
  is: true
  says: swap is already enabled at the block
  for:
  - what
- id: supply
  call: '0x80902308fea1d980c815276e72f271035bd2b6fb'
  fn: totalSupply()(uint256)
  is: '100000000000000000000000000'
  says: the token's 100,000,000 supply is at this address
  for:
  - notes
- id: no-1271
  bytecode: '0x80902308fea1d980c815276e72f271035bd2b6fb'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x80902308fea1d980c815276e72f271035bd2b6fb'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
  for:
  - notes
- id: code-size
  code: '0x80902308fea1d980c815276e72f271035bd2b6fb'
  is: contract
  bytes: 10744
  says: this address holds contract code of 10,744 bytes
  for:
  - notes
- id: proxy-slot
  storage: '0x80902308fea1d980c815276e72f271035bd2b6fb'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0'
  says: the EIP-1967 implementation slot is empty, so this address is not a proxy
  for:
  - notes
- id: sel-permit
  selector: '0x80902308fea1d980c815276e72f271035bd2b6fb'
  fn: enableTradingWithPermit(uint8,bytes32,bytes32)
  says: the runtime code has the signed enableTradingWithPermit function
  for:
  - evidence-1
  - what
- id: sel-direct
  selector: '0x80902308fea1d980c815276e72f271035bd2b6fb'
  fn: enableTrading()
  says: the runtime code has the direct enableTrading function
  for:
  - evidence-2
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
- who: r-80902308, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-129, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: DEVIN 0x80902308: enableTradingWithPermit checks an ECDSA signature against owner() (no ERC-1271
    path) while enableTrading() sets the same flags directly for the owner, so the author moved the row from rotate-signer-before-migrating
    (PQ-17) to signed-shortcut-lost (PQ-19). Trading is already enabled at the block, so the signed path is a live
    but currently unneeded shortcut; the owner is an EOA (no code, nonce 9). INFORMATIONAL migration notice; holds
    $0. Refuter agreed with no objection; no corrections.'
- who: "reader-129"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: enableTradingWithPermit recovers ECDSA directly against owner() with no ERC-1271 path, while enableTrading sets the same flags for the owner directly (PQ-19)."
  claims: "78954afd32d1a1ec8bc2e33706189d790d52bee887ede24b3173a378beb8639c"
related: []
---

## What happens

DEVIN is an ERC-20 token; its owner enables trading by direct call or by an ECDSA signature, and trading is already enabled at the block. Under EIP-8151 the signed path stops working once the owner account takes real code; the direct call still works, and an EIP-7702 delegation keeps working.

## Evidence

- [enableTradingWithPermit](https://etherscan.io/address/0x80902308fea1d980c815276e72f271035bd2b6fb#code) recovers the signer with ecrecover and requires it to equal the owner.
- [enableTrading](https://etherscan.io/address/0x80902308fea1d980c815276e72f271035bd2b6fb#code) sets the same two flags and requires the caller to be the owner.

## Reviewer notes

### Mechanism

enableTradingWithPermit (DEVIN.sol lines 648-680) builds an EIP-712 digest and recovers the signer with ecrecover (line 675); require(sender == owner()) (line 676) rejects any other address, and lines 678-679 set tradingActive and swapEnabled to true. enableTrading (lines 643-646) sets the same two flags under onlyOwner (modifier lines 32-35), so the owner can do the same act by a direct call. At block 26,438,999 owner() returns 0x00cA1b1561eE4cF536eAbB3C8c815cBe45044a06, an account with no code and nonce 9, and tradingActive and swapEnabled are both true. Under EIP-8151 ecrecover returns nothing when the recovered address has real code (an EIP-7702 delegation still recovers), so enableTradingWithPermit reverts for an owner account with real code while enableTrading stays open to the owner. Since the holder can still do the same act by a direct call, this is a signed shortcut lost, not a signer that must be rotated.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: neither isValidSignature selector is in the runtime code and the source has no call to the owner account.
- Ruled out: another signed function: ecrecover appears once in the source, at line 675 in enableTradingWithPermit.
- Ruled out: an unused implementation or a copy: this address holds 10,744 bytes of contract code, the EIP-1967 implementation slot is empty, and the token supply is at this address.
- Ruled out: the signed path closed: enableTradingWithPermit is in the runtime code and the owner is a live account with no code (nonce 9), so the signed path works today; trading is already active at the block.
- Ruled out: a signer that must be rotated: the owner can still do the same act by calling enableTrading directly, so this is the signed-shortcut pattern, not a rotation.
- Ruled out: a gas limit fixed in the code: ecrecover is called directly at line 675 with all gas forwarded, no stipend.
- Ruled out: a signature another party already holds: the signature is checked and used in the same call.
- Ruled out: something failing at activation with nobody migrating: no replay exists in the dossier and the ecrecover call is plain, so the signed path works for an owner with no code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
