---
id: noderegistry-64abe24a-signature-rechecked
format: 2
title: Incubed node registry's fraud proof fails once a signer takes real code
status: candidate
severity: MEDIUM
justification: The fraud proof dies for node signers with real code and the registry cannot be upgraded; nothing
  is locked or lost.
category: voided-by-migration
pattern: PQ-15
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x64abe24afbba64cae47e3dc3ced0fcab95e4edd5'
  name: NodeRegistry
  project:
  code: bytecode
  code_url: https://etherscan.io/address/0x64abe24afbba64cae47e3dc3ced0fcab95e4edd5#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 271
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Tell node owners to unregister their nodes and withdraw deposits before moving signer accounts to real code.
evidence_level: bytecode
checks:
- id: incubed-source
  ref: https://raw.githubusercontent.com/blockchainsllc/in3-contracts/e86de26c2407ceda63d29edfd0698cb3eaa2469c/contracts/NodeRegistry.sol
  says: the published Incubed NodeRegistry source names NodeRegistry and Slock.it
  for:
  - name
  - what
- id: sel-reveal
  selector: '0x64abe24afbba64cae47e3dc3ced0fcab95e4edd5'
  fn: revealConvict(address,bytes32,uint256,uint8,bytes32,bytes32)
  says: the code exposes revealConvict
  for:
  - evidence-1
  - what
- id: sel-convict
  selector: '0x64abe24afbba64cae47e3dc3ced0fcab95e4edd5'
  fn: convict(bytes32)
  says: the code exposes convict, the commit step
  for:
  - notes
- id: sel-unregister
  selector: '0x64abe24afbba64cae47e3dc3ced0fcab95e4edd5'
  fn: unregisteringNode(address)
  says: the code exposes unregisteringNode for a node owner
  for:
  - action
  - justification
- id: sel-return
  selector: '0x64abe24afbba64cae47e3dc3ced0fcab95e4edd5'
  fn: returnDeposit(address)
  says: the code exposes returnDeposit for a node owner
  for:
  - action
  - justification
- id: ecrecover
  bytecode: '0x64abe24afbba64cae47e3dc3ced0fcab95e4edd5'
  has: 604080516000808252602080830180855285905260ff8a168385015260608301899052608083018890529251909260019260a080820193601f1981019281900390910190855afa1580156117
  says: revealConvict calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0x64abe24afbba64cae47e3dc3ced0fcab95e4edd5'
  has: 60206040510351905080600160a060020a031689600160a060020a03161461180a57
  says: after recovery, the code compares the address with the signer argument
  for:
  - evidence-1
  - justification
  - what
- id: sig-revert
  bytecode: '0x64abe24afbba64cae47e3dc3ced0fcab95e4edd5'
  has: 74686520626c6f636b20776173206e6f74207369676e656420627920746865207369676e6572206f6620746865206e6f6465
  says: a mismatched recovery reverts with this message
  for:
  - evidence-1
  - justification
  - what
- id: payout
  bytecode: '0x64abe24afbba64cae47e3dc3ced0fcab95e4edd5'
  has: 6040516002820490339082156108fc029083906000818181858888f1
  says: a matching signature pays the caller half the deposit
  for:
  - evidence-2
  - what
- id: burn
  bytecode: '0x64abe24afbba64cae47e3dc3ced0fcab95e4edd5'
  has: 60405160009082840380156108fc029183818181858288f1
  says: the rest of the deposit is sent to the zero address
  for:
  - evidence-2
  - what
