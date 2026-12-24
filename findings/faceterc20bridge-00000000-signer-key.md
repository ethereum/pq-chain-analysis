---
id: faceterc20bridge-00000000-signer-key
format: 2
title: "Facet bridge pays withdrawals on one forgeable ECDSA signer key"
status: confirmed
severity: MEDIUM
justification: "One forged key withdraws the bridge's tokens; its admin, a 2-signature Safe, can upgrade it."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x00000000000001a49e2dac26e7a55efb3f8fc0b6"
  name: "FacetERC20Bridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x00000000000001a49e2dac26e7a55efb3f8fc0b6#code
  proxy_of: "0xbd03b56bfa4b1b4a6e4676672352b4a4284640ee"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xb2b01decb6cd36e7396b78d3744482627f22c525"
value:
  usd: 230
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check a post-quantum signature on withdrawals."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0xbd03b56bfa4b1b4a6e4676672352b4a4284640ee"
  file: "src/FacetERC20Bridge.sol"
  line: 132
  has: "address signer = hashedMessage.recoverCalldata(req.signature);"
  says: "withdraw recovers the signer of the request with ECDSA"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "compare"
  source: "0xbd03b56bfa4b1b4a6e4676672352b4a4284640ee"
  file: "src/FacetERC20Bridge.sol"
  line: 134
  has: "require(signer == s().signerAddress, \"Invalid signature\");"
  says: "the recovered address must equal the stored signer"
  for:
  - what
  - evidence-1
- id: "payout"
  source: "0xbd03b56bfa4b1b4a6e4676672352b4a4284640ee"
  file: "src/FacetERC20Bridge.sol"
  line: 140
  has: "req.tokenSmartContract.safeTransfer(req.recipient, req.amount);"
  says: "a withdrawal that passes sends the bridge's tokens to the recipient"
  for:
  - what
  - evidence-1
- id: "depositin"
  source: "0xbd03b56bfa4b1b4a6e4676672352b4a4284640ee"
  file: "src/FacetERC20Bridge.sol"
  line: 74
  has: "tokenSmartContract.safeTransferFrom(msg.sender, address(this), amount);"
  says: "the tokens the bridge holds come from users' deposits"
  for:
  - what
  - whose
- id: "setter"
  source: "0xbd03b56bfa4b1b4a6e4676672352b4a4284640ee"
  file: "src/FacetERC20Bridge.sol"
  lines: [172, 174]
  has: "function setSigner(address signer) external onlyAdmin {"
  says: "setSigner replaces the stored signer, admin only"
  for:
  - notes
- id: "signer"
  call: "0x00000000000001a49e2dac26e7a55efb3f8fc0b6"
  fn: "getSigner()(address)"
  is: "0x314d660b083675f415ccaa9c545feedf377d1006"
  says: "the stored signer key"
  for:
  - what
  - evidence-2
  - justification
- id: "wenabled"
  call: "0x00000000000001a49e2dac26e7a55efb3f8fc0b6"
  fn: "getWithdrawalEnabled()(bool)"
  is: true
  says: "withdrawals are enabled"
  for:
  - evidence-2
- id: "admin"
  call: "0x00000000000001a49e2dac26e7a55efb3f8fc0b6"
  fn: "adminOfProxy()(address)"
  is: "0xb2b01decb6cd36e7396b78d3744482627f22c525"
  says: "the proxy's admin, who alone can call setSigner"
  for:
  - evidence-3
  - justification
  - admin
- id: "factoryadmin"
  call: "0x0000000000006396ff2a80c067f99b3d2ab4df24"
  fn: "adminOf(address)(address)"
  args: ["0x00000000000001a49e2dac26e7a55efb3f8fc0b6"]
  is: "0xb2b01decb6cd36e7396b78d3744482627f22c525"
  says: "Solady's ERC1967Factory records the Safe as this proxy's admin"
  for:
  - evidence-3
  - justification
