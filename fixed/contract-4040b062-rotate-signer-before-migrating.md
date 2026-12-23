---
id: contract-4040b062-rotate-signer-before-migrating
format: 2
title: Smart wallet's admin key to rotate before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks if the admin's account takes real code; the admin can add another admin first.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4040b06214fd33df4f3024261d558a0b2402ac4d'
  project:
  code: bytecode
  code_url: https://etherscan.io/address/0x4040b06214fd33df4f3024261d558a0b2402ac4d#code
  proxy_of: '0x185dd8cf226f535b9b766d9999a1c9c10888e56c'
  copies: 1
  admin: '0x7ecf05a46f9ca45c0c3354fc32e158b0c068d0dc'
value:
  usd: 981
  whose: users
  basis: held
activity: {}
impact: liveness
action: Have the admin sign a setPermissionsForSigner request adding another plain-address admin before its account
  takes real code.
evidence_level: bytecode
checks:
- id: clone
  code: '0x4040b06214fd33df4f3024261d558a0b2402ac4d'
  is: contract
  bytes: 45
  says: the address runs a 45-byte EIP-1167 clone
  for:
  - notes
- id: clone-target
  bytecode: '0x4040b06214fd33df4f3024261d558a0b2402ac4d'
  has: 363d3d373d3d3d363d73185dd8cf226f535b9b766d9999a1c9c10888e56c5af43d82803e903d91602b57fd5bf3
  says: the clone fixes implementation 0x185dd8cf226f535b9b766d9999a1c9c10888e56c in code
  for:
  - evidence-1
- id: factory
  call: '0x3fbe35a874284e41c955331a363c1ea085301a8d'
  fn: accountImplementation()(address)
  is: '0x185dd8cf226f535b9b766d9999a1c9c10888e56c'
  says: the implementation's factory names 0x185dd8cf226f535b9b766d9999a1c9c10888e56c as its account implementation
  for:
  - notes
- id: admins
  call: '0x4040b06214fd33df4f3024261d558a0b2402ac4d'
  fn: getAllAdmins()(address[])
  is:
  - '0x7ecf05a46f9ca45c0c3354fc32e158b0c068d0dc'
  says: the wallet's stored admin set is that one key
  for:
  - action
  - admin
  - evidence-2
  - justification
  - what
  - whose
- id: admin-code
  code: '0x7ecf05a46f9ca45c0c3354fc32e158b0c068d0dc'
  is: empty
  says: the admin's account holds no code at the block
  for:
  - evidence-2
  - justification
  - whose
- id: admin-nonce
  nonce: '0x7ecf05a46f9ca45c0c3354fc32e158b0c068d0dc'
  is: 0
  says: the admin key has sent no transaction
  for:
  - whose
- id: signers
  call: '0x4040b06214fd33df4f3024261d558a0b2402ac4d'
  fn: getAllSigners()((address,address[],uint256,uint128,uint128)[])
  is: []
  says: no session-key signers are registered on the wallet
  for:
  - notes
- id: entrypoint
  call: '0x4040b06214fd33df4f3024261d558a0b2402ac4d'
  fn: entryPoint()(address)
  is: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: the wallet names the canonical EntryPoint v0.6 as its entry point
  for:
  - evidence-1
- id: nonce
  call: '0x4040b06214fd33df4f3024261d558a0b2402ac4d'
  fn: getNonce()(uint256)
  is: 0
  says: the wallet has validated no user operation (nonce 0 at the block)
  for:
  - evidence-3
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4040b06214fd33df4f3024261d558a0b2402ac4d'
  is: 543518412887414160
  says: the wallet holds about 0.54 ETH
  for:
  - evidence-3
  - whose
- id: validate-ep
  call: '0x4040b06214fd33df4f3024261d558a0b2402ac4d'
  fn: validateUserOp((address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes),bytes32,uint256)(uint256)
  args:
  - - '0x0000000000000000000000000000000000000000'
    - 0
    - 0x
    - 0x
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0x
    - 0x
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  from: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  reverts_with: 'ECDSA: invalid signature length'
  says: from the EntryPoint, validateUserOp goes into the ECDSA signature check
  for:
  - evidence-1
  - what
- id: validate-other
  call: '0x4040b06214fd33df4f3024261d558a0b2402ac4d'
  fn: validateUserOp((address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes),bytes32,uint256)(uint256)
  args:
  - - '0x0000000000000000000000000000000000000000'
    - 0
    - 0x
    - 0x
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0x
    - 0x
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  from: '0x0000000000000000000000000000000000000042'
  reverts_with: 'account: not from EntryPoint'
  says: validateUserOp from a sender other than the entry point reverts
  for:
  - notes