- id: call-mismatch
  call: '0x64abe24afbba64cae47e3dc3ced0fcab95e4edd5'
  fn: revealConvict(address,bytes32,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x45d45e6ff99e6c34a235d263965910298985fcfe'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - 26438998
  - 27
  - '0x066e97076cde731ef1c28c803851b26bb640cd526cbbf5a064172340c1ba3c51'
  - '0x2aef674736c98426894cd70dc2ec57490be29cb74080d4283bd7f26706df685e'
  from: '0x0000000000000000000000000000000000001234'
  override:
    '0x64abe24afbba64cae47e3dc3ced0fcab95e4edd5':
      stateDiff:
        '0x903d26c51981c7f1d1ece66989ed93655f22e7ff6ae9f3757ef0adb35968025b': '0x0000000000000000000000000000000000000000000000000000000001936d4e'
  reverts_with: the block was not signed by the signer of the node
  says: with the commit slot set, a signature by another key reverts at the signer check
  for:
  - evidence-1
  - what
- id: call-match
  call: '0x64abe24afbba64cae47e3dc3ced0fcab95e4edd5'
  fn: revealConvict(address,bytes32,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - 26438998
  - 27
  - '0x066e97076cde731ef1c28c803851b26bb640cd526cbbf5a064172340c1ba3c51'
  - '0x2aef674736c98426894cd70dc2ec57490be29cb74080d4283bd7f26706df685e'
  from: '0x0000000000000000000000000000000000001234'
  override:
    '0x64abe24afbba64cae47e3dc3ced0fcab95e4edd5':
      stateDiff:
        '0x903d26c51981c7f1d1ece66989ed93655f22e7ff6ae9f3757ef0adb35968025b': '0x0000000000000000000000000000000000000000000000000000000001936d4e'
        '0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e566': '0x00000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000007d0'
        '0xa216b631070bf6f9317435cc754a1c420aa67da33584785a0fc287e179d88794': '0x00000001f39fd6e51aad88f6f4ce6ab8827279cfffb922660000000000000000'
  is: []
  says: with the node entry overridden to that signer, a matching signature runs the payout
  for:
  - evidence-1
  - evidence-2
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x64abe24afbba64cae47e3dc3ced0fcab95e4edd5'
  is: '150000000000000000'
  says: the contract holds 0.15 ETH, the six nodes' deposits
  for:
  - evidence-2
  - justification
  - whose
- id: total
  call: '0x64abe24afbba64cae47e3dc3ced0fcab95e4edd5'
  fn: totalNodes()(uint256)
  is: 6
  says: six nodes are registered at the block
  for:
  - evidence-2
  - whose
- id: node0
  call: '0x64abe24afbba64cae47e3dc3ced0fcab95e4edd5'
  fn: nodes(uint256)(string,uint256,uint64,uint64,uint128,uint64,address,bytes32)
  args:
  - 0
  is:
  - https://in3-v2.slock.it/mainnet/nd-1
  - 10000000000000000
  - 3600
  - 1570109500
  - 29
  - 2000
  - '0x45d45e6ff99e6c34a235d263965910298985fcfe'
  - '0xd355433cb98bdc18c5a1a28a04e218650e349d47bc0bc15cb51f71a53d12620e'
  says: node 0 holds a 0.01 ETH deposit, timeout 3,600 s, signer 0x45d45e6f
  for:
  - evidence-2
  - whose
- id: node1
  call: '0x64abe24afbba64cae47e3dc3ced0fcab95e4edd5'
  fn: nodes(uint256)(string,uint256,uint64,uint64,uint128,uint64,address,bytes32)
  args:
  - 1
  is:
  - https://in3-v2.slock.it/mainnet/nd-2
  - 10000000000000000
  - 3600
  - 1570109561
  - 29
  - 2000
  - '0x1fe2e9bf29aa1938859af64c413361227d04059a'
  - '0x9477e84ae795b8bb65cfa3df25d79dfebc87ffce9c9287554c75f1a04b758ed7'
  says: node 1 holds a 0.01 ETH deposit, timeout 3,600 s, signer 0x1fe2e9bf
  for:
  - evidence-2
  - whose
- id: node2
  call: '0x64abe24afbba64cae47e3dc3ced0fcab95e4edd5'
  fn: nodes(uint256)(string,uint256,uint64,uint64,uint128,uint64,address,bytes32)
  args:
  - 2
  is:
  - https://in3-v2.slock.it/mainnet/nd-3
  - 10000000000000000
  - 3600
  - 1570109570
  - 29
  - 2000
  - '0x945f75c0408c0026a3cd204d36f5e47745182fd4'
  - '0x27ffb9b7dc2c5f800c13731e7c1e43fb438928dd5d69aaa8159c21fb13180a4c'
  says: node 2 holds a 0.01 ETH deposit, timeout 3,600 s, signer 0x945f75c0
  for:
  - evidence-2
  - whose
- id: node3
  call: '0x64abe24afbba64cae47e3dc3ced0fcab95e4edd5'
  fn: nodes(uint256)(string,uint256,uint64,uint64,uint128,uint64,address,bytes32)
  args:
  - 3
  is:
  - https://in3-v2.slock.it/mainnet/nd-4
  - 10000000000000000
  - 3600
  - 1570109630
  - 29
  - 2000
  - '0xc513a534de5a9d3f413152c41b09bd8116237fc8'
  - '0x45ad7f339fc18fedf1b14c13506c2c16fc910803ebd7e03f62aaa514b1b6fd3c'
  says: node 3 holds a 0.01 ETH deposit, timeout 3,600 s, signer 0xc513a534
  for:
  - evidence-2
  - whose
- id: node4
  call: '0x64abe24afbba64cae47e3dc3ced0fcab95e4edd5'
  fn: nodes(uint256)(string,uint256,uint64,uint64,uint128,uint64,address,bytes32)
  args:
  - 4
  is:
  - https://in3-v2.slock.it/mainnet/nd-5
  - 10000000000000000
  - 3600
  - 1570109690
  - 29
  - 2000
  - '0xbcdf4e3e90cc7288b578329efd7bcc90655148d2'
  - '0xd0dbb6f1e28a8b90761b973e678cf8ecd6b5b3a9d61fb9797d187be011ee9ec7'
  says: node 4 holds a 0.01 ETH deposit, timeout 3,600 s, signer 0xbcdf4e3e
  for:
  - evidence-2
  - whose
- id: node5
  call: '0x64abe24afbba64cae47e3dc3ced0fcab95e4edd5'
  fn: nodes(uint256)(string,uint256,uint64,uint64,uint128,uint64,address,bytes32)
  args:
  - 5
  is:
  - http://incubed-node.de
  - 100000000000000000
  - 259200
  - 1578778281
  - 1
  - 1
  - '0x07dc1ba6e54368c54b31a7193dc715c804a20a88'
  - '0x0485dd5192b4325a1e0036526aa149d68e21189f2c0bee97efbf2b6fb0558bc9'
  says: node 5 holds a 0.1 ETH deposit, timeout 259,200 s, signer 0x07dc1ba6
  for:
  - evidence-2
  - whose
- id: signer0
  call: '0x64abe24afbba64cae47e3dc3ced0fcab95e4edd5'
  fn: signerIndex(address)(uint64,address,uint8,uint256,uint256)
  args:
  - '0x45d45e6ff99e6c34a235d263965910298985fcfe'
  is:
  - 0
  - '0x1d57e23fd5bbb9d4ca61eee6bde62fa274ab0e71'
  - 1
  - 0
  - 0
  says: node 0 signer is Active, owned by 0x1d57e23f
  for:
  - action
  - justification
  - whose
- id: signer1
  call: '0x64abe24afbba64cae47e3dc3ced0fcab95e4edd5'
  fn: signerIndex(address)(uint64,address,uint8,uint256,uint256)
  args:
  - '0x1fe2e9bf29aa1938859af64c413361227d04059a'
  is:
  - 0
  - '0x1d57e23fd5bbb9d4ca61eee6bde62fa274ab0e71'
  - 1
  - 0
  - 1
  says: node 1 signer is Active, owned by 0x1d57e23f
  for:
  - action
  - whose
- id: signer2
  call: '0x64abe24afbba64cae47e3dc3ced0fcab95e4edd5'
  fn: signerIndex(address)(uint64,address,uint8,uint256,uint256)
  args:
  - '0x945f75c0408c0026a3cd204d36f5e47745182fd4'
  is:
  - 0
  - '0x1d57e23fd5bbb9d4ca61eee6bde62fa274ab0e71'
  - 1
  - 0
  - 2
  says: node 2 signer is Active, owned by 0x1d57e23f
  for:
  - action
  - whose
- id: signer3
  call: '0x64abe24afbba64cae47e3dc3ced0fcab95e4edd5'
  fn: signerIndex(address)(uint64,address,uint8,uint256,uint256)
  args:
  - '0xc513a534de5a9d3f413152c41b09bd8116237fc8'
  is:
  - 0
  - '0x1d57e23fd5bbb9d4ca61eee6bde62fa274ab0e71'
  - 1
  - 0
  - 3
  says: node 3 signer is Active, owned by 0x1d57e23f
  for:
  - action
  - whose
- id: signer4
  call: '0x64abe24afbba64cae47e3dc3ced0fcab95e4edd5'
  fn: signerIndex(address)(uint64,address,uint8,uint256,uint256)
  args:
  - '0xbcdf4e3e90cc7288b578329efd7bcc90655148d2'
  is:
  - 0
  - '0x1d57e23fd5bbb9d4ca61eee6bde62fa274ab0e71'
  - 1
  - 0
  - 4
  says: node 4 signer is Active, owned by 0x1d57e23f
  for:
  - action
  - whose
- id: signer5
  call: '0x64abe24afbba64cae47e3dc3ced0fcab95e4edd5'
  fn: signerIndex(address)(uint64,address,uint8,uint256,uint256)
  args:
  - '0x07dc1ba6e54368c54b31a7193dc715c804a20a88'
  is:
  - 0
  - '0x86bea9047dc146e45df67d1ec2083bb2104de123'
  - 1
  - 0
  - 5
  says: node 5 signer is Active, owned by 0x86bea904
  for:
  - action
  - justification
  - whose
- id: code0
  code: '0x45d45e6ff99e6c34a235d263965910298985fcfe'
  is: empty
  says: node 0 signer has no code at the block
  for:
  - notes
- id: code1
  code: '0x1fe2e9bf29aa1938859af64c413361227d04059a'
  is: empty
  says: node 1 signer has no code at the block
  for:
  - notes
- id: code2
  code: '0x945f75c0408c0026a3cd204d36f5e47745182fd4'
  is: empty
  says: node 2 signer has no code at the block
  for:
  - notes
- id: code3
  code: '0xc513a534de5a9d3f413152c41b09bd8116237fc8'
  is: empty
  says: node 3 signer has no code at the block
  for:
  - notes
- id: code4
  code: '0xbcdf4e3e90cc7288b578329efd7bcc90655148d2'
  is: empty
  says: node 4 signer has no code at the block
  for:
  - notes
- id: code5
  code: '0x07dc1ba6e54368c54b31a7193dc715c804a20a88'
  is: empty
  says: node 5 signer has no code at the block
  for:
  - notes
- id: no-proxy
  storage: '0x64abe24afbba64cae47e3dc3ced0fcab95e4edd5'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - justification
- id: no-upgrade
  selector: '0x64abe24afbba64cae47e3dc3ced0fcab95e4edd5'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - justification
- id: no-upgrade2
  selector: '0x64abe24afbba64cae47e3dc3ced0fcab95e4edd5'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall function
  for:
  - justification
- id: no-owner
  selector: '0x64abe24afbba64cae47e3dc3ced0fcab95e4edd5'
  fn: owner()
  absent: true
  says: the code has no owner function
  for:
  - justification
- id: admin-expired
  call: '0x64abe24afbba64cae47e3dc3ced0fcab95e4edd5'
  fn: adminRemoveNodeFromRegistry(address)()
  args:
  - '0x45d45e6ff99e6c34a235d263965910298985fcfe'
  from: '0x1d57e23fd5bbb9d4ca61eee6bde62fa274ab0e71'
  reverts_with: only in 1st year
  says: the admin removal function reverts 'only in 1st year' at the block
  for:
  - justification
- id: admin-time
  storage: '0x64abe24afbba64cae47e3dc3ced0fcab95e4edd5'
  slot: '0x3'
  is: 1601645451
  says: the admin key's deadline is 1,601,645,451, in 2020
  for:
  - justification
- id: no-1271
  bytecode: '0x64abe24afbba64cae47e3dc3ced0fcab95e4edd5'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - justification
- id: no-1271-shift
  bytecode: '0x64abe24afbba64cae47e3dc3ced0fcab95e4edd5'
  has: 0b135d3f
  absent: true
  says: the ERC-1271 selector is absent in its shifted form too
  for:
  - notes
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: 'the amended EIP-8151: real code returns no address; only its own code can vouch'
  for:
  - evidence-3
  - what
- id: owner-unregister
  call: '0x64abe24afbba64cae47e3dc3ced0fcab95e4edd5'
  fn: unregisteringNode(address)()
  args:
  - '0x45d45e6ff99e6c34a235d263965910298985fcfe'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: only for the in3-node owner
  says: a non-owner cannot unregister the node
  for:
  - action
- id: ret-string
  bytecode: '0x64abe24afbba64cae47e3dc3ced0fcab95e4edd5'
  has: 6f6e6c79206f776e65722063616e20636c61696d206465706f736974
  says: returnDeposit checks the caller is the node owner
  for:
  - action
- id: registry-id
  call: '0x64abe24afbba64cae47e3dc3ced0fcab95e4edd5'
  fn: registryId()(bytes32)
  is: '0x423dd84f33a44f60e5d58090dcdcc1c047f57be895415822f211b8cd1fd692e3'
  says: the registry id is mixed into the signed blockhash digest
  for:
  - notes
- id: block-registry
  call: '0x64abe24afbba64cae47e3dc3ced0fcab95e4edd5'
  fn: blockRegistry()(address)
  is: '0xdd3a8286f070e330d1afe0ef27f176d2b301f492'
  says: the fallback blockhash source is the BlockhashRegistry
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-64abe24a, the row's refuter
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-168, the reader who settled the row
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
  note: 'kept: Unverified Incubed NodeRegistry (13,122 bytes): revealConvict recovers ecrecover over keccak256(blockhash,
    blockNumber, registryId) with all gas and compares it with the named node signer; a mismatch reverts, a match
    pays half the node deposit to the convictor and burns the rest. Six Active nodes hold 0.15 ETH; no proxy, upgrade
    or owner; admin removal expired in 2020. A signer with real code recovers nothing, so conviction reverts and
    the convictor loses reward and gas; the amended text does not help (only the signer''s own code could vouch
    and the signer gains). Refuter agreed with every part. MEDIUM PQ-15, liveness, operator''s own deposits; candidate
    (bytecode).'
- who: "reader-168"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run on the node confirm revealConvict fails for a real-code signer, six deposits stay withdrawable, no upgrade path exists, and no other finding covers this address."
  claims: "b4106ebde9c80826577f01e822dfbd771f5a5ada154a0a1cdbd603b3cfc4c5a4"
- who: "CPerezz:lead-01a252b1.TeamNames4199, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim about the contract's mechanism still holds (unchanged, all re-run ok). The team name slockit rested only on a `ref` check, never re-run; since the address and every address it calls are unverified on Sourcify and Routescan, nothing re-runnable names a team, so contract.project is emptied and the open question is recorded. The card stays a candidate."
  claims: "0df1003bbb987c27b3519c2282443d9f538923794505474f483078c282d3002a"
related: []
---

## What happens

Node signers sign blockhashes off chain; revealConvict recovers the signature to slash half the deposit to the convictor. A signer with real code recovers to nothing, so conviction reverts and the convictor loses reward and gas. Only the signer's own code could vouch; warming only changes the price.

## Evidence

- [revealConvict](https://etherscan.io/address/0x64abe24afbba64cae47e3dc3ced0fcab95e4edd5#code) recovers the signed blockhash with ECDSA and reverts unless it equals the named node signer.
- [The registry](https://etherscan.io/address/0x64abe24afbba64cae47e3dc3ced0fcab95e4edd5#code) holds six node deposits (0.15 ETH); a matching signature pays the caller half of one and burns the rest.
- [EIP-8151](https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md) Real code returns no address (a 7702 delegation still recovers); warming changes the price.

## Reviewer notes

### Mechanism

convict(bytes32) stores block.number under convictMapping[msg.sender][keccak256(_blockhash, msg.sender, v, r, s)]. Two blocks later revealConvict reads signerIndex[_signer], rejects a Convicted stage, finds the blockhash in the last 256 blocks or BlockhashRegistry.blockhashMapping, rejects a correct blockhash, requires the stored commit and the two-block delay, requires v == 27 or 28, and requires ecrecover(keccak256(_blockhash, _blockNumber, registryId), v, r, s) == _signer. On a match it takes the node's deposit (or locked depositAmount), sets stage Convicted, pays half to msg.sender and sends the rest to address(0). ecrecover is called with all gas. With real code at the signer EIP-8151 returns no address, so the require fails and the convictor gets nothing. registerNodeFor is the only other ecrecover, a same-call registration proof.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 or a code-size branch: the bytecode has neither selector; revealConvict compares ecrecover's output directly.
- Ruled out: A fixed gas amount: the precompile call forwards all remaining gas; this is not a fixed-gas finding.
- Ruled out: A signer taking its deposit back without migrating: the owner can unregister and withdraw only after the node's timeout, and during the active state and the locked period the convictor can still reveal; real code at the signer stops conviction immediately, so this is not a notice.
- Ruled out: An update path: not a proxy (EIP-1967 slots zero, no upgrade selector), no owner, and adminRemoveNodeFromRegistry reverts 'only in 1st year' (deadline 2020-10-02).
- Ruled out: An alternative slashing path: only revealConvict pays a caller; adminRemoveNodeFromRegistry only unregisters, expired; returnDeposit pays the owner only.
- Ruled out: A signer already with code: all six registered signers have empty code at the block and all six nodes are Active in signerIndex.
- Ruled out: A same-call signature: registerNodeFor also calls ecrecover, but checks the signature in the same call that registers the node; revealConvict checks a signature made off chain after the convictor committed, which is this card's issue.
- Ruled out: The amended EIP-8151: only the signer's own code can vouch for its signature, and the signer is the party that gains when revealConvict fails; warming the signer only changes the price.
- Ruled out: The matching-signature call check overrides the node entry to a test signer whose key we hold (a hypothetical), because no node signer key is available; the code path is the deployed code.

### Questions

- which team runs it; the address and `blockRegistry` are unverified; the Incubed source naming Slock.it is a `ref`, not re-run (#4199).

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-22: team name removed: nothing re-runnable names it (#4199).
