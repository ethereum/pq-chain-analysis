---
id: t2brouter-07042134-signer-key
format: 2
title: "Bridge router spends deposit addresses on one forgeable ECDSA signature"
status: confirmed
severity: MEDIUM
justification: "One forged key spends tokens parked at users' deposit addresses; a new router is needed to change the check."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x07042134d4dc295cbf3ab08a4a0eff847a528171"
  name: "T2BRouter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x07042134d4dc295cbf3ab08a4a0eff847a528171#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x0e1b5ab67af1c99f8c7ebc71f41f75d4d6211e53"
value:
  usd: 180
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a router that checks a post-quantum signature and move deposits to it."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0x07042134d4dc295cbf3ab08a4a0eff847a528171"
  file: "src/T2BRouter.sol"
  line: 94
  has: "address recoveredSigner = ECDSA.recover("
  says: "bridgeERC20 recovers the signer of its message with ECDSA"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "match"
  source: "0x07042134d4dc295cbf3ab08a4a0eff847a528171"
  file: "src/T2BRouter.sol"
  line: 112
  has: "if (signerAddress != recoveredSigner) revert SignerMismatch();"
  says: "the recovered address must equal the stored signer, else the call reverts"
  for:
  - what
  - evidence-1
- id: "pull"
  source: "0x07042134d4dc295cbf3ab08a4a0eff847a528171"
  file: "src/T2BRouter.sol"
  lines: [144, 148]
  has: "t2bAddress,"
  says: "bridgeERC20 pulls the tokens from the user's deposit address"
  for:
  - what
  - evidence-1
- id: "rotate"
  source: "0x07042134d4dc295cbf3ab08a4a0eff847a528171"
  file: "src/T2BRouter.sol"
  lines: [60, 62]
  has: "function setSignerAddress(address _signerAddress) external onlyOwner {"
  says: "the owner can replace the stored signer"
  for:
  - evidence-3
  - justification
- id: "owner"
  call: "0x07042134d4dc295cbf3ab08a4a0eff847a528171"
  fn: "owner()(address)"
  is: "0x0e1b5ab67af1c99f8c7ebc71f41f75d4d6211e53"
  says: "the owner at the block"
  for:
  - evidence-3
- id: "signer"
  call: "0x07042134d4dc295cbf3ab08a4a0eff847a528171"
  fn: "signerAddress()(address)"
  is: "0xc59e6c029d6d63e123c6ca05ce44c717b0089755"
  says: "the stored signer at the block"
  for:
  - what
  - evidence-2
- id: "used"
  call: "0x07042134d4dc295cbf3ab08a4a0eff847a528171"
  fn: "nextNonce(address)(uint256)"
  args: ["0xc59e6c029d6d63e123c6ca05ce44c717b0089755"]
  is: 17866
  says: "17,866 bridge calls signed by this signer passed the nonce check"
  for:
  - evidence-2
- id: "nominee"
  call: "0x07042134d4dc295cbf3ab08a4a0eff847a528171"
  fn: "nominee()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "no ownership transfer is pending"
  for:
  - notes
- id: "route-gate"
  source: "0x07042134d4dc295cbf3ab08a4a0eff847a528171"
  file: "src/T2BRouter.sol"
  lines: [118, 119]
  has: "revert UnsupportedBridge();"
  says: "a route needs a verifier the owner registered"
  for:
  - notes
- id: whose-src
  source: '0x07042134d4dc295cbf3ab08a4a0eff847a528171'
  file: src/T2BApproval.sol
  line: 31
  has: selfdestruct(payable(msg.sender));
  says: a deposit address destroys itself when set up, which sends any ETH it holds to the router
  for:
  - notes
  - whose
- id: user-eth
  tx: '0xaaa5ba04e7ebb060c65f35893e98254e896e3be5c672f8aec89aa24e025e1861'
  to: '0x9c2e907e0148060e89a8c0479513c182ba68a902'
  ok: true
  says: a user sent 0.03361 ETH to such a deposit address, the largest of the 13 that make up the balance
  for:
  - whose
