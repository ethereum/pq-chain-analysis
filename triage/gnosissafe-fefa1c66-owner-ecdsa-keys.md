---
id: gnosissafe-fefa1c66-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can take the money of this 2-of-4 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move what it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xfefa1c66ce1522efbb0d5189ba702e76e6bcaf3c"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xfefa1c66ce1522efbb0d5189ba702e76e6bcaf3c#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 2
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
  call: "0xfefa1c66ce1522efbb0d5189ba702e76e6bcaf3c"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xfefa1c66ce1522efbb0d5189ba702e76e6bcaf3c"
  fn: "getOwners()(address[])"
  is: ["0x93a53ff6f963cd2bf69ac57ed7bdabb897668d6f", "0x2fce55e9f3d2bc1daffc2cddab4cf7593e9a3424", "0x69e8372ed157e9b93145ae6ad189debb1689b6b1", "0x0fc4b69958cb2fa320a96d54168b89953a953fbf"]
  says: "the four owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x93a53ff6f963cd2bf69ac57ed7bdabb897668d6f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x2fce55e9f3d2bc1daffc2cddab4cf7593e9a3424"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x69e8372ed157e9b93145ae6ad189debb1689b6b1"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x0fc4b69958cb2fa320a96d54168b89953a953fbf"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xfefa1c66ce1522efbb0d5189ba702e76e6bcaf3c"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0xfefa1c66ce1522efbb0d5189ba702e76e6bcaf3c"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xfefa1c66ce1522efbb0d5189ba702e76e6bcaf3c"
  fn: "nonce()(uint256)"
  is: 164
  says: "the Safe has run 164 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xfefa1c66ce1522efbb0d5189ba702e76e6bcaf3c"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xfefa1c66ce1522efbb0d5189ba702e76e6bcaf3c"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x5c647ce0ae10658ec44fa4e11a51c96e94efd1dd"
  fn: "balanceOf(address)(uint256)"
  args: ["0xfefa1c66ce1522efbb0d5189ba702e76e6bcaf3c"]
  is: 3129802623
  says: "the Safe holds 31.30 aEthcbBTC"
  for: [what, evidence-3]
- id: taken
  call: "0xfefa1c66ce1522efbb0d5189ba702e76e6bcaf3c"
  data: "0x6a7612020000000000000000000000005c647ce0ae10658ec44fa4e11a51c96e94efd1dd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000002ea33fdf000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082bdeeedfdeb94042a9845f889b28fac6b6ae12b59a9291c83cc37f9fc48e9fd9667be8abb6ba76397f06611364a2d13aa3c745890e4345e14317d542316fb6a901c9dcf68ef782a3ac28a583c4b54718f47811bbb74d552e0edbf58a1e8d4ca4d0e10665b20b26b3eae3c8e1d42f7a382b1ab9d74830ec6d4a0c93ba65b0c2d7aa81c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xfefa1c66ce1522efbb0d5189ba702e76e6bcaf3c":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send 7.82 of the aEthcbBTC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xfefa1c66ce1522efbb0d5189ba702e76e6bcaf3c"
  data: "0x6a7612020000000000000000000000005c647ce0ae10658ec44fa4e11a51c96e94efd1dd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000002ea33fdf000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082bdeeedfdeb94042a9845f889b28fac6b6ae12b59a9291c83cc37f9fc48e9fd9667be8abb6ba76397f06611364a2d13aa3c745890e4345e14317d542316fb6a901c9dcf68ef782a3ac28a583c4b54718f47811bbb74d552e0edbf58a1e8d4ca4d0e10665b20b26b3eae3c8e1d42f7a382b1ab9d74830ec6d4a0c93ba65b0c2d7aa81c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xfefa1c66ce1522efbb0d5189ba702e76e6bcaf3c"
  data: "0x6a7612020000000000000000000000005c647ce0ae10658ec44fa4e11a51c96e94efd1dd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000002ea33fdf000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082bdeeedfdeb94042a9845f889b28fac6b6ae12b59a9291c83cc37f9fc48e9fd9667be8abb6ba76397f06611364a2d13aa3c745890e4345e14317d542316fb6a901c9dcf68ef782a3ac28a583c4b54718f47811bbb74d552e0edbf58a1e8d4ca4d0e10665b20b26b3eae3c8e1d42f7a382b1ab9d74830ec6d4a0c93ba65b0c2d7aa81c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xfefa1c66ce1522efbb0d5189ba702e76e6bcaf3c":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xfefa1c66ce1522efbb0d5189ba702e76e6bcaf3c"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000093a53ff6f963cd2bf69ac57ed7bdabb897668d6f000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xfefa1c66ce1522efbb0d5189ba702e76e6bcaf3c"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xfefa1c66ce1522efbb0d5189ba702e76e6bcaf3c"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000093a53ff6f963cd2bf69ac57ed7bdabb897668d6f000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0xfefa1c66ce1522efbb0d5189ba702e76e6bcaf3c"]
  is: [149754357732936, 93861224903024, 27439804860654, 8500, 8100, 1356163892006640117]
  says: "Aave counts $1.5M of this Safe's deposits and $0.9M of its debt"
  for: [what, justification, notes]
