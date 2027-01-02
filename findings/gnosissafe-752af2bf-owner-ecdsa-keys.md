---
id: gnosissafe-752af2bf-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-3 Safe"
status: confirmed
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x752af2bf9dbbc1105a83d2ca1ee8f1046d85b702"
  name: "GnosisSafe"
  project: hopr
  label:
  code: verified
  code_url: https://etherscan.io/address/0x752af2bf9dbbc1105a83d2ca1ee8f1046d85b702#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1757306
  whose: operator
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
  call: "0x752af2bf9dbbc1105a83d2ca1ee8f1046d85b702"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x752af2bf9dbbc1105a83d2ca1ee8f1046d85b702"
  fn: "getOwners()(address[])"
  is: ["0x50677b7e720102c5126e17f4485149208d3fce71", "0x8f7a2abbc8741572427e3426538cd516a41102f3", "0x5ab4f2a41deb3b925b23a3f7e00f206bed18abb3"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x50677b7e720102c5126e17f4485149208d3fce71"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x8f7a2abbc8741572427e3426538cd516a41102f3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x5ab4f2a41deb3b925b23a3f7e00f206bed18abb3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x752af2bf9dbbc1105a83d2ca1ee8f1046d85b702"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x752af2bf9dbbc1105a83d2ca1ee8f1046d85b702"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x752af2bf9dbbc1105a83d2ca1ee8f1046d85b702"
  fn: "nonce()(uint256)"
  is: 277
  says: "the Safe has run 277 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x752af2bf9dbbc1105a83d2ca1ee8f1046d85b702"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x752af2bf9dbbc1105a83d2ca1ee8f1046d85b702"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x752af2bf9dbbc1105a83d2ca1ee8f1046d85b702"]
  is: 1457533636923
  says: "the Safe holds 1,457,534 USDC"
  for: [what, evidence-3]
- id: taken
  call: "0x752af2bf9dbbc1105a83d2ca1ee8f1046d85b702"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000001535bc6513b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082c2ccfd6313d800e365121f2c0c497d3b0b0cef6e20544b3df73e595b1125a82f57f9ff685d2ef84ed75bfb2cf07214b379d4c46695e34d9d48321ef4256cf59e1c084ac1d080d2aff6b2295d03c8b6f12ba73ee8c19743d4c1c696143f060f646b7bd480eeecf95f64b0133fdf32609929cf3bde287edc386a7430559252cb7fc91c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x752af2bf9dbbc1105a83d2ca1ee8f1046d85b702":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the USDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x752af2bf9dbbc1105a83d2ca1ee8f1046d85b702"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000001535bc6513b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082c2ccfd6313d800e365121f2c0c497d3b0b0cef6e20544b3df73e595b1125a82f57f9ff685d2ef84ed75bfb2cf07214b379d4c46695e34d9d48321ef4256cf59e1c084ac1d080d2aff6b2295d03c8b6f12ba73ee8c19743d4c1c696143f060f646b7bd480eeecf95f64b0133fdf32609929cf3bde287edc386a7430559252cb7fc91c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x752af2bf9dbbc1105a83d2ca1ee8f1046d85b702"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000001535bc6513b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082c2ccfd6313d800e365121f2c0c497d3b0b0cef6e20544b3df73e595b1125a82f57f9ff685d2ef84ed75bfb2cf07214b379d4c46695e34d9d48321ef4256cf59e1c084ac1d080d2aff6b2295d03c8b6f12ba73ee8c19743d4c1c696143f060f646b7bd480eeecf95f64b0133fdf32609929cf3bde287edc386a7430559252cb7fc91c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x752af2bf9dbbc1105a83d2ca1ee8f1046d85b702":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x752af2bf9dbbc1105a83d2ca1ee8f1046d85b702"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000050677b7e720102c5126e17f4485149208d3fce71000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x752af2bf9dbbc1105a83d2ca1ee8f1046d85b702"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x752af2bf9dbbc1105a83d2ca1ee8f1046d85b702"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000050677b7e720102c5126e17f4485149208d3fce71000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0xdc035d45d973e3ec169d2276ddab16f1e407384f"
  fn: "balanceOf(address)(uint256)"
  args: ["0x752af2bf9dbbc1105a83d2ca1ee8f1046d85b702"]
  is: 300000000000000000000000
  says: "and 300,000 USDS"
  for: [what, notes]
- id: named
  ref: "https://github.com/hoprnet/hoprnet/blob/8dfe1ae6898799a48140ff6252492758c18aa347/.processes/wallets.md#L17"
  says: "HOPR's own wallet list names this Safe as its mainnet Association Safe"
  for: [project, whose, notes]
- id: payer-1
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000002923c1b5313f7375fdaee80b7745106debc1b53e", "0x000000000000000000000000752af2bf9dbbc1105a83d2ca1ee8f1046d85b702"]
  from: 26188740
  to: 26188740
  min: 1
  has: "000000000000000000000000000000000000000000000000000001176592e000"
  says: "GnosisDAO's LTF Safe paid 1,200,000 USDC for HOPR tokens"
  for: [whose, notes]
