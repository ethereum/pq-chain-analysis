---
id: jasmyhyperdrop-36bad367-rotate-signer-before-migrating
format: 2
title: 'JasmyHyperDrop: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The drop holds no JASMY, so no claim pays. If it is refilled, a signer with real code breaks claims; replace it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x36bad3674ec10b445cfae90be445d15cffd47f36'
  name: JasmyHyperDrop
  code: verified
  code_url: https://etherscan.io/address/0x36bad3674ec10b445cfae90be445d15cffd47f36#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignOwner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x36bad3674ec10b445cfae90be445d15cffd47f36'
  file: browser/JasmyHyperDrop.sol
  line: 222
  has: address messageSigner = recover(messageHash, _sig);
  says: verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x36bad3674ec10b445cfae90be445d15cffd47f36'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x36bad3674ec10b445cfae90be445d15cffd47f36'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x36bad3674ec10b445cfae90be445d15cffd47f36'
  file: browser/JasmyHyperDrop.sol
  line: 224
  has: require(messageSigner == signOwner, "ERR_VERIFICATION_FAILED");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x36bad3674ec10b445cfae90be445d15cffd47f36'
  file: browser/JasmyHyperDrop.sol
  line: 117
  has: function setSignOwner
  says: setSignOwner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x36bad3674ec10b445cfae90be445d15cffd47f36'
  fn: getSignOwner()(address)
  is: '0xd36a371e7cc2f486067ae367f2d040e0891aede5'
  says: The signer it keeps in storage is 0xd36a371e7cc2f486067ae367f2d040e0891aede5 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xd36a371e7cc2f486067ae367f2d040e0891aede5'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: payout-default
  source: '0x36bad3674ec10b445cfae90be445d15cffd47f36'
  file: browser/JasmyHyperDrop.sol
  line: 180
  has: token.transfer(msg.sender, defaultTokensAmount);
  says: The three-argument claimTokens pays the default amount from the contract's own JASMY
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: payout-count
  source: '0x36bad3674ec10b445cfae90be445d15cffd47f36'
  file: browser/JasmyHyperDrop.sol
  line: 193
  has: token.transfer(msg.sender, _tokensCount);
  says: The four-argument claimTokens pays the signed count from the contract's own JASMY
  for:
  - what
  - evidence-1
  - notes
- id: token
  call: '0x36bad3674ec10b445cfae90be445d15cffd47f36'
  fn: getTokenAddress()(address)
  is: '0x7420b4b9a0110cdc71fb720908340c03f9bc03ec'
  says: The drop pays in this token
  for:
  - what
  - evidence-3
  - notes
- id: balance-zero
  call: '0x7420b4b9a0110cdc71fb720908340c03f9bc03ec'
  fn: balanceOf(address)(uint256)
  args:
  - '0x36bad3674ec10b445cfae90be445d15cffd47f36'
  is: '0'
  says: The drop holds no JASMY at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: transfer-reverts
  call: '0x7420b4b9a0110cdc71fb720908340c03f9bc03ec'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - '1'
  from: '0x36bad3674ec10b445cfae90be445d15cffd47f36'
  reverts_with: 'ERC20: transfer amount exceeds balance'
  says: A transfer of any positive amount from the drop reverts, so no claim that pays can complete
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: default-amount
  call: '0x36bad3674ec10b445cfae90be445d15cffd47f36'
  fn: getDefaultTokensAmount()(uint256)
  is: '20000000000000000000'
  says: The default claim is 20 JASMY
  for:
  - notes
- id: admin
  call: '0x36bad3674ec10b445cfae90be445d15cffd47f36'
  fn: getAdmin()(address)
  is: '0x9fd5f9ff137ce8609dcead95448b214f53852352'
  says: The admin can change the signer and withdraw or set amounts
  for:
  - evidence-2
  - evidence-3
  - notes
- id: admin-code
  code: '0x9fd5f9ff137ce8609dcead95448b214f53852352'
  is: empty
  says: The admin has no code
  for:
  - evidence-3
  - notes
- id: admin-nonce
  nonce: '0x9fd5f9ff137ce8609dcead95448b214f53852352'
  min: 1
  says: The admin's transaction count at the block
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
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verify (lines 222-224) ecrecovers and requires the stored signOwner, no 1271 selector; setSignOwner (line 117) rotates it; the signer 0xd36a\u2026ede5 has no code at the block."
  claims: "eda63c83652e2f8803a9eabea4626be1ee73057054fa4e6bea379d3c5eec1853"
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claims pay from the drop's JASMY balance, which is 0 (transfer reverts); anyone can refill it; setSignOwner replaces the signer; no 1271"
  claims: "bf36867fe0562c039b06f3e0e98bc776bfe385e0ae20917ba0db9c19b88c59d8"
related: []
---

## What happens

JasmyHyperDrop's claims are dormant: the contract holds no JASMY, so any paying claim reverts. Anyone, the admin included, can send it JASMY; then claims need the stored signer's ECDSA signature, and fail if that signer takes real code. EIP-7702 delegations still work. setSignOwner replaces it.

## Evidence

- [claimTokens](https://etherscan.io/address/0x36bad3674ec10b445cfae90be445d15cffd47f36#code) checks an ECDSA signature against the stored signer, then pays JASMY from the contract's own balance.
- [setSignOwner](https://etherscan.io/address/0x36bad3674ec10b445cfae90be445d15cffd47f36#code) changes the signer; only the admin can call it. Any JASMY sent to the contract refills it.
- The drop holds 0 [JASMY](https://etherscan.io/address/0x7420b4b9a0110cdc71fb720908340c03f9bc03ec); the admin is [0x9fd5…2352](https://etherscan.io/address/0x9fd5f9ff137ce8609dcead95448b214f53852352), an account without code.

## Reviewer notes

### Mechanism

verify (browser/JasmyHyperDrop.sol, line 219) recovers a signer on line 222 and tests it on line 224 against the signer it keeps in storage (getSignOwner() returns 0xd36a371e7cc2f486067ae367f2d040e0891aede5). Neither isValidSignature selector is in the code, so that account is never asked. setSignOwner (browser/JasmyHyperDrop.sol, line 117) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: the drop holds 0 JASMY and both claimTokens pay from that balance (lines 180, 193); a JASMY transfer from it reverts. Anyone can refill it by sending JASMY, and the admin, an account without code that has sent transactions, can still act; the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the empty JASMY balance and the refill that reopens it; migration notice and rating stand.
