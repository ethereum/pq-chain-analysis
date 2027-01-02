---
id: safe-94b4f73c-owner-ecdsa-keys
format: 2
title: "One forged owner key can empty this 1-of-2 Safe"
status: candidate
severity: MEDIUM
justification: "One forged owner key moves all it holds; its owners can disable the module and change signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x94b4f73c243dd07de627ad22c279cb6cad1f722b"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x94b4f73c243dd07de627ad22c279cb6cad1f722b#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 3183087
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Disable the delay module, or give it post-quantum members; then swap each owner for a post-quantum signer contract."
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
  call: "0x94b4f73c243dd07de627ad22c279cb6cad1f722b"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "one owner approval runs a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x94b4f73c243dd07de627ad22c279cb6cad1f722b"
  fn: "getOwners()(address[])"
  is: ["0x470cc12c8600bca705c70c4bcb1ab206cc057632", "0xddef5731bfc6cf83355351349e14376dab7d1bdc"]
  says: "the two owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x470cc12c8600bca705c70c4bcb1ab206cc057632"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xddef5731bfc6cf83355351349e14376dab7d1bdc"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x94b4f73c243dd07de627ad22c279cb6cad1f722b"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x94b4f73c243dd07de627ad22c279cb6cad1f722b"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x94b4f73c243dd07de627ad22c279cb6cad1f722b"
  fn: "nonce()(uint256)"
  is: 124
  says: "the Safe has run 124 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0x94b4f73c243dd07de627ad22c279cb6cad1f722b"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0x3d5d734f5cc2d516b87c6be69698c4812163bd26"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled: a Zodiac Delay module"
  for: [what, action, notes]
- id: delay-members
  call: "0x3d5d734f5cc2d516b87c6be69698c4812163bd26"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0x7da740d237575470b19284ec013fb5ea1f680f00"], "0x0000000000000000000000000000000000000001"]
  says: "one account may queue transactions there"
  for: [what, action, notes]
- id: delay-member-is
  code: "0x7da740d237575470b19284ec013fb5ea1f680f00"
  is: empty
  says: "0x7da740d2 has no code: a plain key"
  for: [what, action, notes]
- id: delay-wait
  call: "0x3d5d734f5cc2d516b87c6be69698c4812163bd26"
  fn: "txCooldown()(uint256)"
  is: 172800
  says: "a queued transaction waits 172,800 seconds, 2 days"
  for: [what, action, notes]
- id: delay-rule
  source: "0x3d5d734f5cc2d516b87c6be69698c4812163bd26"
  file: Delay.sol
  line: 187
  has: "block.timestamp - txCreationTimestamp >= txCooldown,"
  says: "after the wait anyone can have it run by the Safe"
  for: [what, action, notes]
- id: delay-stop
  source: "0x3d5d734f5cc2d516b87c6be69698c4812163bd26"
  file: Delay.sol
  line: 114
  has: "function setTxNonce(uint256 _nonce) public onlyOwner {"
  says: "the module's owner can skip a queued transaction meanwhile"
  for: [action, notes]
- id: delay-owner
  call: "0x3d5d734f5cc2d516b87c6be69698c4812163bd26"
  fn: "owner()(address)"
  is: "0x94b4f73c243dd07de627ad22c279cb6cad1f722b"
  says: "the owner of the module is this Safe"
  for: [action, notes]
- id: delay-target
  call: "0x3d5d734f5cc2d516b87c6be69698c4812163bd26"
  fn: "target()(address)"
  is: "0x94b4f73c243dd07de627ad22c279cb6cad1f722b"
  says: "its transactions run through this Safe"
  for: [what, notes]
- id: delay-queue
  call: "0x3d5d734f5cc2d516b87c6be69698c4812163bd26"
  data: "0x468721a70000000000000000000000008c106eedad96553e64287a5a6839c3cc78afa3d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000"
  from: "0x7da740d237575470b19284ec013fb5ea1f680f00"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "0x7da740d2 can queue a transfer of the Safe's tokens"
  for: [what, notes]
- id: delay-queue-other
  call: "0x3d5d734f5cc2d516b87c6be69698c4812163bd26"
  data: "0x468721a70000000000000000000000008c106eedad96553e64287a5a6839c3cc78afa3d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "another account cannot"
  for: [notes]