- id: eth-held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x07042134d4dc295cbf3ab08a4a0eff847a528171'
  is: 115259463257931833
  says: the router holds 0.115259463257931833 ETH at the block
  for:
  - notes
  - whose
- id: rescue
  source: '0x07042134d4dc295cbf3ab08a4a0eff847a528171'
  file: src/T2BRouter.sol
  lines:
  - 213
  - 217
  has: function rescueFunds(
  says: only the owner's rescueFunds moves the router's ETH
  for:
  - notes
  - whose
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aee0-fc99-72dd-98e2-380e96267349, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The checks hold: bridgeERC20 needs the ECDSA signer and pulls from deposit addresses; the 0.115 ETH comes from deposit addresses that self-destruct to the router, not from a signature."
  claims: "a79bc4ce7b88f6542cc95fc2323716d8cb594a33ad3e33cc104dc3fab6aed1d3"
related:
- t2brouter-07042134-rotate-signer-before-migrating
---

## What happens

This router bridges tokens users park at deposit addresses when one stored key signs the bridge data and the fee with ECDSA. A quantum attacker who derives that key can sign off a user's whole deposit as fees, or send it through a route of its choice; it cannot take the ETH the router holds.

## Evidence

- [bridgeERC20](https://etherscan.io/address/0x07042134d4dc295cbf3ab08a4a0eff847a528171#code) recovers the signer with ECDSA and requires the stored signer, then pulls the amount and the fee from the deposit address.
- The [signer](https://etherscan.io/address/0xc59e6c029d6d63e123c6ca05ce44c717b0089755) has approved more than 17,000 calls.
- The [owner](https://etherscan.io/address/0x0e1b5ab67af1c99f8c7ebc71f41f75d4d6211e53) can set another signer, who still signs with ECDSA.

## Reviewer notes

### Mechanism

bridgeERC20 (T2BRouter.sol 87-166) takes fees, nonce and bridgeData from the signed message, pulls t2bRequest.amount + fees from the user's deposit address, pays the fees to feeTakerAddress and calls the Socket gateway with bridgeData. The deposit address is bound to its recipient and chain, but nothing caps the fee or the route's terms. The router isn't a proxy. The 0.115259 ETH it holds is not moved by a signature: T2BApproval destroys itself at setup and sends its ETH to the router (T2BApproval.sol:31), and only the owner's rescueFunds moves it. Users had sent the ETH to deposit addresses, so whose is users. Rated MEDIUM (exposure rubric, step 3): a new router that deposit addresses approve.

### Checks

- eth_getCode at block 26,700,000: 9,363 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x0e1b5ab67af1c99f8c7ebc71f41f75d4d6211e53
- Sourcify for 0x07042134d4dc295cbf3ab08a4a0eff847a528171: verified, name T2BRouter
- value at block 26,700,000: 0.12 ETH + 0 priced tokens = $180
- Ruled out: a caller check: bridgeERC20 does not restrict who submits.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.
- Guards on bridgeERC20 at the block: the stored signer, its next nonce and a registered route verifier, which parses the bridge data; no pause exists. The path is live.
- The router holds 0.115259463257931833 ETH at block 26,700,000 (eth-held). Deposit addresses are T2BApproval contracts that destroy themselves at setup and send their ETH to the router (whose-src); one user sent 0.03361 ETH to such an address (user-eth). rescueFunds is onlyOwner and sends to an address the owner names (rescue).

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: second reading: guards checked, MEDIUM proposal kept (step 3: a new router, since deposit addresses approve only this one); whose of the 0.12 ETH is open.
- 2026-12-25: question answered: the 0.12 ETH comes from deposit addresses self-destructing to the router after users sent it ETH, so whose is users; a forged signature does not move it; MEDIUM kept (step 3: a new router).