- id: mint-1
  logs: "0xf5581dfefd8fb0e4aec526be659cfab1f8c781da"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x000000000000000000000000752af2bf9dbbc1105a83d2ca1ee8f1046d85b702"]
  from: 16484307
  to: 16484307
  has: "00000000000000000000000000000000000000000002c1dc581118dc36340000"
  says: "the Safe minted 3,333,333 HOPR to itself"
  for: [whose, notes]
- id: mint-2
  logs: "0xf5581dfefd8fb0e4aec526be659cfab1f8c781da"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x000000000000000000000000752af2bf9dbbc1105a83d2ca1ee8f1046d85b702"]
  from: 16484342
  to: 16484342
  has: "0000000000000000000000000000000000000000001a5dcb365fc4166be00000"
  says: "the Safe minted 31,875,000 HOPR to itself"
  for: [whose, notes]
- id: mint-3
  logs: "0xf5581dfefd8fb0e4aec526be659cfab1f8c781da"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x000000000000000000000000752af2bf9dbbc1105a83d2ca1ee8f1046d85b702"]
  from: 19828955
  to: 19828955
  has: "0000000000000000000000000000000000000000001a5dcb365fc4166be00000"
  says: "the Safe minted 31,875,000 HOPR to itself"
  for: [whose, notes]
- id: mint-4
  logs: "0xf5581dfefd8fb0e4aec526be659cfab1f8c781da"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x000000000000000000000000752af2bf9dbbc1105a83d2ca1ee8f1046d85b702"]
  from: 22052595
  to: 22052595
  has: "0000000000000000000000000000000000000000001232ae63c59c6bd6000000"
  says: "the Safe minted 22,000,000 HOPR to itself"
  for: [whose, notes]
- id: minter
  call: "0xf5581dfefd8fb0e4aec526be659cfab1f8c781da"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6", "0x752af2bf9dbbc1105a83d2ca1ee8f1046d85b702"]
  is: true
  says: "the Safe itself holds the HOPR minter role"
  for: [whose, notes]
- id: old-wallet-hopr
  logs: "0xf5581dfefd8fb0e4aec526be659cfab1f8c781da"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000004f50ab4e931289344a57f2fe4bbd10546a6fdc17", "0x000000000000000000000000752af2bf9dbbc1105a83d2ca1ee8f1046d85b702"]
  from: 14397171
  to: 14397171
  has: "00000000000000000000000000000000000000000023e639f3aa9a4e76640000"
  says: "the old HOPR Association wallet sent 43,399,617 HOPR"
  for: [whose, notes]
- id: old-wallet-usdc
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000004f50ab4e931289344a57f2fe4bbd10546a6fdc17", "0x000000000000000000000000752af2bf9dbbc1105a83d2ca1ee8f1046d85b702"]
  from: 13864149
  to: 13864149
  has: "0000000000000000000000000000000000000000000000000000006ea2e4a60e"
  says: "the old HOPR Association wallet paid 475,179 USDC"
  for: [whose, notes]
- id: sale-98-hopr
  logs: "0xf5581dfefd8fb0e4aec526be659cfab1f8c781da"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000752af2bf9dbbc1105a83d2ca1ee8f1046d85b702", "0x000000000000000000000000849d52316331967b6ff1198e5e32a0eb168d039d"]
  from: 19828955
  to: 19828955
  has: "0000000000000000000000000000000000000000000fdc6f06d03ad7fa200000"
  says: "the Safe sent 19,174,856 HOPR to GnosisDAO's treasury Safe"
  for: [whose, notes]
- id: sale-98-usdc
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000849d52316331967b6ff1198e5e32a0eb168d039d", "0x000000000000000000000000752af2bf9dbbc1105a83d2ca1ee8f1046d85b702"]
  from: 19840344
  to: 19840344
  has: "0000000000000000000000000000000000000000000000000000015d3e5f0180"
  says: "GnosisDAO paid 1,499,990 USDC for the HOPR tokens"
  for: [whose, notes]
- id: sale-122-usdc-1
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000849d52316331967b6ff1198e5e32a0eb168d039d", "0x000000000000000000000000752af2bf9dbbc1105a83d2ca1ee8f1046d85b702"]
  from: 22289212
  to: 22289212
  has: "0000000000000000000000000000000000000000000000000000011764fa4980"
  says: "GnosisDAO paid 1,199,990 USDC, the first GIP-122 installment"
  for: [whose, notes]
- id: sale-122-usdc-2
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000a5c629e04e563355c30885b62928fd6e03558548", "0x000000000000000000000000752af2bf9dbbc1105a83d2ca1ee8f1046d85b702"]
  from: 24190322
  to: 24190322
  has: "000000000000000000000000000000000000000000000000000001176592e000"
  says: "GnosisDAO's staking Safe paid 1,200,000 USDC"
  for: [whose, notes]
