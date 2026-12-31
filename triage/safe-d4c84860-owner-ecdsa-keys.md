---
id: safe-d4c84860-owner-ecdsa-keys
format: 2
title: "Five forged owner keys can empty this 5-of-8 Safe"
status: candidate
severity: MEDIUM
justification: "Five forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xd4c848600d8b273776800daf87667562a2272446"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd4c848600d8b273776800daf87667562a2272446#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 9401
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
  says: owner changes need a Safe transaction, so five owners approve them
  for: [action, justification]
- id: threshold
  call: "0xd4c848600d8b273776800daf87667562a2272446"
  fn: "getThreshold()(uint256)"
  is: 5
  says: "five owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xd4c848600d8b273776800daf87667562a2272446"
  fn: "getOwners()(address[])"
  is: ["0xff899e31d0badcb7af439da6046daaa566da59ad", "0x9b2945b4a8e5f1e73ca14688353566ec4bd77ecc", "0x547fa40699162b6cbadaf1f1b24e73778d6ce696", "0x6b51c9cac15227d0ed78572ce27aaecb4217f643", "0xa832e7afb91c8083d42474faaf05f9abfaf8abf8", "0xdf758f044e3761ad52e1b96e1a468f03f565334b", "0x86bf05e897d142716eb0ed097256ad496cc12dda", "0x82362918071ec32823cd0144257663f52f022b47"]
  says: "the eight owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xff899e31d0badcb7af439da6046daaa566da59ad"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x9b2945b4a8e5f1e73ca14688353566ec4bd77ecc"
  is: delegation
  says: "this owner has an EIP-7702 delegation; its ECDSA key still signs here"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x547fa40699162b6cbadaf1f1b24e73778d6ce696"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x6b51c9cac15227d0ed78572ce27aaecb4217f643"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xa832e7afb91c8083d42474faaf05f9abfaf8abf8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0xdf758f044e3761ad52e1b96e1a468f03f565334b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0x86bf05e897d142716eb0ed097256ad496cc12dda"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-8
  code: "0x82362918071ec32823cd0144257663f52f022b47"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xd4c848600d8b273776800daf87667562a2272446"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xd4c848600d8b273776800daf87667562a2272446"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xd4c848600d8b273776800daf87667562a2272446"
  fn: "nonce()(uint256)"
  is: 53
  says: "the Safe has run 53 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xd4c848600d8b273776800daf87667562a2272446"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xd4c848600d8b273776800daf87667562a2272446"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x1265a81d42d513df40d0031f8f2e1346954d665a"
  fn: "balanceOf(address)(uint256)"
  args: ["0xd4c848600d8b273776800daf87667562a2272446"]
  is: 1690265109246017589140
  says: "the Safe holds 1,690 MC.eUSDC"
  for: [what, evidence-3]
