---
id: gangabuyback-24a34a44-rotate-signer-before-migrating
format: 2
title: 'GangaBuyback: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The buyback holds no ETH at the block. If the owner, through an admin, reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x24a34a4422a9a053b7fe7238ca7b3a6860c433c1'
  name: GangaBuyback
  code: verified
  code_url: https://etherscan.io/address/0x24a34a4422a9a053b7fe7238ca7b3a6860c433c1#code
  copies: 1
  upgradeable: 'no'
  admin: '0x377cd1a239dd56a79307ffad7e05034efaa4af90'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x24a34a4422a9a053b7fe7238ca7b3a6860c433c1'
  file: contracts/GangaBuyback.sol
  line: 88
  has: address signerOwner = signatureWallet(wallet, _amount, _tokenIds, _signature);
  says: buyback recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x24a34a4422a9a053b7fe7238ca7b3a6860c433c1'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x24a34a4422a9a053b7fe7238ca7b3a6860c433c1'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x24a34a4422a9a053b7fe7238ca7b3a6860c433c1'
  file: contracts/GangaBuyback.sol
  line: 89
  has: 'require(signerOwner == signerAddress, "GangaBuyback: Invalid data provided");'
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x24a34a4422a9a053b7fe7238ca7b3a6860c433c1'
  file: contracts/GangaBuyback.sol
  line: 112
  has: function updateSignerAddress
  says: updateSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0x24a34a4422a9a053b7fe7238ca7b3a6860c433c1'
  file: 'GangaBuyback.sol'
  line: 85
  has: 'require(_amount <= balance, "GangaBuyback: Not enough balance");'
  says: 'buyback reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: 'getEthBalance(address)(uint256)'
  args: ['0x24a34a4422a9a053b7fe7238ca7b3a6860c433c1']
  is: 0
  says: 'the buyback holds 0 ETH: buyback is shut'
  for: [what, evidence-3, notes]
- id: shut-setter
  source: '0x24a34a4422a9a053b7fe7238ca7b3a6860c433c1'
  file: 'GangaBuyback.sol'
  lines: [61, 62]
  has: 'function deposit() public payable onlyAdmin { require(msg.value > 0, "GangaBuyback: Not a valid amount");'
  says: 'the owner, through an admin, can deposit ETH with deposit'
  for: [what, evidence-3, notes]
- id: shut-owner
  call: '0x24a34a4422a9a053b7fe7238ca7b3a6860c433c1'
  fn: 'owner()(address)'
  is: '0x377cd1a239dd56a79307ffad7e05034efaa4af90'
  says: 'the owner is an account without code'
  for: [what, evidence-3, notes]
- id: shut-add-admin
  source: '0x24a34a4422a9a053b7fe7238ca7b3a6860c433c1'
  file: 'GangaBuyback.sol'
  lines: [53, 54]
  has: 'function addAdminRole(address _address) external onlyOwner { admins[_address] = true;'
  says: 'the owner can make an account an admin'
  for: [what, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: buyback recovers with ECDSA.recover and requires signerAddress (lines 88-89, no 1271 selector); updateSignerAddress (line 112) is onlyOwner and the owner is a live EOA (nonce 351)."
  claims: "525614135f0c742221c82f1207d2fa789806534b0bad45c6b44a086968679827"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyback is shut at the block (owner() read; GangaBuyback.sol:85); the owner, through an admin, can reopen it with deposit (line 61); recovery against the signer, no 1271 selector."
  claims: "77c2fb39458181716d80111beac28f27204838f01f9cc17e138ac570b8af35aa"
related: []
---

## What happens

GangaBuyback's buyback checks the stored signer's ECDSA signature, and at the block buyback is shut: the contract holds no ETH. The owner, through an admin, can deposit ETH; then a signer that takes real code breaks buyback. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [buyback](https://etherscan.io/address/0x24a34a4422a9a053b7fe7238ca7b3a6860c433c1#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateSignerAddress](https://etherscan.io/address/0x24a34a4422a9a053b7fe7238ca7b3a6860c433c1#code) changes the signer; only the owner can call it.
- At the block the contract holds no ETH; the owner, through an admin, can deposit ETH with [deposit](https://etherscan.io/address/0x24a34a4422a9a053b7fe7238ca7b3a6860c433c1#code).

## Reviewer notes

### Mechanism

buyback (contracts/GangaBuyback.sol, line 83) recovers a signer on line 88 and tests it on line 89 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. updateSignerAddress (contracts/GangaBuyback.sol, line 112) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: the contract holds 0 ETH, so buyback reverts at line 85 for any amount above 0, and it has no receive function: only an admin can refill it with deposit (line 61). The owner, an account without code that has sent transactions, can make any account an admin with addAdminRole (line 53); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#588) states the shut signed path and how it reopens; migration notice and rating stand.
