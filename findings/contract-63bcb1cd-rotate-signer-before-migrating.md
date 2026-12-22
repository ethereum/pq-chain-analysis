---
id: contract-63bcb1cd-rotate-signer-before-migrating
format: 2
title: Replace the claim signer before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Claims work until the signer's account takes real code; the signer can call init to replace itself
  first.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x63bcb1cda9f38ffe544932859ee45491452e9c2e'
  code: bytecode
  code_url: https://etherscan.io/address/0x63bcb1cda9f38ffe544932859ee45491452e9c2e#code
  copies: 1
  upgradeable: 'yes'
  admin: '0xfa05eb7bd62c813dcaa0d1a8e3d4b98701e2cbe6'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Call init with a new signer as its second argument before moving the signer's account to real code.
evidence_level: bytecode
checks:
- id: claim-facet
  call: '0x63bcb1cda9f38ffe544932859ee45491452e9c2e'
  fn: facetAddress(bytes4)(address)
  args:
  - '0xe2b3a8c3'
  is: '0xb3259f04ccf93d55ba6179dd738aa599914826c6'
  says: the diamond routes claimERC721 to facet 0xb3259f04ccf93d55ba6179dd738aa599914826c6
  for:
  - evidence-1
  - what
- id: init-facet
  call: '0x63bcb1cda9f38ffe544932859ee45491452e9c2e'
  fn: facetAddress(bytes4)(address)
  args:
  - '0xf09a4016'
  is: '0xb3259f04ccf93d55ba6179dd738aa599914826c6'
  says: the diamond routes init to facet 0xb3259f04ccf93d55ba6179dd738aa599914826c6
  for:
  - notes
- id: diamondcut-facet
  call: '0x63bcb1cda9f38ffe544932859ee45491452e9c2e'
  fn: facetAddress(bytes4)(address)
  args:
  - '0x1f931c1c'
  is: '0x57212e07c8763ad7b874ad6f298d1ecc368c2244'
  says: the diamond routes diamondCut to facet 0x57212e07c8763ad7b874ad6f298d1ecc368c2244
  for:
  - upgradeable
- id: claim-selector
  selector: '0xb3259f04ccf93d55ba6179dd738aa599914826c6'
  fn: claimERC721(address,uint256,address,uint256,bytes)
  says: the claim facet has claimERC721(address,uint256,address,uint256,bytes)
  for:
  - evidence-1
  - what
- id: safeclaim-selector
  selector: '0xb3259f04ccf93d55ba6179dd738aa599914826c6'
  fn: safeClaimERC721(address,uint256,address,uint256,bytes)
  says: the claim facet has safeClaimERC721(address,uint256,address,uint256,bytes)
  for:
  - notes
- id: claim1155-selector
  selector: '0xb3259f04ccf93d55ba6179dd738aa599914826c6'
  fn: claimERC1155(address,uint256,address,uint256,uint256,bytes)
  says: the claim facet has claimERC1155(address,uint256,address,uint256,uint256,bytes)
  for:
  - notes
- id: init-selector
  selector: '0xb3259f04ccf93d55ba6179dd738aa599914826c6'
  fn: init(address,address)
  says: the claim facet has init(address,address)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-selector
  selector: '0xe34a0b2c03951e4ba874cfaa89327a867a3c5414'
  fn: transferOwnership(address)
  says: the owner facet has transferOwnership(address)
  for:
  - notes
- id: ecrecover
  bytecode: '0xb3259f04ccf93d55ba6179dd738aa599914826c6'
  has: 6001828787876040515f815260200160405260405161100a9493929190611d47565b6020604051602081039080840390855afa
  says: the claim facet calls address 1 with STATICCALL and GAS (the ecrecover precompile)
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xb3259f04ccf93d55ba6179dd738aa599914826c6'
  has: 1626ba7e
  absent: true
  says: the claim facet has no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xb3259f04ccf93d55ba6179dd738aa599914826c6'
  has: 20c13b0b
  absent: true
  says: the claim facet has no legacy ERC-1271 selector
  for:
  - what
