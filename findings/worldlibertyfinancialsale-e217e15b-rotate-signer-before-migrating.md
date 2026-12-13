---
id: worldlibertyfinancialsale-e217e15b-rotate-signer-before-migrating
format: 2
title: Sold-out WLFI sale refuses buys if its signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code; the owner can replace the key first. The sale is sold
  out.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe217e15b3c19cc0427f9492dc3bcfe8220afad10'
  name: WorldLibertyFinancialSale
  project: world-liberty-financial
  code: verified
  code_url: https://etherscan.io/address/0x4a142d62fb33e21a081863ae19ce3fc4ecf9c3ca#code
  proxy_of: '0x4a142d62fb33e21a081863ae19ce3fc4ecf9c3ca'
  copies: 1
  upgradeable: 'yes'
  admin: '0x45cd9217b44f4fe17aefba492bed7f78e5cf0e37'
value:
  usd: 10
  basis: held
activity: {}
impact: liveness
action: Replace the sale's signer with setSigner before moving that key's account to real code.
evidence_level: source
checks:
- id: buy-sig
  source: '0x4a142d62fb33e21a081863ae19ce3fc4ecf9c3ca'
  file: contracts/WorldLibertyFinancialSale.sol
  line: 218
  has: validateTypedSignature(purchase, signature);
  says: buy checks the signature before anything else it does
  for:
  - evidence-1
  - what
- id: recover
  source: '0x4a142d62fb33e21a081863ae19ce3fc4ecf9c3ca'
  file: contracts/WorldLibertyFinancialSale.sol
  line: 492
  has: address recoveredSigner = ECDSA.recover(digest, signature);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x4a142d62fb33e21a081863ae19ce3fc4ecf9c3ca'
  file: contracts/WorldLibertyFinancialSale.sol
  line: 495
  has: require(recoveredSigner == signer, "Invalid signature");
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x4a142d62fb33e21a081863ae19ce3fc4ecf9c3ca'
  file: contracts/WorldLibertyFinancialSale.sol
  lines:
  - 143
  - 145
  has: signer = _signer;
  says: setSigner, owner only, replaces the stored signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: soldout
  source: '0x4a142d62fb33e21a081863ae19ce3fc4ecf9c3ca'
  file: contracts/WorldLibertyFinancialSale.sol
  line: 303
  has: if (weightedPriceSum == 0 || totalWlfiAmount == 0) revert SOLD_OUT();
  says: buy reverts when no WLFI is left to sell
  for:
  - what
- id: cap-set
  source: '0x4a142d62fb33e21a081863ae19ce3fc4ecf9c3ca'
  file: contracts/WorldLibertyFinancialSale.sol
  line: 108
  has: tokensCap = _tokensCap;
  says: the cap is written in initialize
  for:
  - what
- id: name
  source: '0x4a142d62fb33e21a081863ae19ce3fc4ecf9c3ca'
  file: contracts/WorldLibertyFinancialSale.sol
  line: 13
  has: contract WorldLibertyFinancialSale is
  says: the verified source names World Liberty Financial
  for:
  - project
- id: no-1271
  bytecode: '0x4a142d62fb33e21a081863ae19ce3fc4ecf9c3ca'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x4a142d62fb33e21a081863ae19ce3fc4ecf9c3ca'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - notes
- id: signer
  call: '0xe217e15b3c19cc0427f9492dc3bcfe8220afad10'
  fn: signer()(address)
  is: '0x006dAD584e68225Dae2A45731224B3B48AC57184'
  says: the proxy's stored signer
  for:
  - what
- id: signer-code
  code: '0x006dad584e68225dae2a45731224b3b48ac57184'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: signer-nonce
  nonce: '0x006dad584e68225dae2a45731224b3b48ac57184'
  is: 0
  says: the signer has sent no transaction
  for:
  - notes
- id: paused
  call: '0xe217e15b3c19cc0427f9492dc3bcfe8220afad10'
  fn: paused()(bool)
  is: false
  says: the sale is not paused
  for:
  - notes
