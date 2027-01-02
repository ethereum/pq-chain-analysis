---
id: safe-c868bfb2-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty the Lagoon vault 9Summits flagship ETH"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move the vault's money; its owners can disable the module and change signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xc868bfb240ed207449afe71d2ecc781d5e10c85c"
  name: "Safe"
  project: 9summits
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc868bfb240ed207449afe71d2ecc781d5e10c85c#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 2590542
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Disable the roles module, or give it post-quantum members; then swap each owner for a post-quantum signer contract."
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
  says: owner changes need a Safe transaction, so three owners approve them
  for: [action, justification]
- id: threshold
  call: "0xc868bfb240ed207449afe71d2ecc781d5e10c85c"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xc868bfb240ed207449afe71d2ecc781d5e10c85c"
  fn: "getOwners()(address[])"
  is: ["0x59e608e4842162480591032f3c8b0ae55c98d104", "0x33c04a54eccf212f177ed5df62e3e5306d8d4eb3", "0x32fb1743426f37d40d0d50a30cdda1b158e6ba24", "0x07ba6271c1ee0637c3afd47a302bd7874386fc19", "0x3b89ea8fd6978c0caa3d69ab6be18f3d0dac8eaa", "0x0022b30a000f03820d7cf2e2d89cf32a08484384"]
  says: "the six owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x59e608e4842162480591032f3c8b0ae55c98d104"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x33c04a54eccf212f177ed5df62e3e5306d8d4eb3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x32fb1743426f37d40d0d50a30cdda1b158e6ba24"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x07ba6271c1ee0637c3afd47a302bd7874386fc19"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x3b89ea8fd6978c0caa3d69ab6be18f3d0dac8eaa"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x0022b30a000f03820d7cf2e2d89cf32a08484384"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xc868bfb240ed207449afe71d2ecc781d5e10c85c"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xc868bfb240ed207449afe71d2ecc781d5e10c85c"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xc868bfb240ed207449afe71d2ecc781d5e10c85c"
  fn: "nonce()(uint256)"
  is: 248
  says: "the Safe has run 248 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0xc868bfb240ed207449afe71d2ecc781d5e10c85c"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xaf6b7c0cf3f9c4b25e9c7e43a229788f03455c83"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled: a Zodiac Roles module"
  for: [what, action, notes]
- id: role-members
  call: "0xaf6b7c0cf3f9c4b25e9c7e43a229788f03455c83"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xbf2bdadf0cba26a415d290f3ea140a94514c8f03", "0x2ca1fac7e626bc2e2122578e07772098f4f4f7cb", "0x32fb1743426f37d40d0d50a30cdda1b158e6ba24", "0x59e608e4842162480591032f3c8b0ae55c98d104"], "0x0000000000000000000000000000000000000001"]
  says: "four accounts may act through it"
  for: [what, action, notes]
- id: role-member-1
  code: "0xbf2bdadf0cba26a415d290f3ea140a94514c8f03"
  is: empty
  says: "0xbf2bdadf has no code: a plain key"
  for: [what, action, notes]
- id: role-member-2
  code: "0x2ca1fac7e626bc2e2122578e07772098f4f4f7cb"
  is: empty
  says: "0x2ca1fac7 has no code: a plain key"
  for: [what, action, notes]
- id: role-member-3
  code: "0x32fb1743426f37d40d0d50a30cdda1b158e6ba24"
  is: empty
  says: "0x32fb1743 has no code: a plain key"
  for: [what, action, notes]
- id: role-member-4
  code: "0x59e608e4842162480591032f3c8b0ae55c98d104"
  is: empty
  says: "0x59e608e4 has no code: a plain key"
  for: [what, action, notes]
- id: role-limits
  source: "0xaf6b7c0cf3f9c4b25e9c7e43a229788f03455c83"
  file: Roles.sol
  line: 109
  has: "Consumption[] memory consumptions = _authorize("
  says: "the module checks each call against the limits of the role"
  for: [what, action, notes]
