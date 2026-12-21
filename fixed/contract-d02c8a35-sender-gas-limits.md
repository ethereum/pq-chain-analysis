---
id: contract-d02c8a35-sender-gas-limits
format: 2
title: Bridge withdrawals with tight gas limits fail once signature checks cost more
status: candidate
severity: LOW
justification: One signature check per withdrawal costs up to 3,100 gas more; the maintainer that sends it sets
  the gas limit.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd02c8a355599fee7e4f1d1d71f7a01c0108e353c'
  code: bytecode
  code_url: https://etherscan.io/address/0xd02c8a355599fee7e4f1d1d71f7a01c0108e353c#code
  proxy_of: '0xff41dfcca7e332bb2ccc744779640c2340a0cea4'
  copies: 1
  upgradeable: 'yes'
  admin: '0x63d572d781ed8d18d823462aa2a4d51d7ac4f29f'
value:
  usd: 49
  basis: held
activity: {}
impact: liveness
action: Re-estimate the gas limit your maintainers set for withdrawals under EIP-8151, before activation.
evidence_level: bytecode
checks:
- id: tx
  tx: '0xa2fffe261769bd6997bc6487f8335f3a424834b90c4de8c719e4c725c866618a'
  to: '0xd02c8a355599fee7e4f1d1d71f7a01c0108e353c'
  ok: true
  says: a real call of function 0x955db431 sent to this bridge succeeded
  for:
  - evidence-1
  - justification
  - what
- id: bproxy
  source: '0xd02c8a355599fee7e4f1d1d71f7a01c0108e353c'
  file: TransparentUpgradeableProxy.sol
  line: 34
  has: let result := delegatecall(gas(), implementation, 0, calldatasize(), 0, 0)
  says: the bridge proxy passes all gas to its implementation
  for:
  - evidence-2
- id: sel
  bytecode: '0xff41dfcca7e332bb2ccc744779640c2340a0cea4'
  has: 63955db431
  says: the implementation dispatches selector 0x955db431, which tx 0xa2fffe26 calls
  for:
  - what
- id: gate
  bytecode: '0xff41dfcca7e332bb2ccc744779640c2340a0cea4'
  has: 5b600154604051636eab9b3560e11b81523360048201526001600160a01b039091169063dd57366a90602401602060405180830381865afa
  says: the implementation asks the registry in slot 1 isMaintainer(msg.sender)
  for:
  - action
  - justification
  - what
- id: registry
  call: '0xd02c8a355599fee7e4f1d1d71f7a01c0108e353c'
  fn: maintainersRegistry()(address)
  is: '0xb28906a38795b7a221c64ebc8a87898caf4132a6'
  says: the bridge's maintainers registry is 0xb28906a3
  for:
  - what
- id: sender
  call: '0xb28906a38795b7a221c64ebc8a87898caf4132a6'
  fn: isMaintainer(address)(bool)
  args:
  - '0xfe83475880d3592833249baaacfec5ed51e29d82'
  is: true
  says: the sender of tx 0xa2fffe26 is a maintainer at the block
  for:
  - action
  - evidence-1
  - justification
  - what
- id: validator
  call: '0xd02c8a355599fee7e4f1d1d71f7a01c0108e353c'
  fn: signatureValidator()(address)
  is: '0x8637d273285faa6794e3d4d1ca180ad52575dce6'
  says: the bridge's signature validator is 0x8637d273
  for:
  - evidence-2
  - what
- id: fwd
  bytecode: '0xff41dfcca7e332bb2ccc744779640c2340a0cea4'
  has: 63daca6f789061349190859085906004016146ca565b602060405180830381865afa
  says: the implementation calls verifySignature(bytes32,bytes) on the validator with all remaining gas
  for:
  - action
  - evidence-2
  - justification
  - what
- id: vproxy
  source: '0x8637d273285faa6794e3d4d1ca180ad52575dce6'
  file: Proxy.sol
  line: 31
  has: let result := delegatecall(gas(), implementation, 0, calldatasize(), 0, 0)
  says: the validator proxy passes all gas to its implementation
  for:
  - evidence-2
- id: vimpl
  storage: '0x8637d273285faa6794e3d4d1ca180ad52575dce6'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000395c2eaa45865870d735074093720819359b6d0a'
  says: the validator proxy runs the code of 0x395c2eaa
  for:
  - evidence-2
  - what
- id: ecrecover
  bytecode: '0x395c2eaa45865870d735074093720819359b6d0a'
  has: 5b600060018686868660405160008152602001604052604051808581526020018460ff1681526020018381526020018281526020019450505050506020604051602081039080840390855afa
  says: the validator's code calls precompile 1 (ecrecover) with all remaining gas
  for:
  - action
  - evidence-2
  - justification
  - what
- id: vbridge
  call: '0x8637d273285faa6794e3d4d1ca180ad52575dce6'
  data: '0x7b3b49ec'
  is: '0x000000000000000000000000d02c8a355599fee7e4f1d1d71f7a01c0108e353c'
  says: the validator names this bridge as a caller it accepts
  for:
  - what
- id: signatory
  call: '0x8637d273285faa6794e3d4d1ca180ad52575dce6'
  fn: signatoryAddress()(address)
  is: '0x75187213ef5b4dde3febdf779b12504e078069b0'
  says: the validator holds a signatory at the block
  for:
  - what
- id: frozen
  call: '0xd02c8a355599fee7e4f1d1d71f7a01c0108e353c'
  fn: isFrozen()(bool)
  is: false
  says: the bridge is not frozen at the block
  for:
  - what
- id: netid
  call: '0xd02c8a355599fee7e4f1d1d71f7a01c0108e353c'
  fn: officialNetworkId()(uint256)
  is: 2
  says: the official network id is set
  for:
  - what
