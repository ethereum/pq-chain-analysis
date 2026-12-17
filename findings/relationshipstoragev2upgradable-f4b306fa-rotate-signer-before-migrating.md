---
id: relationshipstoragev2upgradable-f4b306fa-rotate-signer-before-migrating
format: 2
title: Relationship storage admins must rotate their keys before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an admin's account takes real code, and the other admins can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf4b306fa2a554111be655c9368626da92ba776d9'
  name: RelationshipStorageV2Upgradable
  code: bytecode
  code_url: https://etherscan.io/address/0xf4b306fa2a554111be655c9368626da92ba776d9#code
  proxy_of: '0x9120db61a59d25f6165887759e5b69bb818738b4'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace any admin key with addAdmin and removeAdmin before its account takes real code; an EIP-7702 delegation
  keeps working.
evidence_level: bytecode
checks:
- id: proxy-code
  code: '0xf4b306fa2a554111be655c9368626da92ba776d9'
  is: contract
  bytes: 225
  says: the address holds the 225-byte ERC-1967 proxy code
  for:
  - what
- id: impl-slot
  storage: '0xf4b306fa2a554111be655c9368626da92ba776d9'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000009120db61a59d25f6165887759e5b69bb818738b4'
  says: the EIP-1967 implementation slot points to the implementation
  for:
  - what
- id: impl-code
  code: '0x9120db61a59d25f6165887759e5b69bb818738b4'
  is: contract
  bytes: 8657
  says: the implementation holds 8,657 bytes of code
  for:
  - what
- id: sel-upgrade-sig
  selector: '0x9120db61a59d25f6165887759e5b69bb818738b4'
  fn: upgradeToWithSig(address,bytes[])
  says: the implementation dispatches upgradeToWithSig(address,bytes[])
  for:
  - evidence-1
  - what
- id: sel-add
  selector: '0x9120db61a59d25f6165887759e5b69bb818738b4'
  fn: addAdmin(address,bytes[])
  says: the implementation dispatches addAdmin(address,bytes[])
  for:
  - action
  - evidence-1
  - what
- id: sel-remove
  selector: '0x9120db61a59d25f6165887759e5b69bb818738b4'
  fn: removeAdmin(address,bytes[])
  says: the implementation dispatches removeAdmin(address,bytes[])
  for:
  - action
  - evidence-1
  - what
- id: sel-upgrade-direct
  selector: '0x9120db61a59d25f6165887759e5b69bb818738b4'
  fn: upgradeToAndCall(address,bytes)
  says: the implementation dispatches upgradeToAndCall(address,bytes)
  for:
  - notes
- id: admin-count
  call: '0xf4b306fa2a554111be655c9368626da92ba776d9'
  fn: adminCount()(uint256)
  is: 6
  says: the proxy records six admins
  for:
  - evidence-1
  - evidence-3
  - what
- id: min-approvals
  call: '0xf4b306fa2a554111be655c9368626da92ba776d9'
  fn: minApprovals()(uint256)
  is: 3
  says: the proxy requires three approvals
  for:
  - action
  - evidence-1
  - evidence-3
  - justification
  - what
- id: admin-nonce
  call: '0xf4b306fa2a554111be655c9368626da92ba776d9'
  fn: adminNonce()(uint256)
  is: 0
  says: the admin nonce is zero at the block
  for:
  - evidence-3
- id: eip712
  call: '0xf4b306fa2a554111be655c9368626da92ba776d9'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32)
  is:
  - '0x0f'
  - RelationshipStorageV2Upgradable
  - '1'
  - 1
  - '0xf4b306fa2a554111be655c9368626da92ba776d9'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-712 domain names the contract RelationshipStorageV2Upgradable, version 1, chain 1
  for:
  - name
- id: init-slot
  storage: '0xf4b306fa2a554111be655c9368626da92ba776d9'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the Initializable slot holds version 1, so the proxy was initialized once
  for:
  - notes