- id: validate-bad
  call: '0x4040b06214fd33df4f3024261d558a0b2402ac4d'
  fn: validateUserOp((address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes),bytes32,uint256)(uint256)
  args:
  - - '0x0000000000000000000000000000000000000000'
    - 0
    - 0x
    - 0x
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0x
    - '0x6a93861c652c0e3b78fda4e2b691274e873c6b87d028d8b71b20a3ab18274f0924f94bfa31f70a4bec0b7212d02aff17c3212303921d82a9e4a9ebd6db6733171b'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  from: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  is: 1
  says: a well-formed signature from a key that is not the admin returns validation failure 1
  for:
  - what
- id: validate-admin
  call: '0x4040b06214fd33df4f3024261d558a0b2402ac4d'
  fn: validateUserOp((address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes),bytes32,uint256)(uint256)
  args:
  - - '0x0000000000000000000000000000000000000000'
    - 0
    - 0x
    - 0x
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0x
    - '0xa42eaa60c76a212c3f5cf854b8bdd39450cf24be3b914dada8b349c6fe2fb1c7595764a0278adcf8dd4fa237d9f23b67f9aa3160be083fffa37e0159fcd96b6e1c'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  - 0
  from: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  override:
    '0x4040b06214fd33df4f3024261d558a0b2402ac4d':
      stateDiff:
        '0x2eee9a767aa3dd2a3e966196eb00fdcad1e64fc4f3d6968848c4eecb3b5d5daa': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0
  says: with a test key set as admin, its signature over the userOp hash is accepted (0)
  for:
  - what
- id: isvalid-admin
  call: '0x4040b06214fd33df4f3024261d558a0b2402ac4d'
  fn: isValidSigner(address,(address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes))(bool)
  args:
  - '0x7ecf05a46f9ca45c0c3354fc32e158b0c068d0dc'
  - - '0x0000000000000000000000000000000000000000'
    - 0
    - 0x
    - 0x
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0x
    - 0x
  is: true
  says: the stored admin is accepted as a signer for a user operation
  for:
  - notes
