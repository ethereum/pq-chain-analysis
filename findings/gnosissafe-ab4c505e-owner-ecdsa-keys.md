---
id: gnosissafe-ab4c505e-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can take the money of this 2-of-4 Safe"
status: confirmed
severity: MEDIUM
justification: "Two forged owner keys move what it holds; its owners can disable the module and change signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xab4c505e70b9abed3527911b42d72611a604abb5"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xab4c505e70b9abed3527911b42d72611a604abb5#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 61831
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Disable the allowance module, or give it post-quantum delegates; then swap each owner for a post-quantum signer contract."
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
  call: "0xab4c505e70b9abed3527911b42d72611a604abb5"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xab4c505e70b9abed3527911b42d72611a604abb5"
  fn: "getOwners()(address[])"
  is: ["0x7aa107f7d86f3595045674442cb9e7174b740574", "0x5350aa5a46bf36e6c99f8302d7f80e09de3f0854", "0xee9ac3945ce71d4fdda6b08e5b4ff9a04eeca413", "0xe031dd5711f207b2f30143c193182eb547e0aa38"]
  says: "the four owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x7aa107f7d86f3595045674442cb9e7174b740574"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x5350aa5a46bf36e6c99f8302d7f80e09de3f0854"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xee9ac3945ce71d4fdda6b08e5b4ff9a04eeca413"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xe031dd5711f207b2f30143c193182eb547e0aa38"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xab4c505e70b9abed3527911b42d72611a604abb5"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0xab4c505e70b9abed3527911b42d72611a604abb5"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xab4c505e70b9abed3527911b42d72611a604abb5"
  fn: "nonce()(uint256)"
  is: 196
  says: "the Safe has run 196 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0xab4c505e70b9abed3527911b42d72611a604abb5"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled: the Allowance Module"
  for: [what, action, notes]
- id: allow-delegates
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getDelegates(address,uint48,uint8)(address[],uint48)"
  args: ["0xab4c505e70b9abed3527911b42d72611a604abb5", 0, 50]
  is: [["0x5350aa5a46bf36e6c99f8302d7f80e09de3f0854", "0xee9ac3945ce71d4fdda6b08e5b4ff9a04eeca413"], 0]
  says: "two accounts may send from it"
  for: [what, action, notes]
- id: allow-delegate-1
  code: "0x5350aa5a46bf36e6c99f8302d7f80e09de3f0854"
  is: empty
  says: "0x5350aa5a has no code: a plain key"
  for: [what, action, notes]
- id: allow-1-steth
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0xab4c505e70b9abed3527911b42d72611a604abb5", "0x5350aa5a46bf36e6c99f8302d7f80e09de3f0854", "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"]
  is: [10000000000000000000, 0, 1440, 29975695, 1]
  says: "0x5350aa5a may send 10 stETH a day"
  for: [what, action, notes]
- id: allow-delegate-2
  code: "0xee9ac3945ce71d4fdda6b08e5b4ff9a04eeca413"
  is: empty
  says: "0xee9ac394 has no code: a plain key"
  for: [what, action, notes]
- id: allow-2-steth
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0xab4c505e70b9abed3527911b42d72611a604abb5", "0xee9ac3945ce71d4fdda6b08e5b4ff9a04eeca413", "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"]
  is: [10000000000000000000, 0, 1440, 29974912, 1]
  says: "0xee9ac394 may send 10 stETH a day"
  for: [what, action, notes]
- id: allow-ecdsa
  source: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  file: AlowanceModule.sol
  line: 270
  has: "owner = ecrecover(keccak256(transferHashData), v, r, s);"
  says: "a delegate's signature is recovered with ECDSA"
  for: [what, notes]
- id: module-off
  call: "0xab4c505e70b9abed3527911b42d72611a604abb5"
  data: "0xe009cfde0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000cfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  from: "0xab4c505e70b9abed3527911b42d72611a604abb5"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0xab4c505e70b9abed3527911b42d72611a604abb5"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x0b925ed163218f6662a35e0f0371ac234f9e9371"
  fn: "balanceOf(address)(uint256)"
  args: ["0xab4c505e70b9abed3527911b42d72611a604abb5"]
  is: 807786568099417681658
  says: "the Safe holds 808 aEthwstETH"
  for: [what, evidence-3]
