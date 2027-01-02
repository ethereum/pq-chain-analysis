---
id: gnosissafe-b1748c79-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-5 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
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
  usd: 8919778
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace each ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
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
  for: [what, evidence-3]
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
  for: [what, evidence-3, justification]
- id: refused
  call: "0xb1748c79709f4ba2dd82834b8c82d4a505003f27"
  data: "0x6a761202000000000000000000000000853d955acef822db058eb8505911ed77f175b99e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000006aeffbf3538d5fbcc98390000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3daabffe86bfe6c4bfcde24c6607bd9f5c2aa7f6edfb82dcc73164a7f6b7113765bcdd1524c51c1961adc3963b53a93ea2b08eb963e0975d0cbf97dfefc64378e1cf0c7221d73d69f1beb064b5da962bb6d2f6c66388255f45f2e3344919e592a4566b9f71498c500557e6316e8623a32da96c4cbd444254f7f49a81c654372fdfe1b7402183e955656e3c1c49b832c316ad6d55bf253baa58261dd09c2f9e2661b071eebf7ba992e2c6a46041a7c66935a259f6c84a92ff3d3a70c7926ec4e75cff81c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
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
  for: [evidence-3, notes]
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
  for: [what, notes]
- id: shared-1-need
  call: "0xe0d7755252873c4ef5788f7f45764e0e17610508"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "and needs three signatures"
  for: [what, notes]
- id: shared-2
  call: "0x8306300ffd616049fd7e4b0354a64da835c1a81c"
  fn: "getOwners()(address[])"
  is: ["0x381e2495e683868f693aa5b1414f712f21d34b40", "0xc8de9f45601da8c76158b8caf3e56e8a037f2228", "0xcbc616d595d38483e6adc45c7e426f44bf230928", "0xc28339c70054bc22255a74e927a0b9e9a475f224", "0x6933bcc3e96f1c4d2cb73cb391d854b18ab7a4f2", "0x8da4e997e051605878c9c0b793c496556eacc2c0", "0x6e74053a3798e0fc9a9775f7995316b27f21c4d2"]
  says: "Safe 0x8306300f has four of the same owners"
  for: [what, notes]
- id: shared-2-need
  call: "0x8306300ffd616049fd7e4b0354a64da835c1a81c"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "and needs four signatures"
  for: [what, notes]
- id: shared-3
  call: "0x56398b89d53e8731bca8c1b06886cfb14bd6b654"
  fn: "getOwners()(address[])"
  is: ["0x0bfda3970a72557a5c785c90b0d85aad092d5a3a", "0xcbc616d595d38483e6adc45c7e426f44bf230928", "0x17e06ce6914e3969f7bd37d8b2a563890ca1c96e", "0x9feab70f3c4a944b97b7565bac4991df5b7a69ff", "0xc8de9f45601da8c76158b8caf3e56e8a037f2228"]
  says: "Safe 0x56398b89 has three of the same owners"
  for: [what, notes]
- id: shared-3-need
  call: "0x56398b89d53e8731bca8c1b06886cfb14bd6b654"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "and needs three signatures"
  for: [what, notes]
- id: named-by
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/940c54087690da44de9ee0ed70a9f2d45b879faf/money-owners/named-safes.md"
  says: "Frax's own code lists this Safe as its Comptrollers"
  for: [project, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: [gnosissafe-e0d77552-owner-ecdsa-keys, gnosissafe-8306300f-owner-ecdsa-keys]
---

## What happens

This Safe runs any transaction that three of its five owners sign. All five owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, 8,079,964 FRAX among it. Four of the same keys also open three more Safes.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xb1748c79709f4ba2dd82834b8c82d4a505003f27#readProxyContract) needs three of its five owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [FRAX](https://etherscan.io/address/0x853d955acef822db058eb8505911ed77f175b99e?a=0xb1748c79709f4ba2dd82834b8c82d4a505003f27) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0xb1748c79709f4ba2dd82834b8c82d4a505003f27: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,740,000: 579.99 ETH + 8 priced tokens = $8,919,778, of it $1,059 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts: FRAX $8.02M, ETH $893k, CRV $8k, sFRAX $1k. `value.usd` doesn't count compound3 collateral sFRAX $37.53M, FRAXfrxUSD $6.05M, uniswap3 FRAX $2.21M, WFRAX $1.61M, vlCVX CVX $740k, FXS $829k, uniswap3 USDC $417k. Prices outside our list: DefiLlama, at the block's time. It owes $19.99M.
- Shared keys: one forgery of four keys reaches these Safes too, with holdings from our list of 1 January where they are on it: 0xe0d77552 (gnosissafe-e0d77552-owner-ecdsa-keys); 0x8306300f (gnosissafe-8306300f-owner-ecdsa-keys); 0x56398b89, $1.5M.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). The owner 0x6e74053a paid in $1k; the owners took out $53k. 0x733371d7 paid in $371.8M, and gave an owner most of its ETH before that owner ran the Safe. 0x5180db02 paid in $285.0M, and gave an owner most of its ETH before that owner ran the Safe. 0xde789187, a wallet contract tied to the owners, paid in $16.9M; where that came from isn't read, so it doesn't count as theirs. Five former owners count as owners. Frax's own code lists this Safe as its Comptrollers (check named-by). Counted by who paid in, about 34 to 51% of today's money is the owners'. But the owners have very long histories, and how much only passed through them was not read.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
