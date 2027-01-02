---
id: safe-adf9e6c8-owner-ecdsa-keys
format: 2
title: "One forged owner key can take the money of this 1-of-2 Safe"
status: confirmed
severity: MEDIUM
justification: "One forged owner key moves what it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xadf9e6c82ed1828db23435fe57f5d42fbcb116db"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xadf9e6c82ed1828db23435fe57f5d42fbcb116db#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 7617454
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
  says: owner changes need a Safe transaction, so one owner approves them
  for: [action, justification]
- id: threshold
  call: "0xadf9e6c82ed1828db23435fe57f5d42fbcb116db"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "one owner approval runs a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xadf9e6c82ed1828db23435fe57f5d42fbcb116db"
  fn: "getOwners()(address[])"
  is: ["0x8ca3cff6d91c3e4656e7355649db2ce4ff0e2572", "0xb04a1cefa0d04c424084ba691d406b7b2ed13229"]
  says: "the two owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x8ca3cff6d91c3e4656e7355649db2ce4ff0e2572"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xb04a1cefa0d04c424084ba691d406b7b2ed13229"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xadf9e6c82ed1828db23435fe57f5d42fbcb116db"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xadf9e6c82ed1828db23435fe57f5d42fbcb116db"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xadf9e6c82ed1828db23435fe57f5d42fbcb116db"
  fn: "nonce()(uint256)"
  is: 36
  says: "the Safe has run 36 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xadf9e6c82ed1828db23435fe57f5d42fbcb116db"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xadf9e6c82ed1828db23435fe57f5d42fbcb116db"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x5ee5bf7ae06d1be5997a1a72006fe6c607ec6de8"
  fn: "balanceOf(address)(uint256)"
  args: ["0xadf9e6c82ed1828db23435fe57f5d42fbcb116db"]
  is: 2500373674
  says: "the Safe holds 25.00 aEthWBTC"
  for: [what, evidence-3]
- id: taken
  call: "0xadf9e6c82ed1828db23435fe57f5d42fbcb116db"
  data: "0x6a7612020000000000000000000000005ee5bf7ae06d1be5997a1a72006fe6c607ec6de80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000004a845655000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041fcf9abee7499b2bf48287724940012a6603a94f37ff85ffaed9f1aa646a6c307677f21b344e2d90db018bf4fc0cddfc4145ebc1363b01b117ad7baf56e5523851c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xadf9e6c82ed1828db23435fe57f5d42fbcb116db":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with one test key set as owner, its signature sends 12.50 of the aEthWBTC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xadf9e6c82ed1828db23435fe57f5d42fbcb116db"
  data: "0x6a7612020000000000000000000000005ee5bf7ae06d1be5997a1a72006fe6c607ec6de80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000004a845655000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041fcf9abee7499b2bf48287724940012a6603a94f37ff85ffaed9f1aa646a6c307677f21b344e2d90db018bf4fc0cddfc4145ebc1363b01b117ad7baf56e5523851c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xadf9e6c82ed1828db23435fe57f5d42fbcb116db"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000008ca3cff6d91c3e4656e7355649db2ce4ff0e2572000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xadf9e6c82ed1828db23435fe57f5d42fbcb116db"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xadf9e6c82ed1828db23435fe57f5d42fbcb116db"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000008ca3cff6d91c3e4656e7355649db2ce4ff0e2572000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0xadf9e6c82ed1828db23435fe57f5d42fbcb116db"]
  is: [119669711996673, 11155387627519, 85777079089786, 8500, 8100, 9118397190093410804]
  says: "Aave counts $1.2M of this Safe's deposits and $0.1M of its debt"
  for: [what, justification, notes]
- id: holds-1
  call: "0xdb591ea2e5db886da872654d58f6cc584b68e7cc"
  fn: "accountState(address)(uint128,uint128,uint256)"
  args: ["0xadf9e6c82ed1828db23435fe57f5d42fbcb116db"]
  is: [3201972255539721476487, 9278403399398395878203595, 1001078050960619935819675075]
  says: "the Safe has 3,202 gOHM in Olympus's Cooler"
  for: [what, notes]
