---
id: contract-a8683762-signature-rechecked
format: 2
title: Signed transfer fails if a signer takes real code
status: candidate
severity: CRITICAL
justification: No update path; a recipient holding a signed transfer loses it if a signing signer takes real code.
category: voided-by-migration
pattern: PQ-15
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: '0xa8683762f62eec58dc4c6aa27192a5f504678f36'
  name: null
  project: null
  label: null
  code: decompiled
  code_url: code/0xe02d5f04eeb89424076303790a5f14ee1381c62a3e78125466004cf7d09ca9f0.sol
  proxy_of: null
  copies: 28
  family: '0xe02d5f04eeb89424076303790a5f14ee1381c62a3e78125466004cf7d09ca9f0'
  upgradeable: 'no'
  admin: null
value:
  usd: 330
  whose: null
  basis: held
activity:
  txs_90d: 0
  last: 2019-06-27
impact: funds-loss
action: Deploy a replacement multisig that checks ERC-1271 or post-quantum signatures, and move funds before signers migrate.
evidence_level: bytecode
sources:
- who: skylenet:T-01a28df1-c13b-70e9-b7a9-54bd3e59753f, DeepSeek
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews: []
related: []
primitive: ecrecover
checks:
- id: code
  says: the address runs 4,222 bytes of contract code
  for:
  - what
  - notes
  code: '0xa8683762f62eec58dc4c6aa27192a5f504678f36'
  bytes: 4222
  is: contract
- id: ecrecover
  says: the code contains the built-in ecrecover helper sequence
  for:
  - what
  - evidence-1
  - justification
  - notes
  bytecode: '0xa8683762f62eec58dc4c6aa27192a5f504678f36'
  has: 6020604051602081039080840390855afa
- id: selector-1
  says: the dispatcher carries a signed transfer selector
  for:
  - what
  - evidence-1
  - notes
  bytecode: '0xa8683762f62eec58dc4c6aa27192a5f504678f36'
  has: 630e537b8a
- id: selector-2
  says: the dispatcher carries a signed transfer selector
  for:
  - what
  - evidence-1
  - notes
  bytecode: '0xa8683762f62eec58dc4c6aa27192a5f504678f36'
  has: 63ed266490
- id: state-dc8452cd
  says: the multisig requires two signer approvals
  for:
  - what
  - justification
  - notes
  call: '0xa8683762f62eec58dc4c6aa27192a5f504678f36'
  data: '0xdc8452cd'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002'
- id: signer-deployer
  says: the deployer is recorded as a signer
  for:
  - what
  - notes
  call: '0xa8683762f62eec58dc4c6aa27192a5f504678f36'
  data: '0x736c0d5b000000000000000000000000eee73ddfd57922462d4a6026a9b6d6b55eabd2d7'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
- id: eth-balance
  says: the address holds 0.219811 ETH at the block
  for:
  - evidence-3
  - notes
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa8683762f62eec58dc4c6aa27192a5f504678f36'
  is: '219811000000000000'
- id: no-upgrade
  says: the code has no upgradeTo function
  for:
  - justification
  - action
  - notes
  selector: '0xa8683762f62eec58dc4c6aa27192a5f504678f36'
  fn: upgradeTo(address)
  absent: true
- id: no-upgrade2
  says: the code has no upgradeToAndCall function
  for:
  - justification
  - action
  - notes
  selector: '0xa8683762f62eec58dc4c6aa27192a5f504678f36'
  fn: upgradeToAndCall(address,bytes)
  absent: true
- id: no-1271
  says: the code has no ERC-1271 signature check
  for:
  - justification
  - notes
  selector: '0xa8683762f62eec58dc4c6aa27192a5f504678f36'
  fn: isValidSignature(bytes32,bytes)
  absent: true
---

## What happens

This multisig sends ETH or a token to a recipient named in a request signed by two signers: the caller and a second signer. A recipient relies on the signed request; if the signing signer moves its account to real code first, recovery returns no address and the transfer reverts.

## Evidence

- The [decompiled code](code/0xe02d5f04eeb89424076303790a5f14ee1381c62a3e78125466004cf7d09ca9f0.sol) recovers a signer signature and sends ETH or a token to the named recipient.
- The [multisig](https://etherscan.io/address/0xa8683762f62eec58dc4c6aa27192a5f504678f36#code) requires a signer caller and a second signer's signature at the block.
- The [multisig](https://etherscan.io/address/0xa8683762f62eec58dc4c6aa27192a5f504678f36#code) holds 0.219811 ETH at block 26,660,000.

## Reviewer notes

### Mechanism

The runtime code is 4,222 bytes and not a proxy. Functions 0x0e537b8a (ETH) and 0xed266490 (ERC-20) require msg.sender to be in the signer mapping in slot 0, record the caller's confirmation under the request nonce, recover a second signer with ecrecover over the request fields, require the recovered address to be a signer, and execute the transfer after the confirmation check; the threshold getter 0xdc8452cd is 2. No function adds or removes a signer, changes the threshold, or upgrades the code. A recipient holding a signed transfer loses it if the signing signer takes real code before execution: recovery returns no address and the call reverts.

### Checks

- Header facts at block 26,660,000: 4,222 bytes, not a proxy, upgradeable no; Sourcify and Routescan report no verified source; Blockscout returned HTTP 500 during verification. Value $330 (0.219811 ETH).
- State at block: threshold getter 0xdc8452cd is 2; the deployer 0xeee73ddfd57922462d4a6026a9b6d6b55eabd2d7 is recorded as a signer; the dispatcher has the ETH and ERC-20 transfer functions and no upgrade or signer setter; no ERC-1271 selector.
- Ruled out: an upgrade, signer setter or ERC-1271 path; the code family has 28 addresses running this runtime code at the block.
- Blockscout gap: during verification the explorer returned HTTP 500; Sourcify and Routescan returned no source. This card rests on bytecode.

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-20: read the decompiled code and filed as candidate from task #3905.

### Questions

- Blockscout returned HTTP 500 during verification, so its source could not be checked; is verified source available elsewhere? Whose funds does the multisig hold?
