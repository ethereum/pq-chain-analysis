---
id: contract-353b0098-signer-key
format: 2
title: "Bridge fee rests on a quote signed with one forgeable oracle key"
status: confirmed
severity: LOW
justification: "Forging the quote only lowers a depositor's fee; the admin can replace the key by a direct call."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x353b0098a50cfcdf46a1fbd7d51bd4ec9a407d54"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x353b0098a50cfcdf46a1fbd7d51bd4ec9a407d54#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 15
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Deploy a fee handler that checks its quotes with a post-quantum signature."
evidence_level: executed
checks:
- id: "caller"
  bytecode: "0x353b0098a50cfcdf46a1fbd7d51bd4ec9a407d54"
  has: "6001546001600160a01b0316331480610f1157506002546001600160a01b031633145b"
  says: "collectFee accepts only the address in slot 1 (bridge) or slot 2 (fee router) as caller"
  for: [what, evidence-1]
- id: "recover"
  bytecode: "0x353b0098a50cfcdf46a1fbd7d51bd4ec9a407d54"
  has: "5b600061105084846113e6565b9050816001600160a01b0316816001600160a01b031614610aa45760405162461bcd60e51b8152602060048201526011602482015270496e76616c6964207369676e6174757265"
  says: "the check at 0x1044 recovers the signature and reverts 'Invalid signature' unless it equals the expected address passed in"
  for: [what, evidence-1, justification, action]
- id: "ecrecover"
  bytecode: "0x353b0098a50cfcdf46a1fbd7d51bd4ec9a407d54"
  has: "60019060a0016020604051602081039080840390855afa"
  says: "the recovery is a static call to precompile 1 with all remaining gas"
  for: [what, evidence-1]
- id: "rotate"
  bytecode: "0x353b0098a50cfcdf46a1fbd7d51bd4ec9a407d54"
  has: "5b61086c600033610838565b6108885760405162461bcd60e51b81526004016104609061180a565b600380546001600160a01b0319166001600160a01b038316908117909155"
  says: "setFeeOracle reverts unless the caller holds the default admin role, then writes the new oracle to slot 3"
  for: [evidence-2, justification]
- id: "withdraw"
  bytecode: "0x353b0098a50cfcdf46a1fbd7d51bd4ec9a407d54"
  has: "5b610655600033610838565b6106715760405162461bcd60e51b81526004016104609061180a565b47806106b6"
  says: "withdrawFeeNative is admin-only and takes the whole ETH balance"
  for: [notes, justification]
- id: "oracle"
  storage: "0x353b0098a50cfcdf46a1fbd7d51bd4ec9a407d54"
  slot: "0x3"
  is: "0x000000000000000000000000e6a5f2a2c6d8727c7cf8b6b5ac4c68b4760e5811"
  says: "the stored fee oracle is 0xe6a5f2a2..."
  for: [what, evidence-1]
- id: "admin"
  call: "0x353b0098a50cfcdf46a1fbd7d51bd4ec9a407d54"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0xfc7642852701456d19f2db721cc94ce90da71f86"]
  is: "true"
  says: "0xfc764285... holds the default admin role"
  for: [evidence-2]
- id: "set-tx"
  tx: "0x7dc73fb7eb04436d961b170684ef4874f3cf2e4234cf908553437acd4d02a96c"
  to: "0x353b0098a50cfcdf46a1fbd7d51bd4ec9a407d54"
  ok: true
  says: "the admin's setFeeOracle call that installed the current oracle succeeded"
  for: [evidence-2]
- id: "recover-slot"
  bytecode: "0x353b0098a50cfcdf46a1fbd7d51bd4ec9a407d54"
  has: "600354610db29183916001600160a01b0316611044"
  says: "collectFee passes the oracle in slot 3 as the expected address to the check at 0x1044"
  for: [what, evidence-1]
- id: "route"
  call: "0x9cbf67a2fa2d22db07eae02d55d3d5a5543dbf61"
  data: "0x7826f1b700000000000000000000000000000000000000000000000000000000000000380000000000000000000000fd4f2caf941b6d737382dce420b368de3fc7f2d401"
  is: "0x000000000000000000000000353b0098a50cfcdf46a1fbd7d51bd4ec9a407d54"
  says: "the fee router sends fees for domain 56 and this resource to this address"
  for: [notes]
- id: "bridge-router"
  call: "0x13c51fc3fc9710cea11cd85cd362e353161f6a67"
  fn: "_feeHandler()(address)"
  is: "0x9CbF67a2Fa2D22DB07eAE02D55D3d5A5543DBF61"
  says: "the bridge's fee handler is the router"
  for: [notes]
- id: "fee-tx"
  tx: "0xe8cb96deed10d3c6b0fee837dafa75a8abb06da2aade64b5cc849acb82ef8b0c"
  to: "0x13c51fc3fc9710cea11cd85cd362e353161f6a67"
  says: "latest fee deposit (block 21,300,577) carried a 7-word quote whose plain keccak256 signature recovered to the slot 3 oracle"
  for: [what, notes]