- id: owner
  call: '0xe217e15b3c19cc0427f9492dc3bcfe8220afad10'
  fn: owner()(address)
  is: '0x5be9a4959308A0D0c7bC0870E319314d8D957dBB'
  says: the owner that can call setSigner
  for:
  - action
  - evidence-2
  - what
- id: safe
  call: '0x5be9a4959308a0d0c7bc0870e319314d8d957dbb'
  fn: getThreshold()(uint256)
  is: '3'
  says: the owner is a Safe that needs 3 signatures
  for:
  - action
  - evidence-2
- id: safe-version
  call: '0x5be9a4959308a0d0c7bc0870e319314d8d957dbb'
  fn: VERSION()(string)
  is: 1.3.0
  says: the owner Safe is version 1.3.0
  for:
  - notes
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
  call: '0xe217e15b3c19cc0427f9492dc3bcfe8220afad10'
  fn: tokensCap()(uint256)
  is: '20000000000000000000000000000'
  says: the sale cap, 20,000,000,000 WLFI at 18 decimals
  for:
  - evidence-2
  - justification
  - what
- id: sold
  call: '0xe217e15b3c19cc0427f9492dc3bcfe8220afad10'
  fn: tokensSold()(uint256)
  is: '20000000000000000000000000000'
  says: everything up to the cap is sold
  for:
  - evidence-2
  - justification
  - what
- id: soldout-call
  call: '0xe217e15b3c19cc0427f9492dc3bcfe8220afad10'
  fn: getCurrentPrice()(uint256)
  reverts_with: '0x3e5a3da4'
  says: the proxy reports SOLD_OUT
  for:
  - what
- id: wlfi
  call: '0xe217e15b3c19cc0427f9492dc3bcfe8220afad10'
  fn: wlfiToken()(address)
  is: '0xdA5e1988097297dCdc1f90D4dFE7909e847CBeF6'
  says: the token the sale sells is the WLFI token
  for:
  - project
  - what
- id: wlfi-symbol
  call: '0xda5e1988097297dcdc1f90d4dfe7909e847cbef6'
  fn: symbol()(string)
  is: WLFI
  says: the token sold is WLFI
  for:
  - project
- id: wlfi-decimals
  call: '0xda5e1988097297dcdc1f90d4dfe7909e847cbef6'
  fn: decimals()(uint8)
  is: '18'
  says: WLFI has 18 decimals
  for:
  - notes
- id: admin-slot
  storage: '0xe217e15b3c19cc0427f9492dc3bcfe8220afad10'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x00000000000000000000000045cd9217b44f4fe17aefba492bed7f78e5cf0e37'
  says: the proxy's admin is the ProxyAdmin 0x45cd9217
  for:
  - evidence-2
- id: admin-owner
  call: '0x45cd9217b44f4fe17aefba492bed7f78e5cf0e37'
  fn: owner()(address)
  is: '0x5be9a4959308A0D0c7bC0870E319314d8D957dBB'
  says: the proxy's admin is owned by the same Safe
  for:
  - evidence-2
  - what
- id: upgrade
  selector: '0x45cd9217b44f4fe17aefba492bed7f78e5cf0e37'
  fn: upgradeAndCall(address,address,bytes)
  says: the admin can upgrade the proxy
  for:
  - evidence-2
  - what
- id: initialized
  storage: '0xe217e15b3c19cc0427f9492dc3bcfe8220afad10'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the proxy is initialized, so initialize, the one place that sets the cap, cannot run again
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe217e15b3c19cc0427f9492dc3bcfe8220afad10'
  is: '10023397'
  says: the proxy holds 10.023397 USDT
  for:
  - notes
- id: usdt-decimals
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: decimals()(uint256)
  is: '6'
  says: USDT has 6 decimals
  for:
  - notes