- id: diamond-delegate
  bytecode: '0x63bcb1cda9f38ffe544932859ee45491452e9c2e'
  has: 365f80375f80365f845af43d5f803e
  says: the diamond copies calldata and delegatecalls the facet selected by the selector
  for:
  - what
- id: signer-slot
  storage: '0x63bcb1cda9f38ffe544932859ee45491452e9c2e'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x000000000000000000000000fa05eb7bd62c813dcaa0d1a8e3d4b98701e2cbe6'
  says: the signer stored in slot 0 is 0xfa05eb7bd62c813dcaa0d1a8e3d4b98701e2cbe6 at the block
  for:
  - action
  - evidence-1
  - justification
  - what
- id: slot1
  storage: '0x63bcb1cda9f38ffe544932859ee45491452e9c2e'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: '0x000000000000000000000000fa05eb7bd62c813dcaa0d1a8e3d4b98701e2cbe6'
  says: slot 1 of the diamond holds 0xfa05eb7bd62c813dcaa0d1a8e3d4b98701e2cbe6 at the block
  for:
  - notes
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x63bcb1cda9f38ffe544932859ee45491452e9c2e'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - notes
- id: owner-slot
  storage: '0x63bcb1cda9f38ffe544932859ee45491452e9c2e'
  slot: '0xc8fcad8db84d3cc18b4c41d551ea0ee66dd599cde068d998e57d5e09332c1320'
  is: '0x000000000000000000000000fa05eb7bd62c813dcaa0d1a8e3d4b98701e2cbe6'
  says: the diamond contract owner at storage base+4 is 0xfa05eb7bd62c813dcaa0d1a8e3d4b98701e2cbe6
  for:
  - evidence-2
  - justification
  - upgradeable
  - what
- id: owner-call
  call: '0x63bcb1cda9f38ffe544932859ee45491452e9c2e'
  fn: owner()(address)
  is: '0xfa05eb7bd62c813dcaa0d1a8e3d4b98701e2cbe6'
  says: owner() returns 0xfa05eb7bd62c813dcaa0d1a8e3d4b98701e2cbe6 at the block
  for:
  - action
  - evidence-2
  - justification
  - upgradeable
  - what
- id: signer-code
  code: '0xfa05eb7bd62c813dcaa0d1a8e3d4b98701e2cbe6'
  is: empty
  says: the signer account has no code at the block, so an ECDSA key controls it
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-nonce
  nonce: '0xfa05eb7bd62c813dcaa0d1a8e3d4b98701e2cbe6'
  is: 2
  says: the signer account has sent 2 transactions at the block
  for:
  - evidence-3
- id: ens-balance
  call: '0x57f1887a8bf19b14fc0df6fd9b2acc9af147ea85'
  fn: balanceOf(address)(uint256)
  args:
  - '0x63bcb1cda9f38ffe544932859ee45491452e9c2e'
  is: '26'
  says: the ENS .eth registrar's balanceOf returns 26 for this contract at the block
  for:
  - evidence-3
  - what
- id: compare
  call: '0x63bcb1cda9f38ffe544932859ee45491452e9c2e'
  fn: claimERC721(address,uint256,address,uint256,bytes)()
  args:
  - '0x00000000000000000000000000000000000000aa'
  - 7
  - '0x00000000000000000000000000000000000000bb'
  - 12345
  - '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000cc'
  reverts_with: Invalid claiming authorization
  says: claimERC721 with a dummy signature reverts Invalid claiming authorization
  for:
  - evidence-1
  - justification
  - what