- id: init-reverts
  call: '0xf4b306fa2a554111be655c9368626da92ba776d9'
  fn: initialize(address,address[],uint256)
  args:
  - '0x0000000000000000000000000000000000000001'
  - - '0x0000000000000000000000000000000000000002'
  - 1
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: '0xf92ee8a9'
  says: initialize reverts InvalidInitialization, so it is closed
  for:
  - notes
- id: upgrade-empty
  call: '0xf4b306fa2a554111be655c9368626da92ba776d9'
  fn: upgradeToWithSig(address,bytes[])
  args:
  - '0x9120db61a59d25f6165887759e5b69bb818738b4'
  - []
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: '0xe246dc63'
  says: upgradeToWithSig with no signatures reverts NotEnoughSignatures
  for:
  - what
- id: add-empty
  call: '0xf4b306fa2a554111be655c9368626da92ba776d9'
  fn: addAdmin(address,bytes[])
  args:
  - '0x0000000000000000000000000000000000000002'
  - []
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: '0xe246dc63'
  says: addAdmin with no signatures reverts NotEnoughSignatures
  for:
  - what
- id: remove-empty
  call: '0xf4b306fa2a554111be655c9368626da92ba776d9'
  fn: removeAdmin(address,bytes[])
  args:
  - '0x0000000000000000000000000000000000000002'
  - []
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: '0x7bfa4b9f'
  says: removeAdmin refuses a target without the admin role (NotAdmin)
  for:
  - notes
- id: upgrade-direct-reverts
  call: '0xf4b306fa2a554111be655c9368626da92ba776d9'
  fn: upgradeToAndCall(address,bytes)
  args:
  - '0x9120db61a59d25f6165887759e5b69bb818738b4'
  - 0x
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: '0x3a617a54'
  says: upgradeToAndCall reverts UnauthorizedUpgrade for a caller other than the contract itself
  for:
  - what
- id: grantrole-reverts
  call: '0xf4b306fa2a554111be655c9368626da92ba776d9'
  fn: grantRole(bytes32,address)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0x00000000000000000000000000000000000000aa'
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: '0xe2517d3f'
  says: grantRole reverts AccessControlUnauthorizedAccount for an address without the role admin
  for:
  - notes
- id: ecrecover-gas
  bytecode: '0x9120db61a59d25f6165887759e5b69bb818738b4'
  has: 60015afa
  says: the only precompile call forwards all remaining gas (PUSH1 0x01 GAS STATICCALL)
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x9120db61a59d25f6165887759e5b69bb818738b4'
  has: 1626ba7e
  absent: true
  says: the implementation has no final ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x9120db61a59d25f6165887759e5b69bb818738b4'
  has: 20c13b0b
  absent: true
  says: the implementation has no legacy ERC-1271 selector
  for:
  - notes
- id: hasrole-1
  call: '0xf4b306fa2a554111be655c9368626da92ba776d9'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0x113e7dcf647df0f5269873e62f6440d86e7cd3df'
  is: true
  says: admin 0x113e7dcf647df0f5269873e62f6440d86e7cd3df holds ADMIN_ROLE at the block
  for:
  - evidence-1
  - evidence-3
  - what
- id: hasrole-2
  call: '0xf4b306fa2a554111be655c9368626da92ba776d9'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0x2c9c704d369610a50337d5efacb12c5c7f51cdfc'
  is: true
  says: admin 0x2c9c704d369610a50337d5efacb12c5c7f51cdfc holds ADMIN_ROLE at the block
  for:
  - evidence-1
  - evidence-3
  - what
- id: hasrole-3
  call: '0xf4b306fa2a554111be655c9368626da92ba776d9'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0x736e8f8911859853fddf6beee2659ae4803921e2'
  is: true
  says: admin 0x736e8f8911859853fddf6beee2659ae4803921e2 holds ADMIN_ROLE at the block
  for:
  - evidence-1
  - evidence-3
  - what
