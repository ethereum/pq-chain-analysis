---
id: safe-25cab486-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can take the money of this 3-of-5 Safe"
status: confirmed
severity: MEDIUM
justification: "Three forged owner keys move what it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x25cab486bd21ff44f70f4898294ae31ab406c4e4"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x25cab486bd21ff44f70f4898294ae31ab406c4e4#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1051022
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
  call: "0x25cab486bd21ff44f70f4898294ae31ab406c4e4"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x25cab486bd21ff44f70f4898294ae31ab406c4e4"
  fn: "getOwners()(address[])"
  is: ["0x7ed7d786e7adf9fabc03132b703e6b1263a8b18f", "0xb84b1f9a45902eb31cc10618a6b6a97b8594cf78", "0xf7e3accd55964b095f1fed0862b7f0653bf84d1e", "0x78e0aebc2339c025acf97883175a6a7a8bc71a90", "0x455a38f08c6e9de6c3f3e971d3e3c72cfe632b0c"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x7ed7d786e7adf9fabc03132b703e6b1263a8b18f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xb84b1f9a45902eb31cc10618a6b6a97b8594cf78"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xf7e3accd55964b095f1fed0862b7f0653bf84d1e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x78e0aebc2339c025acf97883175a6a7a8bc71a90"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x455a38f08c6e9de6c3f3e971d3e3c72cfe632b0c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x25cab486bd21ff44f70f4898294ae31ab406c4e4"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x25cab486bd21ff44f70f4898294ae31ab406c4e4"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x25cab486bd21ff44f70f4898294ae31ab406c4e4"
  fn: "nonce()(uint256)"
  is: 8
  says: "the Safe has run 8 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x25cab486bd21ff44f70f4898294ae31ab406c4e4"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x25cab486bd21ff44f70f4898294ae31ab406c4e4"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x4d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e8"
  fn: "balanceOf(address)(uint256)"
  args: ["0x25cab486bd21ff44f70f4898294ae31ab406c4e4"]
  is: 1204662546933581832380
  says: "the Safe holds 1,205 aEthWETH"
  for: [what, evidence-3]
- id: taken
  call: "0x25cab486bd21ff44f70f4898294ae31ab406c4e4"
  data: "0x6a7612020000000000000000000000004d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000010538346f7105ed82f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c32c0ad957cbc52b39cb2f82a061d1a10585f35856a83bca54d7fa896e7347738d00c6df7e4ecf0332b3536c333e0a172a3e534c36b8a77a24cecf24d5e28f280c1cc5ba2317aa59583d0b82d0f789a4c007f5654d0a8a38b6967001a81074268a963506988625895d3ecbd4db3242baa57a49689b86e5b248e4a75e33997c860b401b293987c4e98d344b96ef9df05e325073e4a05ecd7ddc366934f4798ff45faafe09fb93fca6d44ad0d479e11e8683b022f9e4febfb17d3f2588c1ddc83d0e3d021b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x25cab486bd21ff44f70f4898294ae31ab406c4e4":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send 301 of the aEthWETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x25cab486bd21ff44f70f4898294ae31ab406c4e4"
  data: "0x6a7612020000000000000000000000004d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000010538346f7105ed82f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c32c0ad957cbc52b39cb2f82a061d1a10585f35856a83bca54d7fa896e7347738d00c6df7e4ecf0332b3536c333e0a172a3e534c36b8a77a24cecf24d5e28f280c1cc5ba2317aa59583d0b82d0f789a4c007f5654d0a8a38b6967001a81074268a963506988625895d3ecbd4db3242baa57a49689b86e5b248e4a75e33997c860b401b293987c4e98d344b96ef9df05e325073e4a05ecd7ddc366934f4798ff45faafe09fb93fca6d44ad0d479e11e8683b022f9e4febfb17d3f2588c1ddc83d0e3d021b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x25cab486bd21ff44f70f4898294ae31ab406c4e4"
  data: "0x6a7612020000000000000000000000004d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000010538346f7105ed82f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c32c0ad957cbc52b39cb2f82a061d1a10585f35856a83bca54d7fa896e7347738d00c6df7e4ecf0332b3536c333e0a172a3e534c36b8a77a24cecf24d5e28f280c1cc5ba2317aa59583d0b82d0f789a4c007f5654d0a8a38b6967001a81074268a963506988625895d3ecbd4db3242baa57a49689b86e5b248e4a75e33997c860b401b293987c4e98d344b96ef9df05e325073e4a05ecd7ddc366934f4798ff45faafe09fb93fca6d44ad0d479e11e8683b022f9e4febfb17d3f2588c1ddc83d0e3d021b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x25cab486bd21ff44f70f4898294ae31ab406c4e4":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x25cab486bd21ff44f70f4898294ae31ab406c4e4"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000007ed7d786e7adf9fabc03132b703e6b1263a8b18f000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x25cab486bd21ff44f70f4898294ae31ab406c4e4"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x25cab486bd21ff44f70f4898294ae31ab406c4e4"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000007ed7d786e7adf9fabc03132b703e6b1263a8b18f000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0x25cab486bd21ff44f70f4898294ae31ab406c4e4"]
  is: [184761225723075, 79586361206586, 70070231629104, 8400, 8100, 1950075707124298093]
  says: "Aave counts $1.8M of this Safe's deposits and $0.8M of its debt"
  for: [what, justification, notes]
