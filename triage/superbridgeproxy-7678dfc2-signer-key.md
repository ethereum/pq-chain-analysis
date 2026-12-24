---
id: superbridgeproxy-7678dfc2-signer-key
format: 2
title: "Superbridge router makes any call on one fixed key's forgeable signature"
status: candidate
severity: MEDIUM
justification: "One forged key spends the tokens users still approve to it; the admin's owner can upgrade."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x7678dfc2406ac2d60f174813e8a79f2b69861455"
  name: "SuperbridgeProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7678dfc2406ac2d60f174813e8a79f2b69861455#code
  proxy_of: "0xb4fd48038f0ad22155497f182052c94ab851c596"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x2ce80c468927a3274db3c31025ec1ac14be013b8"
value:
  usd: 1
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the router to check a post-quantum signature, and ask users to clear their approvals."
evidence_level: source
checks:
- id: "name"
  source: "0xb4fd48038f0ad22155497f182052c94ab851c596"
  file: "SuperbridgeProxy.sol"
  line: 1743
  has: "contract SuperbridgeProxy is OwnableUpgradeable, ReentrancyGuardUpgradeable {"
  says: "the verified implementation names itself SuperbridgeProxy"
  for: [notes]
- id: "sig"
  source: "0xb4fd48038f0ad22155497f182052c94ab851c596"
  file: "SuperbridgeProxy.sol"
  lines: [1841, 1850]
  has: "== 0xD410910E6CDEc5975Fa8D46e575Af3c3Ebb0ca3d,"
  says: "the recovered signer must equal one address fixed in the code, with no other check"
  for: [what, evidence-1, justification, action]
- id: "erc20-sig"
  source: "0xb4fd48038f0ad22155497f182052c94ab851c596"
  file: "SuperbridgeProxy.sol"
  lines: [1783, 1793]
  has: "_validateSignature("
  says: "callErc20 validates the signature first"
  for: [what, evidence-1]
- id: "eth-sig"
  source: "0xb4fd48038f0ad22155497f182052c94ab851c596"
  file: "SuperbridgeProxy.sol"
  line: 1830
  has: "_validateSignature(abi.encode(address(this), block.chainid, params, call), signature);"
  says: "callEth validates the signature first"
  for: [evidence-1]
- id: "fee"
  source: "0xb4fd48038f0ad22155497f182052c94ab851c596"
  file: "SuperbridgeProxy.sol"
  line: 1800
  has: "tokenParams.total - tokenParams.amount,"
  says: "the difference between total and amount is the fee"
  for: [notes, whose]
- id: "pull"
  source: "0xb4fd48038f0ad22155497f182052c94ab851c596"
  file: "SuperbridgeProxy.sol"
  line: 1806
  has: "msg.sender, address(this), tokenParams.total"
  says: "the contract pulls the total from the user"
  for: [what, justification, whose]
- id: "approve"
  source: "0xb4fd48038f0ad22155497f182052c94ab851c596"
  file: "SuperbridgeProxy.sol"
  line: 1814
  has: "_setApprovals(tokenParams.token, tokenParams.bridge, tokenParams.amount);"
  says: "only the amount is approved to the bridge, so the fee stays here"
  for: [notes, whose]
- id: "withdraw"
  source: "0xb4fd48038f0ad22155497f182052c94ab851c596"
  file: "SuperbridgeProxy.sol"
  lines: [1762, 1764]
  has: "address(0x518ACAF4658Ec61Abe35B5566CFf18C6F19CAb9d),"
  says: "the owner sweeps held tokens to the operator's fixed address"
  for: [notes, whose]
- id: "tx-use"
  tx: "0x73b238a0cbb1eb7f471b43421a34becf3cc5c60ed6a85432d536e0d62bb79c4d"
  to: "0x7678dfc2406ac2d60f174813e8a79f2b69861455"
  ok: true
  says: "a callErc20 call straight to this proxy succeeded"
  for: [what]
