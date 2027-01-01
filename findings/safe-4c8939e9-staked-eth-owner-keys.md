---
id: safe-4c8939e9-staked-eth-owner-keys
format: 2
title: "Three forged keys can send away the ETH this Safe has staked"
status: confirmed
severity: MEDIUM
justification: "Three forged keys order the stake away over weeks; the owners can swap to post-quantum signers in place."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x4c8939e916c9bd987c5d7231473b2c454efe6b9d"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4c8939e916c9bd987c5d7231473b2c454efe6b9d#code
  proxy_of: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 2355340
  whose: mixed
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Swap each owner of this Safe for a post-quantum signer contract that answers isValidSignature(bytes32,bytes)."
evidence_level: executed
checks:
- id: name
  source: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  file: "contracts/Safe.sol"
  line: 37
  has: "contract Safe is"
  says: "the code behind the proxy is named Safe"
  for: [name]
- id: exec
  source: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  file: "contracts/Safe.sol"
  line: 147
  has: "checkSignatures(msg.sender, txHash, signatures);"
  says: "execTransaction checks the owners' signatures before it executes"
  for: [what, justification]
- id: execute
  source: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  file: "contracts/Safe.sol"
  line: 180
  has: "success = execute(to, value, data, operation, gasPrice == 0 ? (gasleft() - 2500) : safeTxGas);"
  says: "then it executes the signed call"
  for: [what, justification]
- id: ecdsa
  source: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  file: "contracts/Safe.sol"
  line: 336
  has: "currentOwner = ecrecover(dataHash, uint8(v), r, s);"
  says: "an owner is recovered with ecrecover from the transaction hash"
  for: [what, evidence-1, justification]
- id: member
  source: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  file: "contracts/Safe.sol"
  line: 338
  has: "if (currentOwner <= lastOwner || owners[currentOwner] == address(0) || currentOwner == SENTINEL_OWNERS)"
  says: "the recovered address only has to be an owner"
  for: [what, evidence-1, justification]
- id: contract-owner
  source: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  file: "contracts/Safe.sol"
  line: 270
  has: "if (ISignatureValidator(owner).isValidSignature(dataHash, contractSignature) != EIP1271_MAGIC_VALUE) revertWithError(\"GS024\");"
  says: "an owner that is a contract is asked through isValidSignature(bytes32,bytes)"
  for: [action, justification, notes]
- id: swap
  source: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  file: "contracts/base/OwnerManager.sol"
  line: 90
  has: "function swapOwner(address prevOwner, address oldOwner, address newOwner) public override authorized {"
  says: "swapOwner replaces an owner"
  for: [action, justification]
- id: selfauth
  source: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  file: "contracts/common/SelfAuthorized.sol"
  line: 12
  has: "if (msg.sender != address(this)) revertWithError(\"GS031\");"
  says: "only the Safe itself can call it"
  for: [action, justification]
- id: threshold
  call: "0x4c8939e916c9bd987c5d7231473b2c454efe6b9d"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three of its owners run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0x4c8939e916c9bd987c5d7231473b2c454efe6b9d"
  fn: "getOwners()(address[])"
  is: ["0x2092b1057036b2ce338edd5e60a169d49cfd02c5", "0xa79778843ae45bb5aa8e70a2358551f5014759f6", "0x434cce971b1d5b4f7b0c5016e19cfbfa3e17a303", "0xd85f30ee9fcbcbddb3536953ae771e6d8d36916b"]
  says: "its four owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0x2092b1057036b2ce338edd5e60a169d49cfd02c5"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2
  code: "0xa79778843ae45bb5aa8e70a2358551f5014759f6"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0x434cce971b1d5b4f7b0c5016e19cfbfa3e17a303"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-4
  code: "0xd85f30ee9fcbcbddb3536953ae771e6d8d36916b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: nonce
  call: "0x4c8939e916c9bd987c5d7231473b2c454efe6b9d"
  fn: "nonce()(uint256)"
  is: 105
  says: "it has run 105 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0x4c8939e916c9bd987c5d7231473b2c454efe6b9d"
  slot: "0x0"
  is: "0x000000000000000000000000ff51a5898e281db6dfc7855790607438df2ca44b"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: modules
  call: "0x4c8939e916c9bd987c5d7231473b2c454efe6b9d"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled"
  for: [notes]