- id: taken
  call: "0xab4c505e70b9abed3527911b42d72611a604abb5"
  data: "0x6a7612020000000000000000000000000b925ed163218f6662a35e0f0371ac234f9e93710000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000af29298f6626b7bbe000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082a071c566434ac49c7cbffa6d77e013c42c912a158a84ca6541c0964b73c2571371a2478b5306ff97931da4c91f170c9a79ce638c8f5cebd19f513c63fb52dcfb1cb4de140eeed71d215348175d392b19254c6aebf53b0b67f8ec17c83e1d1602fa00643fe82d137e51bef6f06eccecf08b389b4a178fb807f12bc2ec623f6542ba1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xab4c505e70b9abed3527911b42d72611a604abb5":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send 202 of the aEthwstETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xab4c505e70b9abed3527911b42d72611a604abb5"
  data: "0x6a7612020000000000000000000000000b925ed163218f6662a35e0f0371ac234f9e93710000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000af29298f6626b7bbe000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082a071c566434ac49c7cbffa6d77e013c42c912a158a84ca6541c0964b73c2571371a2478b5306ff97931da4c91f170c9a79ce638c8f5cebd19f513c63fb52dcfb1cb4de140eeed71d215348175d392b19254c6aebf53b0b67f8ec17c83e1d1602fa00643fe82d137e51bef6f06eccecf08b389b4a178fb807f12bc2ec623f6542ba1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xab4c505e70b9abed3527911b42d72611a604abb5"
  data: "0x6a7612020000000000000000000000000b925ed163218f6662a35e0f0371ac234f9e93710000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000af29298f6626b7bbe000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082a071c566434ac49c7cbffa6d77e013c42c912a158a84ca6541c0964b73c2571371a2478b5306ff97931da4c91f170c9a79ce638c8f5cebd19f513c63fb52dcfb1cb4de140eeed71d215348175d392b19254c6aebf53b0b67f8ec17c83e1d1602fa00643fe82d137e51bef6f06eccecf08b389b4a178fb807f12bc2ec623f6542ba1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xab4c505e70b9abed3527911b42d72611a604abb5":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xab4c505e70b9abed3527911b42d72611a604abb5"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000007aa107f7d86f3595045674442cb9e7174b740574000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xab4c505e70b9abed3527911b42d72611a604abb5"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xab4c505e70b9abed3527911b42d72611a604abb5"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000007aa107f7d86f3595045674442cb9e7174b740574000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0xab4c505e70b9abed3527911b42d72611a604abb5"]
  is: [155272758425560, 82038842095476, 40626637060716, 8200, 7900, 1551992430131829149]
  says: "Aave counts $1.6M of this Safe's deposits and $0.8M of its debt"
  for: [what, justification, notes]
- id: validators
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c4665a9439485c1e5ceafdb5700693579dd07aea/validator-withdrawals/validators/ab4c505e.tsv"
  says: "the Safe's 31 active validators at the block, with 992 ETH; the credentials name this Safe"
  for: [what, evidence-3, notes]
- id: beacon-root
  call: "0x000f3df6d732807ef1319fb7b8bb8522d0beac02"
  data: "0x000000000000000000000000000000000000000000000000000000006b341ed7"
  is: "0xee2eeb14d50708a5f3168f3aeafe4bb82bcb5f9cc4027bb7b7fd9954be61572d"
  says: "the chain names the same beacon block as the validators' record"
  for: [notes]
- id: exits-run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c4665a9439485c1e5ceafdb5700693579dd07aea/validator-withdrawals/exits-all.txt"
  says: "two test keys order all 31 validators to exit, then send away the ETH and the stake; with one key fewer it is refused"
  for: [what, evidence-3, notes]
- id: exits-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c4665a9439485c1e5ceafdb5700693579dd07aea/validator-withdrawals/All.t.sol"
  says: "the test behind that output"
  for: [notes]
- id: exit-queue
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c4665a9439485c1e5ceafdb5700693579dd07aea/validator-withdrawals/README.md"
  says: "how long exits and merges wait, by the consensus spec and the exits scheduled at the block"
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2b4f2-2cf7-77de-be41-04e0fefdb49b, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the Safe's owners and threshold, each owner a plain key, every module or guard read as a side authority the Safe can disable, the forged-owner runs and the swap runs, all re-read; whose read under the census's ruling of 17:10 on #6709 from the Safe's whole life, matching a count of its transfers by counterpart, and nothing on the card or on chain contradicts it; MEDIUM: the owners can swap in post-quantum contract owners and disable the modules"
  claims: "0ca67c60ef59961c2f78b5e05aeabdc8d1e2065cae6a5322c06d04bc99f4170a"