- id: isvalid-other
  call: '0x4040b06214fd33df4f3024261d558a0b2402ac4d'
  fn: isValidSigner(address,(address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes))(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - - '0x0000000000000000000000000000000000000000'
    - 0
    - 0x
    - 0x
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0x
    - 0x
  is: false
  says: an address that is not the stored admin is not accepted as a signer
  for:
  - notes
- id: sig-bad
  call: '0x4040b06214fd33df4f3024261d558a0b2402ac4d'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x1234'
  reverts_with: 'ECDSA: invalid signature length'
  says: the wallet's ERC-1271 check recovers with ECDSA; a malformed signature reverts
  for:
  - what
- id: sig-admin
  call: '0x4040b06214fd33df4f3024261d558a0b2402ac4d'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x6a93861c652c0e3b78fda4e2b691274e873c6b87d028d8b71b20a3ab18274f0924f94bfa31f70a4bec0b7212d02aff17c3212303921d82a9e4a9ebd6db6733171b'
  override:
    '0x4040b06214fd33df4f3024261d558a0b2402ac4d':
      stateDiff:
        '0x2eee9a767aa3dd2a3e966196eb00fdcad1e64fc4f3d6968848c4eecb3b5d5daa': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: '0x1626ba7e'
  says: with a test key set as admin, its ECDSA signature over the hash returns the ERC-1271 magic value
  for:
  - what
- id: perm-bad
  call: '0x4040b06214fd33df4f3024261d558a0b2402ac4d'
  fn: setPermissionsForSigner((address,uint8,address[],uint256,uint128,uint128,uint128,uint128,bytes32),bytes)
  args:
  - - '0x000000000000000000000000000000000000beef'
    - 1
    - []
    - 0
    - 0
    - 340282366920938463463374607431768211455
    - 0
    - 340282366920938463463374607431768211455
    - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x06f4e380de1917fd4b323c72949a0bb1e5cef77d418d7c450286f7ae1dcc466702412af4cb42f3a4a2200f5d1c979f934c29c77963a7649dc369957e16e11aa71c'
  reverts_with: '!sig'
  says: a permission request signed by a key that is not an admin reverts with !sig
  for:
  - what
- id: perm-verify
  call: '0x4040b06214fd33df4f3024261d558a0b2402ac4d'
  fn: verifySignerPermissionRequest((address,uint8,address[],uint256,uint128,uint128,uint128,uint128,bytes32),bytes)(bool,address)
  args:
  - - '0x000000000000000000000000000000000000beef'
    - 1
    - []
    - 0
    - 0
    - 340282366920938463463374607431768211455
    - 0
    - 340282366920938463463374607431768211455
    - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x06f4e380de1917fd4b323c72949a0bb1e5cef77d418d7c450286f7ae1dcc466702412af4cb42f3a4a2200f5d1c979f934c29c77963a7649dc369957e16e11aa71c'
  override:
    '0x4040b06214fd33df4f3024261d558a0b2402ac4d':
      stateDiff:
        '0x2eee9a767aa3dd2a3e966196eb00fdcad1e64fc4f3d6968848c4eecb3b5d5daa': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is:
  - true
  - '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  says: with a test key set as admin, the wallet recovers that key and accepts the request
  for:
  - what
- id: perm-add
  call: '0x000000000000000000000000000000000000cafe'
  fn: run(address,bytes)(address[])
  args:
  - '0x4040b06214fd33df4f3024261d558a0b2402ac4d'
  - '0x5892e23600000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffffffffffff11111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004106f4e380de1917fd4b323c72949a0bb1e5cef77d418d7c450286f7ae1dcc466702412af4cb42f3a4a2200f5d1c979f934c29c77963a7649dc369957e16e11aa71c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000042'
  override:
    '0x000000000000000000000000000000000000cafe':
      code: '0x608060405234801561000f575f80fd5b5060043610610029575f3560e01c8063a3d6bde91461002d575b5f80fd5b610047600480360381019061004291906102b9565b61005d565b60405161005491906103cd565b60405180910390f35b60605f808573ffffffffffffffffffffffffffffffffffffffff168585604051610088929190610429565b5f604051808303815f865af19150503d805f81146100c1576040519150601f19603f3d011682016040523d82523d5f602084013e6100c6565b606091505b5091509150816100d857805160208201fd5b8573ffffffffffffffffffffffffffffffffffffffff1663e9523c976040516024016040516020818303038152906040529060e01b6020820180517bffffffffffffffffffffffffffffffffffffffffffffffffffffffff838183161783525050505060405161014891906104a3565b5f60405180830381855afa9150503d805f8114610180576040519150601f19603f3d011682016040523d82523d5f602084013e610185565b606091505b508092508193505050816101ce576040517f08c379a00000000000000000000000000000000000000000000000000000000081526004016101c590610513565b60405180910390fd5b808060200190518101906101e2919061068d565b925050509392505050565b5f604051905090565b5f80fd5b5f80fd5b5f73ffffffffffffffffffffffffffffffffffffffff82169050919050565b5f610227826101fe565b9050919050565b6102378161021d565b8114610241575f80fd5b50565b5f813590506102528161022e565b92915050565b5f80fd5b5f80fd5b5f80fd5b5f8083601f84011261027957610278610258565b5b8235905067ffffffffffffffff8111156102965761029561025c565b5b6020830191508360018202830111156102b2576102b1610260565b5b9250929050565b5f805f604084860312156102d0576102cf6101f6565b5b5f6102dd86828701610244565b935050602084013567ffffffffffffffff8111156102fe576102fd6101fa565b5b61030a86828701610264565b92509250509250925092565b5f81519050919050565b5f82825260208201905092915050565b5f819050602082019050919050565b6103488161021d565b82525050565b5f610359838361033f565b60208301905092915050565b5f602082019050919050565b5f61037b82610316565b6103858185610320565b935061039083610330565b805f5b838110156103c05781516103a7888261034e565b97506103b283610365565b925050600181019050610393565b5085935050505092915050565b5f6020820190508181035f8301526103e58184610371565b905092915050565b5f81905092915050565b828183375f83830152505050565b5f61041083856103ed565b935061041d8385846103f7565b82840190509392505050565b5f610435828486610405565b91508190509392505050565b5f81519050919050565b5f5b8381101561046857808201518184015260208101905061044d565b5f8484015250505050565b5f61047d82610441565b61048781856103ed565b935061049781856020860161044b565b80840191505092915050565b5f6104ae8284610473565b915081905092915050565b5f82825260208201905092915050565b7f676574416c6c41646d696e73206661696c6564000000000000000000000000005f82015250565b5f6104fd6013836104b9565b9150610508826104c9565b602082019050919050565b5f6020820190508181035f83015261052a816104f1565b9050919050565b5f601f19601f8301169050919050565b7f4e487b71000000000000000000000000000000000000000000000000000000005f52604160045260245ffd5b61057782610531565b810181811067ffffffffffffffff8211171561059657610595610541565b5b80604052505050565b5f6105a86101ed565b90506105b4828261056e565b919050565b5f67ffffffffffffffff8211156105d3576105d2610541565b5b602082029050602081019050919050565b5f815190506105f28161022e565b92915050565b5f61060a610605846105b9565b61059f565b9050808382526020820190506020840283018581111561062d5761062c610260565b5b835b81811015610656578061064288826105e4565b84526020840193505060208101905061062f565b5050509392505050565b5f82601f83011261067457610673610258565b5b81516106848482602086016105f8565b91505092915050565b5f602082840312156106a2576106a16101f6565b5b5f82015167ffffffffffffffff8111156106bf576106be6101fa565b5b6106cb84828501610660565b9150509291505056fea26469706673582212201deb87a3ce3444e6a96a29257c565ac2f4cb2033742d05bfa35e0259e4586eae64736f6c63430008140033'
    '0x4040b06214fd33df4f3024261d558a0b2402ac4d':
      stateDiff:
        '0x2eee9a767aa3dd2a3e966196eb00fdcad1e64fc4f3d6968848c4eecb3b5d5daa': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is:
  - '0x7ecf05a46f9ca45c0c3354fc32e158b0c068d0dc'
  - '0x000000000000000000000000000000000000beef'
  says: with a test key set as admin, its signed request adds 0x000000000000000000000000000000000000beef to getAllAdmins
  for:
  - action
  - evidence-2
  - justification
  - what
- id: execute-admin
  call: '0x4040b06214fd33df4f3024261d558a0b2402ac4d'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000016345785d8a000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x7ecf05a46f9ca45c0c3354fc32e158b0c068d0dc'
  is: 0x
  says: the admin can call execute directly and move ETH out of the wallet
  for:
  - what
- id: execute-other
  call: '0x4040b06214fd33df4f3024261d558a0b2402ac4d'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000016345785d8a000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000042'
  reverts_with: 'Account: not admin or EntryPoint.'
  says: execute from an address that is not the admin or entry point reverts
  for:
  - notes
- id: handleops-open
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  fn: handleOps((address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes)[],address)
  args:
  - - - '0x4040b06214fd33df4f3024261d558a0b2402ac4d'
      - 0
      - 0x
      - 0x
      - 10000
      - 150000
      - 50000
      - 0
      - 0
      - 0x
      - 0x
  - '0x0000000000000000000000000000000000000042'
  from: '0x0000000000000000000000000000000000000042'
  reverts_with: '0x220266b6'
  says: handleOps accepts a bundle for this wallet from a chosen sender and reaches its ECDSA check
  for:
  - notes
- id: handleops-key
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  fn: handleOps((address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes)[],address)
  args:
  - - - '0x4040b06214fd33df4f3024261d558a0b2402ac4d'
      - 0
      - 0x
      - 0x
      - 10000
      - 150000
      - 50000
      - 0
      - 0
      - 0x
      - 0x
  - '0x0000000000000000000000000000000000000042'
  from: '0x7ecf05a46f9ca45c0c3354fc32e158b0c068d0dc'
  reverts_with: '0x220266b6'
  says: handleOps accepts a bundle for this wallet from the admin key's own account and reaches its ECDSA check
  for:
  - notes
- id: init-reverts
  call: '0x4040b06214fd33df4f3024261d558a0b2402ac4d'
  fn: initialize(address,bytes)
  args:
  - '0x000000000000000000000000000000000000beef'
  - 0x
  from: '0x0000000000000000000000000000000000000042'
  reverts_with: 'Initializable: contract is already initialized'
  says: initialize again reverts as already initialized
  for:
  - notes
- id: epoverride-bad
  call: '0x4040b06214fd33df4f3024261d558a0b2402ac4d'
  fn: setEntrypointOverride(address)
  args:
  - '0x0000000000000000000000000000000000000042'
  from: '0x0000000000000000000000000000000000000042'
  reverts_with: '!admin'
  says: setEntrypointOverride from a non-admin reverts with !admin
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: an account with real code can vouch for one signature from its own code in the same transaction
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4040b062, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-187, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to rotate-signer-before-migrating (PQ-17): the thirdweb Account clone validates user operations
    and admin changes by ECDSA recovery of its stored admin key; the admin can add another admin with a signed setPermissionsForSigner
    request and call execute directly, so the amended text covers it (no unfixed). Candidate at bytecode evidence.
    Author and refuter agree on the move; no reader correction. Card checked with verify_card.py.'
- who: "reader-187"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: the thirdweb Account clone validates user operations and admin changes by ECDSA recovery of its stored admin key; the admin can add another admin with a signed setPermissionsForSigner request and call execute directly, so the amended text covers it (no unfixed); the issue is rotate-signer-before-migrating rather than wallets-fixed-signers; candidate at bytecode evidence; no other card covers this contract."
  claims: "821c226945523dce4cd79d690ee44f1ef0faca471c9ec5a8c6e07fe2347afcc8"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card no longer names a team: thirdweb published the code, but nothing on chain or in verified source shows that it acts for this wallet. Every other check passes again; the admin can add another admin and sends its own calls."
  claims: "4425a0f6e09c76539d55d83cdecf6f9eadb6d00d6f362b9d9bc5f5edaedb3b97"
related: []
---

## What happens

This ERC-4337 smart wallet checks user operations and admin changes by ECDSA recovery of its admin key. If that admin's account takes real code, its signatures stop counting unless it vouches; an EIP-7702 delegation keeps working. The admin can add another admin first and call execute directly.

## Evidence

- From the EntryPoint, validateUserOp rejects an empty signature with 'ECDSA: invalid signature length' ([implementation](https://etherscan.io/address/0x185dd8cf226f535b9b766d9999a1c9c10888e56c#code)).
- The wallet's one admin is a plain account; an admin-signed setPermissionsForSigner request adds another admin ([wallet](https://etherscan.io/address/0x4040b06214fd33df4f3024261d558a0b2402ac4d#code)).
- The wallet holds about 0.54 ETH and has validated no user operation ([explorer](https://etherscan.io/address/0x4040b06214fd33df4f3024261d558a0b2402ac4d)).

## Reviewer notes

### Mechanism

Calls run the 45-byte clone's implementation 0x185dd8cf226f535b9b766d9999a1c9c10888e56c, an unverified smart wallet read from bytecode. The implementation's factory() returns 0x3fbe35a874284e41c955331a363c1ea085301a8d, whose accountImplementation() is this implementation. validateUserOp reverts from a sender other than the entryPoint (the canonical EntryPoint v0.6); from it, the wallet recovers the userOp signer with ECDSA and accepts the recovered address when isValidSigner accepts it: true for the stored admin 0x7ecf05a46f9ca45c0c3354fc32e158b0c068d0dc and false for an unrelated address. isValidSignature recovers the hash directly with ECDSA and accepts an admin signature; a malformed signature reverts. setPermissionsForSigner recovers the request signer with ECDSA and requires it to be an admin; a request signed by a test key set as admin adds a new admin to getAllAdmins. No session signers are registered; the admin is a plain account; the wallet holds about 0.54 ETH and has validated no userOp (nonce 0). The admin can call execute directly; initialize reverts as already initialized.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 ask to the admin's account: isValidSignature recovers the hash directly with ECDSA; a malformed signature reverts 'ECDSA: invalid signature length', and with a test key set as admin a raw-hash signature returns 0x1626ba7e.
- Ruled out: A signature-free path to add an admin: setPermissionsForSigner with a request signed by a non-admin key reverts '!sig'; initialize reverts 'Initializable: contract is already initialized'; setEntrypointOverride from a non-admin reverts '!admin'.
- Ruled out: The old wallets-fixed-signers root issue: the admin set is stored and setPermissionsForSigner adds a new admin, so the code shows rotate-signer-before-migrating.
- Ruled out: Dormancy: the wallet was deployed with its admin stored and holds about 0.54 ETH; it has validated no userOp (nonce 0).
- Ruled out: A fixed-gas or replay issue: the study's tables record no replay for this address; this card is the migration notice.
- Ruled out: The amended EIP-8151 covers the card: the admin can send setPermissionsForSigner itself and add another admin, and EntryPoint handleOps accepts a bundle for this wallet from the admin key's own account; no unfixed reason.
- Ruled out: The dossier's tables list no copies or dependents for this address; this card is this address alone.
- Ruled out: The admin key has sent no transaction (nonce 0), so it is presumed live.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4840: team name emptied; thirdweb published this code, but nothing shows it acts for this wallet, whose admin does.