- id: taken
  call: "0xd4c848600d8b273776800daf87667562a2272446"
  data: "0x6a7612020000000000000000000000001265a81d42d513df40d0031f8f2e1346954d665a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000005ba123f9736db4cf94000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000145ca573d9d4362247c602406f61655f6f5855fa87ec9cd246d0c909d1d28740f3a058d5ad64c83a3163d201f67e0cd8fef899fdfbda9f58c3f0a9460d5faf3d7c91b6e9550e88d34f9550c337bcdafad97309bf079b0086e18282767ef0d71c971dd48be3d5372d90eb8b5c4fad7c495b17d89e99924f110e53e41b41de8b22007ca1c372576600cb629d36f418f40117ed1408a7cae8160946b666c9133a5a143c430012e57998d74625f9654b36d3eab33a0d9efb2a96af77aab12a9055eba6b55b81c602bd3cd86da3dd41fffcb0b392ce612de3cf10ef17079b6fcbe2eeb028ea4635402986ea4f6f550249e64c0afdfdbc1ea108dd30b768acb982ad835201a76f31cef6151993ec667d68ca6ac2f07767a5bf3cbc74a8a08e890baeaf93f50fc05b20d96fa8e2270a207bca9b7a5743edc873797d96787275c46add78356c040a4bc1b000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xd4c848600d8b273776800daf87667562a2272446":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x05eca8292988efdef65ce1a692d7ccd6f76ebfacbf14ad9d62abe1d8c49a4bae": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with five test keys set as owners, their signatures send all of the MC.eUSDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xd4c848600d8b273776800daf87667562a2272446"
  data: "0x6a7612020000000000000000000000001265a81d42d513df40d0031f8f2e1346954d665a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000005ba123f9736db4cf94000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000145ca573d9d4362247c602406f61655f6f5855fa87ec9cd246d0c909d1d28740f3a058d5ad64c83a3163d201f67e0cd8fef899fdfbda9f58c3f0a9460d5faf3d7c91b6e9550e88d34f9550c337bcdafad97309bf079b0086e18282767ef0d71c971dd48be3d5372d90eb8b5c4fad7c495b17d89e99924f110e53e41b41de8b22007ca1c372576600cb629d36f418f40117ed1408a7cae8160946b666c9133a5a143c430012e57998d74625f9654b36d3eab33a0d9efb2a96af77aab12a9055eba6b55b81c602bd3cd86da3dd41fffcb0b392ce612de3cf10ef17079b6fcbe2eeb028ea4635402986ea4f6f550249e64c0afdfdbc1ea108dd30b768acb982ad835201a76f31cef6151993ec667d68ca6ac2f07767a5bf3cbc74a8a08e890baeaf93f50fc05b20d96fa8e2270a207bca9b7a5743edc873797d96787275c46add78356c040a4bc1b000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xd4c848600d8b273776800daf87667562a2272446"
  data: "0x6a7612020000000000000000000000001265a81d42d513df40d0031f8f2e1346954d665a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000005ba123f9736db4cf94000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000145ca573d9d4362247c602406f61655f6f5855fa87ec9cd246d0c909d1d28740f3a058d5ad64c83a3163d201f67e0cd8fef899fdfbda9f58c3f0a9460d5faf3d7c91b6e9550e88d34f9550c337bcdafad97309bf079b0086e18282767ef0d71c971dd48be3d5372d90eb8b5c4fad7c495b17d89e99924f110e53e41b41de8b22007ca1c372576600cb629d36f418f40117ed1408a7cae8160946b666c9133a5a143c430012e57998d74625f9654b36d3eab33a0d9efb2a96af77aab12a9055eba6b55b81c602bd3cd86da3dd41fffcb0b392ce612de3cf10ef17079b6fcbe2eeb028ea4635402986ea4f6f550249e64c0afdfdbc1ea108dd30b768acb982ad835201a76f31cef6151993ec667d68ca6ac2f07767a5bf3cbc74a8a08e890baeaf93f50fc05b20d96fa8e2270a207bca9b7a5743edc873797d96787275c46add78356c040a4bc1b000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xd4c848600d8b273776800daf87667562a2272446":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xd4c848600d8b273776800daf87667562a2272446"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ff899e31d0badcb7af439da6046daaa566da59ad000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xd4c848600d8b273776800daf87667562a2272446"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xd4c848600d8b273776800daf87667562a2272446"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ff899e31d0badcb7af439da6046daaa566da59ad000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This Safe runs any transaction that five of its eight owners sign. All eight owners are ECDSA keys. A quantum attacker who derives five of them can take all it holds, above all 1,690 MC.eUSDC.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xd4c848600d8b273776800daf87667562a2272446#readProxyContract) needs five of its eight owners; one of them carries an EIP-7702 delegation.
- In a simulation, five test keys in the owners' places make the Safe send all its [MC.eUSDC](https://etherscan.io/address/0x1265a81d42d513df40d0031f8f2e1346954d665a?a=0xd4c848600d8b273776800daf87667562a2272446) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 5 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xd4c848600d8b273776800daf87667562a2272446: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 1 priced token = $9,401
- No module and no guard at the block, so no other key set moves the money.
- `value.usd` counts only the tokens our tool prices. The Safe's deposits in Aave, Spark or large vaults were worth about $2,450,675 at the block, by those protocols' own prices.
- The simulation writes test keys into the owner list and changes nothing else.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
