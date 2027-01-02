---
id: gnosissafe-56398b89-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-5 Safe"
status: confirmed
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x56398b89d53e8731bca8c1b06886cfb14bd6b654"
  name: "GnosisSafe"
  project: iq
  label:
  code: verified
  code_url: https://etherscan.io/address/0x56398b89d53e8731bca8c1b06886cfb14bd6b654#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1502364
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
- id: swap-sel
  selector: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  fn: swapOwner(address,address,address)
  says: "the singleton's code holds swapOwner's selector 0xe318b52b"
  for: [action, notes]
- id: selfauth
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/common/SelfAuthorized.sol
  line: 8
  has: require(msg.sender == address(this), "GS031");
  says: authorized means a call from the Safe itself
  for: [action, justification]
- id: threshold
  call: "0x56398b89d53e8731bca8c1b06886cfb14bd6b654"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x56398b89d53e8731bca8c1b06886cfb14bd6b654"
  fn: "getOwners()(address[])"
  is: ["0x0bfda3970a72557a5c785c90b0d85aad092d5a3a", "0xcbc616d595d38483e6adc45c7e426f44bf230928", "0x17e06ce6914e3969f7bd37d8b2a563890ca1c96e", "0x9feab70f3c4a944b97b7565bac4991df5b7a69ff", "0xc8de9f45601da8c76158b8caf3e56e8a037f2228"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x0bfda3970a72557a5c785c90b0d85aad092d5a3a"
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
  code: "0x9feab70f3c4a944b97b7565bac4991df5b7a69ff"
  is: delegation
  says: "this owner has an EIP-7702 delegation; its ECDSA key still signs here"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xc8de9f45601da8c76158b8caf3e56e8a037f2228"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x56398b89d53e8731bca8c1b06886cfb14bd6b654"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x56398b89d53e8731bca8c1b06886cfb14bd6b654"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x56398b89d53e8731bca8c1b06886cfb14bd6b654"
  fn: "nonce()(uint256)"
  is: 651
  says: "the Safe has run 651 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x56398b89d53e8731bca8c1b06886cfb14bd6b654"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x56398b89d53e8731bca8c1b06886cfb14bd6b654"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xcf62f905562626cfcdd2261162a51fd02fc9c5b6"
  fn: "balanceOf(address)(uint256)"
  args: ["0x56398b89d53e8731bca8c1b06886cfb14bd6b654"]
  is: 3861034191348609800152837
  says: "the Safe holds 3,861,034 sfrxUSD"
  for: [what, evidence-3]
- id: taken
  call: "0x56398b89d53e8731bca8c1b06886cfb14bd6b654"
  data: "0x6a761202000000000000000000000000cf62f905562626cfcdd2261162a51fd02fc9c5b60000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000003319b1539ebaed9cf27050000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3d878ca9c58f086bf0d4836fc75b5f60b916c1b1119668e571f92cce06988863532159679e83505b611bb87fcf5fea56823c48b69e38392a77f21dbc4679a52d01c5b0a42c6b97a91ae88a091e4d442c3b505b9512bb54fd9e460cd5db0885633f63909a03f92fabf953d99b881fe4d05b0556b5cf3e68208f24247b22e9933b3531c0895620f8b287e28cfddc3af1d83d3bfebd0fa465057fbc7e99f84b3e4c8e2916820c3a6085455b75c6ad233cb2e45f874dbe48d22308fd7a11f0464e021a71a1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x56398b89d53e8731bca8c1b06886cfb14bd6b654":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the sfrxUSD to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x56398b89d53e8731bca8c1b06886cfb14bd6b654"
  data: "0x6a761202000000000000000000000000cf62f905562626cfcdd2261162a51fd02fc9c5b60000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000003319b1539ebaed9cf27050000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3d878ca9c58f086bf0d4836fc75b5f60b916c1b1119668e571f92cce06988863532159679e83505b611bb87fcf5fea56823c48b69e38392a77f21dbc4679a52d01c5b0a42c6b97a91ae88a091e4d442c3b505b9512bb54fd9e460cd5db0885633f63909a03f92fabf953d99b881fe4d05b0556b5cf3e68208f24247b22e9933b3531c0895620f8b287e28cfddc3af1d83d3bfebd0fa465057fbc7e99f84b3e4c8e2916820c3a6085455b75c6ad233cb2e45f874dbe48d22308fd7a11f0464e021a71a1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x56398b89d53e8731bca8c1b06886cfb14bd6b654"
  data: "0x6a761202000000000000000000000000cf62f905562626cfcdd2261162a51fd02fc9c5b60000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000003319b1539ebaed9cf27050000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3d878ca9c58f086bf0d4836fc75b5f60b916c1b1119668e571f92cce06988863532159679e83505b611bb87fcf5fea56823c48b69e38392a77f21dbc4679a52d01c5b0a42c6b97a91ae88a091e4d442c3b505b9512bb54fd9e460cd5db0885633f63909a03f92fabf953d99b881fe4d05b0556b5cf3e68208f24247b22e9933b3531c0895620f8b287e28cfddc3af1d83d3bfebd0fa465057fbc7e99f84b3e4c8e2916820c3a6085455b75c6ad233cb2e45f874dbe48d22308fd7a11f0464e021a71a1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x56398b89d53e8731bca8c1b06886cfb14bd6b654":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x56398b89d53e8731bca8c1b06886cfb14bd6b654"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000bfda3970a72557a5c785c90b0d85aad092d5a3a000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x56398b89d53e8731bca8c1b06886cfb14bd6b654"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x56398b89d53e8731bca8c1b06886cfb14bd6b654"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000bfda3970a72557a5c785c90b0d85aad092d5a3a000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  fn: "balanceOf(address)(uint256)"
  args: ["0x56398b89d53e8731bca8c1b06886cfb14bd6b654"]
  is: 3035371935
  says: "and 30.35 WBTC"
  for: [what, notes]
- id: named
  ref: "https://github.com/IQIndustries/mindswap-api/blob/783bfc167bad4d97a0ee8349966b61269678f9bf/api/iq-circulating.js#L26-L28"
  says: "IQ's own supply script reads this Safe as BrainDAO and takes its IQ balance out of IQ's circulating supply"
  for: [project, whose, notes]
- id: counts
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/a79855d33ba874417cf20326ac2d348f148bd163/money-owners/project-pages/README.md#L81-L83"
  says: "parithosh's counts: 2,753,317,671 IQ minted to it; 0xaca39b18 paid in 30 WBTC, 4,051 sfrxETH and 18M FRAX"
  for: [whose, notes]
- id: payer-1
  logs: "0x579cea1889991f68acc35ff5c3dd0621ff29b0c9"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x00000000000000000000000056398b89d53e8731bca8c1b06886cfb14bd6b654"]
  from: 13933697
  to: 13933697
  min: 1
  has: "0000000000000000000000000000000000000000026c62ad77dc602dae000000"
  says: "750,000,000 IQ were minted to this Safe"
  for: [whose, notes]
- id: aave4-supplied
  call: "0x94e7a5dcbe816e498b89ab752661904e2f56c485"
  fn: "getUserSuppliedAssets(uint256,address)(uint256)"
  args: [12, "0x56398b89d53e8731bca8c1b06886cfb14bd6b654"]
  is: 1091092362392750528359692
  says: "the Safe has 1,091,092 frxUSD lent on Aave v4"
  for: [what, notes]
- id: aave4-asset
  call: "0x94e7a5dcbe816e498b89ab752661904e2f56c485"
  data: "0x77778db3000000000000000000000000000000000000000000000000000000000000000c"
  is: "0x000000000000000000000000cacd6fd266af91b8aed52accc382b4e165586e29000000000000000000000000cca852bc40e560adc3b1cc58ca5b55638ce826c9000000000000000000000000000000000000000000000000000000000000000900000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000"
  says: "that reserve is frxUSD: the reserve's first word names it"
  for: [what, notes]
- id: aave4-debt
  call: "0x94e7a5dcbe816e498b89ab752661904e2f56c485"
  fn: "getUserTotalDebt(uint256,address)(uint256)"
  args: [12, "0x56398b89d53e8731bca8c1b06886cfb14bd6b654"]
  is: 0
  says: "the Safe owes nothing on that reserve"
  for: [notes]
- id: aave4-withdraw
  call: "0x94e7a5dcbe816e498b89ab752661904e2f56c485"
  data: "0x0ad58d2f000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000e70c3c48b51d483b6d0c00000000000000000000000056398b89d53e8731bca8c1b06886cfb14bd6b654"
  from: "0x56398b89d53e8731bca8c1b06886cfb14bd6b654"
  is: "0x00000000000000000000000000000000000000000000e4428a5aa11c8c2e784500000000000000000000000000000000000000000000e70c3c48b51d483b6d0c"
  says: "the Safe itself can withdraw all 1,091,092 frxUSD"
  for: [what, notes]
- id: aave4-withdraw-stranger
  call: "0x94e7a5dcbe816e498b89ab752661904e2f56c485"
  data: "0x0ad58d2f000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000e70c3c48b51d483b6d0c00000000000000000000000056398b89d53e8731bca8c1b06886cfb14bd6b654"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can withdraw it for the Safe"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2d34d-c7a2-76d2-ba8e-815a02a7d9c9, DeepSeek"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: 3-of-5 Safe with five ECDSA owners, no module or guard, ecrecover checks membership only, three test keys move the sfrxUSD and WBTC while the real owners refuse; IQ's own supply script and parithosh's counts back operator."
  claims: "1c0be8201a2a3480107418a224e61f1ebf1d33bfc0d4dadfb91f1563383d6c2a"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify --value equals the file; the Aave v4 reads match the text (1,091,092 frxUSD supplied, no debt, Safe can withdraw, stranger reverts); whose stays operator (own deposits); nothing else changed."
  claims: "08d00e72573575f8c6edfaf479442c46dba42165fa1239125596888d9cb7bdeb"
related: []
---

## What happens

This Safe runs any transaction that three of its five owners sign. All five owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 3,861,034 sfrxUSD, 30.35 WBTC and 1,091,092 frxUSD it has lent on Aave v4.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x56398b89d53e8731bca8c1b06886cfb14bd6b654#readProxyContract) needs three of its five owners; one of them carries an EIP-7702 delegation.
- In a simulation, three test keys in the owners' places make the Safe send all its [sfrxUSD](https://etherscan.io/address/0xcf62f905562626cfcdd2261162a51fd02fc9c5b6?a=0x56398b89d53e8731bca8c1b06886cfb14bd6b654) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- Sourcify for 0x56398b89d53e8731bca8c1b06886cfb14bd6b654: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,740,000: 25.99 ETH + 4 priced tokens = $1,502,364, of it $1 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money. The card names no canceller, guardian or pause, so there is nothing of the kind for forged keys to remove.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: sfrxUSD $4.7M, WBTC $1.5M, IQ $323k, KRWQ $140k, KRWQfrxUS $84k, ETH $40k, frxUSD $36k; $6.9M in all, beside what it lends on Aave v4 (next point). `value.usd` counts only ETH and the tokens our tool prices, so it leaves out sfrxUSD ($4.7M), IQ ($323k), KRWQ ($140k), KRWQfrxUS ($84k), frxUSD ($36k).
- Lent on Aave v4, which our tool doesn't read: 1,091,092 frxUSD on reserve 12 of spoke 0x94e7a5dc, with nothing owed there (aave4-supplied, aave4-asset, aave4-debt). The Safe can withdraw all of it and a stranger can't (aave4-withdraw, aave4-withdraw-stranger). `value.usd` leaves it out.
- Whose money: IQ's own supply script names this Safe BrainDAO and takes its IQ balance out of IQ's circulating supply (check named). Parithosh's counts to block 26,740,000 (check counts): 2,753,317,671 IQ were minted to it; 0xaca39b18 paid in 30 WBTC, 4,051 sfrxETH, 18,065,811 FRAX and 3,273,980,206 IQ; exchange accounts paid the rest of its IQ. A project's own treasury or budget is its own money (the census on #6753), so the money is read as the operator's.
- The simulation writes test keys into the owner list and changes nothing else.

### History

- 2027-01-01: filed for #6610, from the list of Safes of $1M to $2M without a card.
- 2027-01-01: `whose` is the operator: the project names this Safe as its own (#6610).
- 2027-01-01: confirmed; owners, threshold and the run re-read at block 26,740,000, whose read from the project's own supply script and parithosh's counts.
- 2027-01-02: the front, a check and the notes name the 1,091,092 frxUSD it has lent on Aave v4, which the filing had missed (#7515).