- id: role-owner
  call: "0xaf6b7c0cf3f9c4b25e9c7e43a229788f03455c83"
  fn: "owner()(address)"
  is: "0xc868bfb240ed207449afe71d2ecc781d5e10c85c"
  says: "the owner of the module, who sets the limits, is this Safe"
  for: [action, notes]
- id: module-off
  call: "0xc868bfb240ed207449afe71d2ecc781d5e10c85c"
  data: "0xe009cfde0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000af6b7c0cf3f9c4b25e9c7e43a229788f03455c83"
  from: "0xc868bfb240ed207449afe71d2ecc781d5e10c85c"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0xc868bfb240ed207449afe71d2ecc781d5e10c85c"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x59cd1c87501baa753d0b5b5ab5d8416a45cd71db"
  fn: "balanceOf(address)(uint256)"
  args: ["0xc868bfb240ed207449afe71d2ecc781d5e10c85c"]
  is: 1602143268272441156287
  says: "the Safe holds 1,602 spWETH"
  for: [what, evidence-3]
- id: taken
  call: "0xc868bfb240ed207449afe71d2ecc781d5e10c85c"
  data: "0x6a76120200000000000000000000000059cd1c87501baa753d0b5b5ab5d8416a45cd71db0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000056da344df9963862bf0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c393a94a3dd1e90cde76f4beca4c53a4ca150ac76fae907d2d7be42a643261ba367ad72499fe7791867cb38f3b1de83adfcc248459c7313966ee4a8d3343b2b9c21c04e6aed9ac9cfa72e83a8f6fa7ddb431a7fa9681795522736aa3bf920863450f1cf7a07b62ce198fa95a64f1513c0575c5fae8134d44a0d49bf2de6ccdadc33b1b293905a13210932ff713456dc6a05a611a217898a318d3c2eb4dd655a3634bfa3380f84a0c5b2efc9561c0feba93f607e2a1259a6f0ae1018b1d7c4d4f3ec9251b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xc868bfb240ed207449afe71d2ecc781d5e10c85c":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the spWETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xc868bfb240ed207449afe71d2ecc781d5e10c85c"
  data: "0x6a76120200000000000000000000000059cd1c87501baa753d0b5b5ab5d8416a45cd71db0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000056da344df9963862bf0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c393a94a3dd1e90cde76f4beca4c53a4ca150ac76fae907d2d7be42a643261ba367ad72499fe7791867cb38f3b1de83adfcc248459c7313966ee4a8d3343b2b9c21c04e6aed9ac9cfa72e83a8f6fa7ddb431a7fa9681795522736aa3bf920863450f1cf7a07b62ce198fa95a64f1513c0575c5fae8134d44a0d49bf2de6ccdadc33b1b293905a13210932ff713456dc6a05a611a217898a318d3c2eb4dd655a3634bfa3380f84a0c5b2efc9561c0feba93f607e2a1259a6f0ae1018b1d7c4d4f3ec9251b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xc868bfb240ed207449afe71d2ecc781d5e10c85c"
  data: "0x6a76120200000000000000000000000059cd1c87501baa753d0b5b5ab5d8416a45cd71db0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000056da344df9963862bf0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c393a94a3dd1e90cde76f4beca4c53a4ca150ac76fae907d2d7be42a643261ba367ad72499fe7791867cb38f3b1de83adfcc248459c7313966ee4a8d3343b2b9c21c04e6aed9ac9cfa72e83a8f6fa7ddb431a7fa9681795522736aa3bf920863450f1cf7a07b62ce198fa95a64f1513c0575c5fae8134d44a0d49bf2de6ccdadc33b1b293905a13210932ff713456dc6a05a611a217898a318d3c2eb4dd655a3634bfa3380f84a0c5b2efc9561c0feba93f607e2a1259a6f0ae1018b1d7c4d4f3ec9251b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xc868bfb240ed207449afe71d2ecc781d5e10c85c":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xc868bfb240ed207449afe71d2ecc781d5e10c85c"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000059e608e4842162480591032f3c8b0ae55c98d104000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xc868bfb240ed207449afe71d2ecc781d5e10c85c"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xc868bfb240ed207449afe71d2ecc781d5e10c85c"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000059e608e4842162480591032f3c8b0ae55c98d104000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: vault-safe
  call: "0x07ed467acd4ffd13023046968b0859781cb90d9b"
  fn: "safe()(address)"
  is: "0xc868bfb240ed207449afe71d2ecc781d5e10c85c"
  says: "the vault names this Safe as where its money is"
  for: [what, whose, justification, notes]
