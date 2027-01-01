---
id: safel2-229e0e56-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-3 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x229e0e5694fffec3fe5ee3ddbdaa77cd2f8a029f"
  name: "SafeL2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x229e0e5694fffec3fe5ee3ddbdaa77cd2f8a029f#code
  proxy_of: "0x29fcb43b46531bca003ddc8fcb67ffe91900c762"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 2449475
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace each ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
evidence_level: executed
checks:
- id: checked
  source: '0x29fcb43b46531bca003ddc8fcb67ffe91900c762'
  file: contracts/Safe.sol
  line: 172
  has: checkSignatures(txHash, txHashData, signatures);
  says: execTransaction checks the owners' signatures before it executes
  for: [what, justification]
- id: exec
  source: '0x29fcb43b46531bca003ddc8fcb67ffe91900c762'
  file: contracts/Safe.sol
  line: 203
  has: success = execute(to, value, data, operation,
  says: execTransaction then executes any call with any value
  for: [what, justification]
- id: ecdsa
  source: '0x29fcb43b46531bca003ddc8fcb67ffe91900c762'
  file: contracts/Safe.sol
  line: 329
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: an ordinary signature slot is recovered with ECDSA
  for: [what, evidence-1, justification]
- id: owner-match
  source: '0x29fcb43b46531bca003ddc8fcb67ffe91900c762'
  file: contracts/Safe.sol
  line: 331
  has: owners[currentOwner] != address(0)
  says: the recovered address only has to be a current owner; the owner's account is not asked
  for: [what, evidence-1, justification]
- id: legacy-1271
  source: '0x29fcb43b46531bca003ddc8fcb67ffe91900c762'
  file: contracts/Safe.sol
  line: 315
  has: ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE
  says: a contract owner is asked through isValidSignature(bytes,bytes)
  for: [action, justification, notes]
- id: legacy-magic
  source: '0x29fcb43b46531bca003ddc8fcb67ffe91900c762'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 6
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: the answer expected is the legacy magic 0x20c13b0b
  for: [action, notes]
- id: legacy-bytecode
  bytecode: '0x29fcb43b46531bca003ddc8fcb67ffe91900c762'
  has: 6320c13b0b
  says: the singleton pushes the legacy selector 0x20c13b0b
  for: [action, notes]
- id: no-final-1271
  bytecode: '0x29fcb43b46531bca003ddc8fcb67ffe91900c762'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 selector 0x1626ba7e is not in the singleton
  for: [action, notes]
- id: swap
  source: '0x29fcb43b46531bca003ddc8fcb67ffe91900c762'
  file: contracts/base/OwnerManager.sol
  line: 99
  has: function swapOwner(address prevOwner, address oldOwner, address newOwner) public authorized
  says: swapOwner replaces an owner, through a call by the Safe itself
  for: [action, justification]
- id: swap-set
  source: '0x29fcb43b46531bca003ddc8fcb67ffe91900c762'
  file: contracts/base/OwnerManager.sol
  lines:
  - 107
  - 109
  has: owners[prevOwner] = newOwner;
  says: swapOwner puts the new owner in the old one's place and removes the old one
  for: [action]
- id: self-call
  source: '0x29fcb43b46531bca003ddc8fcb67ffe91900c762'
  file: contracts/common/SelfAuthorized.sol
  line: 10
  has: require(msg.sender == address(this), "GS031");
  says: owner changes need a Safe transaction, so its owners have to approve them
  for: [action, justification]
- id: threshold
  call: "0x229e0e5694fffec3fe5ee3ddbdaa77cd2f8a029f"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x229e0e5694fffec3fe5ee3ddbdaa77cd2f8a029f"
  fn: "getOwners()(address[])"
  is: ["0x4a577e535f4e47593c20aa9751fa7acefab242a7", "0xa57e7508d920c48011e1524b063d789fe8823f8b", "0xa98126bef9c811949099f7a037ff66aaef4871e8"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x4a577e535f4e47593c20aa9751fa7acefab242a7"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xa57e7508d920c48011e1524b063d789fe8823f8b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xa98126bef9c811949099f7a037ff66aaef4871e8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x229e0e5694fffec3fe5ee3ddbdaa77cd2f8a029f"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x229e0e5694fffec3fe5ee3ddbdaa77cd2f8a029f"
  slot: "0x0"
  is: "0x00000000000000000000000029fcb43b46531bca003ddc8fcb67ffe91900c762"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x229e0e5694fffec3fe5ee3ddbdaa77cd2f8a029f"
  fn: "nonce()(uint256)"
  is: 4
  says: "the Safe has run 4 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x229e0e5694fffec3fe5ee3ddbdaa77cd2f8a029f"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: observed
  call: "0x229e0e5694fffec3fe5ee3ddbdaa77cd2f8a029f"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000023a75f0090e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008244856427738478b7f086d2d1604e57676ede7c4c1ede1171b521076259bf990c461c4e88efabe200b66e7e927de6dde93b49a9031d46c10b93dea26e2dee640b1c9217af06cabe7246d9c4cfc725c696b78d9e60f6b04876e6f2f63129f464543810d896f0619ca717a9898605a89236dfca015d13a3a5bedc132559f98b2046021b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x229e0e5694fffec3fe5ee3ddbdaa77cd2f8a029f":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
    "0xa8dfb37ba1f98171ede39ac5c48ecb5bf23f78a4":
      stateDiff:
        "0xd3f09392cbd33b77237b6196f49a68fcc02fb5d2d887ebe8aa50e3b02545d3f3": "0x0000000000000000000000001110d905d49c9e4337c65c417fe5b35d82ce0aaa"
  reverts_with: "Safe is locked"
  says: "when one of the two test keys is the guard's observer, the same call is refused today"
  for: [what, notes]
- id: guard
  storage: "0x229e0e5694fffec3fe5ee3ddbdaa77cd2f8a029f"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: "0x000000000000000000000000a8dfb37ba1f98171ede39ac5c48ecb5bf23f78a4"
  says: "a transaction guard is set"
  for: [what, notes]
- id: observer
  call: "0xa8dfb37ba1f98171ede39ac5c48ecb5bf23f78a4"
  fn: "safeObserver(address)(address)"
  args: ["0x229e0e5694fffec3fe5ee3ddbdaa77cd2f8a029f"]
  is: "0xa57e7508d920c48011e1524b063d789fe8823f8b"
  says: "one of the three owners is the guard's observer"
  for: [what, notes]
- id: observer-wait
  call: "0xa8dfb37ba1f98171ede39ac5c48ecb5bf23f78a4"
  fn: "safeTimelock(address)(uint256)"
  args: ["0x229e0e5694fffec3fe5ee3ddbdaa77cd2f8a029f"]
  is: 8760
  says: "whose signature counts only 8,760 hours, a year, after the last transaction"
  for: [what, notes]
- id: last-tx
  call: "0xa8dfb37ba1f98171ede39ac5c48ecb5bf23f78a4"
  fn: "safeLastTxTime(address)(uint256)"
  args: ["0x229e0e5694fffec3fe5ee3ddbdaa77cd2f8a029f"]
  is: 1786934747
  says: "the last one was on 17 August 2026"
  for: [notes]
- id: holds
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x229e0e5694fffec3fe5ee3ddbdaa77cd2f8a029f"]
  is: 2450110023950
  says: "the Safe holds 2,450,110 USDC"
  for: [what, evidence-3]
- id: taken
  call: "0x229e0e5694fffec3fe5ee3ddbdaa77cd2f8a029f"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000023a75f0090e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008244856427738478b7f086d2d1604e57676ede7c4c1ede1171b521076259bf990c461c4e88efabe200b66e7e927de6dde93b49a9031d46c10b93dea26e2dee640b1c9217af06cabe7246d9c4cfc725c696b78d9e60f6b04876e6f2f63129f464543810d896f0619ca717a9898605a89236dfca015d13a3a5bedc132559f98b2046021b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x229e0e5694fffec3fe5ee3ddbdaa77cd2f8a029f":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the USDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x229e0e5694fffec3fe5ee3ddbdaa77cd2f8a029f"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000023a75f0090e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008244856427738478b7f086d2d1604e57676ede7c4c1ede1171b521076259bf990c461c4e88efabe200b66e7e927de6dde93b49a9031d46c10b93dea26e2dee640b1c9217af06cabe7246d9c4cfc725c696b78d9e60f6b04876e6f2f63129f464543810d896f0619ca717a9898605a89236dfca015d13a3a5bedc132559f98b2046021b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x229e0e5694fffec3fe5ee3ddbdaa77cd2f8a029f"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000023a75f0090e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008244856427738478b7f086d2d1604e57676ede7c4c1ede1171b521076259bf990c461c4e88efabe200b66e7e927de6dde93b49a9031d46c10b93dea26e2dee640b1c9217af06cabe7246d9c4cfc725c696b78d9e60f6b04876e6f2f63129f464543810d896f0619ca717a9898605a89236dfca015d13a3a5bedc132559f98b2046021b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x229e0e5694fffec3fe5ee3ddbdaa77cd2f8a029f":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x229e0e5694fffec3fe5ee3ddbdaa77cd2f8a029f"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000004a577e535f4e47593c20aa9751fa7acefab242a7000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x229e0e5694fffec3fe5ee3ddbdaa77cd2f8a029f"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x229e0e5694fffec3fe5ee3ddbdaa77cd2f8a029f"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000004a577e535f4e47593c20aa9751fa7acefab242a7000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/13a508fbf370aab10b09fcafacc07dee84b05687/safe-cards/whose/group-6.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This Safe runs what two of its three owners sign, all ECDSA keys. A quantum attacker who derives the right two can take all it holds, above all 2,450,110 USDC. Its guard bars one owner, an observer, until a year after the last transaction, so today it takes the other two.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x29fcb43b46531bca003ddc8fcb67ffe91900c762#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x229e0e5694fffec3fe5ee3ddbdaa77cd2f8a029f#readProxyContract) needs two of its three owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [USDC](https://etherscan.io/address/0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48?a=0x229e0e5694fffec3fe5ee3ddbdaa77cd2f8a029f) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x29fcb43b46531bca003ddc8fcb67ffe91900c762
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify and Etherscan (a Similar Match only) for 0x229e0e5694fffec3fe5ee3ddbdaa77cd2f8a029f: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x29fcb43b46531bca003ddc8fcb67ffe91900c762: verified, name SafeL2
- value at block 26,740,000: 0.00 ETH + 1 priced token = $2,449,475
- No module at the block, so no other key set moves the money. The guard is Mixin's (MixinSafeGuard): by its source the three owners are a user, a signer group of Mixin's nodes, and an observer named by Mixin or the user. The observer's signature counts only a year after the last transaction, on 17 August 2027. Then any two of the three keys are enough.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts, at the block's prices: USDC $2.45M.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. No owner was ever removed. Of what it holds today, none is shown to be the owners'. The rest came from other accounts, the most from 0x28c6c062 ($5.0M). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
