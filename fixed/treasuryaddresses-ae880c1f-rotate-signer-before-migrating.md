---
id: treasuryaddresses-ae880c1f-rotate-signer-before-migrating
format: 2
title: Sale payment contract stops taking orders if its order signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the order signer's account takes real code; a manager can queue a new signer.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xae880c1fd2f951e281dfb6d1e93e4db5d28c7768"
  name: "TreasuryAddresses"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xae880c1fd2f951e281dfb6d1e93e4db5d28c7768#code
  proxy_of: "0x1e7546c9ea5542b92e3f106a4d2e1ce03307dea0"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xb69ec71b0820ca69a35251f8a0d2cb7d35f956bd"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Queue and execute a fresh order signer before the current signer's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x1e7546c9ea5542b92e3f106a4d2e1ce03307dea0'
  file: project/contracts/TreasuryAddresses.sol
  lines:
  - 895
  - 896
  has: if (recovered != orderSigner) revert InvalidOrderSigner(recovered);
  says: a sale order is accepted only if ECDSA recovers the stored order signer
  for:
  - what
  - evidence-1
- id: pull
  source: '0x1e7546c9ea5542b92e3f106a4d2e1ce03307dea0'
  file: project/contracts/TreasuryAddresses.sol
  line: 902
  has: paymentToken.safeTransferFrom(order.buyer, treasury, order.amount);
  says: the signed order then moves the buyer's payment to the treasury
  for:
  - what
- id: pay
  source: '0x1e7546c9ea5542b92e3f106a4d2e1ce03307dea0'
  file: project/contracts/TreasuryAddresses.sol
  line: 277
  has: function pay(SaleOrder calldata order, bytes calldata signature)
  says: pay takes the order and its signature
  for:
  - what
  - evidence-1
- id: queue-signer
  source: '0x1e7546c9ea5542b92e3f106a4d2e1ce03307dea0'
  file: project/contracts/TreasuryAddresses.sol
  line: 369
  has: function queueOrderSigner(address newOrderSigner) external onlyRole(MANAGER_ROLE) {
  says: a manager queues a new order signer
  for:
  - justification
  - action
  - evidence-2
- id: exec-signer
  source: '0x1e7546c9ea5542b92e3f106a4d2e1ce03307dea0'
  file: project/contracts/TreasuryAddresses.sol
  line: 379
  has: function executeOrderSigner() external onlyRole(MANAGER_ROLE) {
  says: and executes it after the delay
  for:
  - justification
  - action
- id: signer
  call: '0xae880c1fd2f951e281dfb6d1e93e4db5d28c7768'
  fn: orderSigner()(address)
  is: '0x08c8601e2a4327117843e19ad4771792ff413346'
  says: the order signer is 0x08c8...3346
  for:
  - evidence-2
- id: signer-code
  code: '0x08c8601e2a4327117843e19ad4771792ff413346'
  is: empty
  says: the signer's account has no code
  for:
  - justification
- id: not-paused
  call: '0xae880c1fd2f951e281dfb6d1e93e4db5d28c7768'
  fn: paused()(bool)
  is: false
  says: payments are open at the block
  for:
  - what
- id: manager-granted
  logs: '0xae880c1fd2f951e281dfb6d1e93e4db5d28c7768'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08'
  from: 26498325
  count: 1
  has: '0x00000000000000000000000088f5094492ed2ca2509d12e48314ae3fc16278fa'
  says: the role's only grant names 0x88f5...78fa
  for:
  - notes
- id: manager-kept
  logs: '0xae880c1fd2f951e281dfb6d1e93e4db5d28c7768'
  topic: '0xf6391f5c32dd9dfbc8edaf94bc16ce15ee2e790a3bc8f3f5a3f8c002a4b0eb9f'
  topics:
  - '0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08'
  from: 26498325
  count: 0
  says: and no MANAGER_ROLE was ever revoked
  for:
  - notes
- id: manager-code
  code: '0x88f5094492ed2ca2509d12e48314ae3fc16278fa'
  is: empty
  says: the manager's account has no code
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- who: "skylenet:T-01a25b83-63cd-71c8-936a-45baeb9161e6 (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Second reading: pay's order checks use ECDSA.recover against the stored order signer only; the signer is a plain account and MANAGER_ROLE's one holder is read from the proxy's whole log history."
  claims: "3704b749933f322b06819742aa3d8b634dbec809ad2b357e6172b2e66e96c430"
related: []
---

## What happens

Buyers pay for sale orders through this contract, which forwards their tokens to a treasury only for orders signed
by its order signer, recovered with ECDSA. If the signer's account takes real code, payments stop until a manager
installs a new signer.

## Evidence

- [pay](https://etherscan.io/address/0x1e7546c9ea5542b92e3f106a4d2e1ce03307dea0#code) accepts an order only if ECDSA recovers the stored order signer, then pulls the buyer's payment.
- [The contract](https://etherscan.io/address/0xae880c1fd2f951e281dfb6d1e93e4db5d28c7768#readContract) names one plain account as order signer; a manager replaces it through a queued update.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy of TreasuryAddresses 0x1e7546c9. pay, payBatch, payWithTreasury and payCombined
verify the order's EIP-712 digest with OpenZeppelin's ECDSA.recover against orderSigner (lines 793, 851, 895) and
then transfer the buyer's tokens to a treasury (line 902). queueOrderSigner and executeOrderSigner (lines 369-387)
let a MANAGER_ROLE holder replace the signer after a delay. Under EIP-8151 a signer whose account has real code is
not recovered, so every order fails; the contract holds no funds, so nothing is locked.

### Checks

- eth_getCode at block 26,590,000: 1,167 bytes
- EIP-1967 implementation slot at block 26,590,000: 0x1e7546c9ea5542b92e3f106a4d2e1ce03307dea0
- EIP-1967 admin slot at block 26,590,000: 0xb69ec71b0820ca69a35251f8a0d2cb7d35f956bd
- Sourcify/Blockscout for 0xae880c1fd2f951e281dfb6d1e93e4db5d28c7768: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0x1e7546c9ea5542b92e3f106a4d2e1ce03307dea0: verified, name TreasuryAddresses
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Block 26,590,000: orderSigner 0x08c8...3346, no code, nonce 0; no signer update pending; not paused; nothing priced held; MANAGER_ROLE has one holder, 0x88f5...78fa (granted at creation in block 26,498,325, never revoked), a plain account; the proxy admin 0xb69e...56bd holds no role.
- Ruled out: an ERC-1271 path: all three order checks use ECDSA.recover only.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified implementation (task #558, row 137).
- 2026-12-09: confirmed by a second reading: MANAGER_ROLE's holders are read from the proxy's whole log history (blocks 26,498,325 to 26,590,000): one grant, never revoked.
