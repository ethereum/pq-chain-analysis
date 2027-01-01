---
id: gnosissafe-a3a5ef80-staked-eth-owner-keys
format: 2
title: "Three forged keys can send away the ETH this Safe has staked"
status: candidate
severity: MEDIUM
justification: "Three forged keys order the stake away over weeks; the owners can swap to post-quantum signers in place."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xa3a5ef800b47d503e61ee7f0baf7ee80bcc5fbfb"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa3a5ef800b47d503e61ee7f0baf7ee80bcc5fbfb#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 785153
  whose:
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Swap each owner of this Safe for a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
evidence_level: executed
checks:
- id: exec
  source: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  file: "contracts/GnosisSafe.sol"
  line: 145
  has: "checkSignatures(txHash, txHashData, signatures);"
  says: "execTransaction checks the owners' signatures before it executes"
  for: [what, justification]
- id: execute
  source: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  file: "contracts/GnosisSafe.sol"
  line: 176
  has: "success = execute(to, value, data, operation, gasPrice == 0 ? (gasleft() - 2500) : safeTxGas);"
  says: "then it executes the signed call"
  for: [what, justification]
- id: ecdsa
  source: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  file: "contracts/GnosisSafe.sol"
  line: 299
  has: "currentOwner = ecrecover(dataHash, v, r, s);"
  says: "an owner is recovered with ecrecover from the transaction hash"
  for: [what, evidence-1, justification]
- id: member
  source: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  file: "contracts/GnosisSafe.sol"
  line: 301
  has: "require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS, \"GS026\");"
  says: "the recovered address only has to be an owner"
  for: [what, evidence-1, justification]
- id: contract-owner
  source: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  file: "contracts/GnosisSafe.sol"
  line: 285
  has: "require(ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE, \"GS024\");"
  says: "an owner that is a contract is asked through isValidSignature(bytes,bytes)"
  for: [action, justification, notes]
- id: swap
  source: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  file: "contracts/base/OwnerManager.sol"
  line: 94
  has: "function swapOwner("
  says: "swapOwner replaces an owner"
  for: [action, justification]
- id: selfauth
  source: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  file: "contracts/common/SelfAuthorized.sol"
  line: 8
  has: "require(msg.sender == address(this), \"GS031\");"
  says: "only the Safe itself can call it"
  for: [action, justification]
- id: threshold
  call: "0xa3a5ef800b47d503e61ee7f0baf7ee80bcc5fbfb"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three of its owners run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0xa3a5ef800b47d503e61ee7f0baf7ee80bcc5fbfb"
  fn: "getOwners()(address[])"
  is: ["0xa75739d08dae3c5ce18951776ac3642035bbe0a3", "0x24fcb9ed2bfa9264526bd675aaf392526abe19c1", "0xf8c1c8b85ecb964650f127755a7394f1520183b1", "0xcad56fae244546d0a53e8afe285acd37a49e2760", "0x61dbceef9a7242c801b9d3583bec18f43ed88054"]
  says: "its five owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0xa75739d08dae3c5ce18951776ac3642035bbe0a3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2
  code: "0x24fcb9ed2bfa9264526bd675aaf392526abe19c1"
  is: delegation
  target: "0x63c0c19a282a1b52b07dd5a65b58948a07dae32b"
  says: "this owner is a plain account that delegates its code: its ECDSA key still signs"
  for: [what, evidence-1]
- id: owner-3
  code: "0xf8c1c8b85ecb964650f127755a7394f1520183b1"
  is: delegation
  target: "0x63c0c19a282a1b52b07dd5a65b58948a07dae32b"
  says: "this owner is a plain account that delegates its code: its ECDSA key still signs"
  for: [what, evidence-1]
- id: owner-4
  code: "0xcad56fae244546d0a53e8afe285acd37a49e2760"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-5
  code: "0x61dbceef9a7242c801b9d3583bec18f43ed88054"
  is: delegation
  target: "0x63c0c19a282a1b52b07dd5a65b58948a07dae32b"
  says: "this owner is a plain account that delegates its code: its ECDSA key still signs"
  for: [what, evidence-1]
- id: nonce
  call: "0xa3a5ef800b47d503e61ee7f0baf7ee80bcc5fbfb"
  fn: "nonce()(uint256)"
  is: 16
  says: "it has run 16 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0xa3a5ef800b47d503e61ee7f0baf7ee80bcc5fbfb"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: modules
  call: "0xa3a5ef800b47d503e61ee7f0baf7ee80bcc5fbfb"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled"
  for: [notes]
