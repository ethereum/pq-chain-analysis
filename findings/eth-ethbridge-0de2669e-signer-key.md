---
id: eth-ethbridge-0de2669e-signer-key
format: 2
title: "Token bridge takes its fee quotes on one forgeable ECDSA signer key"
status: confirmed
severity: LOW
justification: "Forging the quote only lowers the sender's fee; the admin can replace the check."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x0de2669e8a7a6f6cc0cbd3cf2d1eead89e243208"
  name: "ETH_EthBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0de2669e8a7a6f6cc0cbd3cf2d1eead89e243208#code
  proxy_of: "0xceaa330f7085f2aac57260101d0d26c977b463ba"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xb6db3c082d25c0dc26602334b5f3d270091dc422"
value:
  usd: 40
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Replace the fee quotes with ones that carry a post-quantum signature."
evidence_level: source
checks:
- id: "recover"
  source: "0xceaa330f7085f2aac57260101d0d26c977b463ba"
  file: "contracts/common/CommonBridge.sol"
  line: 375
  has: "(signer, ) = ECDSA.tryRecover(messageHash, signature);"
  says: "feeCheck recovers a signer with ECDSA"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "match"
  source: "0xceaa330f7085f2aac57260101d0d26c977b463ba"
  file: "contracts/common/CommonBridge.sol"
  line: 376
  has: "if (hasRole(FEE_PROVIDER_ROLE, signer))"
  says: "the recovered address must be a holder of its signing role"
  for:
  - what
  - evidence-1
- id: "setter"
  selector: "0xceaa330f7085f2aac57260101d0d26c977b463ba"
  fn: "grantRole(bytes32,address)"
  says: "the code has grantRole"
  for:
  - evidence-2
  - justification
- id: "relay-only"
  source: "0xceaa330f7085f2aac57260101d0d26c977b463ba"
  file: "contracts/networks/ETH_EthBridge.sol"
  line: 17
  has: "function submitTransferUntrustless(uint eventId, CommonStructs.Transfer[] calldata transfers) public onlyRole(RELAY_ROLE) whenNotPaused {"
  says: "transfers in are submitted by the relay role's own call, with no signature"
  for:
  - what
  - notes
- id: "locks-in"
  source: "0xceaa330f7085f2aac57260101d0d26c977b463ba"
  file: "contracts/common/CommonBridge.sol"
  line: 157
  has: "IERC20(tokenThisAddress).safeTransferFrom(msg.sender, address(this), amount);"
  says: "a transfer out locks the user's tokens in the bridge"
  for:
  - whose
- id: "fees-out"
  source: "0xceaa330f7085f2aac57260101d0d26c977b463ba"
  file: "contracts/common/CommonBridge.sol"
  line: 154
  has: "(sent, ) = payable(bridgeFeeRecipient).call{value: bridgeFee}(\"\");"
  says: "the fees leave at once for their recipients"
  for:
  - whose
  - justification
- id: "not-paused"
  call: "0x0de2669e8a7a6f6cc0cbd3cf2d1eead89e243208"
  fn: "paused()(bool)"
  is: false
  says: "the bridge is not paused at the block"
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
  note: "tools/verify_card.py, another model, from --prepare: feeCheck tryRecovers the quote and requires FEE_PROVIDER_ROLE (CommonBridge.sol:375-376); it only sets fees that leave at once; transfers in are the relay role's calls"
  claims: "9cc6cb21fa8064a73fdc495175ec5de0155ea1986cebd60c1f76396adf7b6e0d"
related:
- eth-ethbridge-0de2669e-rotate-signer-before-migrating
---

## What happens

This bridge takes a fee quote signed with ECDSA by a key with its fee role when a user sends tokens out. A quantum attacker who derives that key can sign its own quotes and pay almost no fee. Nothing the bridge holds leaves on this signature.

## Evidence

- [feeCheck](https://etherscan.io/address/0xceaa330f7085f2aac57260101d0d26c977b463ba#code) recovers the quote's signer with ECDSA and requires the fee provider role.
- The role's admin can [grant it](https://etherscan.io/address/0xceaa330f7085f2aac57260101d0d26c977b463ba#code) to another key, which still signs with ECDSA.

## Reviewer notes

### Mechanism

feeCheck (CommonBridge.sol 365) runs when a user sends a transfer and compares the recovered signer with FEE_PROVIDER_ROLE. Releases go through the relay role's own calls. Rated LOW (exposure rubric): the check guards only the fee.

### Checks

- eth_getCode at block 26,700,000: 8,105 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xceaa330f7085f2aac57260101d0d26c977b463ba
- EIP-1967 admin slot at block 26,700,000: 0xb6db3c082d25c0dc26602334b5f3d270091dc422
- Sourcify for 0x0de2669e8a7a6f6cc0cbd3cf2d1eead89e243208: verified, name ProxyMultiSig
- Sourcify for 0xceaa330f7085f2aac57260101d0d26c977b463ba: verified, name ETH_EthBridge
- value at block 26,700,000: 0.00 ETH + 3 priced tokens = $40
- Ruled out: a payout on this signature: none.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.
- Guards on withdraw at the block: whenNotPaused, a registered token, msg.value equal to the quoted fees and a quote signed by a fee provider; the fees leave at once. whose: what the bridge keeps is users' locked tokens.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: second reading: the relay path, the fee flow and whose checked; LOW kept (exposure rubric: the check guards only the fee).
