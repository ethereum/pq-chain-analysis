---
id: safe-2291f52b-owner-ecdsa-keys
format: 2
title: "One forged owner key can take the money of this 1-of-1 Safe"
status: confirmed
severity: MEDIUM
justification: "One forged owner key moves all it holds; its owner can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study: top-callers-classification
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x2291f52bddc937b5b840d15e551e1da8c80c2b3c"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2291f52bddc937b5b840d15e551e1da8c80c2b3c#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 23094839
  whose: mixed
  basis: held
activity:
  txs_90d: 8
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
  call: "0x2291f52bddc937b5b840d15e551e1da8c80c2b3c"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "one owner approval runs a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x2291f52bddc937b5b840d15e551e1da8c80c2b3c"
  fn: "getOwners()(address[])"
  is: ["0xaad32a32f5d977c03cab04ae41207bc4d9e8a622"]
  says: "the one owner"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xaad32a32f5d977c03cab04ae41207bc4d9e8a622"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x2291f52bddc937b5b840d15e551e1da8c80c2b3c"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x2291f52bddc937b5b840d15e551e1da8c80c2b3c"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x2291f52bddc937b5b840d15e551e1da8c80c2b3c"
  fn: "nonce()(uint256)"
  is: 531
  says: "the Safe has run 531 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x2291f52bddc937b5b840d15e551e1da8c80c2b3c"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x2291f52bddc937b5b840d15e551e1da8c80c2b3c"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"
  fn: "balanceOf(address)(uint256)"
  args: ["0x2291f52bddc937b5b840d15e551e1da8c80c2b3c"]
  is: 2944935654648932451431
  says: "the Safe holds 2,945 stETH"
  for: [what, evidence-3]
- id: taken
  call: "0x2291f52bddc937b5b840d15e551e1da8c80c2b3c"
  data: "0x6a761202000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000009fa5312ef7240fc46700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004165eedf0f888a99dbd58c67ceea310aefdd63850dada2ad286cf432182720701350a1280aa78d7e953b8f25b9f5991ca7e0a5069579cb073e4517c7a04f77312f1c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x2291f52bddc937b5b840d15e551e1da8c80c2b3c":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with one test key set as owner, its signature sends all of the stETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x2291f52bddc937b5b840d15e551e1da8c80c2b3c"
  data: "0x6a761202000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000009fa5312ef7240fc46700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004165eedf0f888a99dbd58c67ceea310aefdd63850dada2ad286cf432182720701350a1280aa78d7e953b8f25b9f5991ca7e0a5069579cb073e4517c7a04f77312f1c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x2291f52bddc937b5b840d15e551e1da8c80c2b3c"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000aad32a32f5d977c03cab04ae41207bc4d9e8a622000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x2291f52bddc937b5b840d15e551e1da8c80c2b3c"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x2291f52bddc937b5b840d15e551e1da8c80c2b3c"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000aad32a32f5d977c03cab04ae41207bc4d9e8a622000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-1
  call: "0xa39739ef8b0231dbfa0dcda07d7e29faabcf4bb2"
  fn: "getTroveColl(address)(uint256)"
  args: ["0x2291f52bddc937b5b840d15e551e1da8c80c2b3c"]
  is: 4177939023700730682939
  says: "the Safe has 4,178 ETH in Liquity"
  for: [what, notes]
- id: taken-2
  call: "0x2291f52bddc937b5b840d15e551e1da8c80c2b3c"
  data: "0x6a761202000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000410b2e41d2318e3d70c1481d41b25c17857f25ec92642648df8ebdb4bf4836db163562159174e4ca51b16f509bfd154585dd75d7ce15ab9a9ca8304812a634d0a41b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x2291f52bddc937b5b840d15e551e1da8c80c2b3c":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send 4,178 ETH to a stranger"
  for: [what, notes]
- id: holds-3
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x2291f52bddc937b5b840d15e551e1da8c80c2b3c"]
  is: 2724724500503234105025
  says: "the Safe holds 2,725 ETH"
  for: [what, notes]
- id: paid-by-1
  logs: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000aad32a32f5d977c03cab04ae41207bc4d9e8a622", "0x0000000000000000000000002291f52bddc937b5b840d15e551e1da8c80c2b3c"]
  from: 24326429
  to: 24326429
  min: 1
  has: "00000000000000000000000000000000000000000000000000000001d2463bdd"
  says: "owner 0xaad32a32 paid 78.23 WBTC into the Safe"
  for: [whose, notes]
- id: paid-by-2
  tx: "0x1703fe9520454c7a7a5f8ea56ce23442cd3f2267b4239ff94287d9b1126bd481"
  to: "0x2291f52bddc937b5b840d15e551e1da8c80c2b3c"
  ok: true
  says: "owner 0xaad32a32 sent 2,350 ETH into the Safe with this transaction"
  for: [whose, notes]