- id: hasrole-4
  call: '0xf4b306fa2a554111be655c9368626da92ba776d9'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0x2fedd83c5f696c4fea3221dc3f34f5f2e17c4755'
  is: true
  says: admin 0x2fedd83c5f696c4fea3221dc3f34f5f2e17c4755 holds ADMIN_ROLE at the block
  for:
  - evidence-1
  - evidence-3
  - what
- id: hasrole-5
  call: '0xf4b306fa2a554111be655c9368626da92ba776d9'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0xbe24c65d9e3e4eda9f2d12678fd7bf647e2bacf0'
  is: true
  says: admin 0xbe24c65d9e3e4eda9f2d12678fd7bf647e2bacf0 holds ADMIN_ROLE at the block
  for:
  - evidence-1
  - evidence-3
  - what
- id: hasrole-6
  call: '0xf4b306fa2a554111be655c9368626da92ba776d9'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0xb628bcd895977a19a7bc940d7419204854235016'
  is: true
  says: admin 0xb628bcd895977a19a7bc940d7419204854235016 holds ADMIN_ROLE at the block
  for:
  - evidence-1
  - evidence-3
  - what
- id: admin-code-1
  code: '0x113e7dcf647df0f5269873e62f6440d86e7cd3df'
  is: empty
  says: admin 0x113e7dcf647df0f5269873e62f6440d86e7cd3df holds no code at the block
  for:
  - evidence-3
  - justification
  - what
- id: admin-code-2
  code: '0x2c9c704d369610a50337d5efacb12c5c7f51cdfc'
  is: empty
  says: admin 0x2c9c704d369610a50337d5efacb12c5c7f51cdfc holds no code at the block
  for:
  - evidence-3
  - justification
  - what
- id: admin-code-3
  code: '0x736e8f8911859853fddf6beee2659ae4803921e2'
  is: empty
  says: admin 0x736e8f8911859853fddf6beee2659ae4803921e2 holds no code at the block
  for:
  - evidence-3
  - justification
  - what
- id: admin-code-4
  code: '0x2fedd83c5f696c4fea3221dc3f34f5f2e17c4755'
  is: empty
  says: admin 0x2fedd83c5f696c4fea3221dc3f34f5f2e17c4755 holds no code at the block
  for:
  - evidence-3
  - justification
  - what
- id: admin-code-5
  code: '0xbe24c65d9e3e4eda9f2d12678fd7bf647e2bacf0'
  is: empty
  says: admin 0xbe24c65d9e3e4eda9f2d12678fd7bf647e2bacf0 holds no code at the block
  for:
  - evidence-3
  - justification
  - what
- id: admin-code-6
  code: '0xb628bcd895977a19a7bc940d7419204854235016'
  is: empty
  says: admin 0xb628bcd895977a19a7bc940d7419204854235016 holds no code at the block
  for:
  - evidence-3
  - justification
  - what
- id: tx-create
  tx: '0xa8d05b834db7a12cb5dcd83205aaba61a807bafef25c132e54a5ce3f0114c83e'
  ok: true
  says: the creation transaction succeeded at block 25,015,369
  for:
  - evidence-3
- id: code-before-deploy
  code: '0xf4b306fa2a554111be655c9368626da92ba776d9'
  is: empty
  at: 25015368
  says: the address held no code in the block before the creation transaction
  for:
  - evidence-3
- id: code-at-deploy
  code: '0xf4b306fa2a554111be655c9368626da92ba776d9'
  is: contract
  bytes: 225
  at: 25015369
  says: the address holds the 225-byte proxy code at the creation block
  for:
  - evidence-3