- id: "any-call"
  source: "0xb4fd48038f0ad22155497f182052c94ab851c596"
  file: "SuperbridgeProxy.sol"
  lines: [1814, 1818]
  has: "(bool success, bytes memory result) = call.to.call{value: call.value}(call.data);"
  says: "callErc20 makes the signed call"
  for: [what, evidence-2, justification]
- id: "target"
  source: "0xb4fd48038f0ad22155497f182052c94ab851c596"
  file: "SuperbridgeProxy.sol"
  lines: [1856, 1859]
  has: "require(call.to != address(this), \"invalid call.to\");"
  says: "only the router itself is refused as a target"
  for: [what, evidence-2, notes]
- id: "proxy-admin"
  storage: "0x7678dfc2406ac2d60f174813e8a79f2b69861455"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x0000000000000000000000002ce80c468927a3274db3c31025ec1ac14be013b8"
  says: "the proxy's admin contract is 0x2ce8…13b8"
  for: [evidence-3, justification, action, notes]
- id: "upgrader"
  call: "0x2ce80c468927a3274db3c31025ec1ac14be013b8"
  fn: "owner()(address)"
  is: "0xfb8f058ba0b707f20134863dc0c7fa0c2c821129"
  says: "the admin contract's owner is 0xfb8f…1129"
  for: [evidence-3, justification, action, notes]
- id: "do-upgrade"
  call: "0x2ce80c468927a3274db3c31025ec1ac14be013b8"
  data: "0x99a88ec40000000000000000000000007678dfc2406ac2d60f174813e8a79f2b69861455000000000000000000000000b4fd48038f0ad22155497f182052c94ab851c596"
  from: "0xfb8f058ba0b707f20134863dc0c7fa0c2c821129"
  is: "0x"
  says: "an upgrade of this proxy passes when 0xfb8f…1129 calls the admin contract"
  for: [evidence-3, justification, action, notes]
- id: "do-upgrade-other"
  call: "0x2ce80c468927a3274db3c31025ec1ac14be013b8"
  data: "0x99a88ec40000000000000000000000007678dfc2406ac2d60f174813e8a79f2b69861455000000000000000000000000b4fd48038f0ad22155497f182052c94ab851c596"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [evidence-3, justification, action, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- superbridgeproxy-7678dfc2-signer-upgrade-only
---

## What happens

This router pulls a user's tokens and calls a bridge named in terms that one key, fixed in its code, signed with ECDSA. A quantum attacker who derives that key can sign any call, such as one that moves tokens other users still approve to the router.

## Evidence

- [_validateSignature](https://etherscan.io/address/0xb4fd48038f0ad22155497f182052c94ab851c596#code) recovers the signer with ECDSA and requires the address written in the code.
- [callErc20](https://etherscan.io/address/0x7678dfc2406ac2d60f174813e8a79f2b69861455#code) then makes the signed call, to any contract but itself.
- The [proxy admin's owner](https://etherscan.io/address/0xfb8f058ba0b707f20134863dc0c7fa0c2c821129) can upgrade the code to replace the key.

## Reviewer notes

### Mechanism

callErc20 (1783-1822) and callEth (1824-1839) run _validateSignature (1841-1850), then call.to.call(call.data). _validateCall (1856-1859) refuses only the router itself as a target, so a forged signature lets the router call transferFrom on a token for any account that approved it, or transfer for the fees it holds. The signer is a constant in the implementation. Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade by the proxy admin's owner.

### Checks

- eth_getCode at block 26,700,000: 2,555 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xb4fd48038f0ad22155497f182052c94ab851c596
- EIP-1967 admin slot at block 26,700,000: 0x2ce80c468927a3274db3c31025ec1ac14be013b8
- Sourcify for 0x7678dfc2406ac2d60f174813e8a79f2b69861455: verified, name TransparentUpgradeableProxy
- Etherscan for 0xb4fd48038f0ad22155497f182052c94ab851c596: verified, name SuperbridgeProxy
- value at block 26,700,000: 0.00 ETH + 3 priced tokens = $1
- Ruled out: a limit on the signed call's target: only the router's own address is refused.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