- id: holds-note-1
  call: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  fn: "balanceOf(address)(uint256)"
  args: ["0x2291f52bddc937b5b840d15e551e1da8c80c2b3c"]
  is: 8567626163
  says: "the Safe holds 85.68 WBTC"
  for: [notes]
- id: holds-note-3
  call: "0xe15fcc81118895b67b6647bbd393182df44e11e0"
  fn: "balanceOf(address)(uint256)"
  args: ["0x2291f52bddc937b5b840d15e551e1da8c80c2b3c"]
  is: 2197450571898737452645187
  says: "the Safe holds 2,197,451 skyMoneyUsdsFlagship"
  for: [notes]
- id: debt-liquity
  call: "0xa39739ef8b0231dbfa0dcda07d7e29faabcf4bb2"
  fn: "getTroveDebt(address)(uint256)"
  args: ["0x2291f52bddc937b5b840d15e551e1da8c80c2b3c"]
  is: 259906265550573838616532
  says: "the Safe owes Liquity 259,906 LUSD"
  for: [what, justification, notes]
- id: holds-weth
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: "balanceOf(address)(uint256)"
  args: ["0x2291f52bddc937b5b840d15e551e1da8c80c2b3c"]
  is: 2551719658371091492897
  says: "the Safe holds 2,552 WETH"
  for: [notes]
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: review (Review04)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
- study: eip-8151-impact
  who: Claude (source of 1.3.0 read, two real transactions replayed four ways; not reviewed by a person)
  date: 2026-11-19
  by: ai-assisted
  verdict: confirmed
  rating: ''
  pattern: PQ-12
reviews:
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the Safe moves what it holds only with its owners' threshold of approvals, so its funds are the owners', and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "44fce3354aa11568aa1857ccd84ea994506169430c966d8dd4fcd274a3eb00dd"
- who: "skylenet:T-01a2caef-535e-74f2-9bd3-064745bed36a, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at block 26,738,500: 1-of-1 Safe with one plain ECDSA owner, no module or guard, 4,178 ETH in Liquity, 2,945 stETH and 2,725 ETH, owing 259,906 LUSD; whose mixed from $8.0M owners left against $160.0M others."
  claims: "fd5d460ec3bf35a97a0383d8df1ce34cee11fb0055533cb298a22c800c1adf5c"
- who: "skylenet:T-01a2d47c-40ff-7619-aa03-ffc3249fc7a6, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: value.usd $23,094,839 matches the tool and an independent read at block 26,738,500: $6,163,207 of vault shares plus the unchanged $16,931,632; every check re-ran ok."
  claims: "bc89625de881e6a6c41555d909d5c63ad8ecb99c86986679042bb8f7efe723bb"
related: []
---

## What happens

This Safe runs any transaction that its one owner signs. Its one owner is an ECDSA key. A quantum attacker who derives that key can take what it holds, above all 4,178 ETH in Liquity, 2,945 stETH and 2,725 ETH, less the $0.3M it owes Liquity.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x2291f52bddc937b5b840d15e551e1da8c80c2b3c#readProxyContract) needs its one owner, a plain key.
- In a simulation, one test key in the owner's place makes the Safe send all its [stETH](https://etherscan.io/address/0xae7ab96520de3a18e5e111b5eaab095312d7fe84?a=0x2291f52bddc937b5b840d15e551e1da8c80c2b3c) to a stranger; with its real owner it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 1 valid owner approval, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x2291f52bddc937b5b840d15e551e1da8c80c2b3c: verified, name GnosisSafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 2,724.72 ETH + 9 priced tokens = $23,094,839, of it $6,163,207 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 4,178 ETH in Liquity ($6.4M), 2,945 stETH ($4.5M), 2,725 ETH ($4.2M), 85.68 WBTC ($4.1M), 2,552 WETH ($3.9M), 2,197,451 skyMoneyUsdsFlagship ($2.2M). It owes $0.3M to Liquity. `value.usd` counts ETH, the tokens our tool prices, and deposits in Aave, Spark and large vaults, net of debt. The other prices are DefiLlama's or the protocols' own at the block.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and every token with a DefiLlama price at the block. The owner paid in $8.0M and took out nothing. Others left $160.0M: 0x711cd20b $75.5M and 0xf403c135 $24.1M the most. So part is the owner's own and part isn't shown to be.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
- 2026-12-31: written again at block 26,738,500, with a check for each owner and a run with test keys (#6709).
- 2026-12-31: the front names the largest holdings and the debt, from the scan for #6709.
- 2026-12-31: `whose` changed from users to mixed, now with a reading of who paid in (#6921).
- 2026-12-31: `project` emptied: Safe wrote the code and doesn't hold these keys (#6921).
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