- id: vault-name
  call: "0x07ed467acd4ffd13023046968b0859781cb90d9b"
  fn: "name()(string)"
  is: "9Summits flagship ETH"
  says: "the vault calls itself 9Summits flagship ETH"
  for: [what, project, notes]
- id: vault-lagoon
  source: "0x6c77c47fb8168e22976c3b0338cb1769c952249f"
  file: src/v0.6.0/Roles.sol
  line: 15
  has: 'Every lagoon vault is associated with a Safe smart contract.'
  says: "Lagoon's code: a vault's deposits go to its Safe"
  for: [what, notes]
- id: vault-assets
  call: "0x07ed467acd4ffd13023046968b0859781cb90d9b"
  fn: "totalAssets()(uint256)"
  is: 1690304358198144648101
  says: "it counts 1,690.3 ETH of its depositors"
  for: [whose, notes]
- id: vault-supply
  call: "0x07ed467acd4ffd13023046968b0859781cb90d9b"
  fn: "totalSupply()(uint256)"
  is: 1522766246233349326529
  says: "its shares"
  for: [whose, notes]
- id: vault-fees
  call: "0x07ed467acd4ffd13023046968b0859781cb90d9b"
  fn: "balanceOf(address)(uint256)"
  args: ["0x27287a4595ed7d296a0a352f3450ab7127b1a7e0"]
  is: 1964667861079796530
  says: "0.13% of them belong to the account that gets the fees"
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

This Safe holds the money of the Lagoon vault 9Summits flagship ETH. It obeys three of its six owners, all ECDSA keys. A quantum attacker who derives three takes all it holds, above all 1,602 spWETH. Two owners and two more keys can each act for it through a roles module, within limits.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xc868bfb240ed207449afe71d2ecc781d5e10c85c#readProxyContract) needs three of its six owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [spWETH](https://etherscan.io/address/0x59cd1c87501baa753d0b5b5ab5d8416a45cd71db?a=0xc868bfb240ed207449afe71d2ecc781d5e10c85c) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xc868bfb240ed207449afe71d2ecc781d5e10c85c: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 4 priced tokens = $2,590,542, of it $2,456,269 on deposit, net of debt
- Roles module 0xaf6b7c0c: two of the owners and two more keys can each make the calls its roles allow. What they allow was not read, so nothing here says how much can be taken that way.
- The module keeps obeying those keys when the owners change, so it has to be disabled too. No guard is set.
- `value.usd` counts ETH, the tokens our tool prices and the deposits in Aave, Spark and large vaults, net of debt.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: users'. The vault 0x07ed467a counts 1,690.3 ETH and keeps it in this Safe. By Etherscan's list of its transfers, the largest holder of its shares has 33% and the next eight have 1.5 to 11% each. The account that gets the vault's fees has 0.13%, and the Safe's six owners have none worth counting, so the team's part is under 1%.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-31: `whose` changed from open to mixed: payers read again by full address, equal payments each counted (#6709).
- 2026-12-31: `whose` back to open: the owners' part is under 1% (#6715).
- 2027-01-01: a Lagoon vault names this Safe as its custody, and its team holds under 1% of the shares, so `whose` is the users; the title and the front say it (#6610).
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
