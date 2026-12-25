---
id: facetethscriptionbridgev6-2cdb0e0c-signer-key
format: 2
title: "Facet bridge releases ethscriptions on one ECDSA signer key"
status: confirmed
severity: MEDIUM
justification: "One forged key withdraws the ethscriptions users deposited; a 2-of-3 Safe can upgrade the bridge."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x2cdb0e0ce0ceee4c788f243698694d241df1655d"
  name: "FacetEthscriptionBridgeV6"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2cdb0e0ce0ceee4c788f243698694d241df1655d#code
  proxy_of: "0x9b68539cea9c680775e6c6f93841112d4c38d92a"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x10d53eb2d7473860d73600e05c0e285692bcee61"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check a post-quantum signature on each withdrawal."
evidence_level: executed
checks:
- id: "ecdsa-w"
  source: "0x9b68539cea9c680775e6c6f93841112d4c38d92a"
  file: "src/FacetEthscriptionBridgeV6.sol"
  line: 102
  has: "address signer = hashedMessage.recoverCalldata(req.signature);"
  says: "withdraw recovers the signer of the request with ECDSA"
  for:
  - evidence-1
  - what
- id: "match-w"
  source: "0x9b68539cea9c680775e6c6f93841112d4c38d92a"
  file: "src/FacetEthscriptionBridgeV6.sol"
  line: 104
  has: "require(signer == s().signerAddress, \"Invalid signature\");"
  says: "withdraw requires the recovered address to be the stored signer"
  for:
  - evidence-1
  - what
- id: "ecdsa-d"
  source: "0x9b68539cea9c680775e6c6f93841112d4c38d92a"
  file: "src/FacetEthscriptionBridgeV6.sol"
  line: 160
  has: "address signer = hashedMessage.recoverCalldata(deposit.signature);"
  says: "confirmDeposit recovers the signer of the confirmation with ECDSA"
  for:
  - evidence-1
- id: "match-d"
  source: "0x9b68539cea9c680775e6c6f93841112d4c38d92a"
  file: "src/FacetEthscriptionBridgeV6.sol"
  line: 162
  has: "require(signer == s().signerAddress, \"Invalid signature\");"
  says: "confirmDeposit requires the recovered address to be the stored signer"
  for:
  - evidence-1
- id: "setsigner"
  source: "0x9b68539cea9c680775e6c6f93841112d4c38d92a"
  file: "src/FacetEthscriptionBridgeV6.sol"
  lines: [223, 225]
  has: "function setSigner(address signer) external onlyAdmin {"
  says: "the admin can replace the signer key"
  for:
  - evidence-2
- id: "onlyadmin"
  source: "0x9b68539cea9c680775e6c6f93841112d4c38d92a"
  file: "src/FacetEthscriptionBridgeV6.sol"
  line: 69
  has: "require(msg.sender == s().adminAddress, \"Not admin\");"
  says: "onlyAdmin admits only the stored admin"
  for:
  - evidence-2
- id: "admin"
  call: "0x2cdb0e0ce0ceee4c788f243698694d241df1655d"
  fn: "getAdmin()(address)"
  is: "0x10d53eb2d7473860d73600e05c0e285692bcee61"
  says: "the bridge's admin is this Safe"
  for:
  - evidence-2
  - justification
  - action
- id: "threshold"
  call: "0x10d53eb2d7473860d73600e05c0e285692bcee61"
  fn: "getThreshold()(uint256)"
  is: "2"
  says: "the admin Safe needs 2 signatures"
  for:
  - evidence-2
  - justification
  - action
- id: "release"
  source: "0x9b68539cea9c680775e6c6f93841112d4c38d92a"
  file: "src/FacetEthscriptionBridgeV6.sol"
  lines: [121, 124]
  has: "emit ethscriptions_protocol_TransferEthscription("
  says: "withdraw emits the ethscription transfer to the request's recipient"
  for:
  - what
- id: "deposit"
  source: "0x9b68539cea9c680775e6c6f93841112d4c38d92a"
  file: "src/FacetEthscriptionBridgeV6.sol"
  line: 247
  has: "s().pendingDepositHash[msg.sender] = keccak256(msg.data);"
  says: "users record their ethscription deposits through the fallback"
  for:
  - what
- id: "factory"
  call: "0x0000000000006396ff2a80c067f99b3d2ab4df24"
  fn: "adminOf(address)(address)"
  args: ["0x2cdb0e0ce0ceee4c788f243698694d241df1655d"]
  is: "0x10d53eb2d7473860d73600e05c0e285692bcee61"
  says: "the Solady ERC1967Factory names the Safe as the proxy's upgrade admin"
  for:
  - justification
  - action
  - upgradeable
  - admin
