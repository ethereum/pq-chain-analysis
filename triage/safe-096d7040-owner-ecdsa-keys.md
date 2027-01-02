---
id: safe-096d7040-owner-ecdsa-keys
format: 2
title: "Six forged owner keys can empty this 6-of-8 Safe"
status: candidate
severity: MEDIUM
justification: "Six forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x096d70407bf1763406682271d9b152a603df8105"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x096d70407bf1763406682271d9b152a603df8105#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 4133348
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
  call: "0x096d70407bf1763406682271d9b152a603df8105"
  fn: "getThreshold()(uint256)"
  is: 6
  says: "six owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x096d70407bf1763406682271d9b152a603df8105"
  fn: "getOwners()(address[])"
  is: ["0x88eb2e2d7f64d6a5c32115973256de7bf64e341c", "0x915a4c64eb7cdf14f5a216eef95f9146e1cf5e9c", "0xaddc73ea115a8c8126637973accb04376a8b0cab", "0xbc0bdd833a3114509a28f9ecd18eac3c1ca5eac1", "0xe74812637aabc6022de799a42d5e7a49230d839b", "0x59f254f65262afc67539bf4fd64011ca3b8c9b37", "0x513496be210d95787cbe56eadb81e0a46c9df5a0", "0x8a6967c5007824ffaad76ebfb33f101a7613206f"]
  says: "the eight owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x88eb2e2d7f64d6a5c32115973256de7bf64e341c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x915a4c64eb7cdf14f5a216eef95f9146e1cf5e9c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xaddc73ea115a8c8126637973accb04376a8b0cab"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xbc0bdd833a3114509a28f9ecd18eac3c1ca5eac1"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xe74812637aabc6022de799a42d5e7a49230d839b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x59f254f65262afc67539bf4fd64011ca3b8c9b37"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0x513496be210d95787cbe56eadb81e0a46c9df5a0"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-8
  code: "0x8a6967c5007824ffaad76ebfb33f101a7613206f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x096d70407bf1763406682271d9b152a603df8105"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x096d70407bf1763406682271d9b152a603df8105"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x096d70407bf1763406682271d9b152a603df8105"
  fn: "nonce()(uint256)"
  is: 5
  says: "the Safe has run 5 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x096d70407bf1763406682271d9b152a603df8105"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x096d70407bf1763406682271d9b152a603df8105"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xa3931d71877c0e7a3148cb7eb4463524fec27fbd"
  fn: "balanceOf(address)(uint256)"
  args: ["0x096d70407bf1763406682271d9b152a603df8105"]
  is: 3686186500849029690563336
  says: "the Safe holds 3,686,187 sUSDS"
  for: [what, evidence-3]
