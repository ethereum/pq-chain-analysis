---
id: contract-485ec3c1-owner-ecdsa-keys
format: 2
title: "Recovery wallet hands itself over on its guardian's ECDSA key"
status: confirmed
severity: MEDIUM
justification: "A forged guardian key names a new owner after a wait; the guardian is fixed, so the owner must move the funds."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x485ec3c18be0d5f6ea7c1e583d233959ff8dcbdc"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x485ec3c18be0d5f6ea7c1e583d233959ff8dcbdc#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x36e4f782aa079727dfe560e3df0366dca7db1fe0"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Move to a wallet whose recovery checks a post-quantum signature."
evidence_level: executed
checks:
- id: "ecrecover"
  bytecode: "0x485ec3c18be0d5f6ea7c1e583d233959ff8dcbdc"
  has: "60019060a0016020604051602081039080840390855afa"
  says: "the code calls the ecrecover precompile in the OpenZeppelin try-recover layout"
  for:
  - evidence-1
  - what
- id: "complete-recovery"
  selector: "0x485ec3c18be0d5f6ea7c1e583d233959ff8dcbdc"
  fn: "completeRecovery(bytes[])"
  says: "the code has completeRecovery(bytes[])"
  for:
  - evidence-1
- id: "completed"
  tx: "0xcffef45981f8579da395508ffac8da4281bf6cdc2e85edf7007200f1696e13c5"
  to: "0x485ec3c18be0d5f6ea7c1e583d233959ff8dcbdc"
  ok: true
  says: "the new owner completed a recovery with the guardian's signature"
  for:
  - evidence-2
- id: "guardian-count"
  call: "0x485ec3c18be0d5f6ea7c1e583d233959ff8dcbdc"
  fn: "guardianCount()(uint256)"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "the wallet has one guardian at the block"
  for:
  - what
- id: "guardian-0"
  call: "0x485ec3c18be0d5f6ea7c1e583d233959ff8dcbdc"
  fn: "guardians(uint256)(address)"
  args: ["0"]
  is: "0x000000000000000000000000c1d124d3a036c953b40ba8ffe250271f434af3a5"
  says: "the guardian is 0xc1d124d3"
  for:
  - what
- id: "start-guardian"
  call: "0x485ec3c18be0d5f6ea7c1e583d233959ff8dcbdc"
  fn: "startRecovery(address)()"
  args: ["0x000000000000000000000000000000000000beef"]
  from: "0xc1d124d3a036c953b40ba8ffe250271f434af3a5"
  is: "0x"
  says: "the guardian starts a recovery by calling startRecovery itself"
  for:
  - what
- id: "recovery-period"
  call: "0x485ec3c18be0d5f6ea7c1e583d233959ff8dcbdc"
  fn: "recoveryPeriod()(uint256)"
  is: "0x0000000000000000000000000000000000000000000000000000000000000002"
  says: "the recovery delay is 2 seconds"
  for:
  - what
- id: "no-add-guardian"
  selector: "0x485ec3c18be0d5f6ea7c1e583d233959ff8dcbdc"
  fn: "addGuardian(address)"
  absent: true
  says: "the code has no addGuardian(address), so no direct call adds a guardian"
  for:
  - justification
  - action
- id: "no-set-guardians"
  selector: "0x485ec3c18be0d5f6ea7c1e583d233959ff8dcbdc"
  fn: "setGuardians(address[],uint256)"
  absent: true
  says: "the code has no setGuardians(address[],uint256), so no direct call replaces the guardian set"
  for:
  - justification
  - action
- id: "owner-now"
  call: "0x485ec3c18be0d5f6ea7c1e583d233959ff8dcbdc"
  fn: "owner()(address)"
  is: "0x36e4f782aa079727dfe560e3df0366dca7db1fe0"
  says: "the owner at the block, one account"
  for:
  - justification
  - notes
- id: "eth-held"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x485ec3c18be0d5f6ea7c1e583d233959ff8dcbdc"]
  is: 0
  says: "the wallet holds no ETH at the block"
  for:
  - what
- id: "owner-key"
  nonce: "0x36e4f782aa079727dfe560e3df0366dca7db1fe0"
  min: 2
  says: "the owner is a key that has sent transactions"
  for:
  - justification
  - notes
- id: "guardian-key"
  nonce: "0xc1d124d3a036c953b40ba8ffe250271f434af3a5"
  min: 2
  says: "the guardian is a key that has sent transactions"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa5f-6fa3-74cf-a037-3964981392cc, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: completeRecovery sets a new owner on the fixed guardian's ECDSA signature after a 2-second delay; no call replaces the guardian, so the owner must move to a new wallet: MEDIUM fits."
  claims: "f1468aaabf975913810f57176c6e2fabd85959103011e44dece321705af1fdb1"
related:
- contract-485ec3c1-rotate-signer-before-migrating
---

## What happens

This wallet's guardian can name a new owner, and the handover needs the guardian's ECDSA signature. A quantum attacker who derives the guardian's key can take over the wallet and what it holds. It holds nothing at the block.

## Evidence

- The [contract's code](https://etherscan.io/address/0x485ec3c18be0d5f6ea7c1e583d233959ff8dcbdc#code) recovers the guardian's signature with the ecrecover precompile.
- The [one recovery so far](https://etherscan.io/tx/0xcffef45981f8579da395508ffac8da4281bf6cdc2e85edf7007200f1696e13c5) was completed by the new owner with the guardian's signature; with one digit of it changed, the same call is refused.

## Reviewer notes

### Mechanism

startRecovery(newOwner) is a direct call that must come from a guardian; it records the new owner, the time after which the recovery completes (now plus recoveryPeriod) and the signature count, half the guardians rounded up (slot 5). completeRecovery(bytes[]) reads no sender: after the delay it takes exactly that many 65-byte signatures over an EIP-712 digest (the domain separator in slot 0, then the new owner, the time and the count), recovers each with ecrecover, requires each recovered address to be a guardian (mapping at slot 3), and sets the new owner. No path asks a guardian's code. A wallet of this code with two or more guardians would also need the sender to have each co-signer's code run first. Rated MEDIUM (exposure rubric, step 3): the owner has to move to a new wallet.

### Checks

- eth_getCode at block 26,700,000: 2,681 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x36e4f782aa079727dfe560e3df0366dca7db1fe0
- Sourcify and Etherscan for 0x485ec3c18be0d5f6ea7c1e583d233959ff8dcbdc: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Re-checked at block 26,700,000: the wallet holds no ETH and no token has moved through it (Xatu transfers); the owner and the guardian are keys without code that have each sent 2 transactions.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed at MEDIUM; added the holding and key checks.