- id: sim-add-ok
  call: '0xf4b306fa2a554111be655c9368626da92ba776d9'
  data: '0x75b2cb54000000000000000000000000555555555555555555555555555555555555555500000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000041a659bfbcad182b11421269ff7d72992568ebe1f9b32101a6db869b6ab22e8180640509130029fe91935a389998ba3e99476f47f60cb34d95392ea04e29ba0e781c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041ad6370e1b535708c8eb504b6679bfef853519eeb9d0b97026565c4c56d121c02124fbc684c36235f18c1427575fffc9faf1b34773861ba267671b98045ef8abd1c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000410e1f9c66680ad59b432ad2f8f3a565e6d170ff18ce688c0ec2358e41f0aa0b8d4c90d1858b236487d32caa7b3befcbcfce00271d3035e5b4531c280cbe2b444f1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000aa'
  reverts: false
  override:
    '0xf4b306fa2a554111be655c9368626da92ba776d9':
      stateDiff:
        '0xd4f57611c54e3aca4cc6aa158c0cd32175fd36b8c8f3f7759a8c8ee4207d7346': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x07c994d425cea570c5dcc6ed905f4a88cd72a223fdd2e96a666359f9b45b3fde': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xa7c1791e34ed258351cb35bc2b619a30d8791238948ebf9957a0ecfcc9f4cfd8': '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: with three test keys given ADMIN_ROLE, addAdmin with their ordered ECDSA signatures succeeds
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: sim-add-notadmin
  call: '0xf4b306fa2a554111be655c9368626da92ba776d9'
  data: '0x75b2cb54000000000000000000000000555555555555555555555555555555555555555500000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000041a659bfbcad182b11421269ff7d72992568ebe1f9b32101a6db869b6ab22e8180640509130029fe91935a389998ba3e99476f47f60cb34d95392ea04e29ba0e781c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041ad6370e1b535708c8eb504b6679bfef853519eeb9d0b97026565c4c56d121c02124fbc684c36235f18c1427575fffc9faf1b34773861ba267671b98045ef8abd1c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000410e1f9c66680ad59b432ad2f8f3a565e6d170ff18ce688c0ec2358e41f0aa0b8d4c90d1858b236487d32caa7b3befcbcfce00271d3035e5b4531c280cbe2b444f1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: '0x7bfa4b9f'
  says: the same three signatures revert NotAdmin in the real state, where those keys are not admins
  for:
  - evidence-1
  - evidence-2
  - what
- id: sim-add-two
  call: '0xf4b306fa2a554111be655c9368626da92ba776d9'
  data: '0x75b2cb54000000000000000000000000555555555555555555555555555555555555555500000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041a659bfbcad182b11421269ff7d72992568ebe1f9b32101a6db869b6ab22e8180640509130029fe91935a389998ba3e99476f47f60cb34d95392ea04e29ba0e781c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041ad6370e1b535708c8eb504b6679bfef853519eeb9d0b97026565c4c56d121c02124fbc684c36235f18c1427575fffc9faf1b34773861ba267671b98045ef8abd1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: '0xe246dc63'
  override:
    '0xf4b306fa2a554111be655c9368626da92ba776d9':
      stateDiff:
        '0xd4f57611c54e3aca4cc6aa158c0cd32175fd36b8c8f3f7759a8c8ee4207d7346': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x07c994d425cea570c5dcc6ed905f4a88cd72a223fdd2e96a666359f9b45b3fde': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xa7c1791e34ed258351cb35bc2b619a30d8791238948ebf9957a0ecfcc9f4cfd8': '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: two signatures are below the three-signature threshold (NotEnoughSignatures)
  for:
  - evidence-2
  - what
