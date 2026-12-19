---
id: contract-353b0098-rotate-signer-before-migrating
format: 2
title: Bridge fee payments stop if the fee oracle key moves to real code unrotated
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the oracle's account takes real code; the admin can install a new oracle key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x353b0098a50cfcdf46a1fbd7d51bd4ec9a407d54'
  code: bytecode
  code_url: https://etherscan.io/address/0x353b0098a50cfcdf46a1fbd7d51bd4ec9a407d54#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 17
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Install a new fee oracle key with setFeeOracle before the current oracle's account moves to real code.
evidence_level: bytecode
checks:
- id: sel-setoracle
  selector: '0x353b0098a50cfcdf46a1fbd7d51bd4ec9a407d54'
  fn: setFeeOracle(address)
  says: the code dispatches setFeeOracle(address)
  for:
  - evidence-2
- id: caller
  bytecode: '0x353b0098a50cfcdf46a1fbd7d51bd4ec9a407d54'
  has: 6001546001600160a01b0316331480610f1157506002546001600160a01b031633145b
  says: collectFee accepts only the address in slot 1 (bridge) or slot 2 (fee router) as caller
  for:
  - what
- id: expiry
  bytecode: '0x353b0098a50cfcdf46a1fbd7d51bd4ec9a407d54'
  has: '8060600151421115'
  says: the quote is refused when its expiry time is past
  for:
  - what
- id: recover
  bytecode: '0x353b0098a50cfcdf46a1fbd7d51bd4ec9a407d54'
  has: 5b600061105084846113e6565b9050816001600160a01b0316816001600160a01b031614610aa45760405162461bcd60e51b8152602060048201526011602482015270496e76616c6964207369676e6174757265
  says: the check at 0x1044 recovers the signature and reverts 'Invalid signature' unless it equals the expected
    address passed in
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0x353b0098a50cfcdf46a1fbd7d51bd4ec9a407d54'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a static call to precompile 1 with all remaining gas
  for:
  - evidence-1
  - what
- id: rotate
  bytecode: '0x353b0098a50cfcdf46a1fbd7d51bd4ec9a407d54'
  has: 5b61086c600033610838565b6108885760405162461bcd60e51b81526004016104609061180a565b600380546001600160a01b0319166001600160a01b038316908117909155
  says: setFeeOracle reverts unless the caller holds the default admin role, then writes the new oracle to slot
    3
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw
  bytecode: '0x353b0098a50cfcdf46a1fbd7d51bd4ec9a407d54'
  has: 5b610655600033610838565b6106715760405162461bcd60e51b81526004016104609061180a565b47806106b6
  says: withdrawFeeNative is admin-only and takes the whole ETH balance
  for:
  - whose
- id: oracle
  storage: '0x353b0098a50cfcdf46a1fbd7d51bd4ec9a407d54'
  slot: '0x3'
  is: '0x000000000000000000000000e6a5f2a2c6d8727c7cf8b6b5ac4c68b4760e5811'
  says: the stored fee oracle is 0xe6a5f2a2...
  for:
  - evidence-1
  - what
- id: oracle-eoa
  code: '0xe6a5f2a2c6d8727c7cf8b6b5ac4c68b4760e5811'
  is: empty
  says: the oracle account has no code at the block
  for:
  - what
- id: admin
  call: '0x353b0098a50cfcdf46a1fbd7d51bd4ec9a407d54'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xfc7642852701456d19f2db721cc94ce90da71f86'
  is: 'true'
  says: 0xfc764285... holds the default admin role
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: admin-eoa
  code: '0xfc7642852701456d19f2db721cc94ce90da71f86'
  is: empty
  says: the admin is an account without code
  for:
  - justification
- id: admin-live
  nonce: '0xfc7642852701456d19f2db721cc94ce90da71f86'
  is: 23
  says: the admin has sent 23 transactions, so its key is live
  for:
  - action
  - justification
- id: route
  call: '0x9cbf67a2fa2d22db07eae02d55d3d5a5543dbf61'
  data: '0x7826f1b700000000000000000000000000000000000000000000000000000000000000380000000000000000000000fd4f2caf941b6d737382dce420b368de3fc7f2d401'
  is: '0x000000000000000000000000353b0098a50cfcdf46a1fbd7d51bd4ec9a407d54'
  says: the fee router sends fees for domain 56 and this resource to this address
  for:
  - what