- id: taken
  call: "0x096d70407bf1763406682271d9b152a603df8105"
  data: "0x6a761202000000000000000000000000a3931d71877c0e7a3148cb7eb4463524fec27fbd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000030c9492142d1507361b080000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001861828f2654f5965168b4e9b92ca27eddd8eccbdb9a9da1673783d002eab529d3b5e829305be773c04d891cf7d350a0e3ea0dea2b91e84a078f8cef3af18ab77ba1b2b61efb5ce6f9dfdc051de66ffb676228e1afcfa9aba3015a6cbfad2018f61ec1a906140c45d71d53df4aeae456fa74e099e8a76588445e4b6c529c50f5106421ca58d32d744f46e94ebf6f11a77739990e1d2cee3002397ab52f80a2d7efaa17f4896089336abfda8474a03a032616a3e6e7d92279a612a5ba961cd93a35ba9cc1ce63526c98ba557b92cf1982f77526d075acf3f3fc1767a85969cd036afdc89121f0b792c024d50541229aaf5c110ab355551e4695027c6cdbf2dea8716be0f1c1c33b0c77ebf9e56587a1d3d5bbbc8202eb1e7b72995bf688a77c3a6f6a3d75e59246e2e9284e5b2e4bfd44cc75da8a1ec886d29ff75a97b2f19d902cd04e082ac1c4d699dbeb0197295e8fa53906aea520ae553a5e5a70e925574daae59aa2625104d6f725eff0eec6e418a1b971d9d5befc3285d58c3b5963ed0386d7537d14bbd1b0000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x096d70407bf1763406682271d9b152a603df8105":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x05eca8292988efdef65ce1a692d7ccd6f76ebfacbf14ad9d62abe1d8c49a4bae": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xa965ead33b6bacab1f70cebe7f17267afe197c23798e76380a8fc0f5537ce6a1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with six test keys set as owners, their signatures send all of the sUSDS to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x096d70407bf1763406682271d9b152a603df8105"
  data: "0x6a761202000000000000000000000000a3931d71877c0e7a3148cb7eb4463524fec27fbd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000030c9492142d1507361b080000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001861828f2654f5965168b4e9b92ca27eddd8eccbdb9a9da1673783d002eab529d3b5e829305be773c04d891cf7d350a0e3ea0dea2b91e84a078f8cef3af18ab77ba1b2b61efb5ce6f9dfdc051de66ffb676228e1afcfa9aba3015a6cbfad2018f61ec1a906140c45d71d53df4aeae456fa74e099e8a76588445e4b6c529c50f5106421ca58d32d744f46e94ebf6f11a77739990e1d2cee3002397ab52f80a2d7efaa17f4896089336abfda8474a03a032616a3e6e7d92279a612a5ba961cd93a35ba9cc1ce63526c98ba557b92cf1982f77526d075acf3f3fc1767a85969cd036afdc89121f0b792c024d50541229aaf5c110ab355551e4695027c6cdbf2dea8716be0f1c1c33b0c77ebf9e56587a1d3d5bbbc8202eb1e7b72995bf688a77c3a6f6a3d75e59246e2e9284e5b2e4bfd44cc75da8a1ec886d29ff75a97b2f19d902cd04e082ac1c4d699dbeb0197295e8fa53906aea520ae553a5e5a70e925574daae59aa2625104d6f725eff0eec6e418a1b971d9d5befc3285d58c3b5963ed0386d7537d14bbd1b0000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x096d70407bf1763406682271d9b152a603df8105"
  data: "0x6a761202000000000000000000000000a3931d71877c0e7a3148cb7eb4463524fec27fbd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000030c9492142d1507361b080000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001861828f2654f5965168b4e9b92ca27eddd8eccbdb9a9da1673783d002eab529d3b5e829305be773c04d891cf7d350a0e3ea0dea2b91e84a078f8cef3af18ab77ba1b2b61efb5ce6f9dfdc051de66ffb676228e1afcfa9aba3015a6cbfad2018f61ec1a906140c45d71d53df4aeae456fa74e099e8a76588445e4b6c529c50f5106421ca58d32d744f46e94ebf6f11a77739990e1d2cee3002397ab52f80a2d7efaa17f4896089336abfda8474a03a032616a3e6e7d92279a612a5ba961cd93a35ba9cc1ce63526c98ba557b92cf1982f77526d075acf3f3fc1767a85969cd036afdc89121f0b792c024d50541229aaf5c110ab355551e4695027c6cdbf2dea8716be0f1c1c33b0c77ebf9e56587a1d3d5bbbc8202eb1e7b72995bf688a77c3a6f6a3d75e59246e2e9284e5b2e4bfd44cc75da8a1ec886d29ff75a97b2f19d902cd04e082ac1c4d699dbeb0197295e8fa53906aea520ae553a5e5a70e925574daae59aa2625104d6f725eff0eec6e418a1b971d9d5befc3285d58c3b5963ed0386d7537d14bbd1b0000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x096d70407bf1763406682271d9b152a603df8105":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x05eca8292988efdef65ce1a692d7ccd6f76ebfacbf14ad9d62abe1d8c49a4bae": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x096d70407bf1763406682271d9b152a603df8105"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000088eb2e2d7f64d6a5c32115973256de7bf64e341c000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x096d70407bf1763406682271d9b152a603df8105"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x096d70407bf1763406682271d9b152a603df8105"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000088eb2e2d7f64d6a5c32115973256de7bf64e341c000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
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

This Safe runs any transaction that six of its eight owners sign. All eight owners are ECDSA keys. A quantum attacker who derives six of them can take all it holds, above all 3,686,187 sUSDS.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x096d70407bf1763406682271d9b152a603df8105#readProxyContract) needs six of its eight owners, none with code.
- In a simulation, six test keys in the owners' places make the Safe send all its [sUSDS](https://etherscan.io/address/0xa3931d71877c0e7a3148cb7eb4463524fec27fbd?a=0x096d70407bf1763406682271d9b152a603df8105) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 6 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify and Etherscan (a Similar Match only) for 0x096d70407bf1763406682271d9b152a603df8105: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 0.00 ETH + 2 priced tokens = $4,133,348
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts, at the block's prices: sUSDS $4.13M.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. Two former owners count as owners. Of what it holds today, none is shown to be the owners'. The rest came from other accounts, the most from 0x95b521b4 ($4.2M). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
