---
id: gnosissafe-bd3b77d0-owner-ecdsa-keys
format: 2
title: "Four forged owner keys can empty this 4-of-7 Safe"
status: candidate
severity: MEDIUM
justification: "Four forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xbd3b77d04b361ce05c328abb445cd02244525010"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbd3b77d04b361ce05c328abb445cd02244525010#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 3605320
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace each ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
evidence_level: executed
checks:
- id: exec
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 145
  has: checkSignatures(txHash, txHashData, signatures);
  says: execTransaction checks the owners' signatures before it executes
  for: [what, justification]
- id: execute
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 176
  has: success = execute(to, value, data, operation
  says: then it executes the signed call or delegatecall
  for: [what, justification]
- id: legacy1271
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 285
  has: require(ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE,
    "GS024");
  says: a contract signature (v == 0) is checked by the owner's isValidSignature(bytes,bytes)
  for: [action, justification, notes]
- id: magic
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 6
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: the magic value is the legacy one of isValidSignature(bytes,bytes)
  for: [action, notes]
- id: approved
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 291
  has: require(msg.sender == currentOwner || approvedHashes[currentOwner][dataHash] != 0, "GS025");
  says: v == 1 accepts an owner that sends the transaction or approved the hash on-chain
  for: [notes]
- id: ethsign
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 295
  has: currentOwner = ecrecover(keccak256(abi.encodePacked(
  says: v > 30 recovers an eth_sign signature with ecrecover
  for: [evidence-1, notes]
- id: ecdsa
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 299
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: otherwise the owner is recovered with ecrecover from the transaction hash
  for: [what, evidence-1, justification]
- id: member
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 301
  has: require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS,
    "GS026");
  says: the recovered or named address only has to be an owner
  for: [what, evidence-1, justification]
- id: sel-legacy
  selector: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  fn: isValidSignature(bytes,bytes)
  says: the singleton's code holds the legacy selector 0x20c13b0b
  for: [action, notes]
- id: sel-final
  selector: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector 0x1626ba7e is not in the singleton's code
  for: [action, notes]
- id: swap
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/base/OwnerManager.sol
  lines:
  - 94
  - 98
  has: function swapOwner( address prevOwner, address oldOwner, address newOwner ) public authorized {
  says: swapOwner replaces an owner and is authorized only
  for: [action, justification]
- id: selfauth
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/common/SelfAuthorized.sol
  line: 8
  has: require(msg.sender == address(this), "GS031");
  says: authorized means a call from the Safe itself
  for: [action, justification]
- id: threshold
  call: "0xbd3b77d04b361ce05c328abb445cd02244525010"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "four owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xbd3b77d04b361ce05c328abb445cd02244525010"
  fn: "getOwners()(address[])"
  is: ["0xfec298d664d5cce7cf686e9f650e3d374605c3b8", "0x40716626d4a3336c50d119bafe71bf044bcdd9b1", "0xc58304f545d166779215a0d33b2c4496838d9869", "0xfb2e1227a48c100073e476e92001239afd09598e", "0x078fae6efb99917dc92b0a3842d5bf5598b5ebbe", "0x3924ec2a534625a88a9851feee94843d2b879fa9", "0x5840f4b8961a94ab7e81165fbecf7ec874fe3abd"]
  says: "the seven owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xfec298d664d5cce7cf686e9f650e3d374605c3b8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x40716626d4a3336c50d119bafe71bf044bcdd9b1"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xc58304f545d166779215a0d33b2c4496838d9869"
  is: delegation
  says: "this owner has an EIP-7702 delegation; its ECDSA key still signs here"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xfb2e1227a48c100073e476e92001239afd09598e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x078fae6efb99917dc92b0a3842d5bf5598b5ebbe"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x3924ec2a534625a88a9851feee94843d2b879fa9"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0x5840f4b8961a94ab7e81165fbecf7ec874fe3abd"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xbd3b77d04b361ce05c328abb445cd02244525010"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0xbd3b77d04b361ce05c328abb445cd02244525010"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xbd3b77d04b361ce05c328abb445cd02244525010"
  fn: "nonce()(uint256)"
  is: 70
  says: "the Safe has run 70 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xbd3b77d04b361ce05c328abb445cd02244525010"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xbd3b77d04b361ce05c328abb445cd02244525010"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x23878914efe38d27c4d67ab83ed1b93a74d4086a"
  fn: "balanceOf(address)(uint256)"
  args: ["0xbd3b77d04b361ce05c328abb445cd02244525010"]
  is: 3285849375737
  says: "the Safe holds 3,285,849 aEthUSDT"
  for: [what, evidence-3]
- id: taken
  call: "0xbd3b77d04b361ce05c328abb445cd02244525010"
  data: "0x6a76120200000000000000000000000023878914efe38d27c4d67ab83ed1b93a74d4086a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000002fd0be283f90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001041002a7cdd3c99a6c8f44ee03c3e0db4a4f8823c0ce07fe807a91abf9ece1ae5813018fb2a0d3cf9574a738497588ed485498876adbc48af0fb8afd889771af921bae427485c70e92a68105fb4fd309f669c93a487be6b92ec1a2046da91358ddd859257b82afd9252d7fff2575126ab269c7368157a292a7ef04784a64ad51b0691c4adde12e234a6e2e546db172639feda8b0b6eb9c616c3df998558b90b7be7fcd2e6ab1c4db60cdb35640e791768e76c544a737857f5693dda4c5a5282256ee461b592461a8cc0eead037156ef84aedf5b84ac3f9c776f2f70c3a5bfaf87a5c7e321f7be931dd7dfac869a52d143792c172d63d1dc46d77ea127eadbb70ff6da2721b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xbd3b77d04b361ce05c328abb445cd02244525010":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with four test keys set as owners, their signatures send all of the aEthUSDT to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xbd3b77d04b361ce05c328abb445cd02244525010"
  data: "0x6a76120200000000000000000000000023878914efe38d27c4d67ab83ed1b93a74d4086a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000002fd0be283f90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001041002a7cdd3c99a6c8f44ee03c3e0db4a4f8823c0ce07fe807a91abf9ece1ae5813018fb2a0d3cf9574a738497588ed485498876adbc48af0fb8afd889771af921bae427485c70e92a68105fb4fd309f669c93a487be6b92ec1a2046da91358ddd859257b82afd9252d7fff2575126ab269c7368157a292a7ef04784a64ad51b0691c4adde12e234a6e2e546db172639feda8b0b6eb9c616c3df998558b90b7be7fcd2e6ab1c4db60cdb35640e791768e76c544a737857f5693dda4c5a5282256ee461b592461a8cc0eead037156ef84aedf5b84ac3f9c776f2f70c3a5bfaf87a5c7e321f7be931dd7dfac869a52d143792c172d63d1dc46d77ea127eadbb70ff6da2721b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xbd3b77d04b361ce05c328abb445cd02244525010"
  data: "0x6a76120200000000000000000000000023878914efe38d27c4d67ab83ed1b93a74d4086a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000002fd0be283f90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001041002a7cdd3c99a6c8f44ee03c3e0db4a4f8823c0ce07fe807a91abf9ece1ae5813018fb2a0d3cf9574a738497588ed485498876adbc48af0fb8afd889771af921bae427485c70e92a68105fb4fd309f669c93a487be6b92ec1a2046da91358ddd859257b82afd9252d7fff2575126ab269c7368157a292a7ef04784a64ad51b0691c4adde12e234a6e2e546db172639feda8b0b6eb9c616c3df998558b90b7be7fcd2e6ab1c4db60cdb35640e791768e76c544a737857f5693dda4c5a5282256ee461b592461a8cc0eead037156ef84aedf5b84ac3f9c776f2f70c3a5bfaf87a5c7e321f7be931dd7dfac869a52d143792c172d63d1dc46d77ea127eadbb70ff6da2721b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xbd3b77d04b361ce05c328abb445cd02244525010":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xbd3b77d04b361ce05c328abb445cd02244525010"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000fec298d664d5cce7cf686e9f650e3d374605c3b8000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xbd3b77d04b361ce05c328abb445cd02244525010"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xbd3b77d04b361ce05c328abb445cd02244525010"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000fec298d664d5cce7cf686e9f650e3d374605c3b8000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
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

This Safe runs any transaction that four of its seven owners sign. All seven owners are ECDSA keys. A quantum attacker who derives four of them can take all it holds, above all 3,285,849 aEthUSDT.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xbd3b77d04b361ce05c328abb445cd02244525010#readProxyContract) needs four of its seven owners; one of them carries an EIP-7702 delegation.
- In a simulation, four test keys in the owners' places make the Safe send all its [aEthUSDT](https://etherscan.io/address/0x23878914efe38d27c4d67ab83ed1b93a74d4086a?a=0xbd3b77d04b361ce05c328abb445cd02244525010) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 4 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xbd3b77d04b361ce05c328abb445cd02244525010: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 0.02 ETH + 1 priced token = $3,605,320, of it $3,605,290 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- `value.usd` counts ETH, the tokens our tool prices and the deposits in Aave, Spark and large vaults, net of debt.
- The simulation writes test keys into the owner list and changes nothing else.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
