---
id: mbhiconics-dc25e235-rotate-signer-before-migrating
format: 2
title: 'MBHIconics: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The sale is paused and sold out. If the owner reopens it, a signer with real code breaks mints until replaced.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdc25e2358ee5481a7a52479ef16e8ee5323e67b2'
  name: MBHIconics
  code: verified
  code_url: https://etherscan.io/address/0xdc25e2358ee5481a7a52479ef16e8ee5323e67b2#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbdf42edaa9c52946a1d045994c6ddc54805c3716'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Replace the signer with updateSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xdc25e2358ee5481a7a52479ef16e8ee5323e67b2'
  file: contracts/MBHIconics.sol
  line: 120
  has: address signerOwner = signatureWallet(wallet,_tokenAmount,_timestamp,_signature);
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xdc25e2358ee5481a7a52479ef16e8ee5323e67b2'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xdc25e2358ee5481a7a52479ef16e8ee5323e67b2'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xdc25e2358ee5481a7a52479ef16e8ee5323e67b2'
  file: contracts/MBHIconics.sol
  line: 121
  has: 'require(signerOwner == signerAddress, "MBHIconics: Not authorized to mint");'
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xdc25e2358ee5481a7a52479ef16e8ee5323e67b2'
  file: contracts/MBHIconics.sol
  line: 237
  has: function updateSignerAddress
  says: updateSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x26260112a8506c11f88ca59a1aae44c626c51f08'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: pause-condition
  source: '0xdc25e2358ee5481a7a52479ef16e8ee5323e67b2'
  file: contracts/MBHIconics.sol
  line: 72
  has: 'require(!PAUSE, "MBHIconics: Sales not open");'
  says: 'mint runs only while the sale is not paused'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: cap-condition
  source: '0xdc25e2358ee5481a7a52479ef16e8ee5323e67b2'
  file: contracts/MBHIconics.sol
  line: 115
  has: 'require(total + _tokenAmount <= MAX_ELEMENTS, "MBHIconics: Max limit");'
  says: 'mint also needs the minted count plus the amount within MAX_ELEMENTS'
  for:
  - what
  - evidence-1
  - notes
- id: mint-reverts
  call: '0xdc25e2358ee5481a7a52479ef16e8ee5323e67b2'
  fn: mint(uint256,uint256,bytes)
  args:
  - '1'
  - '1'
  - '0x'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'MBHIconics: Sales not open'
  says: 'The sale is paused at the block'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: total
  call: '0xdc25e2358ee5481a7a52479ef16e8ee5323e67b2'
  fn: totalToken()(uint256)
  is: 400
  says: '400 tokens are minted'
  for:
  - what
  - evidence-3
  - notes
- id: max
  call: '0xdc25e2358ee5481a7a52479ef16e8ee5323e67b2'
  fn: MAX_ELEMENTS()(uint256)
  is: 400
  says: 'The supply cap is 400, so no positive amount fits either'
  for:
  - what
  - evidence-3
  - notes
- id: pause-setter
  source: '0xdc25e2358ee5481a7a52479ef16e8ee5323e67b2'
  file: contracts/MBHIconics.sol
  lines:
  - 167
  - 168
  has: 'function setPause(bool _pause) public onlyAdmin{ PAUSE = _pause;'
  says: 'An admin can lift the pause'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: cap-setter
  source: '0xdc25e2358ee5481a7a52479ef16e8ee5323e67b2'
  file: contracts/MBHIconics.sol
  lines:
  - 177
  - 178
  has: 'function setMaxElement(uint256 _max) public onlyAdmin{ MAX_ELEMENTS = _max;'
  says: 'An admin can raise the cap'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner-admin
  call: '0xdc25e2358ee5481a7a52479ef16e8ee5323e67b2'
  fn: hasAdminRole(address)(bool)
  args:
  - '0xbdf42edaa9c52946a1d045994c6ddc54805c3716'
  is: true
  says: 'The owner holds the admin role'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xdc25e2358ee5481a7a52479ef16e8ee5323e67b2'
  fn: owner()(address)
  is: '0xbdf42edaa9c52946a1d045994c6ddc54805c3716'
  says: 'The owner can lift the pause, raise the cap and replace the signer'
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0xbdf42edaa9c52946a1d045994c6ddc54805c3716'
  is: empty
  says: 'The owner has no code'
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0xbdf42edaa9c52946a1d045994c6ddc54805c3716'
  min: 1
  says: 'The owner''s transaction count at the block'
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
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint (MBHIconics.sol:120-121) checks stored signer, no 1271; paused (Sales not open revert) and 400/400; owner holds admin, can unpause and updateSignerAddress"
  claims: "02212a8693b5a06c8b038022e96001d0cefa3143048d120fd009ddfe034fffd2"
related: []
---

## What happens

MBHIconics's mint, its only signed function, is dormant: the sale is paused and all 400 tokens are minted. The owner can reopen it; then mints need the stored signer's ECDSA signature, and fail if that signer takes real code. EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [mint](https://etherscan.io/address/0xdc25e2358ee5481a7a52479ef16e8ee5323e67b2#code) runs only while unpaused and under the cap, and checks an ECDSA signature against the stored signer.
- [setPause, setMaxElement and updateSignerAddress](https://etherscan.io/address/0xdc25e2358ee5481a7a52479ef16e8ee5323e67b2#code) reopen the sale and replace the signer; the owner holds the admin role.
- The sale is paused, 400 of 400 minted; the owner is [0xbdf4…3716](https://etherscan.io/address/0xbdf42edaa9c52946a1d045994c6ddc54805c3716), an account without code.

## Reviewer notes

### Mechanism

mint (contracts/MBHIconics.sol, line 111) recovers a signer on line 120 and tests it on line 121 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. updateSignerAddress (contracts/MBHIconics.sol, line 237) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: the sale is paused (a one-token mint reverts with "MBHIconics: Sales not open", line 72), and totalToken() and MAX_ELEMENTS are both 400, so mint (line 115) would also stop at the cap. The owner, an account without code that has sent transactions and holds the admin role, can lift the pause with setPause (line 167) and raise the cap with setMaxElement (line 177); the path is not closed for good. Other admins were not listed; only the owner's role was read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the paused, sold-out sale and the owner's setPause and setMaxElement that reopen it; migration notice and rating stand.
