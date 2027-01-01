---
id: safe-efd92ea2-owner-ecdsa-keys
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
  address: "0xefd92ea2fbce879b9d097928b70d9b1416853048"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xefd92ea2fbce879b9d097928b70d9b1416853048#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 5495354
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace each ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
evidence_level: executed
checks:
- id: checked
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 172
  has: checkSignatures(txHash, txHashData, signatures);
  says: execTransaction checks the owners' signatures before it executes
  for: [what, justification]
- id: exec
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 203
  has: success = execute(to, value, data, operation,
  says: execTransaction then executes any call with any value
  for: [what, justification]
- id: ecdsa
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 329
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: an ordinary signature slot is recovered with ECDSA
  for: [what, evidence-1, justification]
- id: owner-match
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 331
  has: owners[currentOwner] != address(0)
  says: the recovered address only has to be a current owner; the owner's account is not asked
  for: [what, evidence-1, justification]
- id: legacy-1271
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 315
  has: ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE
  says: a contract owner is asked through isValidSignature(bytes,bytes)
  for: [action, justification, notes]
- id: legacy-magic
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 6
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: the answer expected is the legacy magic 0x20c13b0b
  for: [action, notes]
- id: legacy-bytecode
  bytecode: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  has: 6320c13b0b
  says: the singleton pushes the legacy selector 0x20c13b0b
  for: [action, notes]
- id: no-final-1271
  bytecode: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 selector 0x1626ba7e is not in the singleton
  for: [action, notes]
- id: swap
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/base/OwnerManager.sol
  line: 99
  has: function swapOwner(address prevOwner, address oldOwner, address newOwner) public authorized
  says: swapOwner replaces an owner, through a call by the Safe itself
  for: [action, justification]
- id: swap-set
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/base/OwnerManager.sol
  lines:
  - 107
  - 109
  has: owners[prevOwner] = newOwner;
  says: swapOwner puts the new owner in the old one's place and removes the old one
  for: [action]
- id: self-call
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/common/SelfAuthorized.sol
  line: 10
  has: require(msg.sender == address(this), "GS031");
  says: owner changes need a Safe transaction, so its owners have to approve them
  for: [action, justification]
- id: threshold
  call: "0xefd92ea2fbce879b9d097928b70d9b1416853048"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xefd92ea2fbce879b9d097928b70d9b1416853048"
  fn: "getOwners()(address[])"
  is: ["0x5a7ed5b65f599cb77a3951ba9bbb8cc21358ca03", "0x4db68b7b3b548888e145c501b75df4aefa91ba18", "0xc09c6cfcf4924e5848d8e901480d774fb34e2518"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x5a7ed5b65f599cb77a3951ba9bbb8cc21358ca03"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x4db68b7b3b548888e145c501b75df4aefa91ba18"
  is: contract
  says: "this owner is itself a contract wallet"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xc09c6cfcf4924e5848d8e901480d774fb34e2518"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xefd92ea2fbce879b9d097928b70d9b1416853048"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xefd92ea2fbce879b9d097928b70d9b1416853048"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xefd92ea2fbce879b9d097928b70d9b1416853048"
  fn: "nonce()(uint256)"
  is: 89
  says: "the Safe has run 89 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xefd92ea2fbce879b9d097928b70d9b1416853048"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xefd92ea2fbce879b9d097928b70d9b1416853048"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xefd92ea2fbce879b9d097928b70d9b1416853048"]
  is: 3569603312731720475038
  says: "the Safe holds 3,570 ETH"
  for: [what, evidence-3]
- id: taken
  call: "0xefd92ea2fbce879b9d097928b70d9b1416853048"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000c18232845c4fcf619e000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008254c9b2723c4ba638663af5da65e48b4c74d213c313bae14a473dcddec35d549f6de24800d5f47689d1cf61f3a3e8bbefa64a4e120174172243d4ea0f4a42ec1c1b501a796caae3f3119adf307fbfaa698a53c6d92217b57fb3ffea93371f0bc8674a9670ddbb8017218494335ae112bae6073841adb5647064a6ac9b4e534943ea1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xefd92ea2fbce879b9d097928b70d9b1416853048":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the ETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xefd92ea2fbce879b9d097928b70d9b1416853048"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000c18232845c4fcf619e000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008254c9b2723c4ba638663af5da65e48b4c74d213c313bae14a473dcddec35d549f6de24800d5f47689d1cf61f3a3e8bbefa64a4e120174172243d4ea0f4a42ec1c1b501a796caae3f3119adf307fbfaa698a53c6d92217b57fb3ffea93371f0bc8674a9670ddbb8017218494335ae112bae6073841adb5647064a6ac9b4e534943ea1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xefd92ea2fbce879b9d097928b70d9b1416853048"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000c18232845c4fcf619e000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008254c9b2723c4ba638663af5da65e48b4c74d213c313bae14a473dcddec35d549f6de24800d5f47689d1cf61f3a3e8bbefa64a4e120174172243d4ea0f4a42ec1c1b501a796caae3f3119adf307fbfaa698a53c6d92217b57fb3ffea93371f0bc8674a9670ddbb8017218494335ae112bae6073841adb5647064a6ac9b4e534943ea1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xefd92ea2fbce879b9d097928b70d9b1416853048":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xefd92ea2fbce879b9d097928b70d9b1416853048"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000005a7ed5b65f599cb77a3951ba9bbb8cc21358ca03000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xefd92ea2fbce879b9d097928b70d9b1416853048"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xefd92ea2fbce879b9d097928b70d9b1416853048"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000005a7ed5b65f599cb77a3951ba9bbb8cc21358ca03000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b23a76a41860fed2f4b68c839094b66b62626d36/safe-cards/whose/group-2.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [whose, notes]
- id: passed-through
  tx: "0x5d9c75016a47e969e8cf4619a5eef828b497dcc96d0e704f9659918c3f2e2e42"
  ok: true
  says: "0xb3dfe140 sends owner 0x5a7ed5b6 789,000 LDO, at block 16,262,888"
  for: [whose, notes]
- id: passed-on
  tx: "0xa8b273450c0fddb186bd53d1cf6d9ba9df2ad7916bb7ec6ed62c435718f9f064"
  ok: true
  says: "8,121 blocks later that owner pays this Safe all its LDO, 3,370,717"
  for: [whose, notes]
- id: payer-owners
  call: "0xb3dfe140a77ec43006499cb8c2e5e31975cad909"
  fn: "getOwners()(address[])"
  is: ["0x9b23d402c3ae402b07164f202a74d95690666cc7", "0x8f842799ae515fbd1470b08ec7571f6e1567eb98", "0xb9fc7a5e4147e013e20348d94ad2badadf4d2045", "0xf0e2c7e7266fb19f8a4118670ce50e95c4c87790"]
  at: 16262888
  says: "the owners of 0xb3dfe140 when it paid; 0x9b23d402 is the only one who was ever an owner here"
  for: [whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2d152-261f-70ac-8eac-9fc1f317e407, DeepSeek"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: A 2-of-3 Safe with two plain ECDSA owners and one contract-wallet owner on the 1.4.1 singleton; swapOwner and the legacy 0x20c13b0b selector hold; two test keys empty its 3,570 ETH and the real owners are refused. whose mixed holds: 789,000 of the owner's 3,370,717 LDO reached it from 0xb3dfe140 8,121 blocks earlier, so the owners' share of today's holdings is in the 90s, not above 99%."
  claims: "c4ce059b3fa2877d290ebdf0325e4d3e51547fbac0492a1724fea293b346d5b1"
related: []
---

## What happens

This Safe runs any transaction that two of its three owners sign. Two owners are ECDSA keys, and one is itself a contract wallet. A quantum attacker who derives two of them can take all it holds, above all 3,570 ETH.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xefd92ea2fbce879b9d097928b70d9b1416853048#readProxyContract) needs two of its three owners; two are keys and one is itself a contract wallet.
- In a simulation, two test keys in the owners' places make the Safe send all its [ETH](https://etherscan.io/address/0xefd92ea2fbce879b9d097928b70d9b1416853048) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0xefd92ea2fbce879b9d097928b70d9b1416853048: verified, name GnosisSafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 3,569.60 ETH + 2 priced tokens = $5,495,354
- The owners that are contract wallets are not needed for the attack: the plain keys are enough. Who controls them was not read; they have to change their own keys too, or the owners replace them.
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts, at the block's prices: ETH $5.50M.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). The owner 0x5a7ed5b6 paid in $6.2M; the owners took out $44k. One former owner counts as owner. But 789,000 LDO of that came to the owner from 0xb3dfe140 about a day before (passed-through, passed-on), so it counts as that account's. 0xb3dfe140 is a Safe that asked for two of four signatures; 0x9b23d402, a former owner of this Safe, was one of the four (payer-owners). Without that part, 94 to 98% of what the Safe holds today is the owners' by three ways of counting, and 2 to 6% is not.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
- 2027-01-01: `whose` from operator to mixed. Part of the owner's LDO had only passed through him, as skylenet found (#7268).