- id: guard
  storage: "0x4c8939e916c9bd987c5d7231473b2c454efe6b9d"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: swap-run
  call: "0x4c8939e916c9bd987c5d7231473b2c454efe6b9d"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000002092b1057036b2ce338edd5e60a169d49cfd02c5000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x4c8939e916c9bd987c5d7231473b2c454efe6b9d"
  is: "0x"
  says: "on its owners' approval it can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0x4c8939e916c9bd987c5d7231473b2c454efe6b9d"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000002092b1057036b2ce338edd5e60a169d49cfd02c5000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: signer-form
  bytecode: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  has: "1626ba7e"
  says: "the Safe's code asks a contract owner through isValidSignature(bytes32,bytes)"
  for: [action]
- id: stake-root
  call: "0x000f3df6d732807ef1319fb7b8bb8522d0beac02"
  data: "0x000000000000000000000000000000000000000000000000000000006b341ed7"
  is: "0xee2eeb14d50708a5f3168f3aeafe4bb82bcb5f9cc4027bb7b7fd9954be61572d"
  says: "the beacon block root that the validator record names"
  for: [what, evidence-2, notes]
- id: stake
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/4c8939e9.tsv"
  says: "its 48 validators with 1,536 ETH, all of which can be ordered out"
  for: [what, evidence-2, justification, notes]
- id: order-exit
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000004c8939e916c9bd987c5d7231473b2c454efe6b9d00000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038a539cc2425630cccacb68a8fa4f86f9ce298fe1c286104015b54374fadc5508ccbe8742e0ecc0dab3568a4076a8b9c3d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3cd817b14ba80652e4385a7e9a16329d1f2359bc8200b816aee9e8b1410dac71d5e1195ec96108773c686b2c5cb13f70c7be8ce161fb74c0067cf91e7d97a07da1c166c38730fae6956dfbb47bb89d28e30362357a6859bda680b4d76ac58b5dabb579f953697e28d2b776c965995045ef24c9e84f29f42a9c6e035fffe621ef6291bf2b17a2a16a92b8d92b295587377db1c320e089dbdaa11613c3d9697db9637252d0b2e962395111e9fd4491a7c0e4b0b2396515dd8b19913ae10ddc4afa8ddd21c0000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x4c8939e916c9bd987c5d7231473b2c454efe6b9d":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3799acd484c9b84d0fe9eddb80abff556b7964a22a5d2ff3a7e35a5a7585bf6c": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x4c8939e916c9bd987c5d7231473b2c454efe6b9da539cc2425630cccacb68a8fa4f86f9ce298fe1c286104015b54374fadc5508ccbe8742e0ecc0dab3568a4076a8b9c3d0000000000000000"
  says: "with three test keys as owners, the Safe orders a validator to exit, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-refused
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000004c8939e916c9bd987c5d7231473b2c454efe6b9d00000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038a539cc2425630cccacb68a8fa4f86f9ce298fe1c286104015b54374fadc5508ccbe8742e0ecc0dab3568a4076a8b9c3d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3cd817b14ba80652e4385a7e9a16329d1f2359bc8200b816aee9e8b1410dac71d5e1195ec96108773c686b2c5cb13f70c7be8ce161fb74c0067cf91e7d97a07da1c166c38730fae6956dfbb47bb89d28e30362357a6859bda680b4d76ac58b5dabb579f953697e28d2b776c965995045ef24c9e84f29f42a9c6e035fffe621ef6291bf2b17a2a16a92b8d92b295587377db1c320e089dbdaa11613c3d9697db9637252d0b2e962395111e9fd4491a7c0e4b0b2396515dd8b19913ae10ddc4afa8ddd21c0000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
  reverts: true
  says: "with the real owners the same signatures are refused"
  for: [notes]
- id: order-exit-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000004c8939e916c9bd987c5d7231473b2c454efe6b9d00000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038a539cc2425630cccacb68a8fa4f86f9ce298fe1c286104015b54374fadc5508ccbe8742e0ecc0dab3568a4076a8b9c3d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082cd817b14ba80652e4385a7e9a16329d1f2359bc8200b816aee9e8b1410dac71d5e1195ec96108773c686b2c5cb13f70c7be8ce161fb74c0067cf91e7d97a07da1c166c38730fae6956dfbb47bb89d28e30362357a6859bda680b4d76ac58b5dabb579f953697e28d2b776c965995045ef24c9e84f29f42a9c6e035fffe621ef6291b000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x4c8939e916c9bd987c5d7231473b2c454efe6b9d":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused"
  for: [evidence-3, notes]