- id: "proxycode"
  bytecode: "0x2cdb0e0ce0ceee4c788f243698694d241df1655d"
  has: "6396ff2a80c067f99b3d2ab4df24"
  says: "the proxy's code lets the ERC1967Factory upgrade it"
  for:
  - upgradeable
- id: "signer"
  call: "0x2cdb0e0ce0ceee4c788f243698694d241df1655d"
  fn: "getSigner()(address)"
  is: "0x860a886fa0691e8f42bb17e4647403d194e022fa"
  says: "the stored signer key at the block"
  for:
  - notes
  - justification
- id: "signercode"
  code: "0x860a886fa0691e8f42bb17e4647403d194e022fa"
  is: "empty"
  says: "the signer's account has no code at the block"
  for:
  - notes
  - justification
- id: "owners"
  call: "0x10d53eb2d7473860d73600e05c0e285692bcee61"
  fn: "getOwners()(address[])"
  is: ["0x442be0f0d9997220bc4a8d2b4ec36fc3cac5bf28", "0x6232ec92423d0bcd64ebf3996699270aa7be65da", "0xb6febe927b92122be379fc062740aae14e562cd0"]
  says: "the admin Safe has 3 owners"
  for:
  - notes
  - justification
- id: "wenabled"
  call: "0x2cdb0e0ce0ceee4c788f243698694d241df1655d"
  fn: "getWithdrawalEnabled()(bool)"
  is: "true"
  says: "withdrawals are enabled at the block"
  for:
  - notes
  - justification
- id: "denabled"
  call: "0x2cdb0e0ce0ceee4c788f243698694d241df1655d"
  fn: "getDepositEnabled()(bool)"
  is: "true"
  says: "deposits are enabled at the block"
  for:
  - notes
  - justification
- id: "cancelblock"
  call: "0x2cdb0e0ce0ceee4c788f243698694d241df1655d"
  fn: "getCancelBlockNumber()(uint256)"
  is: "26331137"
  says: "signatures were last cancelled at block 26,331,137"
  for:
  - notes
  - justification
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa6c-fa11-722c-9c9b-9765603d93a4, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw and confirmDeposit require the stored codeless signer; withdrawals and deposits enabled; a 2-of-3 Safe replaces the signer and upgrades"
  claims: "1e9231e214767132a04ac56d385bd6b8537ce3ab213f3055b71d95f0c42dad4b"
related:
- facetethscriptionbridgev6-2cdb0e0c-rotate-signer-before-migrating
---

## What happens

This bridge holds ethscriptions that users deposited, and releases them when one stored key has signed the withdrawal with ECDSA. A quantum attacker who derives that key can withdraw them to itself.

## Evidence

- [withdraw and confirmDeposit](https://etherscan.io/address/0x9b68539cea9c680775e6c6f93841112d4c38d92a#code) recover the signature with ECDSA and require it to match the stored signer.
- [setSigner](https://etherscan.io/address/0x9b68539cea9c680775e6c6f93841112d4c38d92a#code) lets the admin, a [2-of-3 Safe](https://etherscan.io/address/0x10d53eb2d7473860d73600e05c0e285692bcee61), replace the signer key.

## Reviewer notes

### Mechanism

The address is a Solady ERC1967Factory proxy of FacetEthscriptionBridgeV6. withdraw (lines 83-140) and confirmDeposit (lines 142-191) hash an EIP-712 message, recover the signer with Solady recoverCalldata and require it to equal the stored signerAddress (lines 104, 162). withdraw then emits the ethscription transfer event to the recipient and sends a Facet transaction; confirmDeposit matches the deposit hash users recorded through the fallback (line 247) and bridges them in on Facet. setSigner (lines 223-225, onlyAdmin) replaces the key; the admin is a Safe 1.5.0 with 3 owners and threshold 2, and the same Safe is the proxy's admin at the factory. Rated MEDIUM (exposure rubric, step 3): a contract upgrade by the admin Safe. The path is live at the block: withdrawals and deposits are enabled, signatures were last cancelled at block 26,331,137, and the signer key has no code.

### Checks

- eth_getCode at block 26,700,000: 121 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x9b68539cea9c680775e6c6f93841112d4c38d92a
- EIP-1967 admin slot empty and no upgrade function in the implementation; upgradeable left empty
- Sourcify and Etherscan (a Similar Match only) for 0x2cdb0e0ce0ceee4c788f243698694d241df1655d: not verified; Etherscan shows only a Similar Match of 0x0272ea8cf3572f818bb0b00b0d3d3b33f9b4b1f6, a lead
- Sourcify for 0x9b68539cea9c680775e6c6f93841112d4c38d92a: verified, name FacetEthscriptionBridgeV6
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

- 2026-12-24: confirmed by a second reader: the signer, the enable flags, the cancel block and the admin Safe read at the block; MEDIUM kept (exposure rubric, step 3: an upgrade by the admin Safe).