- id: holds-2
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xadf9e6c82ed1828db23435fe57f5d42fbcb116db"]
  is: 6262284624983
  says: "the Safe holds 6,262,285 USDC"
  for: [what, notes]
- id: debt-cooler
  call: "0xdb591ea2e5db886da872654d58f6cc584b68e7cc"
  fn: "accountDebt(address)(uint128)"
  args: ["0xadf9e6c82ed1828db23435fe57f5d42fbcb116db"]
  is: 9345041037172436334033549
  says: "the Safe owes Olympus 9,345,041 USDS"
  for: [what, justification, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at block 26,738,500. The Safe runs the 1.4.1 code, which recovers each signature with ecrecover and only asks whether the address is an owner. One approval is enough, both owners are plain keys, and one of them has sent 63 transactions, so its public key is on chain. No module or guard acts without them. With a test key in an owner's place the Safe sends aEthWBTC to a stranger; with its real owners it refuses the same call. The Safe can put a contract in an owner's place, and this code asks it through isValidSignature(bytes,bytes), the form the action names. The gOHM, the USDC and both debts are as stated: Olympus's own accountPosition gives 3,201.97 gOHM against 9,345,041 USDS, and a call from the Safe moves all 6,262,285 USDC."
  claims: "c2a82fbfbd0199feea7db58edef04aea53f14f8c9630b13abcd5341bcabd5347"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Mixed holds: owner 0x8ca3cff6 paid in $4.45M; plain accounts 0x659c3f3d and 0x837fe4e4 left $274k, incl. 18 WBTC, with no tie shown; Cooler debt 9,345,041 USDS, Aave debt $0.11M, 1.4.1 selector read."
  claims: "2191ff16c41dac8f9796ec36cef310050e43527e5eb2903bd266e0700173263f"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify.py --value gives $7,617,454 (was $6,530,541), equal to the file; only value, its words and a History line changed; selector fits the singleton."
  claims: "8199b65fdb32a76b1c92ce500c3aa89295749b73679b10ab3573ae44a31fdf91"
related: []
---

## What happens

This Safe runs any transaction that one of its two owners signs. Both are ECDSA keys. A quantum attacker who derives one of them can take what it holds, above all 3,202 gOHM in Olympus's Cooler and 6,262,285 USDC, less the $9.3M it owes Olympus and $0.1M it owes Aave.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xadf9e6c82ed1828db23435fe57f5d42fbcb116db#readProxyContract) needs one of its two owners, none with code.
- In a simulation, one test key in the owner's place makes the Safe send 12.50 [aEthWBTC](https://etherscan.io/address/0x5ee5bf7ae06d1be5997a1a72006fe6c607ec6de8?a=0xadf9e6c82ed1828db23435fe57f5d42fbcb116db) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 1 valid owner approval, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- Sourcify and Etherscan (a Similar Match only) for 0xadf9e6c82ed1828db23435fe57f5d42fbcb116db: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 11.48 ETH + 4 priced tokens = $7,617,454, of it $1,086,913 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 3,202 gOHM in Olympus's Cooler ($11.5M), 6,262,285 USDC ($6.3M), 25.00 aEthWBTC ($1.2M), 5.21 WBTC ($0.2M). It owes $9.3M to Olympus and $0.1M to Aave. `value.usd` counts ETH, the tokens our tool prices, and deposits in Aave, Spark and large vaults, net of debt. The other prices are DefiLlama's or the protocols' own at the block.
- Aave counts $1.2M of deposits against $0.1M of debt, so $1.1M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.
- Whose money: read from an index of the chain up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and about 280 tokens at the block's prices, what a protocol paid straight to an owner, and what others supplied for the Safe. The owners' accounts paid in $4.4M and took out nothing. Other accounts left $274k, the largest 0x837fe4e4 with $137k, and nothing shows whose that is. So part is the owners' own and part isn't shown to be.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-31: `whose` changed from open to mixed: payers read again by full address, equal payments each counted (#6709).
- 2026-12-31: the front names the largest holdings and the debt, from the scan for #6709.
- 2027-01-01: a line taken out that no check backed, on how much of a deposit can leave before the debt is repaid (#7096).
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