- who: "skylenet:T-01a2b4f2-2cf7-77de-be41-04e0fefdb49b, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the Safe's owners and threshold, each owner a plain key, every module or guard read as a side authority the Safe can disable, the forged-owner runs and the swap runs, all re-read; whose: mixed, with the figures of the recount on #6709 that main now carries, and nothing on the card or on chain contradicts it; MEDIUM: the owners can swap in post-quantum contract owners and disable the modules"
  claims: "2a2b05b4d643e8ef370ab7ea18db0274ddc3202701ab498fcf762749664ce755"
- who: "skylenet:T-01a2c9f8-2568-7686-b8d3-a18a7f0e29c5, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 38 checks re-run ok: 2-of-4 plain-key Safe, 31 validators (992.26 ETH) with withdrawal credentials to the Safe, exit run, Allowance Module and Aave debt backed."
  claims: "038785d7bf5b3354acf8db0053e039d07d13b51fba68ce1f7b06c4691ddd0f8d"
related: []
---

## What happens

This Safe obeys two of its four owners, all ECDSA keys. A quantum attacker who derives two takes what it holds, above all 808 aEthwstETH less $0.8M it owes Aave. It can also order the exit of validators with 992 ETH. Two owners can each send 10 stETH a day alone, through its Allowance Module.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xab4c505e70b9abed3527911b42d72611a604abb5#readProxyContract) needs two of its four owners, none with code. On a fork, two test keys also order [all 31 validators](https://github.com/ethereum/pq-chain-analysis/blob/c4665a9439485c1e5ceafdb5700693579dd07aea/validator-withdrawals/exits-all.txt) to exit; [their withdrawals](https://github.com/ethereum/pq-chain-analysis/blob/c4665a9439485c1e5ceafdb5700693579dd07aea/validator-withdrawals/validators/ab4c505e.tsv) pay out to this Safe.
- In a simulation, two test keys in the owners' places make the Safe send 202 [aEthwstETH](https://etherscan.io/address/0x0b925ed163218f6662a35e0f0371ac234f9e9371?a=0xab4c505e70b9abed3527911b42d72611a604abb5) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

The Safe is also the withdrawal address of 31 validators. A withdrawal address can order an exit without the validator's key (EIP-7002). The exits already scheduled fill about 20 days, then come a fixed delay of 1.1 days and up to about six days until the sweep pays it out. The wait is no defence: nothing in the spec undoes an accepted exit, and the attacker holds the Safe when the ETH arrives.

What the beacon chain does with the order follows from its spec and wasn't run.

### Checks

- `value.usd` doesn't count the 992.26 ETH in validators (census ruling on #209, 2026-12-31).
- Sourcify for 0xab4c505e70b9abed3527911b42d72611a604abb5: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 1.65 ETH + 3 priced tokens = $61,831
- Allowance Module: 0x5350aa5a (a key) may send 10 stETH a day; 0xee9ac394 (a key) may send 10 stETH a day.
- Both delegates are owners. The module keeps obeying those keys when the owners change, so it has to be disabled too. No guard is set.
- Aave counts $1.6M of deposits against $0.8M of debt, so $0.7M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.
- Whose money: read from an index of the chain up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and about 280 tokens at the block's prices, what a protocol paid straight to an owner, and what others supplied for the Safe. The owners' accounts paid in $985k and took out $1.8M. 0x51d67966 left $3.4M, and it had sent ETH to an owner who then ran the Safe. Other accounts left $2.3M, the largest 0xac20dba7 with $963k, and nothing shows whose that is.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` read from the Safe's whole life, by the census's ruling on #6709.
- 2026-12-31: `whose` kept, amounts recounted: payers read again by full address, equal payments each counted (#6709).
- 2026-12-31: #6716: confirmed again after the recount by a second reader (not the finder): owners, threshold and each module or guard read as side authorities, every check re-read; MEDIUM stands.
- 2026-12-31: the validators' stake added (#6709).