- id: bridge-router
  call: '0x13c51fc3fc9710cea11cd85cd362e353161f6a67'
  fn: _feeHandler()(address)
  is: '0x9CbF67a2Fa2D22DB07eAE02D55D3d5A5543DBF61'
  says: the bridge's fee handler is the router
  for:
  - what
- id: bridge-live
  call: '0x13c51fc3fc9710cea11cd85cd362e353161f6a67'
  fn: paused()(bool)
  is: 'false'
  says: the bridge is not paused
  for:
  - notes
- id: set-tx
  tx: '0x7dc73fb7eb04436d961b170684ef4874f3cf2e4234cf908553437acd4d02a96c'
  to: '0x353b0098a50cfcdf46a1fbd7d51bd4ec9a407d54'
  ok: true
  says: the admin's setFeeOracle call that installed the current oracle succeeded
  for:
  - notes
- id: recover-slot
  bytecode: '0x353b0098a50cfcdf46a1fbd7d51bd4ec9a407d54'
  has: 600354610db29183916001600160a01b0316611044
  says: collectFee passes the oracle in slot 3 as the expected address to the check at 0x1044
  for:
  - evidence-1
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r46-353b0098, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Bridge fee handler (unverified): collectFee needs a quote signed by the stored oracle key; the
    live admin can set a new one with setFeeOracle. PQ-17 migration notice, INFORMATIONAL from LOW; bytecode evidence,
    candidate. Refuter agrees.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode collectFee checks the quote against the oracle in slot 3; setFeeOracle needs the admin role, held by a live EOA"
  claims: "e901c15f4deaa57d84226d6bd7427c8af306105439839bf91472dbc9abbbeef7"
related: []
---

## What happens

This bridge fee handler takes a deposit's fee only with a fee quote signed by one stored oracle key, and only when called by the bridge or its fee router. If the oracle's account takes real code, every fee quote is refused until the admin installs a new key. An EIP-7702 delegation keeps working.

## Evidence

- The [code](https://etherscan.io/address/0x353b0098a50cfcdf46a1fbd7d51bd4ec9a407d54#code) recovers the quote's signature with ecrecover and reverts unless it matches the stored oracle.
- In the same [code](https://etherscan.io/address/0x353b0098a50cfcdf46a1fbd7d51bd4ec9a407d54#code), setFeeOracle lets an account with the admin role store a new oracle key.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. collectFee(address,uint8,uint8,bytes32,bytes,bytes) first requires the caller to be the bridge (slot 1, 0x13c51fc3...) or the fee router (slot 2, 0x9cbf67a2...). It splits feeData into a quote, a signature and an amount, reverts 'Obsolete oracle data' when the quote's expiry is past, and 'Incorrect deposit params' when the quote's domains differ from the call's. It hashes the quote and calls the ecrecover precompile (address 1) forwarding all gas (OpenZeppelin ECDSA), then reverts 'Invalid signature' unless the result equals the oracle in slot 3 (0xe6a5f2a2..., no code, nonce 0). setFeeOracle(address) checks hasRole(DEFAULT_ADMIN_ROLE, caller) and writes slot 3; the creator 0xfc764285... holds that role, has no code and has sent 23 transactions, and called setFeeOracle at block 17,669,482 to install the current oracle. withdrawFeeNative is admin-only and sends the whole ETH balance to the caller. The bridge's _feeHandler is the router, and the router maps destination domain 56 and resource 0x...fd4f2caf...01 to this address at the block; the bridge's paused() is false.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for an oracle with code: the only recovery is the precompile call at 0x1618 and its result is compared with slot 3 directly at 0x1044.
- Ruled out: a fixed gas amount: the precompile call passes GAS, all remaining gas.
- Ruled out: a rated signature-rechecked finding: a quote is checked within the same deposit transaction it was fetched for and carries an expiry; no party holds an old quote that the contract checks later.
- Ruled out: a direct path for the oracle key: the oracle has no function of its own; collectFee only accepts the bridge or the router as caller.
- Ruled out: an implementation used only by proxies: the address holds its own state (oracle, bridge, router, admin role, balance) and the fee router points to it directly; the dossier lists no copies.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
