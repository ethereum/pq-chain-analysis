---
id: safe-47f6604c-owner-ecdsa-keys
format: 2
title: "One forged owner key can take the money of this 1-of-1 Safe"
status: confirmed
severity: MEDIUM
justification: "One forged owner key moves what it holds; its owner can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x47f6604c7e2a5ae066b9272dfd693dac5ca65292"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x47f6604c7e2a5ae066b9272dfd693dac5ca65292#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose: operator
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
  call: "0x47f6604c7e2a5ae066b9272dfd693dac5ca65292"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "one owner approval runs a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x47f6604c7e2a5ae066b9272dfd693dac5ca65292"
  fn: "getOwners()(address[])"
  is: ["0x20811867707eb9f2c8a1b2bb8bae6ce3f9befbdd"]
  says: "the one owner"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x20811867707eb9f2c8a1b2bb8bae6ce3f9befbdd"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x47f6604c7e2a5ae066b9272dfd693dac5ca65292"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x47f6604c7e2a5ae066b9272dfd693dac5ca65292"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x47f6604c7e2a5ae066b9272dfd693dac5ca65292"
  fn: "nonce()(uint256)"
  is: 53
  says: "the Safe has run 53 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x47f6604c7e2a5ae066b9272dfd693dac5ca65292"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x47f6604c7e2a5ae066b9272dfd693dac5ca65292"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xbdfa7b7893081b35fb54027489e2bc7a38275129"
  fn: "balanceOf(address)(uint256)"
  args: ["0x47f6604c7e2a5ae066b9272dfd693dac5ca65292"]
  is: 1067559351824359606632
  says: "the Safe holds 1,068 aEthweETH"
  for: [what, evidence-3]
- id: taken
  call: "0x47f6604c7e2a5ae066b9272dfd693dac5ca65292"
  data: "0x6a761202000000000000000000000000bdfa7b7893081b35fb54027489e2bc7a382751290000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000007685dc98311905b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041a4f74a331e5806a56266ea1104f3e62c14e9bf6f3852f0dda84d133a3aa00faa4683fddf0bf0625885fa0b338835903014450439d7d694c9a9d51ee8cefe8e501b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x47f6604c7e2a5ae066b9272dfd693dac5ca65292":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with one test key set as owner, its signature sends 0.53 of the aEthweETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x47f6604c7e2a5ae066b9272dfd693dac5ca65292"
  data: "0x6a761202000000000000000000000000bdfa7b7893081b35fb54027489e2bc7a382751290000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000007685dc98311905b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041a4f74a331e5806a56266ea1104f3e62c14e9bf6f3852f0dda84d133a3aa00faa4683fddf0bf0625885fa0b338835903014450439d7d694c9a9d51ee8cefe8e501b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x47f6604c7e2a5ae066b9272dfd693dac5ca65292"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000020811867707eb9f2c8a1b2bb8bae6ce3f9befbdd000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x47f6604c7e2a5ae066b9272dfd693dac5ca65292"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x47f6604c7e2a5ae066b9272dfd693dac5ca65292"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000020811867707eb9f2c8a1b2bb8bae6ce3f9befbdd000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0x47f6604c7e2a5ae066b9272dfd693dac5ca65292"]
  is: [182023187181811, 172767478966153, 0, 9500, 9300, 1000894548311362046]
  says: "Aave counts $1.8M of this Safe's deposits and $1.7M of its debt"
  for: [what, justification, notes]
- id: holds-2
  call: "0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb"
  fn: "position(bytes32,address)(uint256,uint128,uint128)"
  args: ["0xb8fc70e82bc5bb53e773626fcc6a23f7eefa036918d7ef216ecfb1950a94a85e", "0x47f6604c7e2a5ae066b9272dfd693dac5ca65292"]
  is: [0, 358292773763787894631857290, 315724113382639847217]
  says: "the Safe has 316 wstETH in Morpho"
  for: [what, notes]
- id: debt-morpho-b8fc
  call: "0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb"
  fn: "position(bytes32,address)(uint256,uint128,uint128)"
  args: ["0xb8fc70e82bc5bb53e773626fcc6a23f7eefa036918d7ef216ecfb1950a94a85e", "0x47f6604c7e2a5ae066b9272dfd693dac5ca65292"]
  is: [0, 358292773763787894631857290, 315724113382639847217]
  says: "the Safe owes Morpho in this market: the middle number is its share of the loans"
  for: [what, justification, notes]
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
  claims: "1f8858fc9e771065f95d93c68aeda2d5e6aaf6625dad6c6740c183d98ff0e10d"
- who: "skylenet:T-01a2cae1-61fd-7188-b1af-3e74b5fad06c, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the new 316 wstETH in Morpho and $0.6M Morpho debt match the position, debt and run checks; whose operator follows from the owners' payments."
  claims: "26c6c91316cc9b98815ee079b328bf87182d473bf825b0e1d24488c1d2f0c58f"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Held-today shares are 100/100/100; owner 0x20811867 is the only payer; inflows from 0xc98b5ef1 are its own money back (each sent the other ~$34.3M); Aave $1.73M and Morpho ~381 WETH debts hold."
  claims: "420bb96ab3513b57a81c485531c148ea4a01263b424d36ddc0d62c52b192b43e"
related: []
---

## What happens

This Safe runs any transaction that its one owner signs, and that owner is an ECDSA key. A quantum attacker who derives that key can take what it holds, above all 1,068 aEthweETH and 316 wstETH in Morpho, less the $1.7M it owes Aave and $0.6M it owes Morpho.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x47f6604c7e2a5ae066b9272dfd693dac5ca65292#readProxyContract) needs its one owner, a plain key.
- In a simulation, one test key in the owner's place makes the Safe send 0.53 [aEthweETH](https://etherscan.io/address/0xbdfa7b7893081b35fb54027489e2bc7a38275129?a=0x47f6604c7e2a5ae066b9272dfd693dac5ca65292) to a stranger; with its real owner it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 1 valid owner approval, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x47f6604c7e2a5ae066b9272dfd693dac5ca65292: verified, name GnosisSafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 1,068 aEthweETH ($1.8M), 316 wstETH in Morpho ($0.6M). It owes $1.7M to Aave and $0.6M to Morpho. `value.usd` counts only ETH and the tokens our tool prices. The other prices are DefiLlama's or the protocols' own at the block.
- Aave counts $1.8M of deposits against $1.7M of debt, so $0.1M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.
- Whose money: read from an index of the chain up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and about 280 tokens at the block's prices, what a protocol paid straight to an owner, and what others supplied for the Safe. The owners' accounts paid in $7.4M and took out $7.3M. No other account paid in. So the money is read as the owners' own.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` read from the Safe's whole life, by the census's ruling on #6709.
- 2026-12-31: `whose` kept, amounts recounted: payers read again by full address, equal payments each counted (#6709).
- 2026-12-31: the front names the largest holdings and the debt, from the scan for #6709.
- 2027-01-01: a line taken out that no check backed, on how much of a deposit can leave before the debt is repaid (#7096).
