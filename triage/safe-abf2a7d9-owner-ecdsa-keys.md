---
id: safe-abf2a7d9-owner-ecdsa-keys
format: 2
title: "One forged owner key can empty this 1-of-1 Safe"
status: candidate
severity: MEDIUM
justification: "One forged owner key moves all it holds; its owner can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xabf2a7d999d7ebf2a0e29f267e6bc93198818a96"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xabf2a7d999d7ebf2a0e29f267e6bc93198818a96#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 15474910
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
  says: owner changes need a Safe transaction, so two owners approve them
  for: [action, justification]
- id: threshold
  call: "0xabf2a7d999d7ebf2a0e29f267e6bc93198818a96"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "one owner approval runs a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xabf2a7d999d7ebf2a0e29f267e6bc93198818a96"
  fn: "getOwners()(address[])"
  is: ["0xc8ee91f88fbac0903c85c2eee22774440f4f352d"]
  says: "the one owner"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xc8ee91f88fbac0903c85c2eee22774440f4f352d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xabf2a7d999d7ebf2a0e29f267e6bc93198818a96"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xabf2a7d999d7ebf2a0e29f267e6bc93198818a96"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xabf2a7d999d7ebf2a0e29f267e6bc93198818a96"
  fn: "nonce()(uint256)"
  is: 216
  says: "the Safe has run 216 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xabf2a7d999d7ebf2a0e29f267e6bc93198818a96"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xabf2a7d999d7ebf2a0e29f267e6bc93198818a96"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x6b175474e89094c44da98b954eedeac495271d0f"
  fn: "balanceOf(address)(uint256)"
  args: ["0xabf2a7d999d7ebf2a0e29f267e6bc93198818a96"]
  is: 14286900690373000000000000
  says: "the Safe holds 14,286,901 DAI"
  for: [what, evidence-3]
- id: taken
  call: "0xabf2a7d999d7ebf2a0e29f267e6bc93198818a96"
  data: "0x6a7612020000000000000000000000006b175474e89094c44da98b954eedeac495271d0f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000bd15e70365a3bf3d55000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041fbe6e6c008f4630630ffa81fe4636a2de423ad1944576b699269d85c312da1a66d4129dfb7954eea8862a2e5796a7d445751768885ff181439f20fd049c825be1c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xabf2a7d999d7ebf2a0e29f267e6bc93198818a96":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with one test key set as owner, its signature sends all of the DAI to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xabf2a7d999d7ebf2a0e29f267e6bc93198818a96"
  data: "0x6a7612020000000000000000000000006b175474e89094c44da98b954eedeac495271d0f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000bd15e70365a3bf3d55000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041fbe6e6c008f4630630ffa81fe4636a2de423ad1944576b699269d85c312da1a66d4129dfb7954eea8862a2e5796a7d445751768885ff181439f20fd049c825be1c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xabf2a7d999d7ebf2a0e29f267e6bc93198818a96"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c8ee91f88fbac0903c85c2eee22774440f4f352d000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xabf2a7d999d7ebf2a0e29f267e6bc93198818a96"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xabf2a7d999d7ebf2a0e29f267e6bc93198818a96"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c8ee91f88fbac0903c85c2eee22774440f4f352d000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0x6440f144b7e50d6a8439336510312d2f54beb01d"
  fn: "balanceOf(address)(uint256)"
  args: ["0xabf2a7d999d7ebf2a0e29f267e6bc93198818a96"]
  is: 2911138571339583771501451
  says: "the Safe holds 2,911,139 BOLD"
  for: [what, notes]
- id: taken-2
  call: "0xabf2a7d999d7ebf2a0e29f267e6bc93198818a96"
  data: "0x6a7612020000000000000000000000006440f144b7e50d6a8439336510312d2f54beb01d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c000000000000000000000000000000000000000000026875235f4829c219e38b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041b0c026953c42609ea2839a538173b48746e0aa8e5ca9fb9f7d749516481be4606122b57cd0d842195b26ba3d5c791682a26ba7eee3fcaec2cb6080d8f822c36d1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xabf2a7d999d7ebf2a0e29f267e6bc93198818a96":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send all 2,911,139 BOLD to a stranger"
  for: [what, notes]
- id: holds-3
  call: "0x5010263ac1978297f56048c7d2b02316a3435404"
  fn: "balanceOf(address)(uint256)"
  args: ["0xabf2a7d999d7ebf2a0e29f267e6bc93198818a96"]
  is: 55843661343179651564
  says: "the Safe holds 55.84 2BTC-f-gauge"
  for: [what, notes]
- id: holds-note-1
  call: "0x4c9edd5852cd905f086c759e8383e09bff1e68b3"
  fn: "balanceOf(address)(uint256)"
  args: ["0xabf2a7d999d7ebf2a0e29f267e6bc93198818a96"]
  is: 697559750007322362678486
  says: "the Safe holds 697,560 USDe"
  for: [notes]
- id: holds-note-2
  call: "0x18084fba666a33d37592fa2633fd49a74dd93a88"
  fn: "balanceOf(address)(uint256)"
  args: ["0xabf2a7d999d7ebf2a0e29f267e6bc93198818a96"]
  is: 5704303492847089672
  says: "the Safe holds 5.70 tBTC"
  for: [notes]
- id: holds-note-3
  call: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  fn: "balanceOf(address)(uint256)"
  args: ["0xabf2a7d999d7ebf2a0e29f267e6bc93198818a96"]
  is: 443351759
  says: "the Safe holds 4.43 WBTC"
  for: [notes]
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

This Safe runs any transaction that its one owner signs. Its one owner is an ECDSA key. A quantum attacker who derives that key can take all it holds, above all 14,286,901 DAI, 2,911,139 BOLD and 55.84 2BTC-f-gauge.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xabf2a7d999d7ebf2a0e29f267e6bc93198818a96#readProxyContract) needs its one owner, a plain key.
- In a simulation, one test key in the owner's place makes the Safe send all its [DAI](https://etherscan.io/address/0x6b175474e89094c44da98b954eedeac495271d0f?a=0xabf2a7d999d7ebf2a0e29f267e6bc93198818a96) to a stranger; with its real owner it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 1 valid owner approval, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify and Etherscan (a Similar Match only) for 0xabf2a7d999d7ebf2a0e29f267e6bc93198818a96: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 9 priced tokens = $15,474,910
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 14,286,901 DAI ($14.3M), 2,911,139 BOLD ($2.9M), 55.84 2BTC-f-gauge ($2.7M), 697,560 USDe ($0.7M), 5.70 tBTC ($0.3M), 4.43 WBTC ($0.2M). `value.usd` counts only ETH and the tokens our tool prices. The other prices are DefiLlama's or the protocols' own at the block.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and every token with a DefiLlama price at the block. The owners' accounts paid in $2.6M and took out $3.0M. So the owners' side has nothing left. Other accounts left $10.4M, the largest newly minted tokens with $10.3M, and nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-31: filed for #6610, from the search of contracts by what they hold (#209).
- 2026-12-31: the front names the largest holdings, from the scan for #6709.
- 2026-12-31: `whose` left open: the owners took out more than they paid in (#6921).
