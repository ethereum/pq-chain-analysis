---
id: safe-16f3b75b-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-5 Safe"
status: confirmed
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x16f3b75bd3bbc2b1fa9e61c59b8ce0e5fcb3351b"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x16f3b75bd3bbc2b1fa9e61c59b8ce0e5fcb3351b#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1687555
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
  says: owner changes need a Safe transaction, so its owners have to approve them
  for: [action, justification]
- id: threshold
  call: "0x16f3b75bd3bbc2b1fa9e61c59b8ce0e5fcb3351b"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x16f3b75bd3bbc2b1fa9e61c59b8ce0e5fcb3351b"
  fn: "getOwners()(address[])"
  is: ["0xa51297dfbce19372c190e18e6b7261efd0a3363e", "0x6ab18af4c6b1b6ea7273d79d81f70814c1a72089", "0x55fcf10dcf5098496f156512498e5c27378a61e1", "0x8ffb3c8c1db630a12cd0fc90a0a130b9f9394851", "0x11c34d9c67162dd21273e8844c831f7b182026a6"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xa51297dfbce19372c190e18e6b7261efd0a3363e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x6ab18af4c6b1b6ea7273d79d81f70814c1a72089"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x55fcf10dcf5098496f156512498e5c27378a61e1"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x8ffb3c8c1db630a12cd0fc90a0a130b9f9394851"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x11c34d9c67162dd21273e8844c831f7b182026a6"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x16f3b75bd3bbc2b1fa9e61c59b8ce0e5fcb3351b"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x16f3b75bd3bbc2b1fa9e61c59b8ce0e5fcb3351b"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x16f3b75bd3bbc2b1fa9e61c59b8ce0e5fcb3351b"
  fn: "nonce()(uint256)"
  is: 71
  says: "the Safe has run 71 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x16f3b75bd3bbc2b1fa9e61c59b8ce0e5fcb3351b"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x16f3b75bd3bbc2b1fa9e61c59b8ce0e5fcb3351b"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"
  fn: "balanceOf(address)(uint256)"
  args: ["0x16f3b75bd3bbc2b1fa9e61c59b8ce0e5fcb3351b"]
  is: 1101172431439232229151
  says: "the Safe holds 1,101 stETH"
  for: [what, evidence-3]
- id: taken
  call: "0x16f3b75bd3bbc2b1fa9e61c59b8ce0e5fcb3351b"
  data: "0x6a761202000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000003bb1d65c21e49fdf1f000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082f4d1e253a82d8e41e143d2264f4cc8eefdd12ee57ff5719af3cc69d92ced928c6cd1412fbfc19211da484326e11c64ca81b09163152fad087bb50dd3ef99daad1c0002fc10e8cccd3d56c19fac96332c3c28b6d456bf85242d3a2c745b41fb7e0c0b665a2315183ab0302974178d4c2de7ccc0eca62ea06321282ed58c84a6fb201c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x16f3b75bd3bbc2b1fa9e61c59b8ce0e5fcb3351b":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the stETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x16f3b75bd3bbc2b1fa9e61c59b8ce0e5fcb3351b"
  data: "0x6a761202000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000003bb1d65c21e49fdf1f000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082f4d1e253a82d8e41e143d2264f4cc8eefdd12ee57ff5719af3cc69d92ced928c6cd1412fbfc19211da484326e11c64ca81b09163152fad087bb50dd3ef99daad1c0002fc10e8cccd3d56c19fac96332c3c28b6d456bf85242d3a2c745b41fb7e0c0b665a2315183ab0302974178d4c2de7ccc0eca62ea06321282ed58c84a6fb201c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x16f3b75bd3bbc2b1fa9e61c59b8ce0e5fcb3351b"
  data: "0x6a761202000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000003bb1d65c21e49fdf1f000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082f4d1e253a82d8e41e143d2264f4cc8eefdd12ee57ff5719af3cc69d92ced928c6cd1412fbfc19211da484326e11c64ca81b09163152fad087bb50dd3ef99daad1c0002fc10e8cccd3d56c19fac96332c3c28b6d456bf85242d3a2c745b41fb7e0c0b665a2315183ab0302974178d4c2de7ccc0eca62ea06321282ed58c84a6fb201c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x16f3b75bd3bbc2b1fa9e61c59b8ce0e5fcb3351b":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x16f3b75bd3bbc2b1fa9e61c59b8ce0e5fcb3351b"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a51297dfbce19372c190e18e6b7261efd0a3363e000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x16f3b75bd3bbc2b1fa9e61c59b8ce0e5fcb3351b"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x16f3b75bd3bbc2b1fa9e61c59b8ce0e5fcb3351b"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a51297dfbce19372c190e18e6b7261efd0a3363e000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/051de587b0ab9f9f1426e62d636b087b163929cf/safe-cards/whose/group-b1.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [whose, notes]
- id: shared-1
  call: "0x6da86bf835124c5b7665d1010da47ab5ae564e34"
  fn: "getOwners()(address[])"
  is: ["0x911f99ad3f7e1dbee4aa7a1a280cd6845a12444c", "0xb44089d54db121abbc0142363e7d00490149f0ce", "0x3227c9169ac8c7b5df1c5b7927d90df5cf43b1fc", "0xa51297dfbce19372c190e18e6b7261efd0a3363e", "0x5604b568c26c6e4fbe4a6a6f8ed6afa243c36471", "0x11c34d9c67162dd21273e8844c831f7b182026a6"]
  says: "Safe 0x6da86bf8 has two of the same owners"
  for: [what, notes]
- id: shared-1-need
  call: "0x6da86bf835124c5b7665d1010da47ab5ae564e34"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "and needs two signatures"
  for: [what, notes]
- id: shared-2
  call: "0x78e99ed484605ba66ca9804b0b6fe700242c85bc"
  fn: "getOwners()(address[])"
  is: ["0xaeb526ce5b5bed0ac115dda2bb7a780e2d6946c4", "0xf009548a311be179c522ba6e6d4870effab99396", "0x55fcf10dcf5098496f156512498e5c27378a61e1", "0x6ab18af4c6b1b6ea7273d79d81f70814c1a72089"]
  says: "Safe 0x78e99ed4 has two of the same owners"
  for: [what, notes]
- id: shared-2-need
  call: "0x78e99ed484605ba66ca9804b0b6fe700242c85bc"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "and needs two signatures"
  for: [what, notes]
- id: shared-3
  call: "0x67959227cd09d25fa4e43baff0dca9e36e028cfc"
  fn: "getOwners()(address[])"
  is: ["0x11c34d9c67162dd21273e8844c831f7b182026a6", "0x159a3685cd7fb5a0ab98667bf147c723bd55108e", "0x6ab18af4c6b1b6ea7273d79d81f70814c1a72089", "0x55fcf10dcf5098496f156512498e5c27378a61e1"]
  says: "Safe 0x67959227 has three of the same owners"
  for: [what, notes]
- id: shared-3-need
  call: "0x67959227cd09d25fa4e43baff0dca9e36e028cfc"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "and needs two signatures"
  for: [what, notes]
- id: shared-4
  call: "0x4523d43c75c7252a26dc5540985d0bc9670147c9"
  fn: "getOwners()(address[])"
  is: ["0x78e99ed484605ba66ca9804b0b6fe700242c85bc", "0x11c34d9c67162dd21273e8844c831f7b182026a6", "0x9af7c9747b0048441b7040f4fa02e895a5657c03", "0xfed375b9808f926daf4cfddde83c3504899f5cdd", "0x6ab18af4c6b1b6ea7273d79d81f70814c1a72089"]
  says: "Safe 0x4523d43c has two of the same owners"
  for: [what, notes]
- id: shared-4-need
  call: "0x4523d43c75c7252a26dc5540985d0bc9670147c9"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "and needs two signatures"
  for: [what, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2d52f-eadc-74e7-8487-8ae3bde8a32b, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 2 of 5 plain-key owners read; owner-key run moves the stETH; each shared Safe needs 2 and has 2+ of these plain keys; whose: owners 95.2-95.4%"
  claims: "fe2005c8e99a5c7a3d0c7b7127ef4af6186595ed50ff0472eafae6487a2dcb30"
related: [safe-6da86bf8-owner-ecdsa-keys, gnosissafe-78e99ed4-owner-ecdsa-keys, safe-67959227-owner-ecdsa-keys, safe-4523d43c-owner-ecdsa-keys]
---

## What happens

This Safe runs any transaction that two of its five owners sign. All five owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 1,101 stETH. Two of the same keys also open four more Safes.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x16f3b75bd3bbc2b1fa9e61c59b8ce0e5fcb3351b#readProxyContract) needs two of its five owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [stETH](https://etherscan.io/address/0xae7ab96520de3a18e5e111b5eaab095312d7fe84?a=0x16f3b75bd3bbc2b1fa9e61c59b8ce0e5fcb3351b) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0x16f3b75bd3bbc2b1fa9e61c59b8ce0e5fcb3351b: verified, name GnosisSafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 0.00 ETH + 2 priced tokens = $1,687,555
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts: stETH $1.69M. `value.usd` doesn't count stETH-ng-f $804k, steCRV $687k. Those prices are DefiLlama's for the time of block 26,740,000 (2026-12-30 02:00 UTC).
- Shared keys: one forgery of two keys reaches these Safes too, with holdings from our list of 1 January where they are on it: 0x6da86bf8 (safe-6da86bf8-owner-ecdsa-keys), $3.3M; 0x78e99ed4 (gnosissafe-78e99ed4-owner-ecdsa-keys); 0x67959227 (safe-67959227-owner-ecdsa-keys); 0x4523d43c (safe-4523d43c-owner-ecdsa-keys).
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). The owner 0x11c34d9c paid in $26k; the owners took out $12k. 0x1e3c456a paid in $4.5M, and gave an owner most of its ETH before that owner ran the Safe. Three former owners count as owners. Of what it holds today, about 95% is the owners' by three ways of counting. The rest came from other accounts, the most from 0x2a60c5fd ($4k); nothing shows whose it is. So part is the owners' own and part isn't shown to be.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
