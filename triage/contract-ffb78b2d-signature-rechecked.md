---
id: contract-ffb78b2d-signature-rechecked
format: 2
title: Recipients lose signed vault withdrawals if an owner takes real code
status: candidate
severity: CRITICAL
justification: No update path; a recipient holding a two-owner signed withdrawal loses it if one signer takes real code.
category: voided-by-migration
pattern: PQ-15
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xffb78b2d039dfa18edabbf93a987fc3d9094afdd"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xffb78b2d039dfa18edabbf93a987fc3d9094afdd#code
  proxy_of:
  copies: 74
  family: '0x2743f758e8212287c1af08447957bee1d5fcd567005b986a307678c0fb73ef25'
  upgradeable: "no"
  admin:
value:
  usd: 9470
  whose:
  basis: held
activity:
  txs_90d: 113
  last: 2026-12-17
impact: funds-loss
action: Deploy a replacement vault that checks ERC-1271 or post-quantum signatures, and move funds before owners migrate.
evidence_level: bytecode
primitive: ecrecover
checks:
- id: code
  code: '0xffb78b2d039dfa18edabbf93a987fc3d9094afdd'
  is: contract
  bytes: 6450
  says: the address runs 6,450 bytes of contract code
  for: [what, notes]
- id: ecrecover
  bytecode: '0xffb78b2d039dfa18edabbf93a987fc3d9094afdd'
  has: 6020604051602081039080840390855afa
  says: the code contains the built-in ecrecover helper sequence
  for: [what, evidence-1, justification, notes]
- id: erc20-transfer
  bytecode: '0xffb78b2d039dfa18edabbf93a987fc3d9094afdd'
  has: a9059cbb
  says: the code builds an ERC-20 transfer call for the token path
  for: [what, evidence-1, notes]
- id: eth-sentinel
  bytecode: '0xffb78b2d039dfa18edabbf93a987fc3d9094afdd'
  has: 73eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee
  says: the code compares the token address with the ETH sentinel 0xeeee...
  for: [what, notes]
- id: transfer-selector
  bytecode: '0xffb78b2d039dfa18edabbf93a987fc3d9094afdd'
  has: 630adcf464
  says: the dispatcher carries the selector 0x0adcf464 of the ETH and token transfer function
  for: [what, evidence-2, notes]
- id: signer-num
  call: '0xffb78b2d039dfa18edabbf93a987fc3d9094afdd'
  fn: signerNum()(uint256)
  is: 2
  says: the vault requires two owner signatures
  for: [what, justification, notes]
- id: initialized
  call: '0xffb78b2d039dfa18edabbf93a987fc3d9094afdd'
  fn: initialized()(bool)
  is: true
  says: the vault is initialized, so initialize cannot run again
  for: [notes]
- id: spend-nonce
  call: '0xffb78b2d039dfa18edabbf93a987fc3d9094afdd'
  fn: spendNonce()(uint256)
  is: 2736
  says: the vault has advanced its spend nonce to 2736
  for: [notes]
- id: owner-1
  storage: '0xffb78b2d039dfa18edabbf93a987fc3d9094afdd'
  slot: '0x7a4e9785b21fd8eda5e0b928431396f9e735f6f361610693cb70a6496dfd5fde'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: owner 0x1e172f2c6008b54edebf8067f97b57a1fe6dbeb4 is recorded in mapping slot 1
  for: [what, notes]
- id: owner-2
  storage: '0xffb78b2d039dfa18edabbf93a987fc3d9094afdd'
  slot: '0x39fd14a8b5ce564acb4818b83315e985d18b37f5991a4a470d8593d53f12c577'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: owner 0x950e6d9b9858ddef2d4b570c60b9d13804144800 is recorded in mapping slot 1
  for: [what, notes]
- id: owner-3
  storage: '0xffb78b2d039dfa18edabbf93a987fc3d9094afdd'
  slot: '0x0da3a87b0dfb1a939357107971877490761aa39b58bf930de5fac9283ece3215'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: owner 0x0b4e53c2729b5182c4681ea6c0f43b1a0d11ecac is recorded in mapping slot 1
  for: [what, notes]
- id: owner-4
  storage: '0xffb78b2d039dfa18edabbf93a987fc3d9094afdd'
  slot: '0x7ee5ea1cbad3505afde607739a8665538e58fb20f4015d2061d5c316f3991583'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: owner 0xaac858b26016b59cafd5f3112515e9ec59ed282a is recorded in mapping slot 1
  for: [what, notes]
- id: owner-5
  storage: '0xffb78b2d039dfa18edabbf93a987fc3d9094afdd'
  slot: '0xe1f5eafcb226f18beb8212265f125ab4dbb830581f7c9c7f721177f80ed7d682'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: owner 0xb67372dd922acb795efa4e48c04d76c81680723a is recorded in mapping slot 1
  for: [what, notes]
- id: withdrawal-tx
  tx: '0xef659b72b36bddffb5bd2843f82eb48809dd604214d04aa1c157b98855b4d19f'
  to: '0xffb78b2d039dfa18edabbf93a987fc3d9094afdd'
  ok: true
  says: a relayer called 0x0adcf464 with two signatures and the transfer succeeded
  for: [evidence-2, notes]
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xffb78b2d039dfa18edabbf93a987fc3d9094afdd']
  is: '6315853920987790002'
  says: the vault holds 6.31585392098779 ETH at the block
  for: [evidence-3, notes]
