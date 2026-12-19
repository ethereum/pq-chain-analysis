---
id: mlareward-398fbead-rotate-signer-before-migrating
format: 2
title: 'MLAReward: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Payouts are shut: the contract holds no ETH to pay. An admin can fund it; then a signer with real code breaks payouts.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x398fbeadf5a8bdd47493cf23221767a8c10ffb8d'
  name: MLAReward
  code: verified
  code_url: https://etherscan.io/address/0x398fbeadf5a8bdd47493cf23221767a8c10ffb8d#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd5d5fc39d3de4dd134f3730af41de3b5c8d57bfd'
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
  source: '0x398fbeadf5a8bdd47493cf23221767a8c10ffb8d'
  file: contracts/MLAReward.sol
  line: 101
  has: address signerOwner = signatureWallet(wallet, _amount, _timestamp, _signature);
  says: payout recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x398fbeadf5a8bdd47493cf23221767a8c10ffb8d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x398fbeadf5a8bdd47493cf23221767a8c10ffb8d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x398fbeadf5a8bdd47493cf23221767a8c10ffb8d'
  file: contracts/MLAReward.sol
  line: 102
  has: 'require(signerOwner == signerAddress, "MLAReward: Invalid data provided");'
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x398fbeadf5a8bdd47493cf23221767a8c10ffb8d'
  file: contracts/MLAReward.sol
  line: 130
  has: function updateSignerAddress
  says: updateSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: balance-condition
  source: '0x398fbeadf5a8bdd47493cf23221767a8c10ffb8d'
  file: contracts/MLAReward.sol
  lines:
  - 97
  - 98
  has: 'uint256 balance = address(this).balance; require(_amount <= balance, "MLAReward: Not enough balance");'
  says: payout reverts unless the amount fits the contract's ETH balance
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: balance-now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x398fbeadf5a8bdd47493cf23221767a8c10ffb8d'
  is: 0
  says: the contract's ETH balance is 0 at the block (Multicall3)
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: deposit
  source: '0x398fbeadf5a8bdd47493cf23221767a8c10ffb8d'
  file: contracts/MLAReward.sol
  lines:
  - 61
  - 62
  has: 'function deposit() public payable onlyAdmin { require(msg.value > 0, "MLAReward: Not a valid amount");'
  says: an admin can fund the contract
  for:
  - what
  - action
  - evidence-2
  - justification
  - notes
- id: admin-setter
  source: '0x398fbeadf5a8bdd47493cf23221767a8c10ffb8d'
  file: contracts/MLAReward.sol
  lines:
  - 53
  - 54
  has: function addAdminRole(address _address) external onlyOwner { admins[_address] = true;
  says: the owner names admins
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x398fbeadf5a8bdd47493cf23221767a8c10ffb8d'
  fn: owner()(address)
  is: '0xd5d5fc39d3de4dd134f3730af41de3b5c8d57bfd'
  says: the owner at the block
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0xd5d5fc39d3de4dd134f3730af41de3b5c8d57bfd'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-3
  - notes
- id: owner-live
  nonce: '0xd5d5fc39d3de4dd134f3730af41de3b5c8d57bfd'
  min: 1
  says: the owner's account has sent transactions, so it can name an admin
  for:
  - what
  - action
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: payout recovers with ECDSA and must match stored signerAddress (MLAReward.sol:101-102), no 1271 selector in code; owner-only updateSignerAddress (line 130) can rotate it, owner is a live EOA"
  claims: "5ce321d2d5c1c9c6a4be6ca1a4e5eea613d05bdb7134d621f50279d7119a5791"
- who: "skylenet:T-01a25b90-a716-7080-a89e-66f95bdc85da, Z.ai GLM"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: checks settle it: payout recovers ECDSA vs stored signerAddress (MLAReward.sol:101-102), no 1271 selector, updateSignerAddress (130) rotates it; balance 0 but deposit reopens the path"
  claims: "78a94fc4d2d7db9708c2bddc9de33d28de76c3127b43ec1aad3b7d503859cdf3"
related: []
---

## What happens

MLAReward checks the stored signer's ECDSA signature for ETH payouts, but payout is shut at the block: the contract holds no ETH, so no positive payout fits. An admin can fund it, and the owner names admins; then a signer that takes real code breaks payouts. EIP-7702 delegations still work.

## Evidence

- [payout](https://etherscan.io/address/0x398fbeadf5a8bdd47493cf23221767a8c10ffb8d#code) requires the amount to fit the contract's ETH balance, then recovers the signature with ECDSA against the stored signer.
- [deposit, addAdminRole and updateSignerAddress](https://etherscan.io/address/0x398fbeadf5a8bdd47493cf23221767a8c10ffb8d#code) fund it, name admins and replace the signer; admins and the owner call them.
- The ETH balance is 0 at the block; the owner is [0xd5d5…7bfd](https://etherscan.io/address/0xd5d5fc39d3de4dd134f3730af41de3b5c8d57bfd), an account without code.

## Reviewer notes

### Mechanism

payout (contracts/MLAReward.sol, line 96) recovers a signer on line 101 and tests it on line 102 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. updateSignerAddress (contracts/MLAReward.sol, line 130) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: payout requires _amount <= address(this).balance (line 98) and pays in ETH, and the balance is 0 at the block (read through Multicall3 getEthBalance), so no positive payout fits. An admin can fund it with deposit (line 61); the owner, an account without code that has sent transactions, names admins with addAdminRole (line 53). The path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#508) states the empty balance and the way to fund it; migration notice and rating stand.
