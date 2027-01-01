---
id: gnosissafe-a76145bd-staked-eth-owner-keys
format: 2
title: "Two forged keys can send away the ETH this Safe has staked"
status: confirmed
severity: MEDIUM
justification: "Two forged keys order the stake away over weeks; the owners can swap to post-quantum signers in place."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xa76145bd1a90f7f8cdcf0b2481d46bf95b9b1676"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa76145bd1a90f7f8cdcf0b2481d46bf95b9b1676#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 4809108
  whose: operator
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
  call: "0xa76145bd1a90f7f8cdcf0b2481d46bf95b9b1676"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two of its owners run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0xa76145bd1a90f7f8cdcf0b2481d46bf95b9b1676"
  fn: "getOwners()(address[])"
  is: ["0x1dd01835e0eb26abe597e2e69ffac1a6cd00283a", "0x2e9da17747aaa172bdfc2a85c694336210dacb62", "0xd156bdbf89571d35a1a3db2800e26f833500c9a1"]
  says: "its three owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0x1dd01835e0eb26abe597e2e69ffac1a6cd00283a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2
  code: "0x2e9da17747aaa172bdfc2a85c694336210dacb62"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0xd156bdbf89571d35a1a3db2800e26f833500c9a1"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: nonce
  call: "0xa76145bd1a90f7f8cdcf0b2481d46bf95b9b1676"
  fn: "nonce()(uint256)"
  is: 8
  says: "it has run 8 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0xa76145bd1a90f7f8cdcf0b2481d46bf95b9b1676"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: modules
  call: "0xa76145bd1a90f7f8cdcf0b2481d46bf95b9b1676"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled"
  for: [notes]
- id: guard
  storage: "0xa76145bd1a90f7f8cdcf0b2481d46bf95b9b1676"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: swap-run
  call: "0xa76145bd1a90f7f8cdcf0b2481d46bf95b9b1676"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000001dd01835e0eb26abe597e2e69ffac1a6cd00283a000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xa76145bd1a90f7f8cdcf0b2481d46bf95b9b1676"
  is: "0x"
  says: "on its owners' approval it can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0xa76145bd1a90f7f8cdcf0b2481d46bf95b9b1676"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000001dd01835e0eb26abe597e2e69ffac1a6cd00283a000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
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
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/a76145bd.tsv"
  says: "its 98 validators with 3,137 ETH, all of which can be ordered out"
  for: [what, evidence-2, justification, notes]
- id: order-exit
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000a76145bd1a90f7f8cdcf0b2481d46bf95b9b167600000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000388004e4022d82124377d8f5e45e03570b4a5ad9d448b20ecff4dbb6c81e1d725fc2e5cf508678b613147a0610243b3a6800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008270e63a6eefc5f721b9f4212038204c5e9aa7662a4e49bac9b6c29b65b4fedb0a20dc56d4bf26634838c6f24a70ef55b801bcaa6cd8ca1eba6b6f062fd32644221ce92bfe7a8beb78f76f2ce528cb84738eb1c806f3cbdc642642bac85b893237c60a14653e0609dbaa3fec77fff1b712937782b79c01ac605972065f179820190a1c000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xa76145bd1a90f7f8cdcf0b2481d46bf95b9b1676":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0xa76145bd1a90f7f8cdcf0b2481d46bf95b9b16768004e4022d82124377d8f5e45e03570b4a5ad9d448b20ecff4dbb6c81e1d725fc2e5cf508678b613147a0610243b3a680000000000000000"
  says: "with two test keys as owners, the Safe orders a validator to exit, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-refused
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000a76145bd1a90f7f8cdcf0b2481d46bf95b9b167600000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000388004e4022d82124377d8f5e45e03570b4a5ad9d448b20ecff4dbb6c81e1d725fc2e5cf508678b613147a0610243b3a6800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008270e63a6eefc5f721b9f4212038204c5e9aa7662a4e49bac9b6c29b65b4fedb0a20dc56d4bf26634838c6f24a70ef55b801bcaa6cd8ca1eba6b6f062fd32644221ce92bfe7a8beb78f76f2ce528cb84738eb1c806f3cbdc642642bac85b893237c60a14653e0609dbaa3fec77fff1b712937782b79c01ac605972065f179820190a1c000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
  reverts: true
  says: "with the real owners the same signatures are refused"
  for: [notes]
- id: order-exit-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000a76145bd1a90f7f8cdcf0b2481d46bf95b9b167600000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000388004e4022d82124377d8f5e45e03570b4a5ad9d448b20ecff4dbb6c81e1d725fc2e5cf508678b613147a0610243b3a6800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004170e63a6eefc5f721b9f4212038204c5e9aa7662a4e49bac9b6c29b65b4fedb0a20dc56d4bf26634838c6f24a70ef55b801bcaa6cd8ca1eba6b6f062fd32644221c00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xa76145bd1a90f7f8cdcf0b2481d46bf95b9b1676":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused"
  for: [evidence-3, notes]