- id: weth-balance
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args: ['0xffb78b2d039dfa18edabbf93a987fc3d9094afdd']
  is: '100000000000'
  says: the vault holds 0.0000001 WETH at the block
  for: [evidence-3, notes]
- id: initialize-selector
  selector: '0xffb78b2d039dfa18edabbf93a987fc3d9094afdd'
  fn: initialize(address[],uint256)
  says: the initializer selector is present in the dispatcher
  for: [notes]
- id: no-upgrade
  selector: '0xffb78b2d039dfa18edabbf93a987fc3d9094afdd'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for: [justification, action, notes]
- id: no-upgrade2
  selector: '0xffb78b2d039dfa18edabbf93a987fc3d9094afdd'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall function
  for: [justification, action, notes]
- id: no-transfer-owner
  selector: '0xffb78b2d039dfa18edabbf93a987fc3d9094afdd'
  fn: transferOwnership(address)
  absent: true
  says: the code has no transferOwnership function
  for: [notes]
- id: no-add-owner
  selector: '0xffb78b2d039dfa18edabbf93a987fc3d9094afdd'
  fn: addOwner(address)
  absent: true
  says: the code has no addOwner function
  for: [notes]
- id: no-remove-owner
  selector: '0xffb78b2d039dfa18edabbf93a987fc3d9094afdd'
  fn: removeOwner(address)
  absent: true
  says: the code has no removeOwner function
  for: [notes]
- id: no-change-threshold
  selector: '0xffb78b2d039dfa18edabbf93a987fc3d9094afdd'
  fn: changeThreshold(uint256)
  absent: true
  says: the code has no changeThreshold function
  for: [notes]
- id: no-1271
  selector: '0xffb78b2d039dfa18edabbf93a987fc3d9094afdd'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 signature check
  for: [justification, notes]
sources:
- who: "skylenet:T-01a28df1-c13b-70e9-b7a9-54bd3e59753f, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This vault sends ETH or a token to a recipient named in a request signed by two of five owners. A recipient relies on that signed request; if one signing owner moves its account to real code first, the recovery returns no address and the transfer reverts.

## Evidence

- The [contract bytecode](https://etherscan.io/address/0xffb78b2d039dfa18edabbf93a987fc3d9094afdd#code) contains the ecrecover helper and an ERC-20 transfer call beside the ETH sentinel.
- [A successful withdrawal](https://etherscan.io/tx/0xef659b72b36bddffb5bd2843f82eb48809dd604214d04aa1c157b98855b4d19f) called the transfer function with two signatures and paid the recipient.
- The [vault](https://etherscan.io/address/0xffb78b2d039dfa18edabbf93a987fc3d9094afdd) holds 6.31585392098779 ETH and 0.0000001 WETH at the block.

## Reviewer notes

### Mechanism

The runtime code is 6,450 bytes and not a proxy. Function 0x0adcf464(address recipient,uint256 amount,address token,uint256[] v,uint256[] r,uint256[] s) requires the three signature arrays to have length signerNum (slot 4, 2), recovers each signer with the ecrecover precompile over a prefixed hash of the vault and the withdrawal fields with spendNonce (slot 3), requires each recovered address to be a distinct owner in mapping slot 1, advances spendNonce, then sends ETH to recipient when token is 0xeeee... or calls token.transfer(recipient, amount). Function 0x98ad68a7 applies the same check to an NFT safeTransferFrom. initialize(address[],uint256) has run: initialized() is true, five owner slots are set and signerNum() is 2. No function adds or removes an owner, changes the threshold, or upgrades the code. A recipient holding a signed withdrawal loses it if one of the two signing owners takes real code before execution: the recovery returns no address and the call reverts. The signer alone cannot cancel a signed withdrawal without a second owner consuming the nonce. The code family has 74 addresses running the same runtime code at the block.

### Checks

- Header facts at block 26,660,000: 6,450 bytes, not a proxy, upgradeable no; Sourcify and Routescan report no verified source; Blockscout returned HTTP 500 during verification. Value $9,470 (6.31585392098779 ETH and 0.0000001 WETH).
- State at block: signerNum() 2, initialized() true, spendNonce() 2736; mapping slot 1 holds 1 for the five owners 0x1e172f2c6008b54edebf8067f97b57a1fe6dbeb4, 0x950e6d9b9858ddef2d4b570c60b9d13804144800, 0x0b4e53c2729b5182c4681ea6c0f43b1a0d11ecac, 0xaac858b26016b59cafd5f3112515e9ec59ed282a and 0xb67372dd922acb795efa4e48c04d76c81680723a.
- Recent use: in the 90 days to the block, 22 direct calls to 0x0adcf464 came from relayer 0x0d4165f7f5aecb182f298257c0a32a26ea9bd191 and 91 plain ETH transfers arrived from other addresses, 113 direct transactions in all; the last was at block 26,648,478. Transaction 0xef659b72b36bddffb5bd2843f82eb48809dd604214d04aa1c157b98855b4d19f carried two signatures and paid 0x8475edc661de49b15fcab598647972066bc34236.
- Ruled out: an upgrade or owner setter; the dispatcher has only the initializer, the two transfer functions, the hash helpers, token callbacks and four getters.
- Blockscout gap: during verification the explorer returned HTTP 500; Sourcify and Routescan returned no source. This card rests on bytecode.

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: read the bytecode and recent transaction; filed as candidate from task #3661.

### Questions

- Blockscout returned HTTP 500 during verification, so its source could not be checked; is verified source available elsewhere? Whose funds are the 6.31585392098779 ETH and 0.0000001 WETH: users or the operator?