- id: debt-spark
  call: "0xc13e21b648a5ee794902342038ff3adab66be987"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0xfefa1c66ce1522efbb0d5189ba702e76e6bcaf3c"]
  is: [32254833985616, 17833515801900, 9350858281177, 8528, 8428, 1542428466068501530]
  says: "Spark counts $0.3M of this Safe's deposits and $0.2M of its debt"
  for: [what, justification, notes]
- id: holds-2
  call: "0x59cd1c87501baa753d0b5b5ab5d8416a45cd71db"
  fn: "balanceOf(address)(uint256)"
  args: ["0xfefa1c66ce1522efbb0d5189ba702e76e6bcaf3c"]
  is: 172889783961124019966
  says: "the Safe holds 173 spWETH"
  for: [what, notes]
- id: taken-2
  call: "0xfefa1c66ce1522efbb0d5189ba702e76e6bcaf3c"
  data: "0x6a76120200000000000000000000000059cd1c87501baa753d0b5b5ab5d8416a45cd71db0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c00000000000000000000000000000000000000000000000257d4f9a03634c7bf0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000820792117c7d2fa4342eb6980142264706c2f50d61c50f9d776d7a8f0b5209637c3c20d857c1ba3ee28817bdce22732d6e5e37b67e6de06b12a7c0b2e0460f49a31be28894406a2214012c5bf8d01a2be2583dbc8622dff06b993a401bc511419f34402c1e53985b0b33bfacbba1b831e9da5935343f7db36651463f0ab740ef95bb1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xfefa1c66ce1522efbb0d5189ba702e76e6bcaf3c":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send 43.22 spWETH to a stranger"
  for: [what, notes]
- id: busy-payer
  nonce: "0xc9f5296eb3ac266c94568d790b6e91eba7d76a11"
  min: 500000
  says: "0xc9f5296e, the largest payer, has sent over 500,000 transactions"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2c8e7-1289-74e3-bb66-55157c0c84dd, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 2-of-4 Safe with four plain ECDSA owners, no module or guard; simulation sends 7.82 aEthcbBTC with two test keys, one-short and real owners refuse."
  claims: "12810647e3cdf439b3f6f6ac81aec4a0f6856be38271c4fb73a8c2491955f9c3"
- who: "skylenet:T-01a2cae1-61fd-7188-b1af-3e74b5fad06c, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the new 173 spWETH holding and $0.9M Aave and $0.2M Spark debts match the balance, debt and test-run checks; whose mixed follows from the owners' payments and other payers."
  claims: "24850e5aa70992bc3b0aaf1cdc96ea838ec5879b24b2f6cb0a7b78dad6916111"
related: []
---

## What happens

This Safe runs any transaction that two of its four owners sign. All four owners are ECDSA keys. A quantum attacker who derives two of them can take what it holds, above all 31.30 aEthcbBTC and 173 spWETH, less the $0.9M it owes Aave and $0.2M it owes Spark.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xfefa1c66ce1522efbb0d5189ba702e76e6bcaf3c#readProxyContract) needs two of its four owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send 7.82 [aEthcbBTC](https://etherscan.io/address/0x5c647ce0ae10658ec44fa4e11a51c96e94efd1dd?a=0xfefa1c66ce1522efbb0d5189ba702e76e6bcaf3c) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- Sourcify for 0xfefa1c66ce1522efbb0d5189ba702e76e6bcaf3c: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 0.00 ETH + 1 priced token = $2
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 31.30 aEthcbBTC ($1.5M), 173 spWETH ($0.3M), 1.20 spcbBTC ($57k). It owes $0.9M to Aave and $0.2M to Spark. `value.usd` counts only ETH and the tokens our tool prices. The other prices are DefiLlama's or the protocols' own at the block.
- Aave counts $1.5M of deposits against $0.9M of debt, so $0.6M there is the Safe's own.
- Spark counts $0.3M of deposits against $0.2M of debt, so $0.1M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.
- Whose money: Etherscan's full lists up to block 26,738,500, replayed in order at that block's prices, not re-run here. 0xc9f5296e left $11.5M, 0xa9d1e08c $4.8M and Safe 0x12eaa590 $2.4M. No owner paid in from its own account. 0xc9f5296e has sent 509,452 transactions (check busy-payer) and deals with hundreds of accounts: from block 18,000,115 to 18,095,506 it sent 595 token payments to 304 of them. It gave owners ETH too, but such an account sends ETH to whoever withdraws from it, so that ties it to nobody. So nothing of what the Safe holds is shown to be an owner's, by any of three accountings.

### Questions

- Whose money is it: the owners' own, or held for others? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-31: `whose` changed from open to mixed: payers read again by full address, equal payments each counted (#6709).
- 2026-12-31: the front names the largest holdings and the debt, from the scan for #6709.
- 2027-01-01: `whose` left open and the card back to a candidate: the owners' share of what it holds now is under 1% (#6921).