- id: sim-add-reversed
  call: '0xf4b306fa2a554111be655c9368626da92ba776d9'
  data: '0x75b2cb54000000000000000000000000555555555555555555555555555555555555555500000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000410e1f9c66680ad59b432ad2f8f3a565e6d170ff18ce688c0ec2358e41f0aa0b8d4c90d1858b236487d32caa7b3befcbcfce00271d3035e5b4531c280cbe2b444f1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041ad6370e1b535708c8eb504b6679bfef853519eeb9d0b97026565c4c56d121c02124fbc684c36235f18c1427575fffc9faf1b34773861ba267671b98045ef8abd1c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041a659bfbcad182b11421269ff7d72992568ebe1f9b32101a6db869b6ab22e8180640509130029fe91935a389998ba3e99476f47f60cb34d95392ea04e29ba0e781c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: '0x139f3c92'
  override:
    '0xf4b306fa2a554111be655c9368626da92ba776d9':
      stateDiff:
        '0xd4f57611c54e3aca4cc6aa158c0cd32175fd36b8c8f3f7759a8c8ee4207d7346': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x07c994d425cea570c5dcc6ed905f4a88cd72a223fdd2e96a666359f9b45b3fde': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xa7c1791e34ed258351cb35bc2b619a30d8791238948ebf9957a0ecfcc9f4cfd8': '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: signatures out of address order revert InvalidSignatureOrder
  for:
  - evidence-2
  - what
- id: sim-upgrade-ok
  call: '0xf4b306fa2a554111be655c9368626da92ba776d9'
  data: '0x51ac89fe0000000000000000000000009120db61a59d25f6165887759e5b69bb818738b400000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000417523debf98418be8cb196a79394ad15398f04330a1842dd815a81f6c08a51beb61d43316548423584412ce35ccd58ac769aa2071437e35533bb6fcfe46e7eab21b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004166a6ca820cea0e02ae0841ecb5692c5835e4b0d7c2fe09a24131906a7e97ee85542e21a5dc6555e62b0d5dd68ef2bc79e797319f6e952ac31aa160a4fed315741b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041ebc378fbfc40b09298c2345fe65c5ab4e08a230f41c96d417707f12becd96b8367bc1996d91e8bfdbd6da13c4d4a772717ea88757044c38dd16af1fe5dcb690e1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000aa'
  reverts: false
  override:
    '0xf4b306fa2a554111be655c9368626da92ba776d9':
      stateDiff:
        '0xd4f57611c54e3aca4cc6aa158c0cd32175fd36b8c8f3f7759a8c8ee4207d7346': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x07c994d425cea570c5dcc6ed905f4a88cd72a223fdd2e96a666359f9b45b3fde': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xa7c1791e34ed258351cb35bc2b619a30d8791238948ebf9957a0ecfcc9f4cfd8': '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: with three test keys given ADMIN_ROLE, upgradeToWithSig to the current implementation succeeds
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: sim-upgrade-notadmin
  call: '0xf4b306fa2a554111be655c9368626da92ba776d9'
  data: '0x51ac89fe0000000000000000000000009120db61a59d25f6165887759e5b69bb818738b400000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000417523debf98418be8cb196a79394ad15398f04330a1842dd815a81f6c08a51beb61d43316548423584412ce35ccd58ac769aa2071437e35533bb6fcfe46e7eab21b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004166a6ca820cea0e02ae0841ecb5692c5835e4b0d7c2fe09a24131906a7e97ee85542e21a5dc6555e62b0d5dd68ef2bc79e797319f6e952ac31aa160a4fed315741b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041ebc378fbfc40b09298c2345fe65c5ab4e08a230f41c96d417707f12becd96b8367bc1996d91e8bfdbd6da13c4d4a772717ea88757044c38dd16af1fe5dcb690e1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: '0x7bfa4b9f'
  says: the same upgrade signatures revert NotAdmin in the real state
  for:
  - evidence-2
