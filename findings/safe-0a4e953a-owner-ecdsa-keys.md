---
id: safe-0a4e953a-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-3 Safe"
status: confirmed
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x0a4e953a578bbd5f48966884f8df880d48c9229f"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0a4e953a578bbd5f48966884f8df880d48c9229f#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 19985582
  whose: operator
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
  call: "0x0a4e953a578bbd5f48966884f8df880d48c9229f"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x0a4e953a578bbd5f48966884f8df880d48c9229f"
  fn: "getOwners()(address[])"
  is: ["0xac42cc521585e8a735c7aca48f900a8c279af4f8", "0x15b25fd8f201f858049bfe8fdc35983fff81eb1f", "0xc8128f58225298c75cce1a1ef932d2a4d59b7bfb"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xac42cc521585e8a735c7aca48f900a8c279af4f8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x15b25fd8f201f858049bfe8fdc35983fff81eb1f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xc8128f58225298c75cce1a1ef932d2a4d59b7bfb"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x0a4e953a578bbd5f48966884f8df880d48c9229f"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x0a4e953a578bbd5f48966884f8df880d48c9229f"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x0a4e953a578bbd5f48966884f8df880d48c9229f"
  fn: "nonce()(uint256)"
  is: 2
  says: "the Safe has run 2 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x0a4e953a578bbd5f48966884f8df880d48c9229f"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x0a4e953a578bbd5f48966884f8df880d48c9229f"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x6b175474e89094c44da98b954eedeac495271d0f"
  fn: "balanceOf(address)(uint256)"
  args: ["0x0a4e953a578bbd5f48966884f8df880d48c9229f"]
  is: 19988180756813113140452134
  says: "the Safe holds 19,988,181 DAI"
  for: [what, evidence-3]
- id: taken
  call: "0x0a4e953a578bbd5f48966884f8df880d48c9229f"
  data: "0x6a7612020000000000000000000000006b175474e89094c44da98b954eedeac495271d0f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000001088a97335112018e81b260000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000827619e9ec721a8a633e16e16527320ff4a9fea2639914502fb0ae32dd63f2eb996e1e9a38442e9c742d7288eb285a0cdbcef2cb0e3859552c0f125fee4c489ea01b6ae18346c1064461239193f9a98cc5c9e455e43032676bfccc2a2b67fe21b31b4ce2bf16bd97a12ca3214301c9985608eda00fe610c512bd8832862a7d1bd9cc1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x0a4e953a578bbd5f48966884f8df880d48c9229f":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the DAI to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x0a4e953a578bbd5f48966884f8df880d48c9229f"
  data: "0x6a7612020000000000000000000000006b175474e89094c44da98b954eedeac495271d0f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000001088a97335112018e81b260000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000827619e9ec721a8a633e16e16527320ff4a9fea2639914502fb0ae32dd63f2eb996e1e9a38442e9c742d7288eb285a0cdbcef2cb0e3859552c0f125fee4c489ea01b6ae18346c1064461239193f9a98cc5c9e455e43032676bfccc2a2b67fe21b31b4ce2bf16bd97a12ca3214301c9985608eda00fe610c512bd8832862a7d1bd9cc1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x0a4e953a578bbd5f48966884f8df880d48c9229f"
  data: "0x6a7612020000000000000000000000006b175474e89094c44da98b954eedeac495271d0f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000001088a97335112018e81b260000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000827619e9ec721a8a633e16e16527320ff4a9fea2639914502fb0ae32dd63f2eb996e1e9a38442e9c742d7288eb285a0cdbcef2cb0e3859552c0f125fee4c489ea01b6ae18346c1064461239193f9a98cc5c9e455e43032676bfccc2a2b67fe21b31b4ce2bf16bd97a12ca3214301c9985608eda00fe610c512bd8832862a7d1bd9cc1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x0a4e953a578bbd5f48966884f8df880d48c9229f":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x0a4e953a578bbd5f48966884f8df880d48c9229f"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ac42cc521585e8a735c7aca48f900a8c279af4f8000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x0a4e953a578bbd5f48966884f8df880d48c9229f"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x0a4e953a578bbd5f48966884f8df880d48c9229f"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ac42cc521585e8a735c7aca48f900a8c279af4f8000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2cae1-61fd-7188-b1af-3e74b5fad06c, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at the block: the Safe's threshold of owner ECDSA keys is checked by ecrecover with only an owner-membership test, no module or guard is set, the holdings match, and swapOwner lets the owners put a contract signer in place. The whole-life reading in ### Checks supports whose: operator."
  claims: "454e789ae77f66db7b134c0ef191c1fd1df223da2011a0a3d5b8bdec3feddb7d"
related: []
---

## What happens

This Safe runs any transaction that two of its three owners sign. All three owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 19,988,181 DAI.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x0a4e953a578bbd5f48966884f8df880d48c9229f#readProxyContract) needs two of its three owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [DAI](https://etherscan.io/address/0x6b175474e89094c44da98b954eedeac495271d0f?a=0x0a4e953a578bbd5f48966884f8df880d48c9229f) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x0a4e953a578bbd5f48966884f8df880d48c9229f: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 1 priced token = $19,985,582
- No module and no guard at the block, so no other key set moves the money.
- What it holds, by our price list: DAI worth $19,985,582.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and the tokens of our price list. The owners' accounts paid in $20.0M and took out nothing. No other account paid in. So the money is read as the owners' own.

### History

- 2026-12-31: filed for #6610, from the search of contracts by what they hold (#209).