- id: asset
  call: '0xd02c8a355599fee7e4f1d1d71f7a01c0108e353c'
  fn: isAssetFrozen(address)(bool)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: false
  says: USDC, the token of tx 0xa2fffe26, is not frozen on the bridge
  for:
  - what
- id: path
  call: '0xd02c8a355599fee7e4f1d1d71f7a01c0108e353c'
  fn: isPathPaused(address,string)(bool)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - bridgeWithdraw
  is: false
  says: the bridgeWithdraw path of USDC is not paused
  for:
  - what
- id: lm
  call: '0xd02c8a355599fee7e4f1d1d71f7a01c0108e353c'
  fn: liquidityManager()(address)
  is: '0xca9a74c22f0a2eb91909d59a98f48f9357499a46'
  says: the bridge pays withdrawals through the liquidity manager 0xca9a74c2
  for:
  - what
- id: lmusdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xca9a74c22f0a2eb91909d59a98f48f9357499a46'
  is: 27270455296
  says: the liquidity manager holds 27,270 USDC at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-d02c8a35, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: ChainPort bridge proxy (unverified code, read from bytecode): its maintainer-only withdraw has the
    validator 0x8637d273 recover one signatory signature, all gas forwarded through both proxies; the path is live
    at the block (bridge and asset not frozen, path not paused, liquidity held). The real withdrawal 0xa2fffe26
    had a 211,762 gas limit and used 183,454 after refunds, so the receipt alone does not show how close it came;
    the card says so. PQ-18 LOW, a candidate: the row''s dossier lists no replay, and the card asks for the runs
    that would show it fails as sent and passes with more gas. Fix: the maintainers re-estimate their gas limit.
    No correction by the reader. Refuter agreed.'
- who: "reader-58"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode: the maintainer-only withdraw has the validator recover one signature with all gas; stated live; tx 0xa2fffe26's figures are stated as not showing tightness; candidate, replay asked"
  claims: "2e7f77b4197d0a50e519a711287e7ab40490ef3d85ad06186b7e8e8fd96743cd"
related: [contract-8637d273-rotate-signer-before-migrating]
---

## What happens

This bridge pays a withdrawal once its validator recovers the signatory's ECDSA signature. Only a maintainer can call the withdraw function, which runs at the block. A real call had a 211,762 gas limit and used 183,454 after refunds; its signature check costs up to 3,100 more under EIP-8151.

## Evidence

- [A real withdrawal](https://etherscan.io/tx/0xa2fffe261769bd6997bc6487f8335f3a424834b90c4de8c719e4c725c866618a) sent by a maintainer had a 211,762 gas limit and used 183,454 gas after refunds.
- [The bridge's code](https://etherscan.io/address/0xff41dfcca7e332bb2ccc744779640c2340a0cea4#code) passes all its gas to the validator, whose code passes all its gas to the signature recovery.

## Reviewer notes

### Mechanism

Read from bytecode (implementation 0xff41dfcc, unverified). Function 0x955db431 (token, beneficiary, amount, signature, gas amount, event id) asks the maintainers registry isMaintainer(msg.sender), sets a reentrancy flag (slot 0x2d), requires: bridge not frozen, amount not zero, event id unused, officialNetworkId set, asset not frozen, path bridgeWithdraw not paused, enough liquidity; then hashes the fields and calls verifySignature(bytes32,bytes) on signatureValidator with GAS STATICCALL. The validator 0x8637d273 is a proxy of 0x395c2eaa. That code accepts this bridge as caller, recovers through GAS STATICCALL to precompile 1 and compares the result with signatoryAddress. The bridge then marks signature and event id used, has the liquidity manager pay (or mints a bridge token) and clears the flag. Tx 0xa2fffe26 released 1,061.43 USDC. Its receipt's 183,454 is net of refunds (the flag is set and cleared), and nested calls each hold back gas, so the receipt alone does not show how close it came to its 211,762 limit. Nothing on the path fixes a gas amount, so the sender's limit decides; that a higher limit is enough rests on this, not on a replay.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a closed or dormant path: at the block the bridge is not frozen, officialNetworkId() is 2, USDC is not frozen and its path not paused, the sender of tx 0xa2fffe26 is a maintainer, the validator names this bridge and a signatory, and the liquidity manager holds 27,270 USDC.
- Ruled out: a gas amount fixed in code: all 23 CALL and STATICCALL instructions of the implementation follow GAS, both proxies delegate with gas(), and so do the validator's two ecrecover calls.
- Ruled out: a tight limit shown by the receipt alone: the limit less the gas used leaves 28,308 after refunds, more than one recovery adds; see Questions.
- Ruled out: the signatory's own migration notice: it belongs to the validator's row and is not folded in here.
- Ruled out: another signed step in tx 0xa2fffe26: a direct call of 0x955db431 whose calldata carries one 65-byte signature.
- Ruled out: another signed function, 0xcb78f17d, runs the same signature check for its caller; none of its transactions was read.
- Ruled out: a team name: the code is unverified; the getter chainportCongress() and the validator's revert text 'Chainport Bridge' are leads only.

### Questions

- No replay of tx 0xa2fffe261769bd6997bc6487f8335f3a424834b90c4de8c719e4c725c866618a is in this row's dossier. Please add its today, eip8151 and eip8151_more_gas runs: the receipt alone leaves 28,308 gas unused after refunds, so only the replay shows that it fails as sent and succeeds with more gas, and how much more it used.
- Whose is the 0.027 ETH held here? Not established; the liquidity manager 0xca9a74c2 pays withdrawals.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
