---
id: catchtokenlaunchpad-9d12286f-rotate-signer-before-migrating
format: 2
title: 'CatchTokenLaunchpad: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: "The launchpad is in its initial phase. An administrator can start buying once the sale is funded."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9d12286f0e6663738dc635603b0fc1d9bccabee5'
  name: CatchTokenLaunchpad
  code: verified
  code_url: https://etherscan.io/address/0x9d12286f0e6663738dc635603b0fc1d9bccabee5#code
  copies: 2
  family: 21bbc3a4ad2311d88626e33bd6daf8df
  upgradeable: 'no'
  admin: '0xdd7efdeba27d95aa571b02cdd8267c7bda8e7ab0'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before a signer's account moves to real code, use grantRole so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0x9d12286f0e6663738dc635603b0fc1d9bccabee5'
  file: contracts/CatchTokenLaunchpad.sol
  line: 122
  has: address recoveredSigner = ECDSA.recover(digest, signature);
  says: buyWithEthNftHolder recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x9d12286f0e6663738dc635603b0fc1d9bccabee5'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x9d12286f0e6663738dc635603b0fc1d9bccabee5'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x9d12286f0e6663738dc635603b0fc1d9bccabee5'
  file: contracts/CatchTokenLaunchpad.sol
  line: 123
  has: 'require(hasRole(SIGNER_ROLE, recoveredSigner), "CatchTokenLaunchpad: Invalid signature");'
  says: the recovered address must be a holder of its signing role
  for:
  - evidence-1
  - justification
  - what
- id: setter
  selector: '0x9d12286f0e6663738dc635603b0fc1d9bccabee5'
  fn: grantRole(bytes32,address)
  says: the code has grantRole
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard-1
  source: '0x9d12286f0e6663738dc635603b0fc1d9bccabee5'
  file: contracts/CatchTokenLaunchpad.sol
  line: 117
  has: onlyCurrentPhase(Phase.BUY)
  says: ETH purchases require the buy phase
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-2
  source: '0x9d12286f0e6663738dc635603b0fc1d9bccabee5'
  file: contracts/CatchTokenLaunchpad.sol
  line: 129
  has: onlyCurrentPhase(Phase.BUY)
  says: USDT purchases require the buy phase
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-3
  source: '0x9d12286f0e6663738dc635603b0fc1d9bccabee5'
  file: contracts/CatchTokenLaunchpad.sol
  line: 63
  has: currentPhase == _phase
  says: The phase must match
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-4
  source: '0x9d12286f0e6663738dc635603b0fc1d9bccabee5'
  file: contracts/CatchTokenLaunchpad.sol
  line: 226
  has: onlyRole(DEFAULT_ADMIN_ROLE)
  says: An administrator may start buying from the initial phase
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-5
  source: '0x9d12286f0e6663738dc635603b0fc1d9bccabee5'
  file: contracts/CatchTokenLaunchpad.sol
  line: 227
  has: '>= presaleSupply'
  says: The full sale allocation must arrive first
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-6
  source: '0x9d12286f0e6663738dc635603b0fc1d9bccabee5'
  file: contracts/CatchTokenLaunchpad.sol
  line: 228
  has: _changeCurrentPhase(Phase.BUY)
  says: The administrator switches to buying
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-7
  call: '0x9d12286f0e6663738dc635603b0fc1d9bccabee5'
  fn: currentPhase()(uint8)
  is: 0
  says: The current phase is INIT
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-8
  call: '0x9d12286f0e6663738dc635603b0fc1d9bccabee5'
  fn: presaleSupply()(uint256)
  is: 1300000000000000000000000
  says: Required sale inventory
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-9
  call: '0x9d12286f0e6663738dc635603b0fc1d9bccabee5'
  fn: catchToken()(address)
  is: '0x7b708ac2c20200ac4b241d5523c76691b96ca01f'
  says: Sale token
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-10
  call: '0x7b708ac2c20200ac4b241d5523c76691b96ca01f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9d12286f0e6663738dc635603b0fc1d9bccabee5'
  is: 0
  says: The contract holds none of the required token
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-11
  call: '0x9d12286f0e6663738dc635603b0fc1d9bccabee5'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xdd7efdeba27d95aa571b02cdd8267c7bda8e7ab0'
  is: true
  says: The owner is a default administrator
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-12
  call: '0x9d12286f0e6663738dc635603b0fc1d9bccabee5'
  fn: owner()(address)
  is: '0xdd7efdeba27d95aa571b02cdd8267c7bda8e7ab0'
  says: The owner at the block
  for:
  - what
  - justification
  - evidence-1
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
- who: "reader-13"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Lines 122-123 recover and require a SIGNER_ROLE holder, no 1271 selector exists, and SIGNER_ROLE's admin DEFAULT_ADMIN_ROLE is held by live EOA 0xdd7e\u2026 so grantRole can rotate."
  claims: "e2c84f7e139c4c51bb7fa4783aa5b0bfabb6d662884d9b7a3e1c91ff57c39e7f"
- who: "parithosh:01a25a85-9399, OpenAI (GPT)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both signed purchases require BUY. The phase is INIT, inventory is zero and the owner holds the role needed to start buying after funding."
  claims: "a60f88b6bab6da7126d6f3de8383beb67467666f89762103a038a0d271d7f3b1"
related: []
---

## What happens

The launchpad does not accept signed NFT-holder purchases yet. It holds no sale tokens. After it receives the required supply, an administrator can start buying and grant a signing role. If the signer then takes real code its ECDSA signatures fail; an EIP-7702 delegation still works.

## Evidence

- [Both NFT-holder purchase methods](https://etherscan.io/address/0x9d12286f0e6663738dc635603b0fc1d9bccabee5#code) require the buy phase. The launchpad is still in its initial phase.
- [grantRole](https://etherscan.io/address/0x9d12286f0e6663738dc635603b0fc1d9bccabee5#code) changes who may sign.

## Reviewer notes

### Mechanism

buyWithEthNftHolder (contracts/CatchTokenLaunchpad.sol, line 117) recovers a signer on line 122 and tests it on line 123 against a holder of its signing role. Neither isValidSignature selector is in the code, so that account is never asked. grantRole is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Both payment assets use onlyCurrentPhase(BUY). startBuyPhase requires the full presale supply; the owner holds the default admin role.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: checked the signed path at the card block and recorded its reopening condition.
