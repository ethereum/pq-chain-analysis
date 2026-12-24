---
id: contract-2a5a5358-signer-key
format: 2
title: "ERC20 bridge pays withdrawals on one fixed ECDSA key"
status: candidate
severity: MEDIUM
justification: "One forged key withdraws the tokens held; nobody can change the key or the code, but it still signs."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x2a5a53582b2e70f3157120eb6ec556dd3fe50c8d"
  name:
  project:
  label:
  code: "bytecode"
  code_url: "https://etherscan.io/address/0x2a5a53582b2e70f3157120eb6ec556dd3fe50c8d#code"
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Stop deposits here and move to a bridge that checks a post-quantum signature."
evidence_level: source
checks:
- id: "recover"
  source: "0x2a5a53582b2e70f3157120eb6ec556dd3fe50c8d"
  file: "ERC20Bridge.sol"
  line: 30
  has: "require(recoverSigner(messageHash, signature) == validator, \"Invalid signature\");"
  says: "withdraw recovers a signer with ECDSA"
  for:
  - evidence-1
  - what
- id: "who-sends"
  source: "0x2a5a53582b2e70f3157120eb6ec556dd3fe50c8d"
  file: "ERC20Bridge.sol"
  line: 29
  has: "getMessageHash(msg.sender, amount, nonce)"
  says: "the signed hash names the caller, so the user sends the withdrawal"
  for:
  - evidence-1
- id: "pays-out"
  source: "0x2a5a53582b2e70f3157120eb6ec556dd3fe50c8d"
  file: "ERC20Bridge.sol"
  line: 32
  has: "token.transfer(msg.sender, amount)"
  says: "withdraw pays the token to the caller"
  for:
  - evidence-1
  - what
- id: "written"
  source: "0x2a5a53582b2e70f3157120eb6ec556dd3fe50c8d"
  file: "ERC20Bridge.sol"
  line: 17
  has: "validator = _validator;"
  says: "the signer is written here, at deployment"
  for:
  - evidence-2
  - justification
  - action
- id: "signed-tx"
  tx: "0x6f44d82f847963abb31eefc4ebed88a0d30d763330118fe750be8546c9ba44a9"
  ok: true
  says: "a transaction in which this contract recovered a signature"
  for:
  - evidence-3
  - justification
  - action
- id: "signer"
  call: "0x2a5a53582b2e70f3157120eb6ec556dd3fe50c8d"
  fn: "validator()(address)"
  is: "0x474085d097dc03dfd67847ab2b43ec361c26b7e1"
  says: "A signer fixed at deployment is 0x474085d097dc03dfd67847ab2b43ec361c26b7e1 at the block"
  for:
  - what
- id: "held"
  call: "0x23d7ff057c696fee679c60cef61fee6614218f04"
  fn: "balanceOf(address)(uint256)"
  args: ["0x2a5a53582b2e70f3157120eb6ec556dd3fe50c8d"]
  is: "0"
  says: "it holds 0 UnipolyCoin at the block"
  for:
  - what
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- erc20bridge-2a5a5358-fixed-signer
---

## What happens

This bridge pays a withdrawal when one validator key, set at deployment, has signed it with ECDSA. A quantum attacker who derives that key can withdraw every token the bridge holds. It is empty at the block, and still in use.

## Evidence

- [withdraw](https://etherscan.io/address/0x2a5a53582b2e70f3157120eb6ec556dd3fe50c8d#code) recovers the signature with ECDSA, requires the validator and pays the caller; no other function sends tokens out.
- The validator is written [at deployment](https://etherscan.io/address/0x2a5a53582b2e70f3157120eb6ec556dd3fe50c8d#code); no function writes it afterwards.
- [A withdrawal](https://etherscan.io/tx/0x6f44d82f847963abb31eefc4ebed88a0d30d763330118fe750be8546c9ba44a9) was paid on the key's signature in November 2026.

## Reviewer notes

### Mechanism

deposit (ERC20Bridge.sol) pulls the token from its caller and emits an event. withdraw (line 27) hashes msg.sender, the amount and a nonce, requires recoverSigner to return validator (line 30), marks the nonce and pays msg.sender. validator is written only in the constructor (line 17). Rated MEDIUM (exposure rubric, step 3): the key still signs, so users can leave for a new deployment.

### Checks

- eth_getCode at block 26,700,000: 4,233 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify and Etherscan (a Similar Match only) for 0x2a5a53582b2e70f3157120eb6ec556dd3fe50c8d: not verified; Etherscan shows only a Similar Match of 0x96b57a8abbf2468324eb6ca85869ae77a046c304, a lead
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
