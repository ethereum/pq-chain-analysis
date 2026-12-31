---
id: safe-9446ccb8-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can take the money of this 2-of-7 Safe"
status: confirmed
severity: MEDIUM
justification: "Two forged owner keys move what it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x9446ccb8853ed054d47c9c68d6835b5d67a34112"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9446ccb8853ed054d47c9c68d6835b5d67a34112#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 974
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
  call: "0x9446ccb8853ed054d47c9c68d6835b5d67a34112"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x9446ccb8853ed054d47c9c68d6835b5d67a34112"
  fn: "getOwners()(address[])"
  is: ["0x45793b90fa489a118ca0bde4e643fc7021cbb5e5", "0x2c6f618c05ac63a13373c3a9bb41d65faa05fa74", "0x8f69987116e198707c5e6c10a702ef7ff8259ab1", "0xfbcaf6057a923a08dd2284736f94b14344a09748", "0xdf0ec3b4023f9c0cc7f112858f74ffbba339c078", "0x7875839110acd222fe76fd5f3ab2f7bb07e80978", "0x466be5ba3933925a3666cca42613900723d0eb2c"]
  says: "the seven owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x45793b90fa489a118ca0bde4e643fc7021cbb5e5"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x2c6f618c05ac63a13373c3a9bb41d65faa05fa74"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x8f69987116e198707c5e6c10a702ef7ff8259ab1"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xfbcaf6057a923a08dd2284736f94b14344a09748"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xdf0ec3b4023f9c0cc7f112858f74ffbba339c078"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x7875839110acd222fe76fd5f3ab2f7bb07e80978"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0x466be5ba3933925a3666cca42613900723d0eb2c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x9446ccb8853ed054d47c9c68d6835b5d67a34112"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x9446ccb8853ed054d47c9c68d6835b5d67a34112"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x9446ccb8853ed054d47c9c68d6835b5d67a34112"
  fn: "nonce()(uint256)"
  is: 103
  says: "the Safe has run 103 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x9446ccb8853ed054d47c9c68d6835b5d67a34112"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x9446ccb8853ed054d47c9c68d6835b5d67a34112"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x4d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e8"
  fn: "balanceOf(address)(uint256)"
  args: ["0x9446ccb8853ed054d47c9c68d6835b5d67a34112"]
  is: 1228022796328101146829
  says: "the Safe holds 1,228 aEthWETH"
  for: [what, evidence-3]
- id: taken
  call: "0x9446ccb8853ed054d47c9c68d6835b5d67a34112"
  data: "0x6a7612020000000000000000000000004d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000010a48f58baac95bc33000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082b0842fade67a1d6fca8660a3db60685ec6b378d3eaa3ba055acd6f7589da662d6d38badeb7d0b1b98c1a65e4db7127132571c541db377d4829c193f1c6ecd5f31bd1895e29f81ef9d9a979e4a46246087ac67f37031e0c396164f18f2769c718701a1e9891187bf0f21b95730dddaf1ee1a2b6062240e54b7a4939e72fca30daf31c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x9446ccb8853ed054d47c9c68d6835b5d67a34112":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send 307 of the aEthWETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x9446ccb8853ed054d47c9c68d6835b5d67a34112"
  data: "0x6a7612020000000000000000000000004d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000010a48f58baac95bc33000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082b0842fade67a1d6fca8660a3db60685ec6b378d3eaa3ba055acd6f7589da662d6d38badeb7d0b1b98c1a65e4db7127132571c541db377d4829c193f1c6ecd5f31bd1895e29f81ef9d9a979e4a46246087ac67f37031e0c396164f18f2769c718701a1e9891187bf0f21b95730dddaf1ee1a2b6062240e54b7a4939e72fca30daf31c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x9446ccb8853ed054d47c9c68d6835b5d67a34112"
  data: "0x6a7612020000000000000000000000004d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000010a48f58baac95bc33000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082b0842fade67a1d6fca8660a3db60685ec6b378d3eaa3ba055acd6f7589da662d6d38badeb7d0b1b98c1a65e4db7127132571c541db377d4829c193f1c6ecd5f31bd1895e29f81ef9d9a979e4a46246087ac67f37031e0c396164f18f2769c718701a1e9891187bf0f21b95730dddaf1ee1a2b6062240e54b7a4939e72fca30daf31c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x9446ccb8853ed054d47c9c68d6835b5d67a34112":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x9446ccb8853ed054d47c9c68d6835b5d67a34112"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000045793b90fa489a118ca0bde4e643fc7021cbb5e5000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9446ccb8853ed054d47c9c68d6835b5d67a34112"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x9446ccb8853ed054d47c9c68d6835b5d67a34112"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000045793b90fa489a118ca0bde4e643fc7021cbb5e5000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0x9446ccb8853ed054d47c9c68d6835b5d67a34112"]
  is: [188344028494120, 104663685405699, 47894977674538, 8400, 8100, 1511593857237194388]
  says: "Aave counts $1.9M of this Safe's deposits and $1.0M of its debt"
  for: [what, justification, notes]