- id: rescue
  source: '0x4a142d62fb33e21a081863ae19ce3fc4ecf9c3ca'
  file: contracts/WorldLibertyFinancialSale.sol
  lines:
  - 156
  - 160
  has: function rescueTokens(
  says: the owner can move tokens out with rescueTokens
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-e217e15b, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-47, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Sale proxy in use: buy recovers ECDSA against the stored signer, which only the owner (3-of-5
    Safe, also ProxyAdmin owner) can change with setSigner. Sold out at the 20,000,000,000 WLFI cap, so the signed
    path is dormant until an upgrade. Migration notice, INFORMATIONAL PQ-17, candidate while whose the USDT held
    is stays open. Author and refuter agree; pre-filing check asked to drop one unchecked sentence, done.'
- who: "reader-47"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover/match (lines 492-495) and owner-only setSigner settle the check; cap equals sold, SOLD_OUT and initialized state it dormant until a Safe-owned upgrade (admin-owner, upgrade)."
  claims: "a63d2bf55e1b3c0bef931a09f3ab8c7f1861256916e8e20dcebad022a2db2c36"
related: []
---

## What happens

This proxy sells WLFI; buy needs an EIP-712 signature from a stored signer key, which the owner can replace. The sale is sold out, so buy reverts unless an upgrade reopens it. A signer that moves to real code stops counting until replaced; an EIP-7702 delegation keeps working.

## Evidence

- [buy](https://etherscan.io/address/0x4a142d62fb33e21a081863ae19ce3fc4ecf9c3ca#code) recovers the signature with ECDSA and requires the stored signer; setSigner lets the owner replace it.
- [The proxy](https://etherscan.io/address/0xe217e15b3c19cc0427f9492dc3bcfe8220afad10#code) has sold its whole cap; its owner, a 3-of-5 Safe, also owns the admin that can upgrade it.

## Reviewer notes

### Mechanism

buy (lines 204-320) builds Purchase(msg.sender, counter[msg.sender]) and calls validateTypedSignature (lines 475-496), which hashes it under the EIP-712 domain WLFISale version 1, recovers the signer with ECDSA.recover and requires it to equal the stored signer. setSigner (lines 143-145, onlyOwner) replaces that key. At block 26,438,999 the signer is 0x006dad58...7184, an account with no code that has sent no transaction (nonce 0); the owner is a Safe 1.3.0 with threshold 3 of 5 owners; the sale is not paused, but tokensSold equals tokensCap (20,000,000,000 WLFI, 18 decimals), so remainingWLFI is 0, totalWlfiAmount stays 0 and buy reverts with SOLD_OUT at line 303 (getCurrentPrice reverts with the same error). The implementation has no setter for tokensCap or tokensSold, and the cap is written only in initialize (line 108), which cannot run again; only an upgrade can reopen buying. The proxy's ProxyAdmin (0x45cd9217...) is owned by the same Safe and has upgradeAndCall. The proxy holds 10.023397 USDT (6 decimals), which the owner can move out with rescueTokens (lines 156-176).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: validateTypedSignature only calls ECDSA.recover (line 492), and the implementation bytecode holds neither isValidSignature selector.
- Ruled out: the path closed for good: the sale is sold out and no function changes the cap, but the live owner Safe can upgrade the proxy through its ProxyAdmin, so it is dormant, not closed.
- Ruled out: the pause as a further guard: paused() is false at the block; the owner can pause and unpause.
- Ruled out: a direct buy without a signature: buy always calls validateTypedSignature (line 218).
- Ruled out: a fixed gas amount: the recovery uses the Solidity ecrecover builtin through OpenZeppelin ECDSA, which forwards all gas.
- Ruled out: unused implementation code: this is the proxy itself, initialized with its own signer, owner and counters; the implementation 0x4a142d62 is not used alone.

### Questions

- Whose are the 10.023397 USDT the proxy holds? A sale sends its proceeds to the treasury in the same call, so these may be refund remainders or a mistaken transfer; only the transfer logs would tell.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
