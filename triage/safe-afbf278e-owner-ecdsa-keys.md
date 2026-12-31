---
id: safe-afbf278e-owner-ecdsa-keys
format: 2
title: "One forged owner key can take the money of this 1-of-1 Safe"
status: candidate
severity: MEDIUM
justification: "One forged owner key moves what it holds; its owner can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xafbf278e06d2269aba2a4898afbab2ecb2584924"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xafbf278e06d2269aba2a4898afbab2ecb2584924#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose:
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
  call: "0xafbf278e06d2269aba2a4898afbab2ecb2584924"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "one owner approval runs a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xafbf278e06d2269aba2a4898afbab2ecb2584924"
  fn: "getOwners()(address[])"
  is: ["0xc98b5ef1ab3587e2c53013c822252578b9a056e2"]
  says: "the one owner"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xc98b5ef1ab3587e2c53013c822252578b9a056e2"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xafbf278e06d2269aba2a4898afbab2ecb2584924"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xafbf278e06d2269aba2a4898afbab2ecb2584924"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xafbf278e06d2269aba2a4898afbab2ecb2584924"
  fn: "nonce()(uint256)"
  is: 238
  says: "the Safe has run 238 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xafbf278e06d2269aba2a4898afbab2ecb2584924"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xafbf278e06d2269aba2a4898afbab2ecb2584924"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xbdfa7b7893081b35fb54027489e2bc7a38275129"
  fn: "balanceOf(address)(uint256)"
  args: ["0xafbf278e06d2269aba2a4898afbab2ecb2584924"]
  is: 772880018724766717143
  says: "the Safe holds 773 aEthweETH"
  for: [what, evidence-3]
- id: taken
  call: "0xafbf278e06d2269aba2a4898afbab2ecb2584924"
  data: "0x6a761202000000000000000000000000bdfa7b7893081b35fb54027489e2bc7a382751290000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000055ce9241d0b21fe000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041cd7e051937b265e241af28c68c95b3e575282cbfe597e696629517492e7e0ec06c1011bb6c6e060812cb7f80e1fda17ed0988a4ee7073876e0da1f73c71daf071b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xafbf278e06d2269aba2a4898afbab2ecb2584924":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with one test key set as owner, its signature sends 0.39 of the aEthweETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xafbf278e06d2269aba2a4898afbab2ecb2584924"
  data: "0x6a761202000000000000000000000000bdfa7b7893081b35fb54027489e2bc7a382751290000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000055ce9241d0b21fe000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041cd7e051937b265e241af28c68c95b3e575282cbfe597e696629517492e7e0ec06c1011bb6c6e060812cb7f80e1fda17ed0988a4ee7073876e0da1f73c71daf071b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xafbf278e06d2269aba2a4898afbab2ecb2584924"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c98b5ef1ab3587e2c53013c822252578b9a056e2000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xafbf278e06d2269aba2a4898afbab2ecb2584924"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xafbf278e06d2269aba2a4898afbab2ecb2584924"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c98b5ef1ab3587e2c53013c822252578b9a056e2000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0xafbf278e06d2269aba2a4898afbab2ecb2584924"]
  is: [131779169071028, 125069915434313, 0, 9500, 9300, 1000961823494849801]
  says: "Aave counts $1.3M of this Safe's deposits and $1.3M of its debt"
  for: [what, justification, notes]
- id: holds-2
  call: "0xbf10bdfe177de0336afd7fccf80a904e15386219"
  fn: "getUserSuppliedAssets(uint256,address)(uint256)"
  args: [0, "0xafbf278e06d2269aba2a4898afbab2ecb2584924"]
  is: 279187148129344943331
  says: "the Safe has 279 weETH in Aave v4"
  for: [what, notes]
- id: debt-aave4
  call: "0xbf10bdfe177de0336afd7fccf80a904e15386219"
  fn: "getUserTotalDebt(uint256,address)(uint256)"
  args: [1, "0xafbf278e06d2269aba2a4898afbab2ecb2584924"]
  is: 295922692252696814789
  says: "the Safe owes 295.92 WETH on Aave v4"
  for: [what, justification, notes]
- id: debt-aave4-asset
  call: "0xbf10bdfe177de0336afd7fccf80a904e15386219"
  data: "0x77778db30000000000000000000000000000000000000000000000000000000000000001"
  is: "0x000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000cca852bc40e560adc3b1cc58ca5b55638ce826c9000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000"
  says: "that debt is in WETH: the reserve's first word names it"
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Every check holds at block 26,738,500: one forged owner key meets the 1-of-1 threshold, the owners can swap in signer contracts, and whose is operator from the corrected whole-life reading."
  claims: "6cdf01752575f374700b6b370c870e2d801df04ec60c82334a8aed8431682597"
related: []
---

## What happens

This Safe runs any transaction that its one owner signs, and that owner is an ECDSA key. A quantum attacker who derives that key can take what it holds, above all 773 aEthweETH and 279 weETH in Aave v4, less the $1.7M it owes Aave.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xafbf278e06d2269aba2a4898afbab2ecb2584924#readProxyContract) needs its one owner, a plain key.
- In a simulation, one test key in the owner's place makes the Safe send 0.39 [aEthweETH](https://etherscan.io/address/0xbdfa7b7893081b35fb54027489e2bc7a38275129?a=0xafbf278e06d2269aba2a4898afbab2ecb2584924) to a stranger; with its real owner it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 1 valid owner approval, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- Sourcify for 0xafbf278e06d2269aba2a4898afbab2ecb2584924: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 773 aEthweETH ($1.3M), 279 weETH in Aave v4 ($0.5M). It owes $1.7M to Aave, $1.3M on version 3 and 295.92 WETH ($0.5M) on version 4. `value.usd` counts only ETH and the tokens our tool prices. The other prices are DefiLlama's or the protocols' own at the block.
- The weETH backs the debt: in the runs none of it could leave before some of the debt is repaid.
- Aave counts $1.3M of deposits against $1.3M of debt, so $0.1M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. The amount in it is what passed, not the most that can leave.
- Whose money: read from an index of the chain up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and about 280 tokens at the block's prices, what a protocol paid straight to an owner, and what others supplied for the Safe. The owners' accounts, with their own smart accounts, paid in $29.9M and took out $28.2M. $20.9M of what they paid in had come to an owner within a week before from 0x20811867, 0x7902bc5b and 0xc2f76b25, which gave no owner most of its ETH apart from that money, so nothing shows whose that part is. No other account paid in. The owners took out more than the rest, so nothing of theirs is shown to be left.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` read from the Safe's whole life, by the census's ruling on #6709.
- 2026-12-31: the front names the largest holdings and the debt, from the scan for #6709.
- 2026-12-31: a check of the debt on Aave v4 added (#6934).
- 2026-12-31: `whose` left open and the card back to a candidate: the owners have nothing of their own left once others' money that passed through is set apart (#6921).
