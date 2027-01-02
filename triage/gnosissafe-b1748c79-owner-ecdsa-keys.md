---
id: gnosissafe-b1748c79-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can mint FRAX without limit and empty lending pairs"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys do all the Safe may do, minting too; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xb1748c79709f4ba2dd82834b8c82d4a505003f27"
  name: "GnosisSafe"
  project: frax
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb1748c79709f4ba2dd82834b8c82d4a505003f27#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 9636042
  whose:
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Replace each ECDSA owner with a post-quantum signer contract (swapOwner). Put FRAX, FXS and the lending pairs behind a real delay."
evidence_level: executed
checks:
- id: exec
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 145
  has: checkSignatures(txHash, txHashData, signatures);
  says: execTransaction checks the owners' signatures before it executes
  for: [what, justification]
- id: execute
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 176
  has: success = execute(to, value, data, operation
  says: then it executes the signed call or delegatecall
  for: [what, justification]
- id: legacy1271
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 285
  has: require(ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE,
    "GS024");
  says: a contract signature (v == 0) is checked by the owner's isValidSignature(bytes,bytes)
  for: [action, justification, notes]
- id: magic
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 6
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: the magic value is the legacy one of isValidSignature(bytes,bytes)
  for: [action, notes]
- id: approved
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 291
  has: require(msg.sender == currentOwner || approvedHashes[currentOwner][dataHash] != 0, "GS025");
  says: v == 1 accepts an owner that sends the transaction or approved the hash on-chain
  for: [notes]
- id: ethsign
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 295
  has: currentOwner = ecrecover(keccak256(abi.encodePacked(
  says: v > 30 recovers an eth_sign signature with ecrecover
  for: [evidence-1, notes]
- id: ecdsa
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 299
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: otherwise the owner is recovered with ecrecover from the transaction hash
  for: [what, evidence-1, justification]
- id: member
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 301
  has: require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS,
    "GS026");
  says: the recovered or named address only has to be an owner
  for: [what, evidence-1, justification]
- id: sel-legacy
  selector: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  fn: isValidSignature(bytes,bytes)
  says: the singleton's code holds the legacy selector 0x20c13b0b
  for: [action, notes]
- id: sel-final
  selector: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector 0x1626ba7e is not in the singleton's code
  for: [action, notes]
- id: swap
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/base/OwnerManager.sol
  lines:
  - 94
  - 98
  has: function swapOwner( address prevOwner, address oldOwner, address newOwner ) public authorized {
  says: swapOwner replaces an owner and is authorized only
  for: [action, justification]
- id: selfauth
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/common/SelfAuthorized.sol
  line: 8
  has: require(msg.sender == address(this), "GS031");
  says: authorized means a call from the Safe itself
  for: [action, justification]
- id: threshold
  call: "0xb1748c79709f4ba2dd82834b8c82d4a505003f27"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xb1748c79709f4ba2dd82834b8c82d4a505003f27"
  fn: "getOwners()(address[])"
  is: ["0x6933bcc3e96f1c4d2cb73cb391d854b18ab7a4f2", "0xcbc616d595d38483e6adc45c7e426f44bf230928", "0x17e06ce6914e3969f7bd37d8b2a563890ca1c96e", "0xc8de9f45601da8c76158b8caf3e56e8a037f2228", "0x6e74053a3798e0fc9a9775f7995316b27f21c4d2"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x6933bcc3e96f1c4d2cb73cb391d854b18ab7a4f2"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xcbc616d595d38483e6adc45c7e426f44bf230928"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x17e06ce6914e3969f7bd37d8b2a563890ca1c96e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xc8de9f45601da8c76158b8caf3e56e8a037f2228"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x6e74053a3798e0fc9a9775f7995316b27f21c4d2"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xb1748c79709f4ba2dd82834b8c82d4a505003f27"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0xb1748c79709f4ba2dd82834b8c82d4a505003f27"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xb1748c79709f4ba2dd82834b8c82d4a505003f27"
  fn: "nonce()(uint256)"
  is: 8179
  says: "the Safe has run 8,179 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xb1748c79709f4ba2dd82834b8c82d4a505003f27"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xb1748c79709f4ba2dd82834b8c82d4a505003f27"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x853d955acef822db058eb8505911ed77f175b99e"
  fn: "balanceOf(address)(uint256)"
  args: ["0xb1748c79709f4ba2dd82834b8c82d4a505003f27"]
  is: 8079964383427015964661817
  says: "the Safe holds 8,079,964 FRAX"
  for: [what, justification, notes]
- id: taken
  call: "0xb1748c79709f4ba2dd82834b8c82d4a505003f27"
  data: "0x6a761202000000000000000000000000853d955acef822db058eb8505911ed77f175b99e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000006aeffbf3538d5fbcc98390000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3daabffe86bfe6c4bfcde24c6607bd9f5c2aa7f6edfb82dcc73164a7f6b7113765bcdd1524c51c1961adc3963b53a93ea2b08eb963e0975d0cbf97dfefc64378e1cf0c7221d73d69f1beb064b5da962bb6d2f6c66388255f45f2e3344919e592a4566b9f71498c500557e6316e8623a32da96c4cbd444254f7f49a81c654372fdfe1b7402183e955656e3c1c49b832c316ad6d55bf253baa58261dd09c2f9e2661b071eebf7ba992e2c6a46041a7c66935a259f6c84a92ff3d3a70c7926ec4e75cff81c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xb1748c79709f4ba2dd82834b8c82d4a505003f27":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the FRAX to a stranger"
  for: [what, justification, notes]
- id: refused
  call: "0xb1748c79709f4ba2dd82834b8c82d4a505003f27"
  data: "0x6a761202000000000000000000000000853d955acef822db058eb8505911ed77f175b99e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000006aeffbf3538d5fbcc98390000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3daabffe86bfe6c4bfcde24c6607bd9f5c2aa7f6edfb82dcc73164a7f6b7113765bcdd1524c51c1961adc3963b53a93ea2b08eb963e0975d0cbf97dfefc64378e1cf0c7221d73d69f1beb064b5da962bb6d2f6c66388255f45f2e3344919e592a4566b9f71498c500557e6316e8623a32da96c4cbd444254f7f49a81c654372fdfe1b7402183e955656e3c1c49b832c316ad6d55bf253baa58261dd09c2f9e2661b071eebf7ba992e2c6a46041a7c66935a259f6c84a92ff3d3a70c7926ec4e75cff81c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [notes]
- id: one-short
  call: "0xb1748c79709f4ba2dd82834b8c82d4a505003f27"
  data: "0x6a761202000000000000000000000000853d955acef822db058eb8505911ed77f175b99e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000006aeffbf3538d5fbcc98390000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3daabffe86bfe6c4bfcde24c6607bd9f5c2aa7f6edfb82dcc73164a7f6b7113765bcdd1524c51c1961adc3963b53a93ea2b08eb963e0975d0cbf97dfefc64378e1cf0c7221d73d69f1beb064b5da962bb6d2f6c66388255f45f2e3344919e592a4566b9f71498c500557e6316e8623a32da96c4cbd444254f7f49a81c654372fdfe1b7402183e955656e3c1c49b832c316ad6d55bf253baa58261dd09c2f9e2661b071eebf7ba992e2c6a46041a7c66935a259f6c84a92ff3d3a70c7926ec4e75cff81c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xb1748c79709f4ba2dd82834b8c82d4a505003f27":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [notes]
- id: swap-run
  call: "0xb1748c79709f4ba2dd82834b8c82d4a505003f27"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000006933bcc3e96f1c4d2cb73cb391d854b18ab7a4f2000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xb1748c79709f4ba2dd82834b8c82d4a505003f27"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xb1748c79709f4ba2dd82834b8c82d4a505003f27"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000006933bcc3e96f1c4d2cb73cb391d854b18ab7a4f2000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/940c54087690da44de9ee0ed70a9f2d45b879faf/safe-cards/whose/group-n1.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
- id: shared-1
  call: "0xe0d7755252873c4ef5788f7f45764e0e17610508"
  fn: "getOwners()(address[])"
  is: ["0x8da4e997e051605878c9c0b793c496556eacc2c0", "0x6e74053a3798e0fc9a9775f7995316b27f21c4d2", "0x6933bcc3e96f1c4d2cb73cb391d854b18ab7a4f2", "0x17e06ce6914e3969f7bd37d8b2a563890ca1c96e", "0xcbc616d595d38483e6adc45c7e426f44bf230928"]
  says: "Safe 0xe0d77552 has four of the same owners"
  for: [notes]
- id: shared-1-need
  call: "0xe0d7755252873c4ef5788f7f45764e0e17610508"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "and needs three signatures"
  for: [notes]
- id: shared-2
  call: "0x8306300ffd616049fd7e4b0354a64da835c1a81c"
  fn: "getOwners()(address[])"
  is: ["0x381e2495e683868f693aa5b1414f712f21d34b40", "0xc8de9f45601da8c76158b8caf3e56e8a037f2228", "0xcbc616d595d38483e6adc45c7e426f44bf230928", "0xc28339c70054bc22255a74e927a0b9e9a475f224", "0x6933bcc3e96f1c4d2cb73cb391d854b18ab7a4f2", "0x8da4e997e051605878c9c0b793c496556eacc2c0", "0x6e74053a3798e0fc9a9775f7995316b27f21c4d2"]
  says: "Safe 0x8306300f has four of the same owners"
  for: [notes]
- id: shared-2-need
  call: "0x8306300ffd616049fd7e4b0354a64da835c1a81c"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "and needs four signatures"
  for: [notes]
- id: shared-3
  call: "0x56398b89d53e8731bca8c1b06886cfb14bd6b654"
  fn: "getOwners()(address[])"
  is: ["0x0bfda3970a72557a5c785c90b0d85aad092d5a3a", "0xcbc616d595d38483e6adc45c7e426f44bf230928", "0x17e06ce6914e3969f7bd37d8b2a563890ca1c96e", "0x9feab70f3c4a944b97b7565bac4991df5b7a69ff", "0xc8de9f45601da8c76158b8caf3e56e8a037f2228"]
  says: "Safe 0x56398b89 has three of the same owners"
  for: [notes]
- id: shared-3-need
  call: "0x56398b89d53e8731bca8c1b06886cfb14bd6b654"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "and needs three signatures"
  for: [notes]
- id: named-by
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/940c54087690da44de9ee0ed70a9f2d45b879faf/money-owners/named-safes.md"
  says: "Frax's own code lists this Safe as its Comptrollers"
  for: [project, notes]
- id: frax-owner
  call: "0x853d955acef822db058eb8505911ed77f175b99e"
  fn: "owner_address()(address)"
  is: "0xb1748c79709f4ba2dd82834b8c82d4a505003f27"
  says: "the Safe is owner_address of FRAX"
  for: [what, evidence-2, justification, action, notes]
- id: frax-minter
  call: "0x853d955acef822db058eb8505911ed77f175b99e"
  data: "0xd914cd4b0000000000000000000000009999999999999999999999999999999999999999"
  from: "0xb1748c79709f4ba2dd82834b8c82d4a505003f27"
  is: "0x"
  says: "the Safe can name a new minter of FRAX in one call"
  for: [what, evidence-2, justification, action, notes]
- id: frax-stranger
  call: "0x853d955acef822db058eb8505911ed77f175b99e"
  data: "0xd914cd4b0000000000000000000000009999999999999999999999999999999999999999"
  from: "0x9999999999999999999999999999999999999999"
  reverts_with: "You are not the owner, controller, or the governance timelock"
  says: "nobody else can"
  for: [notes]
- id: fxs-owner
  call: "0x3432b6a60d23ca0dfca7761b7ab56459d9c964d0"
  fn: "owner_address()(address)"
  is: "0xb1748c79709f4ba2dd82834b8c82d4a505003f27"
  says: "the Safe is owner_address of FXS, whose minters are those of FRAX"
  for: [action, notes]
- id: timelock-admin
  call: "0x8412ebf45bac1b340bbe8f318b928c466c4e39ca"
  fn: "admin()(address)"
  is: "0xb1748c79709f4ba2dd82834b8c82d4a505003f27"
  says: "the Safe is the only admin of Frax's timelock"
  for: [what, notes]
- id: timelock-delay
  call: "0x8412ebf45bac1b340bbe8f318b928c466c4e39ca"
  fn: "delay()(uint256)"
  is: 172800
  says: "that timelock waits two days"
  for: [what, notes]
- id: frxeth-owner
  call: "0x5e8422345238f34275888049021821e8e08caa1f"
  fn: "owner()(address)"
  is: "0x8412ebf45bac1b340bbe8f318b928c466c4e39ca"
  says: "the timelock owns frxETH and may add a minter"
  for: [what, notes]
- id: pair-1
  call: "0xab3cb84c310186b2fa4b4503624a5d90b5dcb22d"
  fn: "timelockAddress()(address)"
  is: "0xb1748c79709f4ba2dd82834b8c82d4a505003f27"
  says: "the Safe sets the price source of the sfrxETH pair, with no wait"
  for: [what, action, notes]
- id: pair-2
  call: "0xc045a53936d793839bfca146058976ef4285161e"
  fn: "timelockAddress()(address)"
  is: "0xb1748c79709f4ba2dd82834b8c82d4a505003f27"
  says: "the Safe sets the price source of the sfrxUSD pair, with no wait"
  for: [what, action, notes]
- id: pair-3
  call: "0x470c677af6cce089ac38245332bfa03b22b4caed"
  fn: "timelockAddress()(address)"
  is: "0xb1748c79709f4ba2dd82834b8c82d4a505003f27"
  says: "the Safe sets the price source of the WFRAX pair, with no wait"
  for: [what, action, notes]
- id: pair-4
  call: "0x28cdf6ce79702aaefbf217cf98cbd11f5639b9f1"
  fn: "timelockAddress()(address)"
  is: "0xb1748c79709f4ba2dd82834b8c82d4a505003f27"
  says: "the Safe sets the price source of the sUSDe pair, with no wait"
  for: [what, action, notes]
- id: pair-5
  call: "0x8e5f09de0cd7841239410f929a905e214443d9e0"
  fn: "timelockAddress()(address)"
  is: "0xb1748c79709f4ba2dd82834b8c82d4a505003f27"
  says: "the Safe sets the price source of the WBTC pair, with no wait"
  for: [what, action, notes]
- id: pair-6
  call: "0x8087346b8865e5b0bf9f8a49742c2d83f6a50a6c"
  fn: "timelockAddress()(address)"
  is: "0xb1748c79709f4ba2dd82834b8c82d4a505003f27"
  says: "the Safe sets the price source of the scrvUSD pair, with no wait"
  for: [what, action, notes]
- id: late-pair-1
  call: "0x78bb3aec3d855431bd9289fd98da13f9ebb7ef15"
  fn: "timelockAddress()(address)"
  is: "0x8412ebf45bac1b340bbe8f318b928c466c4e39ca"
  says: "an older sfrxETH pair answers to the two-day timelock"
  for: [notes]
- id: late-pair-2
  call: "0x1c0c222989a37247d974937782cebc8bf4f25733"
  fn: "timelockAddress()(address)"
  is: "0x8412ebf45bac1b340bbe8f318b928c466c4e39ca"
  says: "and so does a pair with Frax bonds"
  for: [notes]
- id: sfrxusd-admin
  storage: "0xcf62f905562626cfcdd2261162a51fd02fc9c5b6"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x000000000000000000000000ea0a6ec8114a0af6cf74ca0036ab31d892df13cb"
  says: "this ProxyAdmin can replace sfrxUSD's code"
  for: [notes]
- id: sfrxusd-owner
  call: "0xea0a6ec8114a0af6cf74ca0036ab31d892df13cb"
  fn: "owner()(address)"
  is: "0xb1748c79709f4ba2dd82834b8c82d4a505003f27"
  says: "and the Safe owns it"
  for: [notes]
- id: queue-eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x82ba8da44cd5261762e629dd5c605b17715727bd"]
  is: 230866294552451454107
  says: "frxETH's redemption queue held 230.87 ETH"
  for: [notes]
- id: withheld
  call: "0xbafa44efe7901e04e39dad13167d089c559c1138"
  fn: "currentWithheldETH()(uint256)"
  is: 164726651857943456509
  says: "and frxETH's minter 164.73 ETH that the timelock can send anywhere"
  for: [notes]
- id: frax-supply
  call: "0x853d955acef822db058eb8505911ed77f175b99e"
  fn: "totalSupply()(uint256)"
  is: 219048299171312736129199543
  says: "there are 219.0M FRAX"
  for: [notes]
- id: fxs-supply
  call: "0x3432b6a60d23ca0dfca7761b7ab56459d9c964d0"
  fn: "totalSupply()(uint256)"
  is: 99681495591133609740710857
  says: "there are 99.7M FXS"
  for: [notes]
- id: frxeth-supply
  call: "0x5e8422345238f34275888049021821e8e08caa1f"
  fn: "totalSupply()(uint256)"
  is: 59890241429302525225555
  says: "there are 59,890 frxETH"
  for: [notes]
- id: sfrxusd-supply
  call: "0xcf62f905562626cfcdd2261162a51fd02fc9c5b6"
  fn: "totalSupply()(uint256)"
  is: 23906274979622102947981227
  says: "there are 23.9M sfrxUSD"
  for: [notes]
- id: tokens-run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/2b683c0e784abc82b0f5aefd3bfe90881ebe6233/multisig-power/frax-tokens/run.txt"
  says: "the run on the tokens: what three keys mint, redeem and take, after which wait, and who is refused"
  for: [what, evidence-3, justification, notes]
- id: pairs-run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/2b683c0e784abc82b0f5aefd3bfe90881ebe6233/multisig-power/fraxlend-pairs/run.txt"
  says: "the run on the lending pairs, pair by pair"
  for: [what, evidence-3, justification, notes]
- id: tokens-read
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/2b683c0e784abc82b0f5aefd3bfe90881ebe6233/multisig-power/frax-tokens/README.md"
  says: "what made-up tokens redeem, the ceilings with their prices, and who can cancel"
  for: [notes]
- id: pairs-read
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/2b683c0e784abc82b0f5aefd3bfe90881ebe6233/multisig-power/fraxlend-pairs/README.md"
  says: "the amounts taken from each pair, with prices"
  for: [what, notes]
- id: frxusd-safe
  call: "0xffffff4f3bac444b2c0ecf2a1840d018be783937"
  fn: "getOwners()(address[])"
  is: ["0x6933bcc3e96f1c4d2cb73cb391d854b18ab7a4f2", "0xcbc616d595d38483e6adc45c7e426f44bf230928", "0x17e06ce6914e3969f7bd37d8b2a563890ca1c96e", "0xc8de9f45601da8c76158b8caf3e56e8a037f2228", "0x6e74053a3798e0fc9a9775f7995316b27f21c4d2", "0xdf41722d7b1355db08d4e7d0528fe9c82377bb37", "0xc6ef452b0de9e95ccb153c2a5a7a90154aab3419"]
  says: "all five owners are among the seven of Safe 0xffffff4f"
  for: [notes]
- id: frxusd-safe-need
  call: "0xffffff4f3bac444b2c0ecf2a1840d018be783937"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "which needs four signatures"
  for: [notes]
- id: aave-v4
  call: "0x94e7a5dcbe816e498b89ab752661904e2f56c485"
  fn: "getUserSuppliedAssets(uint256,address)(uint256)"
  args: [12, "0xb1748c79709f4ba2dd82834b8c82d4a505003f27"]
  is: 5212290603102492376209496
  says: "the Safe lends 5,212,291 frxUSD on Aave v4"
  for: [notes]
- id: aave-v4-debt
  call: "0x94e7a5dcbe816e498b89ab752661904e2f56c485"
  fn: "getUserTotalDebt(uint256,address)(uint256)"
  args: [12, "0xb1748c79709f4ba2dd82834b8c82d4a505003f27"]
  is: 0
  says: "and owes nothing in that market"
  for: [notes]
- id: aave-v4-free
  call: "0x94e7a5dcbe816e498b89ab752661904e2f56c485"
  data: "0x0ad58d2f000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000041a522386d9b95c000000000000000000000000000000b1748c79709f4ba2dd82834b8c82d4a505003f27"
  from: "0xb1748c79709f4ba2dd82834b8c82d4a505003f27"
  is: "0x000000000000000000000000000000000000000000040da5c01948e553d4f0d4000000000000000000000000000000000000000000041a522386d9b95c000000"
  says: "the Safe can take 4,960,000 of it back at the block"
  for: [notes]
- id: aave-v4-lent-out
  call: "0x94e7a5dcbe816e498b89ab752661904e2f56c485"
  data: "0x0ad58d2f000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000044fbece9ce00420c80000000000000000000000000000b1748c79709f4ba2dd82834b8c82d4a505003f27"
  from: "0xb1748c79709f4ba2dd82834b8c82d4a505003f27"
  reverts: true
  says: "but not all of it: borrowers have the rest"
  for: [notes]
- id: compound-debt
  call: "0x3afdc9bca9213a35503b077a6072f3d0d5ab0840"
  fn: "borrowBalanceOf(address)(uint256)"
  args: ["0xb1748c79709f4ba2dd82834b8c82d4a505003f27"]
  is: 20011805086246
  says: "it owes Compound 20,011,805 USDT"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: [gnosissafe-e0d77552-owner-ecdsa-keys, gnosissafe-8306300f-owner-ecdsa-keys, gnosissafel2-ffffff4f-owner-ecdsa-keys]
---

## What happens

This Safe runs Frax's older tokens and obeys three of its five owners, all ECDSA keys. An attacker who derives three can mint any amount of FRAX at once, empty six lending pairs of $12.6M, and take all it holds. After two days he can also mint frxETH, and 30 days later trade it in for ETH.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xb1748c79709f4ba2dd82834b8c82d4a505003f27#readProxyContract) needs three of its five owners, none with code. [FRAX](https://etherscan.io/address/0x853d955acef822db058eb8505911ed77f175b99e#readContract) names it as owner_address, which may add a minter with no wait.
- In simulations, three test keys in the owners' places [mint 1 billion FRAX](https://github.com/ethereum/pq-chain-analysis/blob/2b683c0e784abc82b0f5aefd3bfe90881ebe6233/multisig-power/frax-tokens/run.txt) and [empty the six pairs](https://github.com/ethereum/pq-chain-analysis/blob/2b683c0e784abc82b0f5aefd3bfe90881ebe6233/multisig-power/fraxlend-pairs/run.txt). With the real owners, or one key fewer, the Safe refuses.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- `value.usd` is $9,636,042: $8,919,778 that the Safe holds, and $716,264 that forged keys take and our tool prices: 395.59 ETH after the wait, 2.22 WBTC and 280 sUSDe.
- Lending pairs: $9.72M of borrowers' collateral and $2.84M of lenders' frxUSD. Each pair calls its admin "timelock", but that is this Safe. Two more pairs answer to the two-day timelock: 388.93 sfrxETH ($701k), and bonds.
- Made-up frxETH: 230.87 ETH from the redemption queue, 30 days after the two days, if earlier tickets aren't cashed first. 164.73 ETH of the minter's after two days. FRAX's old pools are empty. The ETH of frxETH's validators goes to 0x8306300f and is counted there.
- Nobody but this Safe can cancel in the timelock, and forged keys can replace its owners first.
- sfrxUSD: with no wait, new code moves a holder's balance to the attacker (run).
- Ceilings, all of each token: FRAX $217.2M, FXS $28.9M, frxETH $91.6M, sfrxUSD $29.4M. Not what an attacker gets.
- The Safe holds FRAX $8.02M, ETH $893k. Not in `value.usd`: sFRAX $37.5M on Compound, against $20.0M owed there; frxUSD $5.21M lent on Aave v4, of which $4.96M was free to take at the block; FRAX/frxUSD $6.05M, WFRAX $1.61M, FXS $829k, other $3.4M. Prices outside our list: DefiLlama, at the block's time.
- Shared keys: all five owners are among the seven of gnosissafel2-ffffff4f-owner-ecdsa-keys, which runs frxUSD; any four of them open both. Also 0xe0d77552, 0x8306300f and 0x56398b89 share three or four.
- Who paid in (who-paid, not re-run here): 0x733371d7 $371.8M and 0x5180db02 $285.0M, both tied to owners. By who paid in, 34 to 51% of today's money is the owners'. Frax's own code lists this Safe as its Comptrollers (named-by).

### Questions

- Whose money is it? What the pairs and the queue hold is users'. How much of the Safe's own money is Frax's isn't settled: how much only passed through the owners was not read. The rating does not depend on it.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
- 2027-01-02: minting, the lending pairs and what made-up tokens redeem were run and added (#7481).