- id: sim-remove-ok
  call: '0xf4b306fa2a554111be655c9368626da92ba776d9'
  data: '0xafca903b000000000000000000000000113e7dcf647df0f5269873e62f6440d86e7cd3df00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000041249c4422a385a9cadfc1a245481b1238fc8181fa1c2e357c0de9a1aef4ff02667d43eb38f96a76f5003a393cbd75891ed3055fcd7276716f84550ed10ee728331c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000411f042994d2c1160adacc568138b12d6145e04a1876ab87d2bb8e00025edbf913297ba94a8c291493c0d23102047baed4dc78e7cf29a8fd5801a9e62f389deeee1c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004157a6ab950f57e618837f70fb1c4fb0436ae2366e77d8f6a41139152c0e87fa051915253d469737690da80249cb4a2c5e0b63953eee75c381f04c896bf3ccd09d1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000aa'
  reverts: false
  override:
    '0xf4b306fa2a554111be655c9368626da92ba776d9':
      stateDiff:
        '0xd4f57611c54e3aca4cc6aa158c0cd32175fd36b8c8f3f7759a8c8ee4207d7346': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x07c994d425cea570c5dcc6ed905f4a88cd72a223fdd2e96a666359f9b45b3fde': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xa7c1791e34ed258351cb35bc2b619a30d8791238948ebf9957a0ecfcc9f4cfd8': '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: with three test keys given ADMIN_ROLE, removeAdmin of a current admin succeeds
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: sim-remove-notadmin
  call: '0xf4b306fa2a554111be655c9368626da92ba776d9'
  data: '0xafca903b000000000000000000000000113e7dcf647df0f5269873e62f6440d86e7cd3df00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000041249c4422a385a9cadfc1a245481b1238fc8181fa1c2e357c0de9a1aef4ff02667d43eb38f96a76f5003a393cbd75891ed3055fcd7276716f84550ed10ee728331c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000411f042994d2c1160adacc568138b12d6145e04a1876ab87d2bb8e00025edbf913297ba94a8c291493c0d23102047baed4dc78e7cf29a8fd5801a9e62f389deeee1c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004157a6ab950f57e618837f70fb1c4fb0436ae2366e77d8f6a41139152c0e87fa051915253d469737690da80249cb4a2c5e0b63953eee75c381f04c896bf3ccd09d1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: '0x7bfa4b9f'
  says: the same remove signatures revert NotAdmin in the real state
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-f4b306fa-1, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-129, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: RelationshipStorageV2Upgradable proxy 0xf4b306fa (225 bytes; EIP-1967 implementation 0x9120db61a59d25f6165887759e5b69bb818738b4,
    unverified, 8,657 bytes): dispatcher routes upgradeToWithSig 0x51ac89fe, addAdmin 0x75b2cb54, removeAdmin 0xafca903b
    and upgradeToAndCall 0x4f1ef286; shared checker requires sigs.length >= minApprovals 3 and <= adminCount 6,
    recovers each 65-byte signature with ecrecover (all gas) and requires hasRole(ADMIN_ROLE, recovered). Six admins
    hold ADMIN_ROLE, all code-free; override probes: three test keys given the role sign addAdmin/removeAdmin/upgradeToWithSig,
    without the role they revert NotAdmin; creation tx sets six admins and threshold 3. DEFAULT_ADMIN_ROLE unheld;
    no ERC-1271; 0 ETH. Candidate (bytecode); PQ-17 migration notice INFORMATIONAL fits. Refuter agreed; card check
    accepted.'
- who: "reader-129"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds from the re-run checks at block 26,438,999: proxy 0xf4b306fa (225 bytes) has EIP-1967 implementation 0x9120db61 (8,657 bytes, unverified) whose dispatcher routes upgradeToWithSig 0x51ac89fe, addAdmin 0x75b2cb54, removeAdmin 0xafca903b and upgradeToAndCall 0x4f1ef286; shared checker requires sigs.length >= minApprovals (3) and <= adminCount (6), recovers each 65-byte signature with ecrecover forwarding all gas and requires hasRole(ADMIN_ROLE, recovered). All six admin accounts hold ADMIN_ROLE and have no code at the block. State-override probes: three test keys given ADMIN_ROLE sign addAdmin/removeAdmin/upgradeToWithSig successfully; without the role they revert NotAdmin; the creation tx sets six admins and threshold 3. DEFAULT_ADMIN_ROLE is not held by any account; no ERC-1271 selector; 0 ETH. PQ-17 migration notice INFORMATIONAL fits; candidate status right (bytecode evidence); no other finding for this address."
  claims: "5966d4bc72319b12f070785df135ba7103d18f78453ee77980f7101aec659da9"