- id: "quote-pass"
  call: "0x353b0098a50cfcdf46a1fbd7d51bd4ec9a407d54"
  from: "0x9cbf67a2fa2d22db07eae02d55d3d5a5543dbf61"
  data: "0xf8d8ae7000000000000000000000000070fe312d15c17b680f2d63157bc301b345f85bd9000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000380000000000000000000000fd4f2caf941b6d737382dce420b368de3fc7f2d40100000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000005400000000000000000000000000000000000000000000000a2a9a49b765c1c775000000000000000000000000000000000000000000000000000000000000001470fe312d15c17b680f2d63157bc301b345f85bd900000000000000000000000000000000000000000000000000000000000000000000000000000000000001410000000000000000000000000000000000000000000000000000000000030d40000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000773594000000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000380000000000000000000000a47ef2636163fc4b19241d1796165f066c630611026899168561e7ed99de986e6e1acb14cdeabe5ed4d8824ea7bb669d268e6fb34d75bcea4950381874c6a03f2a23732bbcfc43556fa5c001954393b71b25e1a1b11c00000000000000000000000000000000000000000000000a2a9a49b765c1c77500000000000000000000000000000000000000000000000000000000000000"
  override: {"0x353b0098a50cfcdf46a1fbd7d51bd4ec9a407d54": {"stateDiff": {"0x0000000000000000000000000000000000000000000000000000000000000003": "0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf"}}}
  is: "0x"
  says: "collectFee accepts a forged 0-wei fee quote signed by a test key once slot 3 holds that key"
  for: [what, evidence-1, notes]
- id: "quote-refused"
  call: "0x353b0098a50cfcdf46a1fbd7d51bd4ec9a407d54"
  from: "0x9cbf67a2fa2d22db07eae02d55d3d5a5543dbf61"
  data: "0xf8d8ae7000000000000000000000000070fe312d15c17b680f2d63157bc301b345f85bd9000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000380000000000000000000000fd4f2caf941b6d737382dce420b368de3fc7f2d40100000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000005400000000000000000000000000000000000000000000000a2a9a49b765c1c775000000000000000000000000000000000000000000000000000000000000001470fe312d15c17b680f2d63157bc301b345f85bd900000000000000000000000000000000000000000000000000000000000000000000000000000000000001410000000000000000000000000000000000000000000000000000000000030d40000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000773594000000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000380000000000000000000000a47ef2636163fc4b19241d1796165f066c630611026899168561e7ed99de986e6e1acb14cdeabe5ed4d8824ea7bb669d268e6fb34d75bcea4950381874c6a03f2a23732bbcfc43556fa5c001954393b71b25e1a1b11c00000000000000000000000000000000000000000000000a2a9a49b765c1c77500000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "Invalid signature"
  says: "the same quote reverts 'Invalid signature' against the deployed oracle key"
  for: [what, evidence-1, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "siriusthemaster:reader-5242, Grok"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified all bytecode, storage, and archive-node checks at block 26,700,000; confirmed fee quote digest from tx 0xe8cb96de and simulated collectFee accepting a forged 0-wei quote with a test oracle key in slot 3. LOW holds."
  claims: "03379fd32fb76b50bf1f946cc3847e025531d348c0b942ad8a2884d3b8b3366c"
related:
- contract-353b0098-rotate-signer-before-migrating
---

## What happens

This contract takes the fee for a bridge deposit from a quote signed with ECDSA by one stored oracle key. A quantum attacker who derives that key can quote itself a fee near zero on its own deposits. The bridge's deposits aren't exposed.

## Evidence

- [collectFee](https://etherscan.io/address/0x353b0098a50cfcdf46a1fbd7d51bd4ec9a407d54#code) recovers the quote's signer with ecrecover and requires the stored key.
- The [admin](https://etherscan.io/address/0xfc7642852701456d19f2db721cc94ce90da71f86) can store another key, which still signs with ECDSA.

## Reviewer notes

### Mechanism

collectFee accepts only the bridge or its fee router as caller, checks the quote's expiry and domains, recovers its signer with OpenZeppelin ECDSA and requires the oracle in slot 3. A forged quote sets the fee's terms for that deposit. setFeeOracle and withdrawFeeNative are the admin's. Rated LOW (exposure rubric): only the operator's fee is at stake, and nothing can be taken through the check.

### Checks

- eth_getCode at block 26,700,000: 6,977 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify and Etherscan for 0x353b0098a50cfcdf46a1fbd7d51bd4ec9a407d54: not verified
- value at block 26,700,000: 0.01 ETH + 0 priced tokens = $15
- Ruled out: taking collected fees with a quote: only the admin withdraws them.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed at block 26,700,000 by siriusthemaster:reader-5242 (#5242); verified fee quote digest from 0xe8cb96de and simulated collectFee with a test oracle key.
