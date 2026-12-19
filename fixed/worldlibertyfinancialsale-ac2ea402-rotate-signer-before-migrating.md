---
id: worldlibertyfinancialsale-ac2ea402-rotate-signer-before-migrating
format: 2
title: Sold-out WLFI sale refuses buys if its signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code; the owner can replace the key first. The sale is sold
  out.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xac2ea402314c50987478abafb2922dfbe3560c22'
  name: WorldLibertyFinancialSale
  project: world-liberty-financial
  code: verified
  code_url: https://etherscan.io/address/0x76ef8d8b7ab2d572932091c03b9ef11ba2c51a1e#code
  proxy_of: '0x76ef8d8b7ab2d572932091c03b9ef11ba2c51a1e'
  copies: 1
  upgradeable: 'yes'
  admin: '0x6940be4e523738c7b9eef2276afcdbbe682ff58e'
value:
  usd: 224
  basis: held
activity: {}
impact: liveness
action: Replace the sale's signer with setSigner before moving that key's account to real code.
evidence_level: source
checks:
- id: buy-sig
  source: '0x76ef8d8b7ab2d572932091c03b9ef11ba2c51a1e'
  file: contracts/WorldLibertyFinancialSale.sol
  line: 218
  has: validateTypedSignature(purchase, signature);
  says: buy checks the signature before anything else it does
  for:
  - evidence-1
  - what
