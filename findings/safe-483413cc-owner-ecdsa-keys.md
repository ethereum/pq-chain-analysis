---
id: safe-483413cc-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-5 Safe"
status: confirmed
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x483413cccd796deddee88e4d3e202425d5e891c6"
  name: "Safe"
  project: fortification-foundation
  label:
  code: verified
  code_url: https://etherscan.io/address/0x483413cccd796deddee88e4d3e202425d5e891c6#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 9461465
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
  says: owner changes need a Safe transaction, so its owners have to approve them
  for: [action, justification]
- id: threshold
  call: "0x483413cccd796deddee88e4d3e202425d5e891c6"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x483413cccd796deddee88e4d3e202425d5e891c6"
  fn: "getOwners()(address[])"
  is: ["0x67570fac2101a92e3c609d1150ee447de36e7f1d", "0x1e0883167ed73811d2586b5c3822970f2dee6ce0", "0x1e1dd0a24f190f5d74677903518a9fdcb505ed0e", "0xf65475e74c1ed6d004d5240b06e3088724dfda5d", "0x1960a76fd16e631330f3c922246c54deb5b14c7e"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x67570fac2101a92e3c609d1150ee447de36e7f1d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x1e0883167ed73811d2586b5c3822970f2dee6ce0"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x1e1dd0a24f190f5d74677903518a9fdcb505ed0e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xf65475e74c1ed6d004d5240b06e3088724dfda5d"
  is: contract
  says: "this owner is itself a Safe"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x1960a76fd16e631330f3c922246c54deb5b14c7e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4-need
  call: "0xf65475e74c1ed6d004d5240b06e3088724dfda5d"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "the signatures that Safe needs"
  for: [action, notes]
- id: version
  call: "0x483413cccd796deddee88e4d3e202425d5e891c6"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x483413cccd796deddee88e4d3e202425d5e891c6"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x483413cccd796deddee88e4d3e202425d5e891c6"
  fn: "nonce()(uint256)"
  is: 19
  says: "the Safe has run 19 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x483413cccd796deddee88e4d3e202425d5e891c6"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x483413cccd796deddee88e4d3e202425d5e891c6"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xa3931d71877c0e7a3148cb7eb4463524fec27fbd"
  fn: "balanceOf(address)(uint256)"
  args: ["0x483413cccd796deddee88e4d3e202425d5e891c6"]
  is: 8388441736093091602609133
  says: "the Safe holds 8,388,442 sUSDS"
  for: [what, evidence-3]
- id: taken
  call: "0x483413cccd796deddee88e4d3e202425d5e891c6"
  data: "0x6a761202000000000000000000000000a3931d71877c0e7a3148cb7eb4463524fec27fbd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000006f0525673a3921c5bb3ed0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c33a065a18d9632766e7285e5a9e6095ce2d9ba3b589239cb8c143589182f2819905b25d2998cf7abefd699512849aa6864b15f96651ff2ed3450de0db142bfbaf1b7a70ec51bf681ace06f72e3b3f0d2020c3fe0abd9766516e9488232063f883cd0e18d55dd0cf736223f1cacde434da0d6dc11576d78be31a4a86ad7b98b844711c03181208372ca768fd3560c41f9c20bbae9bb14a054fa1a427c61af5a640d7f42dba6f5ea2807400c57045ded843108483d07910fceeae1704e6203fa8e9efde1c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x483413cccd796deddee88e4d3e202425d5e891c6":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the sUSDS to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x483413cccd796deddee88e4d3e202425d5e891c6"
  data: "0x6a761202000000000000000000000000a3931d71877c0e7a3148cb7eb4463524fec27fbd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000006f0525673a3921c5bb3ed0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c33a065a18d9632766e7285e5a9e6095ce2d9ba3b589239cb8c143589182f2819905b25d2998cf7abefd699512849aa6864b15f96651ff2ed3450de0db142bfbaf1b7a70ec51bf681ace06f72e3b3f0d2020c3fe0abd9766516e9488232063f883cd0e18d55dd0cf736223f1cacde434da0d6dc11576d78be31a4a86ad7b98b844711c03181208372ca768fd3560c41f9c20bbae9bb14a054fa1a427c61af5a640d7f42dba6f5ea2807400c57045ded843108483d07910fceeae1704e6203fa8e9efde1c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x483413cccd796deddee88e4d3e202425d5e891c6"
  data: "0x6a761202000000000000000000000000a3931d71877c0e7a3148cb7eb4463524fec27fbd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000006f0525673a3921c5bb3ed0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c33a065a18d9632766e7285e5a9e6095ce2d9ba3b589239cb8c143589182f2819905b25d2998cf7abefd699512849aa6864b15f96651ff2ed3450de0db142bfbaf1b7a70ec51bf681ace06f72e3b3f0d2020c3fe0abd9766516e9488232063f883cd0e18d55dd0cf736223f1cacde434da0d6dc11576d78be31a4a86ad7b98b844711c03181208372ca768fd3560c41f9c20bbae9bb14a054fa1a427c61af5a640d7f42dba6f5ea2807400c57045ded843108483d07910fceeae1704e6203fa8e9efde1c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x483413cccd796deddee88e4d3e202425d5e891c6":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x483413cccd796deddee88e4d3e202425d5e891c6"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000067570fac2101a92e3c609d1150ee447de36e7f1d000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x483413cccd796deddee88e4d3e202425d5e891c6"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x483413cccd796deddee88e4d3e202425d5e891c6"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000067570fac2101a92e3c609d1150ee447de36e7f1d000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: staked
  call: "0xce01c90de7fd1bcfa39e237fe6d8d9f569e8a6a3"
  data: "0xbf0700fe000000000000000000000000483413cccd796deddee88e4d3e202425d5e891c60000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000b33d2a6b9b086b10ea434c"
  from: "0x483413cccd796deddee88e4d3e202425d5e891c6"
  is: "0x000000000000000000000000000000000000000000b33d2a6b9b086b10ea434c"
  says: "a call from the Safe takes its 216,686,568 staked SKY out to a stranger"
  for: [what, notes]
- id: staked-other
  call: "0xce01c90de7fd1bcfa39e237fe6d8d9f569e8a6a3"
  data: "0xbf0700fe000000000000000000000000483413cccd796deddee88e4d3e202425d5e891c60000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000b33d2a6b9b086b10ea434c"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can take them out"
  for: [notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/62399901b084ac08a75fca6ae5a211261145f6b9/safe-cards/whose/group-1.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
- id: named
  ref: "https://github.com/sky-ecosystem/spells-mainnet/blob/6ab3130b2e4e8cbbfde56dd6735288d8ebf08cee/archive/2025-08-21-DssSpell/DssSpell.sol#L85-L111"
  says: "Sky's governance order of 21 August 2025 grants this Safe 10,000,000 USDS and 200,000,000 SKY"
  for: [whose, notes]
- id: named-foundation
  ref: "https://github.com/sky-ecosystem/spells-mainnet/blob/6ab3130b2e4e8cbbfde56dd6735288d8ebf08cee/archive/2025-08-21-DssSpell/DssSpell.sol#L84"
  says: "the same order names this Safe FORTIFICATION_FOUNDATION: the grant goes to the Fortification Foundation, whose owners act for it"
  for: [project, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 3-of-5 on singleton 0x41675c09 (1.4.1), legacy (bytes,bytes) selector, no module or guard; Etherscan names Safe/SafeProxy; holdings trace to Sky's 2025-08-21 grant and its own urn, so operator holds."
  claims: "0395c4c4c4dd6302811d2cf6a53fc8cd330eb0b58d1652d1037758782cbefccb"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Pinned DssSpell.sol line 84 names 0x483413cc FORTIFICATION_FOUNDATION; lines 107 and 110 transfer it 10M USDS and 200M SKY; `named` keeps whose and notes; only project, a check and History changed."
  claims: "1ba77c1c0664ff2e6ac5513a95ba776d5e65f737fbea9a17533e96783c974333"
related: []
---

## What happens

This Safe runs any transaction that three of its five owners sign. Four owners are ECDSA keys, and one is itself a Safe. A quantum attacker who derives three of them can take all it holds, above all 8,388,442 sUSDS. The same keys also take out its 216.7 million staked SKY.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x483413cccd796deddee88e4d3e202425d5e891c6#readProxyContract) needs three of its five owners; four are keys and one is itself a Safe.
- In a simulation, three test keys in the owners' places make the Safe send all its [sUSDS](https://etherscan.io/address/0xa3931d71877c0e7a3148cb7eb4463524fec27fbd?a=0x483413cccd796deddee88e4d3e202425d5e891c6) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify and Etherscan (a Similar Match only) for 0x483413cccd796deddee88e4d3e202425d5e891c6: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 0.05 ETH + 3 priced tokens = $9,461,465
- An owner that is itself a Safe is not needed for the attack: the plain keys are enough. Its own owners have to swap their keys too, or the owners replace it.
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts, at the block's prices: sUSDS $9.41M, USDS $51k, SKY $4k. `value.usd` doesn't count staked SKY $9.23M.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. One former owner counts as owner. Of what it holds today, none is shown to be the owners'. The rest came from other accounts. Sky's governance granted this Safe 10,000,000 USDS and 200,000,000 SKY by its order of 21 August 2025, as the Fortification Foundation's (check named). The money is the foundation's own, to spend on its work, and no deposit of a user.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
- 2027-01-02: team from sky to fortification-foundation: Sky's order names this Safe FORTIFICATION_FOUNDATION, the grantee (#7397).