- id: guard
  storage: "0xa3a5ef800b47d503e61ee7f0baf7ee80bcc5fbfb"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: swap-run
  call: "0xa3a5ef800b47d503e61ee7f0baf7ee80bcc5fbfb"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a75739d08dae3c5ce18951776ac3642035bbe0a3000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xa3a5ef800b47d503e61ee7f0baf7ee80bcc5fbfb"
  is: "0x"
  says: "on its owners' approval it can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0xa3a5ef800b47d503e61ee7f0baf7ee80bcc5fbfb"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a75739d08dae3c5ce18951776ac3642035bbe0a3000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: signer-form
  bytecode: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  has: "20c13b0b"
  says: "the Safe's code asks a contract owner through isValidSignature(bytes,bytes)"
  for: [action]
- id: stake-root
  call: "0x000f3df6d732807ef1319fb7b8bb8522d0beac02"
  data: "0x000000000000000000000000000000000000000000000000000000006b341ed7"
  is: "0xee2eeb14d50708a5f3168f3aeafe4bb82bcb5f9cc4027bb7b7fd9954be61572d"
  says: "the beacon block root that the validator record names"
  for: [what, evidence-2, notes]
- id: stake
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/a3a5ef80.tsv"
  says: "its 16 validators with 512 ETH, all of which can be ordered out"
  for: [what, evidence-2, justification, notes]
- id: order-exit
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000a3a5ef800b47d503e61ee7f0baf7ee80bcc5fbfb00000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000388350728f8824629389694f923d286c4ee004b60acebc2a0c73ddd01e48fa1e2e91acd10d17a5a027ed990175c877f5560000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c30f7d809cd5fdf70385981fd501dc45cd01143967abbe850193cfbf54e040d18a685422e56bc8d3e674a8f19e4f2df0499307464c8c6257016829134d7b279bf71c838d0a78bd37dc18308d856d90a5883addff68ff249c4391795101af66d003fd64457a70187402732b908b51565a39683cd9dd2468e012ba83bea6eb49dc696f1bcff20bc7b7a173fc0894852ec696c9298ccaf76366f6661eab860e528878826115f4d2616a102bc47fc37a176d08bc959c8976a6331cc9b11c0331c11732e0271c0000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xa3a5ef800b47d503e61ee7f0baf7ee80bcc5fbfb":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3799acd484c9b84d0fe9eddb80abff556b7964a22a5d2ff3a7e35a5a7585bf6c": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0xa3a5ef800b47d503e61ee7f0baf7ee80bcc5fbfb8350728f8824629389694f923d286c4ee004b60acebc2a0c73ddd01e48fa1e2e91acd10d17a5a027ed990175c877f5560000000000000000"
  says: "with three test keys as owners, the Safe orders a validator to exit, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-refused
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000a3a5ef800b47d503e61ee7f0baf7ee80bcc5fbfb00000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000388350728f8824629389694f923d286c4ee004b60acebc2a0c73ddd01e48fa1e2e91acd10d17a5a027ed990175c877f5560000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c30f7d809cd5fdf70385981fd501dc45cd01143967abbe850193cfbf54e040d18a685422e56bc8d3e674a8f19e4f2df0499307464c8c6257016829134d7b279bf71c838d0a78bd37dc18308d856d90a5883addff68ff249c4391795101af66d003fd64457a70187402732b908b51565a39683cd9dd2468e012ba83bea6eb49dc696f1bcff20bc7b7a173fc0894852ec696c9298ccaf76366f6661eab860e528878826115f4d2616a102bc47fc37a176d08bc959c8976a6331cc9b11c0331c11732e0271c0000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
  reverts: true
  says: "with the real owners the same signatures are refused"
  for: [notes]
- id: order-exit-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000a3a5ef800b47d503e61ee7f0baf7ee80bcc5fbfb00000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000388350728f8824629389694f923d286c4ee004b60acebc2a0c73ddd01e48fa1e2e91acd10d17a5a027ed990175c877f5560000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000820f7d809cd5fdf70385981fd501dc45cd01143967abbe850193cfbf54e040d18a685422e56bc8d3e674a8f19e4f2df0499307464c8c6257016829134d7b279bf71c838d0a78bd37dc18308d856d90a5883addff68ff249c4391795101af66d003fd64457a70187402732b908b51565a39683cd9dd2468e012ba83bea6eb49dc696f1b000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xa3a5ef800b47d503e61ee7f0baf7ee80bcc5fbfb":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused"
  for: [evidence-3, notes]