- id: sig-valid
  call: '0x63bcb1cda9f38ffe544932859ee45491452e9c2e'
  fn: claimERC721(address,uint256,address,uint256,bytes)()
  args:
  - '0x00000000000000000000000000000000000000aa'
  - 7
  - '0x00000000000000000000000000000000000000bb'
  - 12345
  - '0x1bf01a41093829c83cd8bf3067dc74995367cc649822e5ce21156b388cf745e13b46e67114d17002b33ba6c5c9528719f21ac217dbb9a3a106766d733fb7c51e1b'
  override:
    '0x63bcb1cda9f38ffe544932859ee45491452e9c2e':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
    '0x00000000000000000000000000000000000000bb':
      code: '0x00'
  is: []
  says: claimERC721 accepts the test signer's signature when slot 0 is set to that signer
  for:
  - notes
- id: init-owner-ok
  call: '0x63bcb1cda9f38ffe544932859ee45491452e9c2e'
  fn: init(address,address)()
  args:
  - '0x0000000000000000000000000000000000000011'
  - '0x0000000000000000000000000000000000000022'
  from: '0xfa05eb7bd62c813dcaa0d1a8e3d4b98701e2cbe6'
  is: []
  says: init from the contract owner 0xfa05eb7b succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: init-other-revert
  call: '0x63bcb1cda9f38ffe544932859ee45491452e9c2e'
  fn: init(address,address)()
  args:
  - '0x0000000000000000000000000000000000000011'
  - '0x0000000000000000000000000000000000000022'
  from: '0x00000000000000000000000000000000000000cc'
  reverts_with: 'LibDiamond: Must be contract owner'
  says: 'init from another caller reverts LibDiamond: Must be contract owner'
  for:
  - action
  - evidence-2
