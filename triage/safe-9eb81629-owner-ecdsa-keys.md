---
id: safe-9eb81629-owner-ecdsa-keys
format: 2
title: "Five forged owner keys can empty this 5-of-9 Safe"
status: candidate
severity: MEDIUM
justification: "Five forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x9eb81629245c5248a8f4ffcdf11a73e0d0c74071"
  name: "Safe"
  project: lido
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9eb81629245c5248a8f4ffcdf11a73e0d0c74071#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 2511258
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
  call: "0x9eb81629245c5248a8f4ffcdf11a73e0d0c74071"
  fn: "getThreshold()(uint256)"
  is: 5
  says: "five owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x9eb81629245c5248a8f4ffcdf11a73e0d0c74071"
  fn: "getOwners()(address[])"
  is: ["0x2c1444892059c28b87b27228359d07eac64cf07a", "0x912e21cda3d7012146da4df33309d860a9eb0beb", "0xcb408b2c5e45e43df0f3b2d665873f805d435598", "0x992ce4eec8288274f60880c7770dda265fcce610", "0x6352dddfc42be4580a7c92a16fa73a3c4f234e32", "0x3528a7b761a1eac8bb95c371cc05260e465f2347", "0xcddf6b6cfffa7b61b3048916c9c1262f6410c01f", "0xf15f39f29b2c57ab77745e73fd92f33ada024791", "0xb95fda03a90290bd5853c79796a768e37130d193"]
  says: "the nine owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x2c1444892059c28b87b27228359d07eac64cf07a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x912e21cda3d7012146da4df33309d860a9eb0beb"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xcb408b2c5e45e43df0f3b2d665873f805d435598"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x992ce4eec8288274f60880c7770dda265fcce610"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x6352dddfc42be4580a7c92a16fa73a3c4f234e32"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x3528a7b761a1eac8bb95c371cc05260e465f2347"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0xcddf6b6cfffa7b61b3048916c9c1262f6410c01f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-8
  code: "0xf15f39f29b2c57ab77745e73fd92f33ada024791"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-9
  code: "0xb95fda03a90290bd5853c79796a768e37130d193"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x9eb81629245c5248a8f4ffcdf11a73e0d0c74071"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x9eb81629245c5248a8f4ffcdf11a73e0d0c74071"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x9eb81629245c5248a8f4ffcdf11a73e0d0c74071"
  fn: "nonce()(uint256)"
  is: 39
  says: "the Safe has run 39 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x9eb81629245c5248a8f4ffcdf11a73e0d0c74071"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x9eb81629245c5248a8f4ffcdf11a73e0d0c74071"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xa3931d71877c0e7a3148cb7eb4463524fec27fbd"
  fn: "balanceOf(address)(uint256)"
  args: ["0x9eb81629245c5248a8f4ffcdf11a73e0d0c74071"]
  is: 2237117771289164012881321
  says: "the Safe holds 2,237,118 sUSDS"
  for: [what, evidence-3]