- id: order-merge
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000004c8939e916c9bd987c5d7231473b2c454efe6b9d0000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000060a539cc2425630cccacb68a8fa4f86f9ce298fe1c286104015b54374fadc5508ccbe8742e0ecc0dab3568a4076a8b9c3d958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad1200000000000000000000000000000000000000000000000000000000000000c3577b420f70d91dd19354e7e9027139677e1fe6573729ca99e6a59231a6d1b3361e464ddf48bc1c232628391fe3dc7278aedbf56402d6af6e5a01e32154952b8d1ceae3b5b6cf7eac6bdcc8fe2701a1c2a34a89dc2a94c8ede7df6426567ca634b16c91d8240c4b7ef017816eb0b027ef3fbe5bf9f209951c170d2c6aa11c45a2091ce83c6f74a7a8bac377189de719e30eee1b89dfeafeebec499919e09b7bd4f2907105edd6a3db9470c9c560755f87eb54d7a6a88f47a13f0358bd30255c20fac51b0000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x4c8939e916c9bd987c5d7231473b2c454efe6b9d":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3799acd484c9b84d0fe9eddb80abff556b7964a22a5d2ff3a7e35a5a7585bf6c": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x4c8939e916c9bd987c5d7231473b2c454efe6b9da539cc2425630cccacb68a8fa4f86f9ce298fe1c286104015b54374fadc5508ccbe8742e0ecc0dab3568a4076a8b9c3d958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12"
  says: "with three test keys as owners, the Safe orders a validator to merge into a stranger's, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-merge-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000004c8939e916c9bd987c5d7231473b2c454efe6b9d0000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000060a539cc2425630cccacb68a8fa4f86f9ce298fe1c286104015b54374fadc5508ccbe8742e0ecc0dab3568a4076a8b9c3d958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad120000000000000000000000000000000000000000000000000000000000000082577b420f70d91dd19354e7e9027139677e1fe6573729ca99e6a59231a6d1b3361e464ddf48bc1c232628391fe3dc7278aedbf56402d6af6e5a01e32154952b8d1ceae3b5b6cf7eac6bdcc8fe2701a1c2a34a89dc2a94c8ede7df6426567ca634b16c91d8240c4b7ef017816eb0b027ef3fbe5bf9f209951c170d2c6aa11c45a2091c000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x4c8939e916c9bd987c5d7231473b2c454efe6b9d":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused"
  for: [evidence-3, notes]
- id: queue
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/README.md"
  says: "how long the queues for exits and merges were at the block, and how that was read"
  for: [what, notes]
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/wallets.tsv"
  says: "the list of these wallets with how each was tested"
  for: [evidence-3, notes]
- id: holds-1
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x4c8939e916c9bd987c5d7231473b2c454efe6b9d"]
  is: 1252439126254534823445
  says: "the Safe holds 1,252 ETH"
  for: [what, notes]
- id: holds-2
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x4c8939e916c9bd987c5d7231473b2c454efe6b9d"]
  is: 5157745083
  says: "the Safe holds 5,158 USDC"
  for: [what, notes]
- id: paid-in
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/9f6a692467bff9725ed508718ebfb4259b6913ab/validator-withdrawals/paid.tsv"
  says: "who paid the stake's deposits: 1,536 ETH from three accounts"
  for: [whose, notes]
- id: funded-owner
  tx: "0x86af601990b8c3b1ce845d764f5030b24c20b0772c631bef59501359aefab45b"
  to: "0x434cce971b1d5b4f7b0c5016e19cfbfa3e17a303"
  ok: true
  says: "0x4aab0987 gave owner 0x434cce97 0.1 ETH, block 17,597,493"
  for: [whose, notes]
- id: owner-balance
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x434cce971b1d5b4f7b0c5016e19cfbfa3e17a303"]
  at: 26599731
  is: 82237848517859023
  says: "what was left of it just before his run: 0.0822 ETH"
  for: [whose, notes]
- id: owner-then
  call: "0x4c8939e916c9bd987c5d7231473b2c454efe6b9d"
  fn: "isOwner(address)(bool)"
  args: ["0x434cce971b1d5b4f7b0c5016e19cfbfa3e17a303"]
  at: 26599731
  is: true
  says: "0x434cce97 was an owner then"
  for: [whose, notes]