- id: init-replaces
  call: '0xfa05eb7bd62c813dcaa0d1a8e3d4b98701e2cbe6'
  fn: run(address,address,address,address,uint256,address,uint256,bytes)(bool)
  args:
  - '0x63bcb1cda9f38ffe544932859ee45491452e9c2e'
  - '0x0000000000000000000000000000000000000033'
  - '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  - '0x00000000000000000000000000000000000000aa'
  - 7
  - '0x00000000000000000000000000000000000000bb'
  - 12345
  - '0x1bf01a41093829c83cd8bf3067dc74995367cc649822e5ce21156b388cf745e13b46e67114d17002b33ba6c5c9528719f21ac217dbb9a3a106766d733fb7c51e1b'
  override:
    '0xfa05eb7bd62c813dcaa0d1a8e3d4b98701e2cbe6':
      code: '0x608060405234801561000f575f80fd5b5060043610610029575f3560e01c806335ad5f671461002d575b5f80fd5b610047600480360381019061004291906102c5565b61005d565b60405161005491906103af565b60405180910390f35b5f8973ffffffffffffffffffffffffffffffffffffffff1663f09a40168a8a6040518363ffffffff1660e01b81526004016100999291906103d7565b5f604051808303815f87803b1580156100b0575f80fd5b505af11580156100c2573d5f803e3d5ffd5b505050505f808b73ffffffffffffffffffffffffffffffffffffffff1663e2b3a8c360e01b8a8a8a8a8a8a60405160240161010296959493929190610467565b604051602081830303815290604052907bffffffffffffffffffffffffffffffffffffffffffffffffffffffff19166020820180517bffffffffffffffffffffffffffffffffffffffffffffffffffffffff838183161783525050505060405161016c919061052d565b5f604051808303815f865af19150503d805f81146101a5576040519150601f19603f3d011682016040523d82523d5f602084013e6101aa565b606091505b5091509150816101bc57805160208201fd5b6001925050509998505050505050505050565b5f80fd5b5f80fd5b5f73ffffffffffffffffffffffffffffffffffffffff82169050919050565b5f610200826101d7565b9050919050565b610210816101f6565b811461021a575f80fd5b50565b5f8135905061022b81610207565b92915050565b5f819050919050565b61024381610231565b811461024d575f80fd5b50565b5f8135905061025e8161023a565b92915050565b5f80fd5b5f80fd5b5f80fd5b5f8083601f84011261028557610284610264565b5b8235905067ffffffffffffffff8111156102a2576102a1610268565b5b6020830191508360018202830111156102be576102bd61026c565b5b9250929050565b5f805f805f805f805f6101008a8c0312156102e3576102e26101cf565b5b5f6102f08c828d0161021d565b99505060206103018c828d0161021d565b98505060406103128c828d0161021d565b97505060606103238c828d0161021d565b96505060806103348c828d01610250565b95505060a06103458c828d0161021d565b94505060c06103568c828d01610250565b93505060e08a013567ffffffffffffffff811115610377576103766101d3565b5b6103838c828d01610270565b92509250509295985092959850929598565b5f8115159050919050565b6103a981610395565b82525050565b5f6020820190506103c25f8301846103a0565b92915050565b6103d1816101f6565b82525050565b5f6040820190506103ea5f8301856103c8565b6103f760208301846103c8565b9392505050565b61040781610231565b82525050565b5f82825260208201905092915050565b828183375f83830152505050565b5f601f19601f8301169050919050565b5f610446838561040d565b935061045383858461041d565b61045c8361042b565b840190509392505050565b5f60a08201905061047a5f8301896103c8565b61048760208301886103fe565b61049460408301876103c8565b6104a160608301866103fe565b81810360808301526104b481848661043b565b9050979650505050505050565b5f81519050919050565b5f81905092915050565b5f5b838110156104f25780820151818401526020810190506104d7565b5f8484015250505050565b5f610507826104c1565b61051181856104cb565b93506105218185602086016104d5565b80840191505092915050565b5f61053882846104fd565b91508190509291505056fea264697066735822122006575f57f1bc88ea24b9a7e770aa37451b518ac8cf7415328865a2c4f29f604664736f6c63430008180033'
    '0x00000000000000000000000000000000000000bb':
      code: '0x00'
  from: '0x00000000000000000000000000000000000000cc'
  is: true
  says: init with the test signer as second argument, then claimERC721 with its signature, succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: init-order
  call: '0xfa05eb7bd62c813dcaa0d1a8e3d4b98701e2cbe6'
  fn: run(address,address,address,address,uint256,address,uint256,bytes)(bool)
  args:
  - '0x63bcb1cda9f38ffe544932859ee45491452e9c2e'
  - '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  - '0x0000000000000000000000000000000000000033'
  - '0x00000000000000000000000000000000000000aa'
  - 7
  - '0x00000000000000000000000000000000000000bb'
  - 12345
  - '0x1bf01a41093829c83cd8bf3067dc74995367cc649822e5ce21156b388cf745e13b46e67114d17002b33ba6c5c9528719f21ac217dbb9a3a106766d733fb7c51e1b'
  override:
    '0xfa05eb7bd62c813dcaa0d1a8e3d4b98701e2cbe6':
      code: '0x608060405234801561000f575f80fd5b5060043610610029575f3560e01c806335ad5f671461002d575b5f80fd5b610047600480360381019061004291906102c5565b61005d565b60405161005491906103af565b60405180910390f35b5f8973ffffffffffffffffffffffffffffffffffffffff1663f09a40168a8a6040518363ffffffff1660e01b81526004016100999291906103d7565b5f604051808303815f87803b1580156100b0575f80fd5b505af11580156100c2573d5f803e3d5ffd5b505050505f808b73ffffffffffffffffffffffffffffffffffffffff1663e2b3a8c360e01b8a8a8a8a8a8a60405160240161010296959493929190610467565b604051602081830303815290604052907bffffffffffffffffffffffffffffffffffffffffffffffffffffffff19166020820180517bffffffffffffffffffffffffffffffffffffffffffffffffffffffff838183161783525050505060405161016c919061052d565b5f604051808303815f865af19150503d805f81146101a5576040519150601f19603f3d011682016040523d82523d5f602084013e6101aa565b606091505b5091509150816101bc57805160208201fd5b6001925050509998505050505050505050565b5f80fd5b5f80fd5b5f73ffffffffffffffffffffffffffffffffffffffff82169050919050565b5f610200826101d7565b9050919050565b610210816101f6565b811461021a575f80fd5b50565b5f8135905061022b81610207565b92915050565b5f819050919050565b61024381610231565b811461024d575f80fd5b50565b5f8135905061025e8161023a565b92915050565b5f80fd5b5f80fd5b5f80fd5b5f8083601f84011261028557610284610264565b5b8235905067ffffffffffffffff8111156102a2576102a1610268565b5b6020830191508360018202830111156102be576102bd61026c565b5b9250929050565b5f805f805f805f805f6101008a8c0312156102e3576102e26101cf565b5b5f6102f08c828d0161021d565b99505060206103018c828d0161021d565b98505060406103128c828d0161021d565b97505060606103238c828d0161021d565b96505060806103348c828d01610250565b95505060a06103458c828d0161021d565b94505060c06103568c828d01610250565b93505060e08a013567ffffffffffffffff811115610377576103766101d3565b5b6103838c828d01610270565b92509250509295985092959850929598565b5f8115159050919050565b6103a981610395565b82525050565b5f6020820190506103c25f8301846103a0565b92915050565b6103d1816101f6565b82525050565b5f6040820190506103ea5f8301856103c8565b6103f760208301846103c8565b9392505050565b61040781610231565b82525050565b5f82825260208201905092915050565b828183375f83830152505050565b5f601f19601f8301169050919050565b5f610446838561040d565b935061045383858461041d565b61045c8361042b565b840190509392505050565b5f60a08201905061047a5f8301896103c8565b61048760208301886103fe565b61049460408301876103c8565b6104a160608301866103fe565b81810360808301526104b481848661043b565b9050979650505050505050565b5f81519050919050565b5f81905092915050565b5f5b838110156104f25780820151818401526020810190506104d7565b5f8484015250505050565b5f610507826104c1565b61051181856104cb565b93506105218185602086016104d5565b80840191505092915050565b5f61053882846104fd565b91508190509291505056fea264697066735822122006575f57f1bc88ea24b9a7e770aa37451b518ac8cf7415328865a2c4f29f604664736f6c63430008180033'
    '0x00000000000000000000000000000000000000bb':
      code: '0x00'
  from: '0x00000000000000000000000000000000000000cc'
  reverts_with: Invalid claiming authorization
  says: init with the test signer as first argument, then the same claim, reverts Invalid claiming authorization
  for:
  - action
  - evidence-2
  - justification
  - what