- id: recover
  source: '0x76ef8d8b7ab2d572932091c03b9ef11ba2c51a1e'
  file: contracts/WorldLibertyFinancialSale.sol
  line: 492
  has: address recoveredSigner = ECDSA.recover(digest, signature);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x76ef8d8b7ab2d572932091c03b9ef11ba2c51a1e'
  file: contracts/WorldLibertyFinancialSale.sol
  line: 495
  has: require(recoveredSigner == signer, "Invalid signature");
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x76ef8d8b7ab2d572932091c03b9ef11ba2c51a1e'
  file: contracts/WorldLibertyFinancialSale.sol
  lines:
  - 143
  - 145
  has: function setSigner(address _signer) external onlyOwner { require(_signer != address(0), "Invalid signer address");
    signer = _signer;
  says: setSigner, owner only, replaces the stored signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: soldout
  source: '0x76ef8d8b7ab2d572932091c03b9ef11ba2c51a1e'
  file: contracts/WorldLibertyFinancialSale.sol
  line: 303
  has: if (weightedPriceSum == 0 || totalWlfiAmount == 0) revert SOLD_OUT();
  says: buy reverts when no WLFI is left to sell
  for:
  - what
- id: name
  source: '0x76ef8d8b7ab2d572932091c03b9ef11ba2c51a1e'
  file: contracts/WorldLibertyFinancialSale.sol
  line: 13
  has: contract WorldLibertyFinancialSale is
  says: the verified source names World Liberty Financial
  for:
  - project
- id: no-1271
  bytecode: '0x76ef8d8b7ab2d572932091c03b9ef11ba2c51a1e'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x76ef8d8b7ab2d572932091c03b9ef11ba2c51a1e'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - notes
- id: signer
  call: '0xac2ea402314c50987478abafb2922dfbe3560c22'
  fn: signer()(address)
  is: '0x006dAD584e68225Dae2A45731224B3B48AC57184'
  says: the proxy's stored signer
  for:
  - what
- id: signer-code
  code: '0x006dad584e68225dae2a45731224b3b48ac57184'
  is: empty
  says: the signer's account has no code today, so it signs here
  for:
  - what
- id: owner
  call: '0xac2ea402314c50987478abafb2922dfbe3560c22'
  fn: owner()(address)
  is: '0x5be9a4959308A0D0c7bC0870E319314d8D957dBB'
  says: the owner that can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: safe
  call: '0x5be9a4959308a0d0c7bc0870e319314d8d957dbb'
  fn: getThreshold()(uint256)
  is: '3'
  says: the owner is a Safe that needs 3 signatures
  for:
  - action
  - evidence-2
- id: safe-owners
  call: '0x5be9a4959308a0d0c7bc0870e319314d8d957dbb'
  fn: getOwners()(address[])
  is:
  - '0x0Cb30Cc659E9CFA2a4BEa140eB3577a51Aa2f661'
  - '0xc0670953bc75aaa28f93464bB6907154A035B576'
  - '0x2adACc76089B26b03189D999991134052458e515'
  - '0x2652067bc90dd89BB67ae6f08A723d58b05E543b'
  - '0x407F66Afb4f9876637AcCC3246099a2f9705c178'
  says: the Safe has 5 owners
  for:
  - evidence-2
- id: cap
  call: '0xac2ea402314c50987478abafb2922dfbe3560c22'
  fn: tokensCap()(uint256)
  is: '5000000000000000000000000000'
  says: the sale cap
  for:
  - evidence-2
  - justification
  - what
- id: sold
  call: '0xac2ea402314c50987478abafb2922dfbe3560c22'
  fn: tokensSold()(uint256)
  is: '5000000000000000000000000000'
  says: everything up to the cap is sold
  for:
  - evidence-2
  - justification
  - what
- id: soldout-call
  call: '0xac2ea402314c50987478abafb2922dfbe3560c22'
  fn: getCurrentPrice()(uint256)
  reverts_with: '0x3e5a3da4'
  says: the proxy reports SOLD_OUT
  for:
  - what
- id: wlfi
  call: '0xac2ea402314c50987478abafb2922dfbe3560c22'
  fn: wlfiToken()(address)
  is: '0xdA5e1988097297dCdc1f90D4dFE7909e847CBeF6'
  says: the token the sale sells is the WLFI token
  for:
  - project
  - what
- id: admin-owner
  call: '0x6940be4e523738c7b9eef2276afcdbbe682ff58e'
  fn: owner()(address)
  is: '0x5be9a4959308A0D0c7bC0870E319314d8D957dBB'
  says: the proxy's admin is owned by the same Safe
  for:
  - evidence-2
  - what
- id: upgrade
  selector: '0x6940be4e523738c7b9eef2276afcdbbe682ff58e'
  fn: upgradeAndCall(address,address,bytes)
  says: the admin can upgrade the proxy
  for:
  - evidence-2
  - what
- id: initialized
  storage: '0xac2ea402314c50987478abafb2922dfbe3560c22'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the proxy is initialized, so initialize, the one place that sets the cap, cannot run again
  for:
  - what
- id: cap-set
  source: '0x76ef8d8b7ab2d572932091c03b9ef11ba2c51a1e'
  file: contracts/WorldLibertyFinancialSale.sol
  line: 108
  has: tokensCap = _tokensCap;
  says: the cap is written in initialize
  for:
  - what
- id: wlfi-symbol
  call: '0xda5e1988097297dcdc1f90d4dfe7909e847cbef6'
  fn: symbol()(string)
  is: WLFI
  says: the token sold is WLFI
  for:
  - project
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
- who: r-ac2ea402, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-37, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: WorldLibertyFinancialSale proxy: buy accepts only an EIP-712 ECDSA signature from the stored
    signer, which the owner (a live 3-of-5 Safe) can replace with setSigner. The sale is sold out and reopens only
    through an upgrade by the same Safe, which the card states. INFORMATIONAL PQ-17; refuter agreed.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buy requires ECDSA.recover == stored signer (WorldLibertyFinancialSale.sol:492-495), setSigner is onlyOwner (143); no 1271; sold out but Safe can upgrade, so dormant, not closed"
  claims: "96a4c460fa5c30afb30ffc2e655800d4b94ce0feda02b2123fea2411431db994"
related: []
---

## What happens

This proxy sells WLFI; buy needs an EIP-712 signature from a stored signer key, which the owner can replace. The sale is sold out, so buy reverts unless an upgrade reopens it. A signer that moves to real code stops counting until replaced; an EIP-7702 delegation keeps working.

## Evidence

- [buy](https://etherscan.io/address/0x76ef8d8b7ab2d572932091c03b9ef11ba2c51a1e#code) recovers the signature with ECDSA and requires the stored signer; setSigner lets the owner replace it.
- [The proxy](https://etherscan.io/address/0xac2ea402314c50987478abafb2922dfbe3560c22#code) has sold its whole cap; its owner, a 3-of-5 Safe, also owns the admin that can upgrade it.

## Reviewer notes

### Mechanism

buy (lines 204-320) builds Purchase(msg.sender, counter[msg.sender]) and calls validateTypedSignature (lines 475-496), which hashes it under the EIP-712 domain WLFISale-2, recovers the signer with ECDSA.recover and requires it to equal the stored signer. setSigner (line 143, onlyOwner) replaces that key. At block 26,438,999 the signer is 0x006dad58...7184, an account with no code that has sent no transaction; the owner is a Safe 1.3.0 with threshold 3 of 5 owners; the sale is not paused, but tokensSold equals tokensCap, so remainingWLFI is 0, totalWlfiAmount stays 0 and buy reverts with SOLD_OUT at line 303 (getCurrentPrice reverts with the same error). The implementation has no setter for tokensCap or tokensSold; only an upgrade can reopen buying. The proxy's ProxyAdmin (0x6940be4e...) is owned by the same Safe and has upgradeAndCall.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: validateTypedSignature only calls ECDSA.recover (line 492), and the implementation bytecode holds neither isValidSignature selector.
- Ruled out: the path closed for good: the sale is sold out and no function changes the cap, but the live owner Safe can upgrade the proxy through its ProxyAdmin, so it is dormant, not closed.
- Ruled out: a direct buy without a signature: buy always calls validateTypedSignature (line 218).
- Ruled out: a fixed gas amount: the recovery uses the Solidity ecrecover builtin through OpenZeppelin ECDSA, which forwards all gas.
- Ruled out: unused implementation code: this is the proxy itself, initialized with its own signer, owner and counters.
- Ruled out: reopening by initialize: the cap is written only in initialize (line 108), and the proxy's initializer slot holds version 1.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
