---
id: paymentgatewayupgradeable-a6fdf214-signer-key
format: 2
title: "Payment gateway checks orders with one stored key's forgeable signature"
status: confirmed
severity: LOW
justification: "Forging it only changes the payer's own order; the owner can upgrade the gateway."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xa6fdf2143f5ac6539af3eac936f4cf2e6641befc"
  name: "PaymentGatewayUpgradeable"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa6fdf2143f5ac6539af3eac936f4cf2e6641befc#code
  proxy_of: "0x257f1a9b55bcbcc3862f6634899b8171b95b28c7"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x0e7110b4feff80180ea0698c3a978acc2bafc48e"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Upgrade the gateway to check its orders with a post-quantum signature."
evidence_level: source
checks:
- id: "pay"
  source: "0x257f1a9b55bcbcc3862f6634899b8171b95b28c7"
  file: "contracts/PaymentGatewayUpgradeable.sol"
  lines: [72, 75]
  has: "external whenAuthorized(request_, signature_) whenNotPaused nonReentrant {"
  says: "pay runs only after the whenAuthorized signature check"
  for: [evidence-1, what, justification, action, notes]
- id: "transfer"
  source: "0x257f1a9b55bcbcc3862f6634899b8171b95b28c7"
  file: "contracts/PaymentGatewayUpgradeable.sol"
  lines: [86, 93]
  has: "SafeERC20.safeTransferFrom("
  says: "pay moves each listed amount from the caller to its recipient"
  for: [what, notes]
- id: "ecdsa"
  source: "0x257f1a9b55bcbcc3862f6634899b8171b95b28c7"
  file: "contracts/PaymentGatewayUpgradeable.sol"
  line: 176
  has: "address recoveredSigner = ECDSA.recover(digest, signature_);"
  says: "the request signature is recovered with ECDSA"
  for: [evidence-1, what, justification, action, notes]
- id: "match"
  source: "0x257f1a9b55bcbcc3862f6634899b8171b95b28c7"
  file: "contracts/PaymentGatewayUpgradeable.sol"
  lines: [177, 179]
  has: "if (recoveredSigner != signer()) {"
  says: "the call reverts unless the recovered address is the stored signer"
  for: [evidence-1, what, notes]
- id: "setter"
  source: "0x257f1a9b55bcbcc3862f6634899b8171b95b28c7"
  file: "contracts/PaymentGatewayUpgradeable.sol"
  lines: [124, 127]
  has: "function setSigner(address signer_) public onlyOwner {"
  says: "the owner can replace the stored signer"
  for: [evidence-1, what, notes]
- id: "signer"
  call: "0xa6fdf2143f5ac6539af3eac936f4cf2e6641befc"
  fn: "signer()(address)"
  is: "0x2A6bb7f9013D333Cd5c32f650A299f4779c546c5"
  says: "the stored signer at the block"
  for: [evidence-2, what, notes]
- id: "owner"
  call: "0xa6fdf2143f5ac6539af3eac936f4cf2e6641befc"
  fn: "owner()(address)"
  is: "0x2A6bb7f9013D333Cd5c32f650A299f4779c546c5"
  says: "the gateway owner is the same account as the signer"
  for: [evidence-2, what, notes]
- id: "unpaused"
  call: "0xa6fdf2143f5ac6539af3eac936f4cf2e6641befc"
  fn: "paused()(bool)"
  is: false
  says: "the gateway is not paused at the block"
  for: [what]
- id: "adminowner"
  call: "0x0e7110b4feff80180ea0698c3a978acc2bafc48e"
  fn: "owner()(address)"
  is: "0x2A6bb7f9013D333Cd5c32f650A299f4779c546c5"
  says: "the same account owns the ProxyAdmin that can upgrade the gateway"
  for: [evidence-2, notes]
- id: "proxy-admin"
  storage: "0xa6fdf2143f5ac6539af3eac936f4cf2e6641befc"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x0000000000000000000000000e7110b4feff80180ea0698c3a978acc2bafc48e"
  says: "the proxy's admin contract is 0x0e71…c48e"
  for: [justification, action]
- id: "upgrader"
  call: "0x0e7110b4feff80180ea0698c3a978acc2bafc48e"
  fn: "owner()(address)"
  is: "0x2a6bb7f9013d333cd5c32f650a299f4779c546c5"
  says: "the admin contract's owner is 0x2a6b…46c5"
  for: [justification, action]
- id: "do-upgrade"
  call: "0x0e7110b4feff80180ea0698c3a978acc2bafc48e"
  data: "0x9623609d000000000000000000000000a6fdf2143f5ac6539af3eac936f4cf2e6641befc000000000000000000000000257f1a9b55bcbcc3862f6634899b8171b95b28c700000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x2a6bb7f9013d333cd5c32f650a299f4779c546c5"
  is: "0x"
  says: "an upgrade of this proxy passes when 0x2a6b…46c5 calls the admin contract"
  for: [justification, action]
- id: "do-upgrade-other"
  call: "0x0e7110b4feff80180ea0698c3a978acc2bafc48e"
  data: "0x9623609d000000000000000000000000a6fdf2143f5ac6539af3eac936f4cf2e6641befc000000000000000000000000257f1a9b55bcbcc3862f6634899b8171b95b28c700000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [justification, action]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aada-d971-73bb-bdf4-940de3177c59, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: pay checks the stored signer's ECDSA signature and moves only the caller's own tokens to the recipients; unpaused; the owner, who is also the signer, upgrades it (do-upgrade)"
  claims: "8e592cca7447971337dcc6d908b5790adf02b0ac22d68491912589c869f0dd7e"
related:
- paymentgatewayupgradeable-a6fdf214-rotate-signer-before-migrating
---

## What happens

This gateway sends a payer's own tokens to an order's recipients on a request that one stored key signed with ECDSA. A quantum attacker who derives that key can sign itself orders of its own. Other people's tokens aren't exposed.

## Evidence

- [pay](https://etherscan.io/address/0x257f1a9b55bcbcc3862f6634899b8171b95b28c7#code) recovers the request's signature with ECDSA and reverts unless it matches the stored signer; setSigner replaces it.
- The [signer](https://etherscan.io/address/0x2a6bb7f9013d333cd5c32f650a299f4779c546c5) is also the owner of the gateway and of its upgrade admin, and its account has no code.

## Reviewer notes

### Mechanism

pay recovers the request's signer with ECDSA, requires the stored signer and moves the payer's tokens to the recipients in the same call. setSigner and the upgrade are the owner's; the signer is the owner's own account. Rated LOW (exposure rubric): nothing held can be taken through the check.

### Checks

- eth_getCode at block 26,700,000: 1,167 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x257f1a9b55bcbcc3862f6634899b8171b95b28c7
- EIP-1967 admin slot at block 26,700,000: 0x0e7110b4feff80180ea0698c3a978acc2bafc48e
- Sourcify for 0xa6fdf2143f5ac6539af3eac936f4cf2e6641befc: verified, name TransparentUpgradeableProxy
- Sourcify for 0x257f1a9b55bcbcc3862f6634899b8171b95b28c7: verified, name PaymentGatewayUpgradeable
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: another person's tokens: the payer is the caller.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