- id: diamondcut-owner
  call: '0x63bcb1cda9f38ffe544932859ee45491452e9c2e'
  fn: diamondCut((address,uint8,bytes4[])[],address,bytes)()
  args:
  - []
  - '0x0000000000000000000000000000000000000000'
  - 0x
  from: '0xfa05eb7bd62c813dcaa0d1a8e3d4b98701e2cbe6'
  is: []
  says: diamondCut from the contract owner 0xfa05eb7b succeeds at the block
  for:
  - upgradeable
- id: diamondcut-other
  call: '0x63bcb1cda9f38ffe544932859ee45491452e9c2e'
  fn: diamondCut((address,uint8,bytes4[])[],address,bytes)()
  args:
  - []
  - '0x0000000000000000000000000000000000000000'
  - 0x
  from: '0x00000000000000000000000000000000000000cc'
  reverts_with: 'LibDiamond: Must be contract owner'
  says: 'diamondCut from another caller reverts LibDiamond: Must be contract owner'
  for:
  - upgradeable
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-63bcb1cd, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-174, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Contract 0x63bcb1cd: a diamond proxy holding 26 ENS name NFTs; its claim facet 0xb3259f04... recovers
    the claim signature with ecrecover and compares it with the signer in slot 0, releasing one name to the claimer.
    The signer 0xfa05eb7b... is also the diamond owner (no code, nonce 2), and the facet''s init(address,address)
    writes slot 0 from its second argument and is callable by the owner, so the signer can replace itself before
    migrating: moved from fixed-signer to rotate-signer-before-migrating (PQ-17). The card is a bytecode-evidence
    candidate and has no unfixed: the amended text covers it (the signer can rotate or vouch in its own transaction);
    impact liveness, so the sweep can move it to fixed/. Refuter agreed, no objection; no corrections.'