- id: paid-by-owner
  logs: "0x9446ccb8853ed054d47c9c68d6835b5d67a34112"
  topic: "0x3d0ce9bfc3ed7d6862dbb28b2dea94561fe714a1b4d019aa8af39730d1ad7c3d"
  topics: ["0x0000000000000000000000007875839110acd222fe76fd5f3ab2f7bb07e80978"]
  from: 23041612
  to: 23041612
  min: 1
  has: "00000000000000000000000000000000000000000000003b7edf43321f360000"
  says: "owner 0x78758391 paid 1,098 ETH into the Safe (its SafeReceived event)"
  for: [whose, notes]
- id: paid-by-other
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000a9d1e08c7793af67e9d92fe308d5697fb81d3e43", "0x0000000000000000000000009446ccb8853ed054d47c9c68d6835b5d67a34112"]
  from: 23197704
  to: 23197704
  min: 1
  has: "0000000000000000000000000000000000000000000000000000005d21dba000"
  says: "0xa9d1e08c paid 400,000 USDC into the Safe"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2c8e7-026d-729e-9161-e7b375f65507, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check holds at block 26,738,500: two forged owner keys meet the 2-of-7 threshold, the owners can swap in signer contracts, and whose is mixed from the corrected whole-life reading."
  claims: "771db920f1d392c9dd6352c0618ce598cfafbf189d32e0c6cc1f93786ada6e4f"
related: []
---

## What happens

This Safe runs any transaction that two of its seven owners sign. All seven owners are ECDSA keys. A quantum attacker who derives two of them can take what it holds, above all 1,228 aEthWETH, less the $1.0M it owes Aave.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x9446ccb8853ed054d47c9c68d6835b5d67a34112#readProxyContract) needs two of its seven owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send 307 [aEthWETH](https://etherscan.io/address/0x4d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e8?a=0x9446ccb8853ed054d47c9c68d6835b5d67a34112) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x9446ccb8853ed054d47c9c68d6835b5d67a34112: verified, name GnosisSafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.64 ETH + 0 priced tokens = $974
- No module and no guard at the block, so no other key set moves the money.
- `value.usd` counts only the tokens our tool prices. The Safe's deposits in Aave, Spark or large vaults were worth about $1,883,440 at the block, by those protocols' own prices, before the debt against them.
- Aave counts $1.9M of deposits against $1.0M of debt, so $0.8M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.
- Whose money: part is the owners' own, part isn't shown to be. Owner 0x78758391 paid in 1,098 ETH (check paid-by-owner). But 0xa9d1e08c paid in 400,000 USDC (check paid-by-other), and it is no owner. Whose that money is was not established.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` settled from the owners' own payments, by the census's test on #6632.
- 2026-12-30: `whose` corrected from `operator` to `mixed`: accounts that are no owner paid in more than 1% (#6709).