- id: order-merge
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000a3a5ef800b47d503e61ee7f0baf7ee80bcc5fbfb0000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000608350728f8824629389694f923d286c4ee004b60acebc2a0c73ddd01e48fa1e2e91acd10d17a5a027ed990175c877f556958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad1200000000000000000000000000000000000000000000000000000000000000c3d91c82acc11f9e457c5bd123c0016830b914fc3df76f1ab7a6c63b689ca49d831bf4148cd26989c437adc98b35fe1dfbbf53ee5e0aeee85573c0d5b66f5ac5c51cd7dcb9b35a29240565723be12a2b3eb6be7c8132a86eadff81b3c88f50ba676b3c7cbcf34ab28a7cee2caabfcb8d4f4f78d38da2a05312713c060d23a562f6e91cdd0df2c4abf6fcb3608e75dd280bfea19c6620940bd2582dcb4ee8594cb9dd596c3f553580c9cba6e2ba6f8a360f10d23e586f6861a87c79470136f5b0538d281b0000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xa3a5ef800b47d503e61ee7f0baf7ee80bcc5fbfb":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3799acd484c9b84d0fe9eddb80abff556b7964a22a5d2ff3a7e35a5a7585bf6c": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0xa3a5ef800b47d503e61ee7f0baf7ee80bcc5fbfb8350728f8824629389694f923d286c4ee004b60acebc2a0c73ddd01e48fa1e2e91acd10d17a5a027ed990175c877f556958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12"
  says: "with three test keys as owners, the Safe orders a validator to merge into a stranger's, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-merge-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000a3a5ef800b47d503e61ee7f0baf7ee80bcc5fbfb0000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000608350728f8824629389694f923d286c4ee004b60acebc2a0c73ddd01e48fa1e2e91acd10d17a5a027ed990175c877f556958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad120000000000000000000000000000000000000000000000000000000000000082d91c82acc11f9e457c5bd123c0016830b914fc3df76f1ab7a6c63b689ca49d831bf4148cd26989c437adc98b35fe1dfbbf53ee5e0aeee85573c0d5b66f5ac5c51cd7dcb9b35a29240565723be12a2b3eb6be7c8132a86eadff81b3c88f50ba676b3c7cbcf34ab28a7cee2caabfcb8d4f4f78d38da2a05312713c060d23a562f6e91c000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xa3a5ef800b47d503e61ee7f0baf7ee80bcc5fbfb":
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
  args: ["0xa3a5ef800b47d503e61ee7f0baf7ee80bcc5fbfb"]
  is: 6254964729925196707
  says: "the Safe holds 6.3 ETH"
  for: [what, notes]
- id: stakers
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b231195c2cbec0d1d86050b26e2885fd98c913b4/validator-withdrawals/stakers.md"
  says: "who paid for the validators staked today, matched by public key"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This Safe is the withdrawal address of validators with 512 ETH staked. It obeys three of its five ECDSA keys. A quantum attacker who derives three has the stake merged into his own validators, or exits it to the Safe and takes it, over weeks. It also holds $9,590 itself.

## Evidence

- [This Safe](https://etherscan.io/address/0xa3a5ef800b47d503e61ee7f0baf7ee80bcc5fbfb) needs three of its five owners, all ECDSA keys. It has no guard.
- The [validator record](https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/a3a5ef80.tsv) lists its 16 validators with 512 ETH; all are active and can be ordered to exit or merge.
- In a simulated call on the real [exit](https://etherscan.io/address/0x00000961ef480eb55e80d19ad83579a64c007002) and [merge](https://etherscan.io/address/0x0000bbddc7ce488642fb579f8b00f3a590007251) contracts, three test keys in the owners' places order both for one validator. One key fewer is refused.

## Reviewer notes

### Mechanism

execTransaction checks the owners' signatures and then makes any call they signed. An owner's signature is recovered with ecrecover, so whoever derives the key signs for him.

The Safe is the withdrawal address of its validators. The system contracts take orders from that address alone, without the validator's own key: exit (EIP-7002), after which the ETH arrives in the Safe, or merge into another validator (EIP-7251), which may be a stranger's. The ETH then never passes through the Safe.

Rating: the owners can swap to post-quantum signer contracts in place, without a protocol change. MEDIUM.

### Checks

- `value.usd` is the stake that can be ordered out, 512.13 ETH at $1,533.11. The simulation orders one validator; the same order works for each, because the withdrawal address is all that is checked (EIP-7002 and EIP-7251).
- What the Safe holds itself isn't in `value.usd`: $9,590 at the block (6.3 ETH). The same keys take it at once.
- How fast it goes, by the consensus spec, since no simulation runs the beacon chain: at that block exits had a queue of about 20 days and merges one of about 17. This stake needs less than a day more. An accepted request can't be taken back.
- No deposit names this Safe: its validators got this withdrawal address later, so the deposits don't show who paid.
- Who paid for the validators staked today, matched by public key (stakers): 0x43a0927a, never an owner, 512 ETH.
- The test keys take owners' places in the Safe's storage and sign with real ECDSA signatures. The Safe pays 1 wei with each order.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The rating doesn't depend on it.

### History

- 2026-12-31: found by reading who controls the withdrawal address of every validator (#209).
- 2027-01-01: who paid is read for the validators staked today, and by who owned the wallet then (#7054).
