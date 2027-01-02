---
id: safeproxy-f087c8d7-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-3 Safe"
status: confirmed
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xf087c8d712130ccae3ff73f0523a177f5733204e"
  name: "SafeProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf087c8d712130ccae3ff73f0523a177f5733204e#code
  proxy_of: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1740982
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace each ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes32,bytes)."
evidence_level: executed
checks:
- id: exec
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 147
  has: checkSignatures(msg.sender, txHash, signatures);
  says: execTransaction checks the owners' signatures over the transaction hash
  for: [what, justification]
- id: exec-call
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 180
  has: success = execute(to, value, data, operation,
  says: then it executes whatever call or delegatecall the owners signed
  for: [what, justification]
- id: ecdsa
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 336
  has: currentOwner = ecrecover(dataHash, uint8(v), r, s);
  says: an owner's signature is recovered with ECDSA
  for: [what, evidence-1, justification]
- id: ethsign
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 332
  has: currentOwner = ecrecover(keccak256(abi.encodePacked(
  says: an eth_sign signature is recovered with ECDSA too
  for: [evidence-1, notes]
- id: isowner
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 338
  has: owners[currentOwner] == address(0)
  says: each recovered or named address must be an owner
  for: [what, evidence-1, justification]
- id: approve
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 328
  has: if (executor != currentOwner && approvedHashes[currentOwner][dataHash] == 0)
  says: an owner also counts if it sends the transaction or approved the hash on-chain
  for: [notes]
- id: erc1271
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 270
  has: ISignatureValidator(owner).isValidSignature(dataHash, contractSignature) != EIP1271_MAGIC_VALUE
  says: a contract owner is asked through isValidSignature(bytes32,bytes) with the full signature
  for: [action, justification, notes]
- id: magic
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 7
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x1626ba7e;
  says: the answer it wants is the final ERC-1271 magic value
  for: [action, notes]
- id: magic-code
  bytecode: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  has: 631626ba7e
  says: the singleton's code holds the final ERC-1271 selector
  for: [action, notes]
- id: legacy-absent
  bytecode: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  has: 20c13b0b
  absent: true
  says: the singleton's code does not hold the legacy isValidSignature(bytes,bytes) value
  for: [action, notes]
- id: swap
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/base/OwnerManager.sol
  lines:
  - 90
  - 102
  has: owners[newOwner] = owners[oldOwner]; owners[prevOwner] = newOwner; owners[oldOwner] = address(0);
  says: swapOwner puts a new owner in place of an old one
  for: [action, justification]
- id: swap-auth
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/base/OwnerManager.sol
  line: 90
  has: function swapOwner(address prevOwner, address oldOwner, address newOwner) public override authorized
  says: swapOwner is authorized only
  for: [action]
- id: self
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/common/SelfAuthorized.sol
  line: 12
  has: if (msg.sender != address(this)) revertWithError("GS031");
  says: authorized functions run only when the Safe calls itself, that is through an owner-approved transaction
  for: [action, justification]
- id: threshold
  call: "0xf087c8d712130ccae3ff73f0523a177f5733204e"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xf087c8d712130ccae3ff73f0523a177f5733204e"
  fn: "getOwners()(address[])"
  is: ["0xf57545e7db2edd4a853ac2bdd8dcc1807d764f54", "0x19603fe9eef9386719a1f4fc6f8c131ec9eaa2da", "0x05925c771bccf21d285116830b882b906bab40c9"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xf57545e7db2edd4a853ac2bdd8dcc1807d764f54"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x19603fe9eef9386719a1f4fc6f8c131ec9eaa2da"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x05925c771bccf21d285116830b882b906bab40c9"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xf087c8d712130ccae3ff73f0523a177f5733204e"
  fn: "VERSION()(string)"
  is: "1.5.0"
  says: "the Safe runs version 1.5.0"
  for: [notes]
- id: singleton
  storage: "0xf087c8d712130ccae3ff73f0523a177f5733204e"
  slot: "0x0"
  is: "0x000000000000000000000000ff51a5898e281db6dfc7855790607438df2ca44b"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xf087c8d712130ccae3ff73f0523a177f5733204e"
  fn: "nonce()(uint256)"
  is: 9
  says: "the Safe has run 9 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xf087c8d712130ccae3ff73f0523a177f5733204e"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xf087c8d712130ccae3ff73f0523a177f5733204e"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xe2e7a17dff93280dec073c995595155283e3c372"
  fn: "balanceOf(address)(uint256)"
  args: ["0xf087c8d712130ccae3ff73f0523a177f5733204e"]
  is: 1662491845828
  says: "the Safe holds 1,662,492 spUSDT"
  for: [what, evidence-3]
- id: taken
  call: "0xf087c8d712130ccae3ff73f0523a177f5733204e"
  data: "0x6a761202000000000000000000000000e2e7a17dff93280dec073c995595155283e3c3720000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000183143c64c4000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082a94b23a30b196795b7e5929eafcc5a6ba816704228af6d907b8cb771fc8e955872358f7d920e4d24833e59a0bcddf360d78a7a06368fbd5a01b597278c1d900a1bbf3adfd646fd4518bfa85392d4da6c0550ee80176dab254542cc17a0f93bd5f061ab55a782995244f5a1047e76f6780d89f4c9795307b1bc4292cd367c18fccd1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xf087c8d712130ccae3ff73f0523a177f5733204e":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the spUSDT to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xf087c8d712130ccae3ff73f0523a177f5733204e"
  data: "0x6a761202000000000000000000000000e2e7a17dff93280dec073c995595155283e3c3720000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000183143c64c4000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082a94b23a30b196795b7e5929eafcc5a6ba816704228af6d907b8cb771fc8e955872358f7d920e4d24833e59a0bcddf360d78a7a06368fbd5a01b597278c1d900a1bbf3adfd646fd4518bfa85392d4da6c0550ee80176dab254542cc17a0f93bd5f061ab55a782995244f5a1047e76f6780d89f4c9795307b1bc4292cd367c18fccd1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xf087c8d712130ccae3ff73f0523a177f5733204e"
  data: "0x6a761202000000000000000000000000e2e7a17dff93280dec073c995595155283e3c3720000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000183143c64c4000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082a94b23a30b196795b7e5929eafcc5a6ba816704228af6d907b8cb771fc8e955872358f7d920e4d24833e59a0bcddf360d78a7a06368fbd5a01b597278c1d900a1bbf3adfd646fd4518bfa85392d4da6c0550ee80176dab254542cc17a0f93bd5f061ab55a782995244f5a1047e76f6780d89f4c9795307b1bc4292cd367c18fccd1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xf087c8d712130ccae3ff73f0523a177f5733204e":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xf087c8d712130ccae3ff73f0523a177f5733204e"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000f57545e7db2edd4a853ac2bdd8dcc1807d764f54000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xf087c8d712130ccae3ff73f0523a177f5733204e"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xf087c8d712130ccae3ff73f0523a177f5733204e"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000f57545e7db2edd4a853ac2bdd8dcc1807d764f54000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: payer-funded-owner
  tx: "0x08fdae21ee3ee36af5f348266a20a3a3f58603039870ee208b21d14792c9e953"
  to: "0xf57545e7db2edd4a853ac2bdd8dcc1807d764f54"
  ok: true
  says: "0x3c55c01d sent 0.01 ETH to owner 0xf57545e7 with this transaction"
  for: [whose, notes]
- id: owner-ran-safe
  tx: "0xd265952e8ecd4fc304fb703e80ca64cca734108ff7853c015c15f3eea85fc1ca"
  to: "0xf087c8d712130ccae3ff73f0523a177f5733204e"
  ok: true
  says: "owner 0xf57545e7 ran a transaction of the Safe after that"
  for: [whose, notes]
- id: paid-by-owner-1
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x00000000000000000000000005925c771bccf21d285116830b882b906bab40c9", "0x000000000000000000000000f087c8d712130ccae3ff73f0523a177f5733204e"]
  from: 26434150
  to: 26434150
  min: 1
  has: "000000000000000000000000000000000000000000000000000000c83bfe9800"
  says: "owner 0x05925c77 paid 860,000 USDT into the Safe"
  for: [whose, notes]
- id: paid-by-owner-2
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x00000000000000000000000005925c771bccf21d285116830b882b906bab40c9", "0x000000000000000000000000f087c8d712130ccae3ff73f0523a177f5733204e"]
  from: 26428095
  to: 26428095
  min: 1
  has: "000000000000000000000000000000000000000000000000000000174876e800"
  says: "owner 0x05925c77 paid 100,000 USDT into the Safe"
  for: [whose, notes]
- id: paid-by-funder-3
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000003c55c01d4eda1106a29a411070210083bc67dad6", "0x000000000000000000000000f087c8d712130ccae3ff73f0523a177f5733204e"]
  from: 26606075
  to: 26606075
  min: 1
  has: "000000000000000000000000000000000000000000000000000000b2614a6327"
  says: "0x3c55c01d paid 766,136 USDT into the Safe"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2c8e7-1289-74e3-bb66-55157c0c84dd, DeepSeek"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 2-of-3 Safe, three plain ECDSA owners; two test keys send all 1,662,492 spUSDT, refused with real owners and one key short; no module or guard; operator backed by owner and funder payments."
  claims: "f8bc3187c72a8616592acca6f7f6eea3eb4cd842da06a30f755c7ec829c1c672"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify.py --value gives $1,740,982 (was $153), equal to the file; only value, its words and a History line changed; selector fits the singleton."
  claims: "05c35cdfbdf6dc7cfdc3c547a36529dd47f36fb4a9cd1481c018cc00b2ebb4d5"
related: []
---

## What happens

This Safe runs any transaction that two of its three owners sign. All three owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 1,662,492 spUSDT.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xff51a5898e281db6dfc7855790607438df2ca44b#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xf087c8d712130ccae3ff73f0523a177f5733204e#readProxyContract) needs two of its three owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [spUSDT](https://etherscan.io/address/0xe2e7a17dff93280dec073c995595155283e3c372?a=0xf087c8d712130ccae3ff73f0523a177f5733204e) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes32,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 123 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xf087c8d712130ccae3ff73f0523a177f5733204e: verified, name SafeProxy
- value at block 26,738,500: 0.10 ETH + 0 priced tokens = $1,740,982, of it $1,740,828 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- `value.usd` counts ETH, the tokens our tool prices and the deposits in Aave, Spark and large vaults, net of debt.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: owner 0x05925c77 paid in 960,000 USDT and 0x3c55c01d paid in 766,136 USDT (checks paid-by-owner and paid-by-funder). 0x3c55c01d also sent owner 0xf57545e7 ETH, and that owner runs the Safe. At the block's prices that is worth about $1.7M, about as much as the $1.7M the Safe holds. So the balance is read as the owners' own.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` settled from payments by an account that funded an owner, by the census's test on #6632.
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