- who: "reader-174"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: A diamond proxy's claim facet recovers the signer with ecrecover and compares it with slot 0, which the owner can rewrite with init(address,address); the signer is the owner and can rotate, so the amended text covers it."
  claims: "8ab53c75fddcb4dcc1211789c8c601ad1b2ad485beb23237ce48d0b0e6834ddc"
related: []
---

## What happens

A diamond proxy holds 26 ENS names and releases one when a claim's ECDSA signature recovers to the signer in slot 0. If the signer's account takes real code, ecrecover returns nothing under EIP-8151 and claims fail; an EIP-7702 delegation still works. The signer is the owner; init can replace it.

## Evidence

- [claim facet](https://etherscan.io/address/0xb3259f04ccf93d55ba6179dd738aa599914826c6#code) recovers the claim signature via ecrecover and compares it with slot 0; the diamond routes claimERC721 here.
- [init](https://etherscan.io/address/0xb3259f04ccf93d55ba6179dd738aa599914826c6#code) sets slot 0 from its second argument and only the owner 0xfa05…cbe6 can call it; the signer is that owner.
- The signer [0xfa05…cbe6](https://etherscan.io/address/0xfa05eb7bd62c813dcaa0d1a8e3d4b98701e2cbe6) has no code and nonce 2 at the block; the contract holds 26 ENS name NFTs.

## Reviewer notes

### Mechanism

An EIP-2535 diamond: its 488-byte fallback reads the selector, looks up the facet in diamond storage (base 0xc8fcad8db84d3cc18b4c41d551ea0ee66dd599cde068d998e57d5e09332c131c) and delegatecalls it. Facets: logic 0xb3259f04 (claimERC721 0xe2b3a8c3, safeClaimERC721 0x8ba707e9, claimERC1155 0x6c2d9a21, init 0xf09a4016), owner 0xe34a0b2c (owner, transferOwnership), loupe 0xb8e949ef and diamondCut 0x57212e07 (0x1f931c1c). Claims mark a mapping at diamond storage base+2 as used (revert 'authorisation already claimed' if set), hash the claim with an EIP-712-style digest (0x1901, domain from three constants, fields include this address and chain id), parse a 65-byte r,s,v signature and STATICCALL address 1 with all gas (ecrecover), requiring the recovered address == slot 0; else revert 'Invalid claiming authorization'. Slot 0 is 0xfa05eb7b at the block (slot 1 and the owner at base+4 match it); the signer has no code and nonce 2. init is gated by msg.sender == contractOwner (base+4), writes slot 1 from its first argument and slot 0 from its second, with no one-time guard, so the owner can call it again to replace the signer; diamondCut is gated by the same owner and can replace facets. The contract holds 26 NFTs of the ENS .eth registrar at the block. Under EIP-8151 ecrecover returns nothing for an account with real code, so claims fail; an EIP-7702 delegation still recovers. The signer can rotate with init before or after migrating, so the amended text covers it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the logic facet; the claim path compares ecrecover's result with slot 0 and has no code test.
- Ruled out: A fixed signer: slot 0 is written by init, which the diamond owner can call (init from 0xfa05…cbe6 succeeds; from another caller reverts LibDiamond: Must be contract owner).
- Ruled out: A closed path: no pause, cap, deadline or block-number check in the claim functions.
- Ruled out: transferOwnership (owner facet) writes the diamond owner at base+4, not the signer in slot 0; init changes the signer.
- Ruled out: An upgrade-only setter: diamondCut (0x1f931c1c) is also owner-gated, but init replaces the signer directly.
- Ruled out: The signer is not a contract or an EIP-7702 delegation at the block: code empty, nonce 2.
- Ruled out: Use: the dossier holds no call or recovery record for this address; the card does not claim the claim path has been used.
- Ruled out: The contract holds no ETH; 26 ENS .eth registrar NFTs are read with balanceOf; other tokens were not enumerated.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
