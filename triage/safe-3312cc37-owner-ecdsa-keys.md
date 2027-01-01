---
id: safe-3312cc37-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty the Safe that pays out Ondo's USDon"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys take the USDC that redeems USDon; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x3312cc371fe0dd5171878630a1e5cf69778e8fa5"
  name: "Safe"
  project: ondo
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3312cc371fe0dd5171878630a1e5cf69778e8fa5#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 19991061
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
  says: owner changes need a Safe transaction, so three owners approve them
  for: [action, justification]
- id: threshold
  call: "0x3312cc371fe0dd5171878630a1e5cf69778e8fa5"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x3312cc371fe0dd5171878630a1e5cf69778e8fa5"
  fn: "getOwners()(address[])"
  is: ["0xe2cbb2fd440133946cd5171f675e1075570c5cae", "0xdb8441d6adb9f69af1c339a685e1e26c3c3816db", "0x81961c315e38badc02c014a13dd1d4b3dab81d15", "0xd5b033abdd8f0f2916f5b3ff098056febcd45c1b", "0x5cd1e413ec933114c52f00545261ce00fd1b037c", "0x61eac1f1c50c501af35a48d6ab7c42c24b399536"]
  says: "the six owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xe2cbb2fd440133946cd5171f675e1075570c5cae"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xdb8441d6adb9f69af1c339a685e1e26c3c3816db"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x81961c315e38badc02c014a13dd1d4b3dab81d15"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xd5b033abdd8f0f2916f5b3ff098056febcd45c1b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x5cd1e413ec933114c52f00545261ce00fd1b037c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x61eac1f1c50c501af35a48d6ab7c42c24b399536"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x3312cc371fe0dd5171878630a1e5cf69778e8fa5"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x3312cc371fe0dd5171878630a1e5cf69778e8fa5"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x3312cc371fe0dd5171878630a1e5cf69778e8fa5"
  fn: "nonce()(uint256)"
  is: 274
  says: "the Safe has run 274 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x3312cc371fe0dd5171878630a1e5cf69778e8fa5"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x3312cc371fe0dd5171878630a1e5cf69778e8fa5"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x3312cc371fe0dd5171878630a1e5cf69778e8fa5"]
  is: 19996241085183
  says: "the Safe holds 19,996,241 USDC"
  for: [what, evidence-3]
- id: taken
  call: "0x3312cc371fe0dd5171878630a1e5cf69778e8fa5"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000122fbcd8c2ff0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c337ddb7e52f7a6e8a773900d6938ee1b7b06ef12fd9b44076bacadfc5af8ce94f6f90ee4ec18e4daf593f7dc71550eb38cbedaee43bfb195262075a3b355b1dd91cdc949646a0eacf89a5d289a5b0cefd8f42bcee0e0cbf9c21aa8ccb231636592b096e497ab44fa6360a84c6e421d48d8a2c9d55f4b146dda9f8b020fb8a1808031ba83502fb4594a463355588dc55dac23d85952bb5af39202064c176930b1a5ec068d520ec212ffc007b9085291bc15be5128af3f2a8089c5434f45227dcc3c55a1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x3312cc371fe0dd5171878630a1e5cf69778e8fa5":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the USDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x3312cc371fe0dd5171878630a1e5cf69778e8fa5"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000122fbcd8c2ff0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c337ddb7e52f7a6e8a773900d6938ee1b7b06ef12fd9b44076bacadfc5af8ce94f6f90ee4ec18e4daf593f7dc71550eb38cbedaee43bfb195262075a3b355b1dd91cdc949646a0eacf89a5d289a5b0cefd8f42bcee0e0cbf9c21aa8ccb231636592b096e497ab44fa6360a84c6e421d48d8a2c9d55f4b146dda9f8b020fb8a1808031ba83502fb4594a463355588dc55dac23d85952bb5af39202064c176930b1a5ec068d520ec212ffc007b9085291bc15be5128af3f2a8089c5434f45227dcc3c55a1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x3312cc371fe0dd5171878630a1e5cf69778e8fa5"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000122fbcd8c2ff0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c337ddb7e52f7a6e8a773900d6938ee1b7b06ef12fd9b44076bacadfc5af8ce94f6f90ee4ec18e4daf593f7dc71550eb38cbedaee43bfb195262075a3b355b1dd91cdc949646a0eacf89a5d289a5b0cefd8f42bcee0e0cbf9c21aa8ccb231636592b096e497ab44fa6360a84c6e421d48d8a2c9d55f4b146dda9f8b020fb8a1808031ba83502fb4594a463355588dc55dac23d85952bb5af39202064c176930b1a5ec068d520ec212ffc007b9085291bc15be5128af3f2a8089c5434f45227dcc3c55a1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x3312cc371fe0dd5171878630a1e5cf69778e8fa5":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x3312cc371fe0dd5171878630a1e5cf69778e8fa5"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000e2cbb2fd440133946cd5171f675e1075570c5cae000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x3312cc371fe0dd5171878630a1e5cf69778e8fa5"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x3312cc371fe0dd5171878630a1e5cf69778e8fa5"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000e2cbb2fd440133946cd5171f675e1075570c5cae000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-1
  call: "0xace8e719899f6e91831b18ae746c9a965c2119f1"
  fn: "balanceOf(address)(uint256)"
  args: ["0x3312cc371fe0dd5171878630a1e5cf69778e8fa5"]
  is: 30874329174312286914835913
  says: "the Safe holds 30,874,329 USDon"
  for: [what, notes]