- id: "factoryupgrade"
  source: "0xbd03b56bfa4b1b4a6e4676672352b4a4284640ee"
  file: "lib/solady/src/utils/ERC1967Factory.sol"
  lines: [103, 106]
  has: "function upgrade(address proxy, address implementation) public payable {"
  says: "the factory lets a proxy's admin upgrade it"
  for:
  - evidence-3
  - justification
  - action
  - upgradeable
- id: "threshold"
  call: "0xb2b01decb6cd36e7396b78d3744482627f22c525"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "the admin Safe needs 2 owner signatures"
  for:
  - evidence-3
- id: "eoa-gate"
  source: "0xbd03b56bfa4b1b4a6e4676672352b4a4284640ee"
  file: "src/FacetERC20Bridge.sol"
  lines: [115, 116]
  has: "require(s().withdrawEnabled, \"Withdraw disabled\");"
  says: "withdraw takes a key account's own call while withdrawals are enabled"
  for:
  - notes
- id: "switch"
  source: "0xbd03b56bfa4b1b4a6e4676672352b4a4284640ee"
  file: "src/FacetERC20Bridge.sol"
  line: 154
  has: "function setWithdrawEnabled(bool enabled) external onlyAdmin {"
  says: "the admin can switch withdrawals off"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa0c-fe38-727a-b2a4-cbbf3fbd287f, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw recovers the request with ECDSA against the stored signer and pays the named recipient (FacetERC20Bridge.sol:132-140); withdrawals enabled; the Safe upgrades via the factory"
  claims: "a8cfb980c3538fbee39824ea3e987b9350580a2c86730032a51209d47199e877"
related:
- faceterc20bridge-00000000-rotate-signer-before-migrating
---

## What happens

This bridge holds tokens users sent to the Facet chain. It pays a withdrawal signed with ECDSA by one stored key. A quantum attacker who derives that key can sign withdrawals of all the tokens to any address.

## Evidence

- [withdraw](https://etherscan.io/address/0xbd03b56bfa4b1b4a6e4676672352b4a4284640ee#code) recovers the request's signer with ECDSA, requires the stored signer and pays the recipient it names.
- The bridge stores [one signer](https://etherscan.io/address/0x314d660b083675f415ccaa9c545feedf377d1006), and withdrawals are on.
- Its admin is a [2-signature Safe](https://etherscan.io/address/0xb2b01decb6cd36e7396b78d3744482627f22c525), which can also upgrade it.

## Reviewer notes

### Mechanism

withdraw (lines 112-152) builds an EIP-712 hash, recovers it with recoverCalldata, compares it with signerAddress, marks the id used and transfers the tokens. setSigner is the admin's; another signer still uses ECDSA. The proxy comes from Solady's ERC1967Factory, where the same admin can upgrade it. Rated MEDIUM (exposure rubric, step 3): the scheme is in the proxy's code, so the fix is an upgrade.

### Checks

- eth_getCode at block 26,700,000: 121 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xbd03b56bfa4b1b4a6e4676672352b4a4284640ee
- EIP-1967 admin slot empty and no upgrade function in the implementation; the upgrade runs through the factory, whose record names the Safe
- Etherscan for 0x00000000000001a49e2dac26e7a55efb3f8fc0b6: verified, name FacetERC20Bridge
- Sourcify for 0xbd03b56bfa4b1b4a6e4676672352b4a4284640ee: verified, name FacetERC20Bridge
- value at block 26,700,000: 0.00 ETH + 5 priced tokens = $230
- Ruled out: a switch that stops withdrawals: withdrawals are enabled.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.
- Guards on withdraw at the block: msg.sender == tx.origin, withdrawEnabled true, an unused withdrawal id and a block hash that is zero or matches. The path is live; the admin Safe can switch it off.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: second reading: guards checked; MEDIUM kept (step 3: the Safe's upgrade through the factory).