- id: vault-opened
  tx: "0x4ecb8b546ad9229e0b63623426bdbc5f9b5e0b1755853d3b4ca5c962164837e7"
  to: "0xf90c1c8eef80fc18edc90587906b8a1c5c462e5a"
  ok: true
  says: "in block 15,771,989 the owner opened Maker vault 29620 through its proxy, with 10 ETH"
  for: [notes, whose]
- id: vault-new
  logs: "0x5ef30b9986345249bc32d8928b7ee64de9435e39"
  topic: "0xd6be0bc178658a382ff4f91c8c68b542aa6b71685b8fe427966b87745c3ea7a2"
  topics: ["0x000000000000000000000000f90c1c8eef80fc18edc90587906b8a1c5c462e5a", "0x000000000000000000000000f90c1c8eef80fc18edc90587906b8a1c5c462e5a", "0x00000000000000000000000000000000000000000000000000000000000073b4"]
  from: 15771989
  to: 15771989
  count: 1
  says: "the vault opened there is number 29620, for that proxy"
  for: [notes, whose]
- id: proxy-owner
  call: "0xf90c1c8eef80fc18edc90587906b8a1c5c462e5a"
  fn: "owner()(address)"
  is: "0x455a38f08c6e9de6c3f3e971d3e3c72cfe632b0c"
  at: 23900656
  says: "the proxy obeyed the Safe's owner when it gave the vault away"
  for: [notes, whose]
- id: vault-given
  logs: "0x5ef30b9986345249bc32d8928b7ee64de9435e39"
  topic: "0xfcafcc6800000000000000000000000000000000000000000000000000000000"
  topics: ["0x000000000000000000000000f90c1c8eef80fc18edc90587906b8a1c5c462e5a", "0x00000000000000000000000000000000000000000000000000000000000073b4", "0x00000000000000000000000025cab486bd21ff44f70f4898294ae31ab406c4e4"]
  from: 23900656
  to: 23900656
  count: 1
  says: "the proxy gave vault 29620 to the Safe"
  for: [notes, whose]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 34 checks re-ran ok: the position is one owner's Maker vault; 297.5 ETH of what he put in came from accounts tied to nobody."
  claims: "d4da329d84ffba72112096333f3ed3141a3a63fdb9fba907fd315cec0bf587be"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: value.usd $1,051,022 equals the tool's figure (verify --value, deposits net of debt); Aave $1.8M of deposits less $0.8M debt is $1.05M; changed text matches; nothing else changed."
  claims: "a3d26ea0bd20ff2655064f16317707020d4362eac4aa9105882f3194122b79b7"
related: []
---

## What happens

This Safe runs any transaction that three of its five owners sign. All five owners are ECDSA keys. A quantum attacker who derives three of them can take what it holds, above all 1,205 aEthWETH, less the $0.8M it owes Aave.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x25cab486bd21ff44f70f4898294ae31ab406c4e4#readProxyContract) needs three of its five owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send 301 [aEthWETH](https://etherscan.io/address/0x4d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e8?a=0x25cab486bd21ff44f70f4898294ae31ab406c4e4) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify and Etherscan (a Similar Match only) for 0x25cab486bd21ff44f70f4898294ae31ab406c4e4: not verified; Etherscan shows only a Similar Match of 0xdab5dc22350f9a6aff03cf3d9341aad0ba42d2a6, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $1,051,022, of it $1,051,022 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- `value.usd` counts ETH, the tokens our tool prices and the deposits in Aave, Spark and large vaults, net of debt.
- Aave counts $1.8M of deposits against $0.8M of debt, so $1.1M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.
- Whose money: read from Etherscan's full lists up to block 26,738,500, by full address, every transfer counted once, not re-run here beyond the checks. The Safe's position came from one Maker vault, number 29620. Its owner 0x455a38f0 had opened that vault through its own proxy and gave it to the Safe in block 23,900,656. The Safe then moved the vault's ETH and debt to Aave. Nobody else paid in. Most of what the owner put into the vault came from an exchange, which had sent it to the owner. 297.5 ETH of it, about $0.46M, had come from 0x0182d04e, 0xb1a9ae2c and 0x27e0e998 about a day before, and no check ties those accounts to the owner. So part is the owner's own and part isn't shown to be.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-31: `whose` set to operator: all of it came from the owner's own Maker vault (#6758).
- 2026-12-31: `whose` from operator to mixed: part of what the owner paid in was others' money passing through (#6921).
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
