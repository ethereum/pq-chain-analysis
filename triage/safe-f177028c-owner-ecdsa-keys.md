---
id: safe-f177028c-owner-ecdsa-keys
format: 2
title: "One forged owner key can empty the Lagoon vault TowerBridge"
status: candidate
severity: MEDIUM
justification: "One forged owner key moves the vault's money; its owner can swap in a post-quantum signer contract."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xf177028cb45e01e0a9113cc2b3396d930f918f1a"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf177028cb45e01e0a9113cc2b3396d930f918f1a#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 4586792
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace the ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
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
  says: owner changes need a Safe transaction, so one owner approves them
  for: [action, justification]
- id: threshold
  call: "0xf177028cb45e01e0a9113cc2b3396d930f918f1a"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "one owner approval runs a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xf177028cb45e01e0a9113cc2b3396d930f918f1a"
  fn: "getOwners()(address[])"
  is: ["0x5dae2715538bac132d9cfe1b04efea4cba8ba886"]
  says: "the one owner"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x5dae2715538bac132d9cfe1b04efea4cba8ba886"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xf177028cb45e01e0a9113cc2b3396d930f918f1a"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xf177028cb45e01e0a9113cc2b3396d930f918f1a"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xf177028cb45e01e0a9113cc2b3396d930f918f1a"
  fn: "nonce()(uint256)"
  is: 75
  says: "the Safe has run 75 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xf177028cb45e01e0a9113cc2b3396d930f918f1a"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xf177028cb45e01e0a9113cc2b3396d930f918f1a"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xdae854d0896ad2fee335689a3f7b4a95fd1a3e46"
  fn: "balanceOf(address)(uint256)"
  args: ["0xf177028cb45e01e0a9113cc2b3396d930f918f1a"]
  is: 2652633480396015968166969
  says: "the Safe holds 2,652,633 gamiusdc"
  for: [what, evidence-3]
- id: taken
  call: "0xf177028cb45e01e0a9113cc2b3396d930f918f1a"
  data: "0x6a761202000000000000000000000000dae854d0896ad2fee335689a3f7b4a95fd1a3e460000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000231b78c92a5a8c30fa439000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041ad7defd363df7c4d4dc2ba1e88360b68929bf38d4b0a2d06f4bfc8e4b06de3dd7d507c6ba77e5a7566dc363da9a350dc3e0fa129471a035f04ac70e9dcd23c4f1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xf177028cb45e01e0a9113cc2b3396d930f918f1a":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with one test key set as owner, its signature sends all of the gamiusdc to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xf177028cb45e01e0a9113cc2b3396d930f918f1a"
  data: "0x6a761202000000000000000000000000dae854d0896ad2fee335689a3f7b4a95fd1a3e460000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000231b78c92a5a8c30fa439000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041ad7defd363df7c4d4dc2ba1e88360b68929bf38d4b0a2d06f4bfc8e4b06de3dd7d507c6ba77e5a7566dc363da9a350dc3e0fa129471a035f04ac70e9dcd23c4f1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xf177028cb45e01e0a9113cc2b3396d930f918f1a"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000005dae2715538bac132d9cfe1b04efea4cba8ba886000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xf177028cb45e01e0a9113cc2b3396d930f918f1a"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xf177028cb45e01e0a9113cc2b3396d930f918f1a"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000005dae2715538bac132d9cfe1b04efea4cba8ba886000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0xfab0f56c28e3f874b15922b213e696f37b670916"
  fn: "balanceOf(address)(uint256)"
  args: ["0xf177028cb45e01e0a9113cc2b3396d930f918f1a"]
  is: 1562706976601896840396873
  says: "the Safe holds 1,562,707 gamicUSPC"
  for: [what, notes]