- id: taken-2
  call: "0x3312cc371fe0dd5171878630a1e5cf69778e8fa5"
  data: "0x6a761202000000000000000000000000ace8e719899f6e91831b18ae746c9a965c2119f10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c0000000000000000000000000000000000000000001989e4bcfd5e5f014f75c90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3d06c6dbf2239101762c486c525fc5cf0ce972660afbdeb80ef96d0bb5fed47cf3dbe54237762b6ed27aed0e976b476e3ad505a05fd82d3928d4bdd83c761a7f31cf0a002fcfb884e69d9e18a8d14e935f8b6adb80d5749d9fff9d4cdc7f851c6f33eb93f95ae0581d454905d74a2dea1ae523c062870ea4a5e0de8ba3abc5920f51b817ed1a2674b43c504fd4e30e26365b6688de1aa0b408f3089e5c80d83a6407f1ac35624090c9a20533143eb15c50c8fd60c91ad2f47c599fb4767cb0b3e56a91b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x3312cc371fe0dd5171878630a1e5cf69778e8fa5":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send all 30,874,329 USDon to a stranger"
  for: [what, notes]
- id: usdon-ondo
  source: "0x54f5eb3e9a3b1bb71f1a7a89c445fba55b1fc813"
  file: contracts/globalMarkets/USDonManager/USDonConverter.sol
  line: 24
  has: '@author Ondo Finance'
  says: "the converter's source names Ondo Finance as its author"
  for: [project, notes]
- id: usdon-reserve
  source: "0x54f5eb3e9a3b1bb71f1a7a89c445fba55b1fc813"
  file: contracts/globalMarkets/USDonManager/USDonConverter.sol
  line: 46
  has: 'The wallet that holds both stablecoin and USDon reserves'
  says: "it describes its wallet as the one that holds both reserves"
  for: [what, whose, notes]
- id: usdon-wallet
  call: "0x54f5eb3e9a3b1bb71f1a7a89c445fba55b1fc813"
  fn: "wallet()(address)"
  is: "0x3312cc371fe0dd5171878630a1e5cf69778e8fa5"
  says: "that wallet is this Safe"
  for: [what, whose, justification, notes]
- id: usdon-pays
  source: "0x54f5eb3e9a3b1bb71f1a7a89c445fba55b1fc813"
  file: contracts/globalMarkets/USDonManager/USDonConverter.sol
  line: 165
  has: 'stablecoin.safeTransferFrom(wallet, gmTokenManager, receiveTokenAmount);'
  says: "whoever redeems USDon is paid from that wallet"
  for: [what, whose, justification, notes]
- id: usdon-supply
  call: "0xace8e719899f6e91831b18ae746c9a965c2119f1"
  fn: "totalSupply()(uint256)"
  is: 35928313960802450956896131
  says: "35,928,313 USDon exist, and the Safe itself holds 30,874,329 of them"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: [safe-71a4d411-admin-owner-keys, safe-5ae21c99-admin-owner-keys]
---

## What happens

This Safe keeps the USDC that Ondo pays when someone redeems its token USDon. It runs any transaction that three of its six owners sign, all ECDSA keys. A quantum attacker who derives three takes all 19,996,241 USDC, and 30,874,329 USDon that Ondo keeps here to hand out.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x3312cc371fe0dd5171878630a1e5cf69778e8fa5#readProxyContract) needs three of its six owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [USDC](https://etherscan.io/address/0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48?a=0x3312cc371fe0dd5171878630a1e5cf69778e8fa5) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify and Etherscan (a Similar Match only) for 0x3312cc371fe0dd5171878630a1e5cf69778e8fa5: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 2 priced tokens = $19,991,061
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 30,874,329 USDon ($30.9M), 19,996,241 USDC ($20.0M). `value.usd` counts only ETH and the tokens our tool prices. The other prices are DefiLlama's or the protocols' own at the block.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: partly users'. Ondo's USDonConverter, 0x54f5eb3e, takes a buyer's USDC into this Safe and pays a seller of USDon out of it. Of the 35,928,313 USDon that exist the Safe holds 30,874,329, so others can claim at most 5,053,984 USDC of the 19,996,241. That part is the users'. The rest, and the USDon here, are not shown to be theirs: Ondo keeps them to hand out.

### History

- 2026-12-31: filed for #6610, from the search of contracts by what they hold (#209).
- 2026-12-31: the front names the largest holdings, from the scan for #6709.
- 2027-01-01: Ondo's converter names this Safe as the wallet that redeems USDon; `whose` is mixed, because others hold 5.05M USDon against 20.0M USDC; the title and the front say it (#6610).