related: []
---

## What happens

This upgradeable proxy has six admins; three signatures upgrade it or change admins. ECDSA recovers signatures to an admin; addAdmin and removeAdmin replace admins. An admin whose account takes real code stops counting; four do, freezing upgrades and admin changes. EIP-7702 delegations still work.

## Evidence

- [The contract](https://etherscan.io/address/0xf4b306fa2a554111be655c9368626da92ba776d9#code) recovers admin signatures with ECDSA and accepts only an admin; three of its six admins must sign an upgrade or admin change.
- In a [simulated state](https://etherscan.io/address/0xf4b306fa2a554111be655c9368626da92ba776d9#code), three test keys given the admin role sign addAdmin, removeAdmin and upgradeToWithSig; without the role they revert NotAdmin.
- The [creation transaction](https://etherscan.io/tx/0xa8d05b834db7a12cb5dcd83205aaba61a807bafef25c132e54a5ce3f0114c83e) sets six admins and a three-signature threshold; all six admin accounts have no code at the block.

## Reviewer notes

### Mechanism

Proxy 0xf4b306fa is an EIP-1967 proxy to unverified implementation 0x9120db61 (8,657 bytes); its dispatcher routes upgradeToWithSig 0x51ac89fe, addAdmin 0x75b2cb54, removeAdmin 0xafca903b and upgradeToAndCall 0x4f1ef286. Shared checker 0x1b4f-0x1c75 needs sigs.length >= minApprovals and <= adminCount, recovers each 65-byte signature with ecrecover at 0x2088 (PUSH1 0x01 GAS STATICCALL, all gas), rejects zero, requires rising recovered addresses and ADMIN_ROLE in ERC-7201 AccessControl storage, then marks the digest in slot 2. The EIP-712 digest uses domain RelationshipStorageV2Upgradable v1, chain 1, this proxy, and nonce adminNonce (slot 3). upgradeToWithSig verifies, self-calls upgradeToAndCall(newImplementation, ''), which reverts UnauthorizedUpgrade unless msg.sender == address(this), then increments adminNonce. addAdmin/removeAdmin grant or revoke ADMIN_ROLE and adjust adminCount (slot 4). At the block: adminCount 6, minApprovals 3, adminNonce 0, Initializable slot 1; deployment tx 0xa8d05b... gave ADMIN_ROLE to six addresses, all code-empty EOAs. Probes with stateDiff giving ADMIN_ROLE to three test keys: 3-signature addAdmin, removeAdmin and upgradeToWithSig succeed; without it NotAdmin; 2 signatures NotEnoughSignatures; reversed order InvalidSignatureOrder. Under EIP-8151 ecrecover returns nothing for an account with real code, so a migrated admin's signature fails; four migrated admins leave two < three and admin/upgrade calls revert; a 7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b is in the implementation; the only recovery is the shared ECDSA checker.
- Ruled out: No fixed gas: the only precompile call is PUSH1 0x01 GAS STATICCALL at 0x2088 (60015afa appears once).
- Ruled out: No signature re-checked after reliance: each signature is used in the same call and the digest is marked executed in slot 2.
- Ruled out: No direct-call twin: upgradeToAndCall reverts UnauthorizedUpgrade (0x3a617a54) for any caller but the contract; grantRole reverts AccessControlUnauthorizedAccount (0xe2517d3f) for our test caller; renounceRole only drops the caller's own role.
- Ruled out: Not fixed or upgrade-only: addAdmin and removeAdmin replace the admin set with three signatures (simulated).
- Ruled out: Not unused: this is the initialized proxy in use; implementation 0x9120db61 was removed earlier as not used on its own.
- Ruled out: Upgradeable yes: the proxy's slot points to 0x9120db61, which has upgradeToWithSig and upgradeToAndCall.
- Ruled out: No copies or dependents in the dossier.
- Ruled out: No replay for this contract in the dossier; the consequence follows from the documented change and the single ECDSA path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