- id: order-merge
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000a76145bd1a90f7f8cdcf0b2481d46bf95b9b16760000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000608004e4022d82124377d8f5e45e03570b4a5ad9d448b20ecff4dbb6c81e1d725fc2e5cf508678b613147a0610243b3a68958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad1200000000000000000000000000000000000000000000000000000000000000821a140666e3437734866c4de45ab37d35058a67ccba9a095537027a4fa8baac713fe909f9d1c945bb97535767fdd769656aecc3bac7414af6382174584223e6dc1c88688598d55103a5607f0058bf9fc886b572e66ae743b09187a91835f22a8e4d6c11e2585029d9dc84e293fb47cac4bab866fb9ebee14a01833cd0c7aef062b21b000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xa76145bd1a90f7f8cdcf0b2481d46bf95b9b1676":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0xa76145bd1a90f7f8cdcf0b2481d46bf95b9b16768004e4022d82124377d8f5e45e03570b4a5ad9d448b20ecff4dbb6c81e1d725fc2e5cf508678b613147a0610243b3a68958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12"
  says: "with two test keys as owners, the Safe orders a validator to merge into a stranger's, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-merge-short
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000a76145bd1a90f7f8cdcf0b2481d46bf95b9b16760000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000608004e4022d82124377d8f5e45e03570b4a5ad9d448b20ecff4dbb6c81e1d725fc2e5cf508678b613147a0610243b3a68958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad1200000000000000000000000000000000000000000000000000000000000000411a140666e3437734866c4de45ab37d35058a67ccba9a095537027a4fa8baac713fe909f9d1c945bb97535767fdd769656aecc3bac7414af6382174584223e6dc1c00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xa76145bd1a90f7f8cdcf0b2481d46bf95b9b1676":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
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
  args: ["0xa76145bd1a90f7f8cdcf0b2481d46bf95b9b1676"]
  is: 442659697668362932761
  says: "the Safe holds 443 ETH"
  for: [what, notes]
- id: holds-2
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: "balanceOf(address)(uint256)"
  args: ["0xa76145bd1a90f7f8cdcf0b2481d46bf95b9b1676"]
  is: 2910146800398777993
  says: "the Safe holds 2.9 WETH"
  for: [what, notes]
- id: paid-in
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/9f6a692467bff9725ed508718ebfb4259b6913ab/validator-withdrawals/paid.tsv"
  says: "who paid the stake's deposits: 3,168 ETH from one account"
  for: [whose, notes]
- id: paid-from
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/9f99fd94fc43c3b96f7ece48513d7844dbbae118/validator-withdrawals/who-paid.md"
  says: "where the payers had that ETH from"
  for: [whose, notes]
- id: whose-bykey
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e0c40e76da09198f16dd7d23e3fa14c859352452/whose-7039/bykey.txt"
  says: "the 98 validators staked today matched by public key to owner 0x1dd01835's deposits; none merged in"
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
  note: "tools/verify_card.py, another model, from --prepare: whose operator: all 98 validators staked today match owner 0x1dd01835's deposits by public key (whose-bykey), ETH he had held since 2020-21 (paid-from); the run and facts re-read ok."
  claims: "84732deff442069db0f02eeed96b22996fb686110f396c7c760b5d1902ad4aa4"
related: []
---

## What happens

This Safe is the withdrawal address of validators with 3,137 ETH staked. It obeys two of its three ECDSA keys. A quantum attacker who derives two has the stake merged into his own validators, or exits it to the Safe and takes it, over weeks. It also holds $684,292 itself.

## Evidence

- [This Safe](https://etherscan.io/address/0xa76145bd1a90f7f8cdcf0b2481d46bf95b9b1676) needs two of its three owners, all ECDSA keys. It has no guard.
- The [validator record](https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/a76145bd.tsv) lists its 98 validators with 3,137 ETH; all are active and can be ordered to exit or merge.
- In a simulated call on the real [exit](https://etherscan.io/address/0x00000961ef480eb55e80d19ad83579a64c007002) and [merge](https://etherscan.io/address/0x0000bbddc7ce488642fb579f8b00f3a590007251) contracts, two test keys in the owners' places order both for one validator. One key fewer is refused.

## Reviewer notes

### Mechanism

execTransaction checks the owners' signatures and then makes any call they signed. An owner's signature is recovered with ecrecover, so whoever derives the key signs for him.

The Safe is the withdrawal address of its validators. The system contracts take orders from that address alone, without the validator's own key: exit (EIP-7002), after which the ETH arrives in the Safe, or merge into another validator (EIP-7251), which may be a stranger's. The ETH then never passes through the Safe.

Rating: the owners can swap to post-quantum signer contracts in place, without a protocol change. MEDIUM.

### Checks

- `value.usd` is the stake that can be ordered out, 3,136.82 ETH at $1,533.11. The simulation orders one validator; the same order works for each, because the withdrawal address is all that is checked (EIP-7002 and EIP-7251).
- What the Safe holds itself isn't in `value.usd`: $684,292 at the block (443 ETH, 2.9 WETH, 1,183 USDC). The same keys take it at once.
- How fast it goes, by the consensus spec, since no simulation runs the beacon chain: at that block exits had a queue of about 20 days and merges one of about 17. This stake needs less than a day more. An accepted request can't be taken back.
- Who paid the stake's deposits: owner 0x1dd01835 3,168 ETH. That is the ETH each account gave in the deposit transactions; who sent them can be someone else. Whose money: the owners' own. `0x7ee8ab2a` sent the owner that paid 10,853 of its 13,745 ETH, but from September 2020 to August 2021, and it staked here from December 2022 to July 2023. In between it sold ETH on 1inch, 0x and Uniswap itself. Read for the stake, not for what the Safe holds.
- By validator (whose-bykey): all 98 validators staked today, matched by public key, were deposited by owner 0x1dd01835 naming this Safe. None was merged in, so the whole stake is the owners' own.
- The test keys take owners' places in the Safe's storage and sign with real ECDSA signatures. The Safe pays 1 wei with each order.

### History

- 2026-12-31: found by reading who controls the withdrawal address of every validator (#209).
- 2026-12-31: who paid read from the ETH itself, not from who sent the deposits; `whose` stands; their total was 5,120 ETH, because the source repeats rows (#7049).
- 2027-01-01: confirmed; today's stake matched to its deposits by validator (#7039).
