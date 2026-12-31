---
id: safe-feb5d8a6-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-3 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xfeb5d8a6e71126529a2dca33fe0a9ca291ded0b6"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xfeb5d8a6e71126529a2dca33fe0a9ca291ded0b6#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 10556421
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
  call: "0xfeb5d8a6e71126529a2dca33fe0a9ca291ded0b6"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xfeb5d8a6e71126529a2dca33fe0a9ca291ded0b6"
  fn: "getOwners()(address[])"
  is: ["0x7d2b6c692cc2ba2b4d743cbe0e051a653644eaf3", "0x9924f4201bebbbf70611b0b8dbb27d73bd358efb", "0x53608449f2f4fbb1cecf6eb5f2f9f537214e61e5"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x7d2b6c692cc2ba2b4d743cbe0e051a653644eaf3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x9924f4201bebbbf70611b0b8dbb27d73bd358efb"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x53608449f2f4fbb1cecf6eb5f2f9f537214e61e5"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xfeb5d8a6e71126529a2dca33fe0a9ca291ded0b6"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xfeb5d8a6e71126529a2dca33fe0a9ca291ded0b6"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xfeb5d8a6e71126529a2dca33fe0a9ca291ded0b6"
  fn: "nonce()(uint256)"
  is: 10
  says: "the Safe has run 10 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xfeb5d8a6e71126529a2dca33fe0a9ca291ded0b6"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xfeb5d8a6e71126529a2dca33fe0a9ca291ded0b6"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xfeb5d8a6e71126529a2dca33fe0a9ca291ded0b6"]
  is: 10559155971424
  says: "the Safe holds 10,559,156 USDC"
  for: [what, evidence-3]
- id: taken
  call: "0xfeb5d8a6e71126529a2dca33fe0a9ca291ded0b6"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000099a7ebda56000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008211bdebd8b61cfa35954bf6f8f3f8b534254683d9345836ba9941900de8a4ef7742abe216aa4a82d4eab274355f1dd67f63df57117509aa8652f3c8995a01b0811b55ef458af78290863be3e27b0dd17d05dd9d86eb339181bd3da139dbb544e34d3413a5f3539d22cca53bead2e3cd2afcc34b6b95f804df49276f8209e5b857721c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xfeb5d8a6e71126529a2dca33fe0a9ca291ded0b6":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the USDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xfeb5d8a6e71126529a2dca33fe0a9ca291ded0b6"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000099a7ebda56000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008211bdebd8b61cfa35954bf6f8f3f8b534254683d9345836ba9941900de8a4ef7742abe216aa4a82d4eab274355f1dd67f63df57117509aa8652f3c8995a01b0811b55ef458af78290863be3e27b0dd17d05dd9d86eb339181bd3da139dbb544e34d3413a5f3539d22cca53bead2e3cd2afcc34b6b95f804df49276f8209e5b857721c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xfeb5d8a6e71126529a2dca33fe0a9ca291ded0b6"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000099a7ebda56000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008211bdebd8b61cfa35954bf6f8f3f8b534254683d9345836ba9941900de8a4ef7742abe216aa4a82d4eab274355f1dd67f63df57117509aa8652f3c8995a01b0811b55ef458af78290863be3e27b0dd17d05dd9d86eb339181bd3da139dbb544e34d3413a5f3539d22cca53bead2e3cd2afcc34b6b95f804df49276f8209e5b857721c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xfeb5d8a6e71126529a2dca33fe0a9ca291ded0b6":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xfeb5d8a6e71126529a2dca33fe0a9ca291ded0b6"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000007d2b6c692cc2ba2b4d743cbe0e051a653644eaf3000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xfeb5d8a6e71126529a2dca33fe0a9ca291ded0b6"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xfeb5d8a6e71126529a2dca33fe0a9ca291ded0b6"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000007d2b6c692cc2ba2b4d743cbe0e051a653644eaf3000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-1
  call: "0xdd629e5241cbc5919847783e6c96b2de4754e438"
  fn: "balanceOf(address)(uint256)"
  args: ["0xfeb5d8a6e71126529a2dca33fe0a9ca291ded0b6"]
  is: 12589051076609180617167687
  says: "the Safe holds 12,589,051 mTBILL"
  for: [what, notes]
- id: taken-2
  call: "0xfeb5d8a6e71126529a2dca33fe0a9ca291ded0b6"
  data: "0x6a761202000000000000000000000000dd629e5241cbc5919847783e6c96b2de4754e4380000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c0000000000000000000000000000000000000000000a69d5d38afcd3f0445347000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082711f3acadc3c48fa463a2854784a4b5b3b2d803bca5ec243471e517faf31962a1912d0460e4863e0c8492e6b267e8af22fd958819b5a68c63e4a8afd82b283a61c6f459ea8d42701bdf7c6e7a627d3f41b0447cf2ef31e85c6620e8e54fad9e0345a15e6cf0a7aedc5069edb358f16f421628c7e14f6df10de178bc69d70d410961b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xfeb5d8a6e71126529a2dca33fe0a9ca291ded0b6":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send all 12,589,051 mTBILL to a stranger"
  for: [what, notes]
- id: holds-3
  call: "0x9b5528528656dbc094765e2abb79f293c21191b9"
  fn: "balanceOf(address)(uint256)"
  args: ["0xfeb5d8a6e71126529a2dca33fe0a9ca291ded0b6"]
  is: 4277478191785613279856841
  says: "the Safe holds 4,277,478 mHYPER"
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This Safe runs any transaction that two of its three owners sign. All three owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 12,589,051 mTBILL, 10,559,156 USDC and 4,277,478 mHYPER.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xfeb5d8a6e71126529a2dca33fe0a9ca291ded0b6#readProxyContract) needs two of its three owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [USDC](https://etherscan.io/address/0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48?a=0xfeb5d8a6e71126529a2dca33fe0a9ca291ded0b6) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xfeb5d8a6e71126529a2dca33fe0a9ca291ded0b6: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 1 priced token = $10,556,421
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 12,589,051 mTBILL ($13.6M), 10,559,156 USDC ($10.6M), 4,277,478 mHYPER ($4.9M). `value.usd` counts only ETH and the tokens our tool prices. The other prices are DefiLlama's or the protocols' own at the block.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and the tokens of our price list. No owner paid in. Other accounts left $23.6M, the largest 0xa93766e8 with $9.7M. Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-31: filed for #6610, from the search of contracts by what they hold (#209).
- 2026-12-31: the front names the largest holdings, from the scan for #6709.