- id: sale-122-usds
  logs: "0xdc035d45d973e3ec169d2276ddab16f1e407384f"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000849d52316331967b6ff1198e5e32a0eb168d039d", "0x000000000000000000000000752af2bf9dbbc1105a83d2ca1ee8f1046d85b702"]
  from: 24691920
  to: 24691920
  has: "00000000000000000000000000000000000000000000fe1c215e8f838e000000"
  says: "GnosisDAO paid 1,200,000 USDS for HOPR tokens"
  for: [whose, notes]
- id: same-owner-safe
  call: "0xa710c854ede0eeaf84ea272363083cfa547dd552"
  fn: "getOwners()(address[])"
  is: ["0x50677b7e720102c5126e17f4485149208d3fce71", "0x8f7a2abbc8741572427e3426538cd516a41102f3", "0x5ab4f2a41deb3b925b23a3f7e00f206bed18abb3"]
  says: "the Safe's large payee has the same three owners"
  for: [whose, notes]
- id: gnosisdao
  ref: "https://github.com/koeppelmann/GnosisDAO_treasury/blob/0c6ace4a728acfaf602d8693ce2eeff77fdf68e0/README.md#L22-L30"
  says: "a GnosisDAO treasury list names the three paying Safes: 0x849d5231, 0xa5c629e0 and 0x2923c1b5"
  for: [whose, notes]
- id: cow-usdc
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000009008d19f58aabd9ed0d60971565aa8510560ab41", "0x000000000000000000000000752af2bf9dbbc1105a83d2ca1ee8f1046d85b702"]
  from: 16484529
  to: 16484529
  has: "0000000000000000000000000000000000000000000000000000001264fb0cda"
  says: "a CoW Swap trade paid 79,004 USDC"
  for: [whose, notes]
- id: cow-usdc-2
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000009008d19f58aabd9ed0d60971565aa8510560ab41", "0x000000000000000000000000752af2bf9dbbc1105a83d2ca1ee8f1046d85b702"]
  from: 19717862
  to: 19718103
  count: 5
  says: "five more CoW Swap trades paid 234,959 USDC"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2d340-076a-741a-91db-e61f99e9db0d, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Owners, threshold 2 of 3, 1.3.0 selectors, no module or guard, and the simulation hold; HOPR's own mints, old wallet, GnosisDAO sale proceeds and trades back operator."
  claims: "153db3cf5dcb25bb16cd4f4cfb443463ce7a07c40497ad0a42c8564507476791"
related: []
---

## What happens

This Safe runs any transaction that two of its three owners sign. All three owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 1,457,534 USDC and 300,000 USDS.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x752af2bf9dbbc1105a83d2ca1ee8f1046d85b702#readProxyContract) needs two of its three owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [USDC](https://etherscan.io/address/0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48?a=0x752af2bf9dbbc1105a83d2ca1ee8f1046d85b702) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- Sourcify for 0x752af2bf9dbbc1105a83d2ca1ee8f1046d85b702: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,740,000: 0.04 ETH + 3 priced tokens = $1,757,306
- No module and no guard at the block: there is no canceller, guardian or pause to remove, and no other key set moves the money.
- The owner set never changed: one AddedOwner event at deployment and no RemovedOwner, so there are no former owners.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: USDC $1.5M, USDS $300k, HOPR $165k; $1.9M in all. `value.usd` counts only ETH and the tokens our tool prices, so it leaves out HOPR ($165k).
- Whose money: HOPR's own wallet list names this Safe its mainnet Association Safe (check named), the replacement of the old Association wallet 0x4f50ab4e. The Safe holds HOPR's minter role and minted 89,083,333 HOPR to itself (checks minter, mint-1 to mint-4); the old wallet sent 43,399,617 HOPR and 575,163 USDC (checks old-wallet-hopr, old-wallet-usdc); GnosisDAO's treasury paid 5,099,980 USDC and 1,200,000 USDS under GIP-98 and GIP-122 for HOPR tokens (checks gnosisdao, payer-1, sale-98-hopr, sale-98-usdc, sale-122-usdc-1, sale-122-usdc-2, sale-122-usds); CoW Swap trades paid in 79,004 USDC and 234,959 USDC (checks cow-usdc, cow-usdc-2). Its largest USDC recipient, 0xa710c854, has the same three owners. Parithosh's published 6.3M USDC total from the three GnosisDAO Safes is right; the split is 3,899,980 from 0x849d5231 (USDC and USDS), 1,200,000 from 0x2923c1b5 and 1,200,000 from 0xa5c629e0. Other accounts paid in USDC and USDT, the largest 0x29cbeb31 (400,000 USDC), 0x28c6c062 (250,000), 0xfab0fd79 (249,900), 0x2d5a6c2f (240,000) and 0xea71a145 (200,000); no owner paid in and no user deposited. The Safe is HOPR's own treasury and the issuer of HOPR, so the money it holds is its own, and the census counts a project's own treasury and an issuer's sale proceeds as the operator's (#6753).
- The simulation writes test keys into the owner list and changes nothing else.

### History

- 2027-01-01: filed for #6610, from the list of Safes of $1M to $2M without a card.
- 2027-01-01: `whose` is the operator: the project names this Safe as its own (#6610).
