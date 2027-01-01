---
id: safe-4561bd83-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-6 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x4561bd8365f3ee4ecf0d3d8863f1b37d8ad3e22e"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4561bd8365f3ee4ecf0d3d8863f1b37d8ad3e22e#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 2202311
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
  call: "0x4561bd8365f3ee4ecf0d3d8863f1b37d8ad3e22e"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x4561bd8365f3ee4ecf0d3d8863f1b37d8ad3e22e"
  fn: "getOwners()(address[])"
  is: ["0x9b1d69e2a7692af3c3bac7cc896b62ddcd3c6bb9", "0xca55a7c1655f10e1bb69bbe85e28750aed4c47ab", "0x3aa8bbc97fd83a6f851fb07f44dd61c1da1c77b7", "0x061ce8d6e49ae0965c932e698af433b01945a028", "0xf716982142337d072724b857ef8a7219e282fba4", "0x8a3d66a2bd7f3e2d09c9608fbd16ce3ff99388a8"]
  says: "the six owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x9b1d69e2a7692af3c3bac7cc896b62ddcd3c6bb9"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xca55a7c1655f10e1bb69bbe85e28750aed4c47ab"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x3aa8bbc97fd83a6f851fb07f44dd61c1da1c77b7"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x061ce8d6e49ae0965c932e698af433b01945a028"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xf716982142337d072724b857ef8a7219e282fba4"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x8a3d66a2bd7f3e2d09c9608fbd16ce3ff99388a8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x4561bd8365f3ee4ecf0d3d8863f1b37d8ad3e22e"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x4561bd8365f3ee4ecf0d3d8863f1b37d8ad3e22e"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x4561bd8365f3ee4ecf0d3d8863f1b37d8ad3e22e"
  fn: "nonce()(uint256)"
  is: 21
  says: "the Safe has run 21 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x4561bd8365f3ee4ecf0d3d8863f1b37d8ad3e22e"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x4561bd8365f3ee4ecf0d3d8863f1b37d8ad3e22e"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"
  fn: "balanceOf(address)(uint256)"
  args: ["0x4561bd8365f3ee4ecf0d3d8863f1b37d8ad3e22e"]
  is: 454741248762248717379
  says: "the Safe holds 455 wstETH"
  for: [what, evidence-3]
- id: taken
  call: "0x4561bd8365f3ee4ecf0d3d8863f1b37d8ad3e22e"
  data: "0x6a7612020000000000000000000000007f39c581f595b53c5cb19bd0b3f8da6c935e2ca00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000018a6cd746d476064430000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3453aee890106baf7526771fdbbc573dad0852b43299bb187c6ff547e86de24760f307847333584a70af1f05f3774acbf96119d1f87895ba46c7227183ca856d41c84ea92dbef64e338134f529b21231016ca6ba3e5051e414393918e6d274ae5616b2004ac97bbdc61808b5a01a47ab94bdd26e0646e3f404551e24cdfbfe8bcb91c3351c154ae6b385b0da53078c591892087ea714edbfdae65dd35e097e992c0fd585f8b7fc72c130648d77abf4f4af054e8b7744119b9524b7d16d56d0d4a31071b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x4561bd8365f3ee4ecf0d3d8863f1b37d8ad3e22e":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the wstETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x4561bd8365f3ee4ecf0d3d8863f1b37d8ad3e22e"
  data: "0x6a7612020000000000000000000000007f39c581f595b53c5cb19bd0b3f8da6c935e2ca00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000018a6cd746d476064430000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3453aee890106baf7526771fdbbc573dad0852b43299bb187c6ff547e86de24760f307847333584a70af1f05f3774acbf96119d1f87895ba46c7227183ca856d41c84ea92dbef64e338134f529b21231016ca6ba3e5051e414393918e6d274ae5616b2004ac97bbdc61808b5a01a47ab94bdd26e0646e3f404551e24cdfbfe8bcb91c3351c154ae6b385b0da53078c591892087ea714edbfdae65dd35e097e992c0fd585f8b7fc72c130648d77abf4f4af054e8b7744119b9524b7d16d56d0d4a31071b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x4561bd8365f3ee4ecf0d3d8863f1b37d8ad3e22e"
  data: "0x6a7612020000000000000000000000007f39c581f595b53c5cb19bd0b3f8da6c935e2ca00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000018a6cd746d476064430000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3453aee890106baf7526771fdbbc573dad0852b43299bb187c6ff547e86de24760f307847333584a70af1f05f3774acbf96119d1f87895ba46c7227183ca856d41c84ea92dbef64e338134f529b21231016ca6ba3e5051e414393918e6d274ae5616b2004ac97bbdc61808b5a01a47ab94bdd26e0646e3f404551e24cdfbfe8bcb91c3351c154ae6b385b0da53078c591892087ea714edbfdae65dd35e097e992c0fd585f8b7fc72c130648d77abf4f4af054e8b7744119b9524b7d16d56d0d4a31071b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x4561bd8365f3ee4ecf0d3d8863f1b37d8ad3e22e":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x4561bd8365f3ee4ecf0d3d8863f1b37d8ad3e22e"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000009b1d69e2a7692af3c3bac7cc896b62ddcd3c6bb9000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x4561bd8365f3ee4ecf0d3d8863f1b37d8ad3e22e"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x4561bd8365f3ee4ecf0d3d8863f1b37d8ad3e22e"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000009b1d69e2a7692af3c3bac7cc896b62ddcd3c6bb9000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0xa3931d71877c0e7a3148cb7eb4463524fec27fbd"
  fn: "balanceOf(address)(uint256)"
  args: ["0x4561bd8365f3ee4ecf0d3d8863f1b37d8ad3e22e"]
  is: 701246100000000000000000
  says: "and 701,246 sUSDS"
  for: [what, notes]
- id: holds-3
  call: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  fn: "balanceOf(address)(uint256)"
  args: ["0x4561bd8365f3ee4ecf0d3d8863f1b37d8ad3e22e"]
  is: 790570465
  says: "and 7.91 WBTC"
  for: [what, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/036c5b53486671f72f3f26f3d39234f403a451bc/safe-cards/whose/group-46d3-5.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This Safe runs any transaction that three of its six owners sign. All six owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 455 wstETH, 701,246 sUSDS and 7.91 WBTC.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x4561bd8365f3ee4ecf0d3d8863f1b37d8ad3e22e#readProxyContract) needs three of its six owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [wstETH](https://etherscan.io/address/0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0?a=0x4561bd8365f3ee4ecf0d3d8863f1b37d8ad3e22e) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- Sourcify and Etherscan (a Similar Match only) for 0x4561bd8365f3ee4ecf0d3d8863f1b37d8ad3e22e: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 20.53 ETH + 10 priced tokens = $2,202,311
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: wstETH $873k, sUSDS $786k, WBTC $381k, LINK $45k, AAVE $44k, ETH $32k, UNI $21k; $2.2M in all. `value.usd` counts only ETH and the tokens our tool prices.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. One former owner counts as owner. None of what it holds today is the owners' by three ways of counting. It came from other accounts, the most from 0x5762face ($4.2M). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the list of 243 Safes of $2M to $5M without a card.