- id: taken-2
  call: "0xf177028cb45e01e0a9113cc2b3396d930f918f1a"
  data: "0x6a761202000000000000000000000000fab0f56c28e3f874b15922b213e696f37b6709160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c000000000000000000000000000000000000000000014aea83d3bb043a2d00490000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000418ed7f709827e8d84843c3cda517e9fc72776a8b21719e1388a596fe8ba2d88874b2c06d2f344de1b1fb431b03222aa2e50e8e530a7d1f493402d29a7905f43221b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xf177028cb45e01e0a9113cc2b3396d930f918f1a":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send all 1,562,707 gamicUSPC to a stranger"
  for: [what, notes]
- id: vault-safe
  call: "0x22f99228f3ba7cfc7189ddf14366970fe0cef0cb"
  fn: "safe()(address)"
  is: "0xf177028cb45e01e0a9113cc2b3396d930f918f1a"
  says: "the vault names this Safe as where its money is"
  for: [what, whose, justification, notes]
- id: vault-name
  call: "0x22f99228f3ba7cfc7189ddf14366970fe0cef0cb"
  fn: "name()(string)"
  is: "TowerBridge"
  says: "the vault calls itself TowerBridge"
  for: [what, notes]
- id: vault-lagoon
  source: "0x6c77c47fb8168e22976c3b0338cb1769c952249f"
  file: src/v0.6.0/Roles.sol
  line: 15
  has: 'Every lagoon vault is associated with a Safe smart contract.'
  says: "Lagoon's code: a vault's deposits go to its Safe"
  for: [what, notes]
- id: vault-assets
  call: "0x22f99228f3ba7cfc7189ddf14366970fe0cef0cb"
  fn: "totalAssets()(uint256)"
  is: 4560925114932
  says: "it counts 4,560,925 USDC of its depositor"
  for: [whose, notes]
- id: vault-supply
  call: "0x22f99228f3ba7cfc7189ddf14366970fe0cef0cb"
  fn: "totalSupply()(uint256)"
  is: 4560925114932000000000000
  says: "its shares"
  for: [whose, notes]
- id: vault-holder
  call: "0x22f99228f3ba7cfc7189ddf14366970fe0cef0cb"
  fn: "balanceOf(address)(uint256)"
  args: ["0x9c8e942396f6fcd9ce7d19e0a7671d4a2d36a467"]
  is: 4560925114932000000000000
  says: "one account holds them all"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This Safe holds the money of TowerBridge, a vault built with Lagoon. It runs any transaction that its one owner signs, and that owner is an ECDSA key. A quantum attacker who derives that key takes all it holds, above all 2,652,633 gamiusdc and 1,562,707 gamicUSPC.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xf177028cb45e01e0a9113cc2b3396d930f918f1a#readProxyContract) needs its one owner, a plain key.
- In a simulation, one test key in the owner's place makes the Safe send all its [gamiusdc](https://etherscan.io/address/0xdae854d0896ad2fee335689a3f7b4a95fd1a3e46?a=0xf177028cb45e01e0a9113cc2b3396d930f918f1a) to a stranger; with its real owner it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 1 valid owner approval, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xf177028cb45e01e0a9113cc2b3396d930f918f1a: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 1 priced token = $4,586,792, of it $4,585,142 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 2,652,633 gamiusdc ($3.0M), 1,562,707 gamicUSPC ($1.6M). `value.usd` counts ETH, the tokens our tool prices, and deposits in Aave, Spark and large vaults, net of debt. The other prices are DefiLlama's or the protocols' own at the block.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: a user's. The vault 0x22f99228 counts 4,560,925 USDC and keeps it in this Safe. All its shares belong to one plain account, 0x9c8e9423, which paid the USDC in. That account isn't the Safe's owner, 0x5dae2715, and Etherscan's lists show no payment between the two.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-31: the front names the largest holdings, from the scan for #6709.
- 2027-01-01: a Lagoon vault names this Safe as its custody, and its only depositor isn't the owner, so `whose` is the users; the title and the front say it (#6610).
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
