---
id: safe-84516b90-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can take the money of this 2-of-3 Safe"
status: confirmed
severity: MEDIUM
justification: "Two forged owner keys move what it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x84516b90fb55da003d75cbe612fc4235b1d5d970"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x84516b90fb55da003d75cbe612fc4235b1d5d970#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 290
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
  says: owner changes need a Safe transaction, so two owners approve them
  for: [action, justification]
- id: threshold
  call: "0x84516b90fb55da003d75cbe612fc4235b1d5d970"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x84516b90fb55da003d75cbe612fc4235b1d5d970"
  fn: "getOwners()(address[])"
  is: ["0x8ed40ebff895fc8bdbd784ef17fb28af1a511039", "0x40d9adf4242db09064734b334268938450e0d1db", "0x417dd5dcb02ff764e3b45fea29c11eb66fd501c9"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x8ed40ebff895fc8bdbd784ef17fb28af1a511039"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x40d9adf4242db09064734b334268938450e0d1db"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x417dd5dcb02ff764e3b45fea29c11eb66fd501c9"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x84516b90fb55da003d75cbe612fc4235b1d5d970"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x84516b90fb55da003d75cbe612fc4235b1d5d970"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x84516b90fb55da003d75cbe612fc4235b1d5d970"
  fn: "nonce()(uint256)"
  is: 52
  says: "the Safe has run 52 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x84516b90fb55da003d75cbe612fc4235b1d5d970"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x84516b90fb55da003d75cbe612fc4235b1d5d970"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x4d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e8"
  fn: "balanceOf(address)(uint256)"
  args: ["0x84516b90fb55da003d75cbe612fc4235b1d5d970"]
  is: 1063178328531970395069
  says: "the Safe holds 1,063 aEthWETH"
  for: [what, evidence-3]
- id: taken
  call: "0x84516b90fb55da003d75cbe612fc4235b1d5d970"
  data: "0x6a7612020000000000000000000000004d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000001cd148186b78d2c5de000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082756624abc321c6f2927de65773b09b29537bc1433e8f0db2448c28ec8385ec047c7572a9f86d834d790ac676cc2192c321960321485186cfa45e554378d4a40f1c487598cd0dc44a95bbdd8f298529613c322340fdaa805fab62c48b51f49860d16aa95cc4d980e15ae46111c6e22840d013f44a3839c72bc3c4de0b7e367db2041b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x84516b90fb55da003d75cbe612fc4235b1d5d970":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send 532 of the aEthWETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x84516b90fb55da003d75cbe612fc4235b1d5d970"
  data: "0x6a7612020000000000000000000000004d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000001cd148186b78d2c5de000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082756624abc321c6f2927de65773b09b29537bc1433e8f0db2448c28ec8385ec047c7572a9f86d834d790ac676cc2192c321960321485186cfa45e554378d4a40f1c487598cd0dc44a95bbdd8f298529613c322340fdaa805fab62c48b51f49860d16aa95cc4d980e15ae46111c6e22840d013f44a3839c72bc3c4de0b7e367db2041b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x84516b90fb55da003d75cbe612fc4235b1d5d970"
  data: "0x6a7612020000000000000000000000004d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000001cd148186b78d2c5de000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082756624abc321c6f2927de65773b09b29537bc1433e8f0db2448c28ec8385ec047c7572a9f86d834d790ac676cc2192c321960321485186cfa45e554378d4a40f1c487598cd0dc44a95bbdd8f298529613c322340fdaa805fab62c48b51f49860d16aa95cc4d980e15ae46111c6e22840d013f44a3839c72bc3c4de0b7e367db2041b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x84516b90fb55da003d75cbe612fc4235b1d5d970":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x84516b90fb55da003d75cbe612fc4235b1d5d970"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000008ed40ebff895fc8bdbd784ef17fb28af1a511039000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x84516b90fb55da003d75cbe612fc4235b1d5d970"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x84516b90fb55da003d75cbe612fc4235b1d5d970"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000008ed40ebff895fc8bdbd784ef17fb28af1a511039000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0x84516b90fb55da003d75cbe612fc4235b1d5d970"]
  is: [163061540878640, 64993274518494, 67086573593204, 8400, 8100, 2107474894176657606]
  says: "Aave counts $1.6M of this Safe's deposits and $0.6M of its debt"
  for: [what, justification, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass: 2-of-3 plain-key owners, no module or guard, taken with test keys, refused with real owners and one short, swap-run past no guard; name and code settle; Aave debt $0.65M matches."
  claims: "f9aaa98e46be83a188c4b3de72821a54667ec055c9673a1e1b2dc7fb4070f7c5"
related: []
---

## What happens

This Safe runs any transaction that two of its three owners sign. All three owners are ECDSA keys. A quantum attacker who derives two of them can take what it holds, above all 1,063 aEthWETH, less the $0.6M it owes Aave.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x84516b90fb55da003d75cbe612fc4235b1d5d970#readProxyContract) needs two of its three owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send 532 [aEthWETH](https://etherscan.io/address/0x4d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e8?a=0x84516b90fb55da003d75cbe612fc4235b1d5d970) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify and Etherscan (a Similar Match only) for 0x84516b90fb55da003d75cbe612fc4235b1d5d970: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.19 ETH + 2 priced tokens = $290
- No module and no guard at the block, so no other key set moves the money.
- `value.usd` counts only the tokens our tool prices. The Safe's deposits in Aave, Spark or large vaults were worth about $1,630,615 at the block, by those protocols' own prices, before the debt against them.
- Aave counts $1.6M of deposits against $0.6M of debt, so $1.0M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.
- Whose money: read from an index of the chain up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and about 280 tokens at the block's prices, what a protocol paid straight to an owner, and what others supplied for the Safe. 0x4f9f71f5 left $153k, and it had sent ETH to an owner who then ran the Safe. Other accounts left $2.0M, the largest 0x4951b8bc with $920k, and nothing shows whose that is. So part is the owners' own and part isn't shown to be.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` read from the Safe's whole life, by the census's ruling on #6709.
- 2026-12-31: `whose` kept, amounts recounted: payers read again by full address, equal payments each counted (#6709).
