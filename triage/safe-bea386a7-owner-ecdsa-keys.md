---
id: safe-bea386a7-owner-ecdsa-keys
format: 2
title: "Four forged owner keys can empty this 4-of-5 Safe"
status: candidate
severity: MEDIUM
justification: "Four forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xbea386a75d217bb0238247d33a05a912e6891d47"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbea386a75d217bb0238247d33a05a912e6891d47#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 2739023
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
  call: "0xbea386a75d217bb0238247d33a05a912e6891d47"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "four owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xbea386a75d217bb0238247d33a05a912e6891d47"
  fn: "getOwners()(address[])"
  is: ["0x8021cc1a86e56a1876975f71c635ca2631416ed9", "0x9db160975505337ec288f269b67a9250d48bfaf4", "0xa4ac2c5d69555932a44f5a957dfc7c26323e1e20", "0xafdd5a2235b98d4dcc7043204e2e40992fbb5f82", "0xabf7386b657ebf5f738b1560eaef34182fa017af"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x8021cc1a86e56a1876975f71c635ca2631416ed9"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x9db160975505337ec288f269b67a9250d48bfaf4"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xa4ac2c5d69555932a44f5a957dfc7c26323e1e20"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xafdd5a2235b98d4dcc7043204e2e40992fbb5f82"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xabf7386b657ebf5f738b1560eaef34182fa017af"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xbea386a75d217bb0238247d33a05a912e6891d47"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xbea386a75d217bb0238247d33a05a912e6891d47"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xbea386a75d217bb0238247d33a05a912e6891d47"
  fn: "nonce()(uint256)"
  is: 30
  says: "the Safe has run 30 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xbea386a75d217bb0238247d33a05a912e6891d47"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xbea386a75d217bb0238247d33a05a912e6891d47"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"
  fn: "balanceOf(address)(uint256)"
  args: ["0xbea386a75d217bb0238247d33a05a912e6891d47"]
  is: 1519795784806061343609
  says: "the Safe holds 1,520 stETH"
  for: [what, evidence-3]
- id: taken
  call: "0xbea386a75d217bb0238247d33a05a912e6891d47"
  data: "0x6a761202000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000526367460ed54c8379000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104e8833ee9ec512070423f6ea1410df11f337d6b04296ea3cfa8879de25c9dea1d267048c648bf0731877cdecaab8810d01c5be001d3451a987eca887399a2b0651b1d297d0ee98866e813e9a5b0f92ee59171ed0261bddf899624fb778f17523f3e2184f64ff1320e1dc20a8f9be146488d39afa004923e012409c761d4c45820d51b66aeb742c9529799d06d4f9fd136f1a18c65179d88b45f3f9c1eed41ad7c241d4d26d047c2a959ecff5e3d80cd255d4b90f30468f8ab4cf216a621d22aab62cc1c86d90a3cf2208b0b260ce94f40f5b529d367531240949bf2fd55a99a3596241e571f1816b83a6fb64495a3d54341cb22594e06924aa2ed08396511066757ed481b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xbea386a75d217bb0238247d33a05a912e6891d47":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with four test keys set as owners, their signatures send all of the stETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xbea386a75d217bb0238247d33a05a912e6891d47"
  data: "0x6a761202000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000526367460ed54c8379000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104e8833ee9ec512070423f6ea1410df11f337d6b04296ea3cfa8879de25c9dea1d267048c648bf0731877cdecaab8810d01c5be001d3451a987eca887399a2b0651b1d297d0ee98866e813e9a5b0f92ee59171ed0261bddf899624fb778f17523f3e2184f64ff1320e1dc20a8f9be146488d39afa004923e012409c761d4c45820d51b66aeb742c9529799d06d4f9fd136f1a18c65179d88b45f3f9c1eed41ad7c241d4d26d047c2a959ecff5e3d80cd255d4b90f30468f8ab4cf216a621d22aab62cc1c86d90a3cf2208b0b260ce94f40f5b529d367531240949bf2fd55a99a3596241e571f1816b83a6fb64495a3d54341cb22594e06924aa2ed08396511066757ed481b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xbea386a75d217bb0238247d33a05a912e6891d47"
  data: "0x6a761202000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000526367460ed54c8379000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104e8833ee9ec512070423f6ea1410df11f337d6b04296ea3cfa8879de25c9dea1d267048c648bf0731877cdecaab8810d01c5be001d3451a987eca887399a2b0651b1d297d0ee98866e813e9a5b0f92ee59171ed0261bddf899624fb778f17523f3e2184f64ff1320e1dc20a8f9be146488d39afa004923e012409c761d4c45820d51b66aeb742c9529799d06d4f9fd136f1a18c65179d88b45f3f9c1eed41ad7c241d4d26d047c2a959ecff5e3d80cd255d4b90f30468f8ab4cf216a621d22aab62cc1c86d90a3cf2208b0b260ce94f40f5b529d367531240949bf2fd55a99a3596241e571f1816b83a6fb64495a3d54341cb22594e06924aa2ed08396511066757ed481b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xbea386a75d217bb0238247d33a05a912e6891d47":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xbea386a75d217bb0238247d33a05a912e6891d47"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000008021cc1a86e56a1876975f71c635ca2631416ed9000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xbea386a75d217bb0238247d33a05a912e6891d47"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xbea386a75d217bb0238247d33a05a912e6891d47"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000008021cc1a86e56a1876975f71c635ca2631416ed9000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xbea386a75d217bb0238247d33a05a912e6891d47"]
  is: 205501997025085536753
  says: "and 206 ETH"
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

This Safe runs any transaction that four of its five owners sign. All five owners are ECDSA keys. A quantum attacker who derives four of them can take all it holds, above all 1,520 stETH and 206 ETH.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xbea386a75d217bb0238247d33a05a912e6891d47#readProxyContract) needs four of its five owners, none with code.
- In a simulation, four test keys in the owners' places make the Safe send all its [stETH](https://etherscan.io/address/0xae7ab96520de3a18e5e111b5eaab095312d7fe84?a=0xbea386a75d217bb0238247d33a05a912e6891d47) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 4 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- Sourcify and Etherscan (a Similar Match only) for 0xbea386a75d217bb0238247d33a05a912e6891d47: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 205.50 ETH + 4 priced tokens = $2,739,023, of it $92,945 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: stETH $2.3M, ETH $316k, spUSDT $93k, USDT $1k; $2.7M in all. `value.usd` counts only ETH and the tokens our tool prices.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. One former owner counts as owner. None of what it holds today is the owners' by three ways of counting. It came from other accounts, the most from 0x88f9bf24 ($1.8M), 0x5bb7ab5e ($1.4M), 0x367b865b ($462k). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the list of 243 Safes of $2M to $5M without a card.