- id: owner-run
  tx: "0x9c82ccdf324d6c9dba9fc933a88c2ca39ecf92f697ec704fd9f9a35d4b61f3b2"
  to: "0x4c8939e916c9bd987c5d7231473b2c454efe6b9d"
  ok: true
  says: "his run of this Safe, block 26,599,732"
  for: [whose, notes]
- id: funded-stake
  tx: "0x372d66e5bb284929b662ab5dd37ab715e578129ec3a33a94f4d4fcc4dd258562"
  to: "0x6cd7a4bfa7ed8ddab182d757a692631d29183fe2"
  ok: true
  says: "0x4aab0987 gave 0x6cd7a4bf 960 ETH just before it staked, block 17,591,520"
  for: [whose, notes]
- id: paid-from
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/51e7de06479641c3e01bb51c274eb7be96f8b19a/validator-withdrawals/who-paid.md"
  says: "the owners' share of the stake"
  for: [whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 34 checks re-ran ok: 0x4aab0987, tied to owner 0x434cce97, paid 960 of 1,536 ETH; nothing ties the 544 of 0xa0704e4f."
  claims: "d25a9b5fc9958f0147249971b501309bd45f3cdbfc84e537738046dd88d40f77"
related: []
---

## What happens

This Safe is the withdrawal address of validators with 1,536 ETH staked. It obeys three of its four ECDSA keys. A quantum attacker who derives three has the stake merged into his own validators, or exits it to the Safe and takes it, over weeks. It also holds $1.9 million itself.

## Evidence

- [This Safe](https://etherscan.io/address/0x4c8939e916c9bd987c5d7231473b2c454efe6b9d) needs three of its four owners, all ECDSA keys. It has no guard.
- The [validator record](https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/4c8939e9.tsv) lists its 48 validators with 1,536 ETH; all are active and can be ordered to exit or merge.
- In a simulated call on the real [exit](https://etherscan.io/address/0x00000961ef480eb55e80d19ad83579a64c007002) and [merge](https://etherscan.io/address/0x0000bbddc7ce488642fb579f8b00f3a590007251) contracts, three test keys in the owners' places order both for one validator. One key fewer is refused.

## Reviewer notes

### Mechanism

execTransaction checks the owners' signatures and then makes any call they signed. An owner's signature is recovered with ecrecover, so whoever derives the key signs for him.

The Safe is the withdrawal address of its validators. The system contracts take orders from that address alone, without the validator's own key: exit (EIP-7002), after which the ETH arrives in the Safe, or merge into another validator (EIP-7251), which may be a stranger's. The ETH then never passes through the Safe.

Rating: the owners can swap to post-quantum signer contracts in place, without a protocol change. MEDIUM.

### Checks

- `value.usd` is the stake that can be ordered out, 1,536.31 ETH at $1,533.11. The simulation orders one validator; the same order works for each, because the withdrawal address is all that is checked (EIP-7002 and EIP-7251).
- What the Safe holds itself isn't in `value.usd`: $1,926,441 at the block (1,252 ETH, 5,158 USDC, 1,154 USDT). The same keys take it at once.
- How fast it goes, by the consensus spec, since no simulation runs the beacon chain: at that block exits had a queue of about 20 days and merges one of about 17. This stake needs less than a day more. An accepted request can't be taken back.
- Who paid the stake's deposits: 0x6cd7a4bf, not an owner, 960 ETH; 0xa0704e4f, not an owner, 544 ETH; owner 0xa7977884 32 ETH. That is the ETH each account gave in the deposit transactions; who sent them can be someone else. Whose money: partly the owners'. `0x4aab0987` gave `0x6cd7a4bf` the 960 ETH it staked. The same account gave owner `0x434cce97` 0.1 ETH, the only ETH that owner ever got, and he paid for his one run of this Safe out of it, so it counts as the owners'. Nothing ties the ETH of Safe `0xa0704e4f`, which staked 544, to an owner. The owners' part is 62% of the stake. Read for the stake, not for what the Safe holds.
- The test keys take owners' places in the Safe's storage and sign with real ECDSA signatures. The Safe pays 1 wei with each order.

### History

- 2026-12-31: found by reading who controls the withdrawal address of every validator (#209).
- 2026-12-31: who paid the deposits read from the ETH itself, not from who sent them; their total was 2,112 ETH, because the source repeats rows (#7049).
- 2026-12-31: `whose` is mixed now, by the census's answer on #7039 and a trace of the payers' ETH.
- 2027-01-01: the shares of the stake added, after the helper's recheck (#6921).
