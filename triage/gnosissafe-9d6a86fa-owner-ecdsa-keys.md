---
id: gnosissafe-9d6a86fa-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-8 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x9d6a86facdcf24859a38e6b9a2ef87610a4fc157"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9d6a86facdcf24859a38e6b9a2ef87610a4fc157#code
  proxy_of: "0x34cfac646f301356faa8b21e94227e3583fe3f5f"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 10336825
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
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  lines:
  - 797
  - 800
  has: checkSignatures(txHash, txHashData, signatures, true);
  says: execTransaction checks the owners' signatures before executing the call
  for: [what, justification]
- id: ecdsa
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  line: 911
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: an owner's approval is recovered with ECDSA
  for: [what, evidence-1, justification]
- id: ecdsa-prefixed
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  line: 908
  has: currentOwner = ecrecover(keccak256(abi.encodePacked(
  says: an eth_sign approval is also recovered with ECDSA
  for: [evidence-1, notes]
- id: owner-match
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  lines:
  - 913
  - 916
  has: currentOwner > lastOwner && owners[currentOwner] != address(0)
  says: each recovered address must be a distinct owner
  for: [what, evidence-1, justification]
- id: legacy-magic
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  line: 583
  has: EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: a contract owner must answer the legacy ERC-1271 magic value 0x20c13b0b
  for: [action, notes]
- id: legacy-bytes
  bytecode: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  has: 20c13b0b
  says: the singleton's code holds the legacy isValidSignature(bytes,bytes) selector and magic value
  for: [action, notes]
- id: no-final
  selector: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the singleton's code never uses the final ERC-1271 selector 0x1626ba7e
  for: [action, notes]
- id: approve
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  lines:
  - 950
  - 954
  has: approvedHashes[msg.sender][hashToApprove] = 1;
  says: an owner can approve a transaction hash by calling approveHash from its own account
  for: [notes]
- id: erc1271
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  line: 895
  has: ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE
  says: a contract owner's approval is asked through ERC-1271
  for: [action, justification, notes]
- id: swap
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  lines:
  - 392
  - 408
  has: owners[prevOwner] = newOwner;
  says: swapOwner replaces an owner with a new address
  for: [action, justification]
- id: self-only
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  lines:
  - 392
  - 394
  has: authorized
  says: swapOwner carries the authorized modifier
  for: [action, justification]
- id: authorized
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  line: 7
  has: require(msg.sender == address(this)
  says: the authorized modifier admits only the Safe itself, so a transaction the owners approve
  for: [action, justification]
- id: threshold
  call: "0x9d6a86facdcf24859a38e6b9a2ef87610a4fc157"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x9d6a86facdcf24859a38e6b9a2ef87610a4fc157"
  fn: "getOwners()(address[])"
  is: ["0xda5fe82fd0e212a1f889bd02bda3705e8147a64b", "0x29a2db9fcbb1a1aeb323b9109ef9431b2cfe5413", "0x7ab003a9c7cd3016e90a03a4a608975a6fac40b4", "0x31e16f375531f8d77e027ff935e1114ed62d797b", "0x7420879541250749544cf8180b664e617f3fd49f", "0x5a5a8c7e8448484cf3458d7f426876e79c529f41", "0xdb4f5e35e49a2cbf5431b18bb11cffb405bc98a3", "0x162a8e51e69d72a4ba462220ae9a2e94e44d753f"]
  says: "the eight owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xda5fe82fd0e212a1f889bd02bda3705e8147a64b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x29a2db9fcbb1a1aeb323b9109ef9431b2cfe5413"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x7ab003a9c7cd3016e90a03a4a608975a6fac40b4"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x31e16f375531f8d77e027ff935e1114ed62d797b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x7420879541250749544cf8180b664e617f3fd49f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x5a5a8c7e8448484cf3458d7f426876e79c529f41"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0xdb4f5e35e49a2cbf5431b18bb11cffb405bc98a3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-8
  code: "0x162a8e51e69d72a4ba462220ae9a2e94e44d753f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x9d6a86facdcf24859a38e6b9a2ef87610a4fc157"
  fn: "VERSION()(string)"
  is: "1.1.1"
  says: "the Safe runs version 1.1.1"
  for: [notes]
- id: singleton
  storage: "0x9d6a86facdcf24859a38e6b9a2ef87610a4fc157"
  slot: "0x0"
  is: "0x00000000000000000000000034cfac646f301356faa8b21e94227e3583fe3f5f"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x9d6a86facdcf24859a38e6b9a2ef87610a4fc157"
  fn: "nonce()(uint256)"
  is: 3103
  says: "the Safe has run 3,103 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x9d6a86facdcf24859a38e6b9a2ef87610a4fc157"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x9d6a86facdcf24859a38e6b9a2ef87610a4fc157"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x514910771af9ca656af840dff83e8264ecf986ca"
  fn: "balanceOf(address)(uint256)"
  args: ["0x9d6a86facdcf24859a38e6b9a2ef87610a4fc157"]
  is: 1400578093199146347967717
  says: "the Safe holds 1,400,578 LINK"
  for: [what, evidence-3]
- id: taken
  call: "0x9d6a86facdcf24859a38e6b9a2ef87610a4fc157"
  data: "0x6a761202000000000000000000000000514910771af9ca656af840dff83e8264ecf986ca0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000128957d95efdaa638b4e50000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3cdde05d807ecc6fffaf144a936e98a9880a80da00035b72fca9343ceb8bb9da05e6bedceb56862dd3f2005a6652eb619068c8fc0dab08428e7aaed09bb68ed8f1bf85f2376d8954a59f7952a3819ec9105b463c5a13dbdf14b3dd4dff30a0e3b82531d2e1021f3ef6ee23b3b6ae4e902e629e9363d54e25a50b57479799ae3a0ef1b90f0e0965859eba8f2dddfaec8aa4e95ae7645eca6d86ac5fbbeb0e514cde74f3abf11514bdaa0b534c5d09b8a470573a6fc2f53ec474d976cfed9ea0c9a1a5a1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x9d6a86facdcf24859a38e6b9a2ef87610a4fc157":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the LINK to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x9d6a86facdcf24859a38e6b9a2ef87610a4fc157"
  data: "0x6a761202000000000000000000000000514910771af9ca656af840dff83e8264ecf986ca0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000128957d95efdaa638b4e50000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3cdde05d807ecc6fffaf144a936e98a9880a80da00035b72fca9343ceb8bb9da05e6bedceb56862dd3f2005a6652eb619068c8fc0dab08428e7aaed09bb68ed8f1bf85f2376d8954a59f7952a3819ec9105b463c5a13dbdf14b3dd4dff30a0e3b82531d2e1021f3ef6ee23b3b6ae4e902e629e9363d54e25a50b57479799ae3a0ef1b90f0e0965859eba8f2dddfaec8aa4e95ae7645eca6d86ac5fbbeb0e514cde74f3abf11514bdaa0b534c5d09b8a470573a6fc2f53ec474d976cfed9ea0c9a1a5a1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x9d6a86facdcf24859a38e6b9a2ef87610a4fc157"
  data: "0x6a761202000000000000000000000000514910771af9ca656af840dff83e8264ecf986ca0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000128957d95efdaa638b4e50000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3cdde05d807ecc6fffaf144a936e98a9880a80da00035b72fca9343ceb8bb9da05e6bedceb56862dd3f2005a6652eb619068c8fc0dab08428e7aaed09bb68ed8f1bf85f2376d8954a59f7952a3819ec9105b463c5a13dbdf14b3dd4dff30a0e3b82531d2e1021f3ef6ee23b3b6ae4e902e629e9363d54e25a50b57479799ae3a0ef1b90f0e0965859eba8f2dddfaec8aa4e95ae7645eca6d86ac5fbbeb0e514cde74f3abf11514bdaa0b534c5d09b8a470573a6fc2f53ec474d976cfed9ea0c9a1a5a1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x9d6a86facdcf24859a38e6b9a2ef87610a4fc157":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x9d6a86facdcf24859a38e6b9a2ef87610a4fc157"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000da5fe82fd0e212a1f889bd02bda3705e8147a64b000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9d6a86facdcf24859a38e6b9a2ef87610a4fc157"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x9d6a86facdcf24859a38e6b9a2ef87610a4fc157"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000da5fe82fd0e212a1f889bd02bda3705e8147a64b000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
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
reviews: []
related: []
---

## What happens

This Safe runs any transaction that three of its eight owners sign. All eight owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 1,400,578 LINK.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x34cfac646f301356faa8b21e94227e3583fe3f5f#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x9d6a86facdcf24859a38e6b9a2ef87610a4fc157#readProxyContract) needs three of its eight owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [LINK](https://etherscan.io/address/0x514910771af9ca656af840dff83e8264ecf986ca?a=0x9d6a86facdcf24859a38e6b9a2ef87610a4fc157) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 170 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x34cfac646f301356faa8b21e94227e3583fe3f5f
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x9d6a86facdcf24859a38e6b9a2ef87610a4fc157: verified, name Proxy
- Sourcify for 0x34cfac646f301356faa8b21e94227e3583fe3f5f: verified, name GnosisSafe
- value at block 26,738,500: 0.01 ETH + 4 priced tokens = $10,336,825
- No module and no guard at the block, so no other key set moves the money.
- What it holds, by our price list: LINK worth $10,307,821, USDC worth $28,983, ETH worth $22.
- The simulation writes test keys into the owner list and changes nothing else.
- The run moves all the LINK; USDC and ETH stay.
- Whose money: read from Etherscan's full lists up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and the tokens of our price list. The owners' accounts paid in $5k and took out nothing. Other accounts left $301.5M, the largest 0x7a28b8cf with $191.4M. Money that reached an owner from another plain account in the week before it paid in counts as passing through. Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-31: filed for #6610, from the search of contracts by what they hold (#209).