- id: module-off
  call: "0x94b4f73c243dd07de627ad22c279cb6cad1f722b"
  data: "0xe009cfde00000000000000000000000000000000000000000000000000000000000000010000000000000000000000003d5d734f5cc2d516b87c6be69698c4812163bd26"
  from: "0x94b4f73c243dd07de627ad22c279cb6cad1f722b"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0x94b4f73c243dd07de627ad22c279cb6cad1f722b"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x8c106eedad96553e64287a5a6839c3cc78afa3d0"
  fn: "balanceOf(address)(uint256)"
  args: ["0x94b4f73c243dd07de627ad22c279cb6cad1f722b"]
  is: 1593468786273812824356411
  says: "the Safe holds 1,593,469 gtusdcp"
  for: [what, evidence-3]
- id: taken
  call: "0x94b4f73c243dd07de627ad22c279cb6cad1f722b"
  data: "0x6a7612020000000000000000000000008c106eedad96553e64287a5a6839c3cc78afa3d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000001516e1db1bc924206763b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000417c54af0b39f819759892049d52e677cc5e868a02bbd94d78520012c35366f4857740c2e16117443acf77d10ee3e2cb793154b9f08e912edf63c201679754b0551b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x94b4f73c243dd07de627ad22c279cb6cad1f722b":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with one test key set as owner, its signature sends all of the gtusdcp to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x94b4f73c243dd07de627ad22c279cb6cad1f722b"
  data: "0x6a7612020000000000000000000000008c106eedad96553e64287a5a6839c3cc78afa3d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000001516e1db1bc924206763b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000417c54af0b39f819759892049d52e677cc5e868a02bbd94d78520012c35366f4857740c2e16117443acf77d10ee3e2cb793154b9f08e912edf63c201679754b0551b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x94b4f73c243dd07de627ad22c279cb6cad1f722b"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000470cc12c8600bca705c70c4bcb1ab206cc057632000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x94b4f73c243dd07de627ad22c279cb6cad1f722b"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x94b4f73c243dd07de627ad22c279cb6cad1f722b"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000470cc12c8600bca705c70c4bcb1ab206cc057632000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0xbeef088055857739c12cd3765f20b7679def0f51"
  fn: "balanceOf(address)(uint256)"
  args: ["0x94b4f73c243dd07de627ad22c279cb6cad1f722b"]
  is: 1450605711659244578414527
  says: "the Safe holds 1,450,606 steakUSDC"
  for: [what, notes]
- id: taken-2
  call: "0x94b4f73c243dd07de627ad22c279cb6cad1f722b"
  data: "0x6a761202000000000000000000000000beef088055857739c12cd3765f20b7679def0f510000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c00000000000000000000000000000000000000000001332d7e425ba187cc1fbf000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041d5ce4d7869c4af32f47a621c817a7130390e92c987d933394a6810a259dee80102c783a2a8eeecefa77fd08febe43f777dc7dccd3d7b4d15caff3fc007e66a771b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x94b4f73c243dd07de627ad22c279cb6cad1f722b":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send all 1,450,606 steakUSDC to a stranger"
  for: [what, notes]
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

This Safe obeys one of its two owners, both ECDSA keys. A quantum attacker who derives one of them can take all it holds, above all 1,593,469 gtusdcp and 1,450,606 steakUSDC. One more key can queue any transaction in its delay module; it runs after 2 days unless the owners stop it.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x94b4f73c243dd07de627ad22c279cb6cad1f722b#readProxyContract) needs one of its two owners, none with code.
- In a simulation, one test key in the owner's place makes the Safe send all its [gtusdcp](https://etherscan.io/address/0x8c106eedad96553e64287a5a6839c3cc78afa3d0?a=0x94b4f73c243dd07de627ad22c279cb6cad1f722b) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 1 valid owner approval, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x94b4f73c243dd07de627ad22c279cb6cad1f722b: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 2 priced tokens = $3,183,087, of it $3,183,087 on deposit, net of debt
- Delay module 0x3d5d734f: one more key can queue any transaction. It waits 2 days, in which the Safe can skip it.
- The module is a separate key set: changing this Safe's owners does not close it. No guard is set.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 1,593,469 gtusdcp ($1.7M), 1,450,606 steakUSDC ($1.5M). `value.usd` counts ETH, the tokens our tool prices, and deposits in Aave, Spark and large vaults, net of debt. The other prices are DefiLlama's or the protocols' own at the block.
- The simulation writes test keys into the owner list and changes nothing else.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-31: the front names the largest holdings, from the scan for #6709.
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
