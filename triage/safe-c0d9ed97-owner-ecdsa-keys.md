---
id: safe-c0d9ed97-owner-ecdsa-keys
format: 2
title: "Two forged owner keys take command of this 2-of-4 Safe with fund shares"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys give any order in its name; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xc0d9ed97ccdfca762b1bbeb40c9c7679a7290e43"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc0d9ed97ccdfca762b1bbeb40c9c7679a7290e43#code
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
  says: owner changes need a Safe transaction, so its owners have to approve them
  for: [action, justification]
- id: threshold
  call: "0xc0d9ed97ccdfca762b1bbeb40c9c7679a7290e43"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xc0d9ed97ccdfca762b1bbeb40c9c7679a7290e43"
  fn: "getOwners()(address[])"
  is: ["0x313f655945621da2e4d06bfae5636b8d21ae2585", "0x0862ac816be047d5e17776144f716f6565a99d80", "0x48f4b47f85958020ad32827370ac7f123ffe0244", "0x07c0a6e81242b123ec1b88f6c252f4ec39fab53c"]
  says: "the four owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x313f655945621da2e4d06bfae5636b8d21ae2585"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x0862ac816be047d5e17776144f716f6565a99d80"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x48f4b47f85958020ad32827370ac7f123ffe0244"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x07c0a6e81242b123ec1b88f6c252f4ec39fab53c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xc0d9ed97ccdfca762b1bbeb40c9c7679a7290e43"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xc0d9ed97ccdfca762b1bbeb40c9c7679a7290e43"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xc0d9ed97ccdfca762b1bbeb40c9c7679a7290e43"
  fn: "nonce()(uint256)"
  is: 0
  says: "the Safe has run no transaction yet"
  for: [notes]
- id: no-modules
  call: "0xc0d9ed97ccdfca762b1bbeb40c9c7679a7290e43"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xc0d9ed97ccdfca762b1bbeb40c9c7679a7290e43"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x7712c34205737192402172409a8f7ccef8aa2aec"
  fn: "balanceOf(address)(uint256)"
  args: ["0xc0d9ed97ccdfca762b1bbeb40c9c7679a7290e43"]
  is: 5556511270000
  says: "the Safe holds 5,556,511 BUIDL"
  for: [what, evidence-3]
- id: taken
  call: "0xc0d9ed97ccdfca762b1bbeb40c9c7679a7290e43"
  data: "0x6a761202000000000000000000000000c0d9ed97ccdfca762b1bbeb40c9c7679a7290e430000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001e00000000000000000000000000000000000000000000000000000000000000064e318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000313f655945621da2e4d06bfae5636b8d21ae2585000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082f7027ce0fca25be52becbdc7397b2c7fbe3ab10bc71b15a9e9803d76cd72a71907e422d0758e048a1c8cfc556857b30cfab3d7d4020bc898f4ca63e737fe2cfd1b679419c41860ba2a319d81ae9ff5a4a659118304fe16bf921671415a3d2ea3a17076d1b003fe21bf31309dea87a1a274e2d156dfaccc5b98d487dfbea15df9c21b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xc0d9ed97ccdfca762b1bbeb40c9c7679a7290e43":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures put a stranger in an owner's place"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xc0d9ed97ccdfca762b1bbeb40c9c7679a7290e43"
  data: "0x6a761202000000000000000000000000c0d9ed97ccdfca762b1bbeb40c9c7679a7290e430000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001e00000000000000000000000000000000000000000000000000000000000000064e318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000313f655945621da2e4d06bfae5636b8d21ae2585000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082f7027ce0fca25be52becbdc7397b2c7fbe3ab10bc71b15a9e9803d76cd72a71907e422d0758e048a1c8cfc556857b30cfab3d7d4020bc898f4ca63e737fe2cfd1b679419c41860ba2a319d81ae9ff5a4a659118304fe16bf921671415a3d2ea3a17076d1b003fe21bf31309dea87a1a274e2d156dfaccc5b98d487dfbea15df9c21b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xc0d9ed97ccdfca762b1bbeb40c9c7679a7290e43"
  data: "0x6a761202000000000000000000000000c0d9ed97ccdfca762b1bbeb40c9c7679a7290e430000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001e00000000000000000000000000000000000000000000000000000000000000064e318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000313f655945621da2e4d06bfae5636b8d21ae2585000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082f7027ce0fca25be52becbdc7397b2c7fbe3ab10bc71b15a9e9803d76cd72a71907e422d0758e048a1c8cfc556857b30cfab3d7d4020bc898f4ca63e737fe2cfd1b679419c41860ba2a319d81ae9ff5a4a659118304fe16bf921671415a3d2ea3a17076d1b003fe21bf31309dea87a1a274e2d156dfaccc5b98d487dfbea15df9c21b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xc0d9ed97ccdfca762b1bbeb40c9c7679a7290e43":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xc0d9ed97ccdfca762b1bbeb40c9c7679a7290e43"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000313f655945621da2e4d06bfae5636b8d21ae2585000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xc0d9ed97ccdfca762b1bbeb40c9c7679a7290e43"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xc0d9ed97ccdfca762b1bbeb40c9c7679a7290e43"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000313f655945621da2e4d06bfae5636b8d21ae2585000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: held-back
  call: "0x7712c34205737192402172409a8f7ccef8aa2aec"
  data: "0xa9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000050db9e16470"
  from: "0xc0d9ed97ccdfca762b1bbeb40c9c7679a7290e43"
  reverts: true
  says: "BUIDL can't be sent to an account that its issuer has not allowed"
  for: [what, notes]
- id: redeem-paused
  call: "0x57dd4e92712b0fbc8d3f3e3645eebcf2600acef0"
  fn: "paused()(bool)"
  is: true
  says: "the contract that pays out Circle's redemption of BUIDL for USDC is paused"
  for: [notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/3fc0226291193118c1c37c43da4e5b25d6fa5b66/safe-cards/whose/group-n2.md"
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

This Safe runs any transaction that two of its four owners sign. All four owners are ECDSA keys. A quantum attacker who derives two of them commands it. Its asset, 5,556,511 BUIDL, moves only to accounts the fund's issuer allows.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xc0d9ed97ccdfca762b1bbeb40c9c7679a7290e43#readProxyContract) needs two of its four owners, none with code.
- In a simulation, two test keys in the owners' places make [the Safe](https://etherscan.io/address/0xc0d9ed97ccdfca762b1bbeb40c9c7679a7290e43) replace an owner with a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify and Etherscan (a Similar Match only) for 0xc0d9ed97ccdfca762b1bbeb40c9c7679a7290e43: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts: 5,556,511 BUIDL ($5.56M). The price is DefiLlama's for the time of block 26,740,000 (2026-12-30 02:00 UTC). `value.usd` counts none of it: our tool has no price for it.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. No owner was ever removed. Of what it holds today, none is shown to be the owners'. The rest came from other accounts. Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
- 2027-01-02: what it holds outside our price list now has the number of tokens, and DefiLlama's price at the block's time (#7395).