- id: taken
  call: "0x9eb81629245c5248a8f4ffcdf11a73e0d0c74071"
  data: "0x6a761202000000000000000000000000a3931d71877c0e7a3148cb7eb4463524fec27fbd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000001d9ba65bb258e5cec85a9000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000145cc0218a1571e818a0bf0843710ec3f55f4001f0c72ed929af1f59daf6cf74ebc3a5d7e2086d3fee7645703eb08ec8ab6c7aea7dad7e779fb6bea30e1e5c804d71cf2abd488835576e6183f04899b584ecd1a00d8b53c8c985c1df3fe7c3561db091986fcb318106c1d8022abc1ea983850810d7f4a028965748e69af48ec8374821bd941a95edd8ffcaf1655c28d0eb501ad29a46dd74a6193dd3e0d7b37b244aed247e7dff73b42631bed6896a14f0859f63210d9a55086ed764d496b40ab79b78a1c3b405ea2a27c265b46a03e449fa92ab7fff32f9b7d55b51b8b9edeae0bad90a019388a4cd6391df4b3925f3b61a5f8950c7c9adf49929f20f4f56fe3ae3f7cb21c6a3ab7bafe029e7b3e5603f4f2ac284af1f6213b0292b884e1945f8a9dc634cf010cac6cf41d6da453972365e1e8eb7464e26cdd70777da45cd1788a1116c4881b000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x9eb81629245c5248a8f4ffcdf11a73e0d0c74071":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x05eca8292988efdef65ce1a692d7ccd6f76ebfacbf14ad9d62abe1d8c49a4bae": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with five test keys set as owners, their signatures send all of the sUSDS to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x9eb81629245c5248a8f4ffcdf11a73e0d0c74071"
  data: "0x6a761202000000000000000000000000a3931d71877c0e7a3148cb7eb4463524fec27fbd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000001d9ba65bb258e5cec85a9000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000145cc0218a1571e818a0bf0843710ec3f55f4001f0c72ed929af1f59daf6cf74ebc3a5d7e2086d3fee7645703eb08ec8ab6c7aea7dad7e779fb6bea30e1e5c804d71cf2abd488835576e6183f04899b584ecd1a00d8b53c8c985c1df3fe7c3561db091986fcb318106c1d8022abc1ea983850810d7f4a028965748e69af48ec8374821bd941a95edd8ffcaf1655c28d0eb501ad29a46dd74a6193dd3e0d7b37b244aed247e7dff73b42631bed6896a14f0859f63210d9a55086ed764d496b40ab79b78a1c3b405ea2a27c265b46a03e449fa92ab7fff32f9b7d55b51b8b9edeae0bad90a019388a4cd6391df4b3925f3b61a5f8950c7c9adf49929f20f4f56fe3ae3f7cb21c6a3ab7bafe029e7b3e5603f4f2ac284af1f6213b0292b884e1945f8a9dc634cf010cac6cf41d6da453972365e1e8eb7464e26cdd70777da45cd1788a1116c4881b000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x9eb81629245c5248a8f4ffcdf11a73e0d0c74071"
  data: "0x6a761202000000000000000000000000a3931d71877c0e7a3148cb7eb4463524fec27fbd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000001d9ba65bb258e5cec85a9000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000145cc0218a1571e818a0bf0843710ec3f55f4001f0c72ed929af1f59daf6cf74ebc3a5d7e2086d3fee7645703eb08ec8ab6c7aea7dad7e779fb6bea30e1e5c804d71cf2abd488835576e6183f04899b584ecd1a00d8b53c8c985c1df3fe7c3561db091986fcb318106c1d8022abc1ea983850810d7f4a028965748e69af48ec8374821bd941a95edd8ffcaf1655c28d0eb501ad29a46dd74a6193dd3e0d7b37b244aed247e7dff73b42631bed6896a14f0859f63210d9a55086ed764d496b40ab79b78a1c3b405ea2a27c265b46a03e449fa92ab7fff32f9b7d55b51b8b9edeae0bad90a019388a4cd6391df4b3925f3b61a5f8950c7c9adf49929f20f4f56fe3ae3f7cb21c6a3ab7bafe029e7b3e5603f4f2ac284af1f6213b0292b884e1945f8a9dc634cf010cac6cf41d6da453972365e1e8eb7464e26cdd70777da45cd1788a1116c4881b000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x9eb81629245c5248a8f4ffcdf11a73e0d0c74071":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x9eb81629245c5248a8f4ffcdf11a73e0d0c74071"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000002c1444892059c28b87b27228359d07eac64cf07a000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9eb81629245c5248a8f4ffcdf11a73e0d0c74071"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x9eb81629245c5248a8f4ffcdf11a73e0d0c74071"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000002c1444892059c28b87b27228359d07eac64cf07a000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e33bb63c8dfc13220aad2c2c45f211180ba7b9e6/safe-cards/whose/group-n3.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [whose, notes]
- id: shared-1
  call: "0x95b521b4f55a447db89f6a27f951713fc2035f3f"
  fn: "getOwners()(address[])"
  is: ["0x2c1444892059c28b87b27228359d07eac64cf07a", "0xb95fda03a90290bd5853c79796a768e37130d193", "0xf15f39f29b2c57ab77745e73fd92f33ada024791", "0x48e6dc201c91bc67018566682defd37924f7bde3", "0xe61f7f15f91cdb58008caeaea46e2d3f2baff68c", "0xcb408b2c5e45e43df0f3b2d665873f805d435598", "0x8aa493bcd7f989cad67dd3cb48a4c2e6b40fedb0", "0x992ce4eec8288274f60880c7770dda265fcce610", "0xb8dcad009e533066f12e408075e10e3a30f1f15a"]
  says: "Safe 0x95b521b4 has five of the same owners"
  for: [what, notes]
- id: shared-1-need
  call: "0x95b521b4f55a447db89f6a27f951713fc2035f3f"
  fn: "getThreshold()(uint256)"
  is: 5
  says: "and needs five signatures"
  for: [what, notes]
- id: named-by
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e33bb63c8dfc13220aad2c2c45f211180ba7b9e6/money-owners/named-safes.md"
  says: "Lido's documentation names this Safe as its Bug Bounty Reserve"
  for: [project, whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: [safe-95b521b4-owner-ecdsa-keys]
---

## What happens

This Safe runs any transaction that five of its nine owners sign. All nine owners are ECDSA keys. A quantum attacker who derives five of them can take all it holds, above all 2,237,118 sUSDS. Five of the same keys also open one more Safe.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x9eb81629245c5248a8f4ffcdf11a73e0d0c74071#readProxyContract) needs five of its nine owners, none with code.
- In a simulation, five test keys in the owners' places make the Safe send all its [sUSDS](https://etherscan.io/address/0xa3931d71877c0e7a3148cb7eb4463524fec27fbd?a=0x9eb81629245c5248a8f4ffcdf11a73e0d0c74071) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 5 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0x9eb81629245c5248a8f4ffcdf11a73e0d0c74071: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 0.20 ETH + 2 priced tokens = $2,511,258
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts, at the block's prices: sUSDS $2.51M, USDC $2k.
- Shared keys: one forgery of five keys reaches these Safes too, with holdings from our list of 1 January where they are on it: 0x95b521b4 (safe-95b521b4-owner-ecdsa-keys), $3.6M.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. Four former owners count as owners. Lido's own documentation names this Safe as its Bug Bounty Reserve (check named-by). So the money is read as Lido's own.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
