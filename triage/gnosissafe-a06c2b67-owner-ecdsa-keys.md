---
id: gnosissafe-a06c2b67-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-3 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can disable the module and change signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xa06c2b67e7435ce25a5969e49983ec3304d8e787"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa06c2b67e7435ce25a5969e49983ec3304d8e787#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1152583
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Disable the allowance module, or give it post-quantum delegates; then swap each owner for a post-quantum signer contract."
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
  call: "0xa06c2b67e7435ce25a5969e49983ec3304d8e787"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xa06c2b67e7435ce25a5969e49983ec3304d8e787"
  fn: "getOwners()(address[])"
  is: ["0xd8da6bf26964af9d7eed9e03e53415d37aa96045", "0x3eeb37fff4a3a5ed2c021842435260bf44479bfa", "0x220866b1a2219f40e72f5c628b65d54268ca3a9d"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xd8da6bf26964af9d7eed9e03e53415d37aa96045"
  is: delegation
  says: "this owner has an EIP-7702 delegation; its ECDSA key still signs here"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x3eeb37fff4a3a5ed2c021842435260bf44479bfa"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x220866b1a2219f40e72f5c628b65d54268ca3a9d"
  is: contract
  says: "this owner is itself a Safe"
  for: [what, evidence-2, justification, notes]
- id: owner-3-need
  call: "0x220866b1a2219f40e72f5c628b65d54268ca3a9d"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "the signatures that Safe needs"
  for: [action, notes]
- id: version
  call: "0xa06c2b67e7435ce25a5969e49983ec3304d8e787"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0xa06c2b67e7435ce25a5969e49983ec3304d8e787"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xa06c2b67e7435ce25a5969e49983ec3304d8e787"
  fn: "nonce()(uint256)"
  is: 155
  says: "the Safe has run 155 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0xa06c2b67e7435ce25a5969e49983ec3304d8e787"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled: the Allowance Module"
  for: [what, action, notes]
- id: allow-delegates
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getDelegates(address,uint48,uint8)(address[],uint48)"
  args: ["0xa06c2b67e7435ce25a5969e49983ec3304d8e787", 0, 50]
  is: [["0x3eeb37fff4a3a5ed2c021842435260bf44479bfa"], 0]
  says: "one account may send from it"
  for: [what, action, notes]
- id: allow-delegate-1
  code: "0x3eeb37fff4a3a5ed2c021842435260bf44479bfa"
  is: empty
  says: "0x3eeb37ff has no code: a plain key"
  for: [what, action, notes]
- id: allow-1-usdc
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0xa06c2b67e7435ce25a5969e49983ec3304d8e787", "0x3eeb37fff4a3a5ed2c021842435260bf44479bfa", "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"]
  is: [50000000000, 0, 1440, 29976051, 25]
  says: "0x3eeb37ff may send 50,000 USDC a day"
  for: [what, action, notes]
- id: allow-ecdsa
  source: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  file: AlowanceModule.sol
  line: 270
  has: "owner = ecrecover(keccak256(transferHashData), v, r, s);"
  says: "a delegate's signature is recovered with ECDSA"
  for: [what, notes]
- id: module-off
  call: "0xa06c2b67e7435ce25a5969e49983ec3304d8e787"
  data: "0xe009cfde0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000cfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  from: "0xa06c2b67e7435ce25a5969e49983ec3304d8e787"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0xa06c2b67e7435ce25a5969e49983ec3304d8e787"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xa06c2b67e7435ce25a5969e49983ec3304d8e787"]
  is: 1114506016663
  says: "the Safe holds 1,114,506 USDC"
  for: [what, evidence-3]
- id: taken
  call: "0xa06c2b67e7435ce25a5969e49983ec3304d8e787"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000001037dbc37970000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000823ea5eac62a5be76c3e8c872d07541f2c857b83ae115ddc801f8c9c5d9db663ca70e55bc44922ea8abf8c676a015c00bcbf216f9a2b24358c85e5a14b236f89531c11deeef85a4f5f043c54436ca5c4590eaa058a4182c8c5211e4afa9953525ba403ec5f5ef51ff992d3756b7d2c3044e124792b6f0f03289d5fb68874d5c79cf01b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xa06c2b67e7435ce25a5969e49983ec3304d8e787":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the USDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xa06c2b67e7435ce25a5969e49983ec3304d8e787"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000001037dbc37970000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000823ea5eac62a5be76c3e8c872d07541f2c857b83ae115ddc801f8c9c5d9db663ca70e55bc44922ea8abf8c676a015c00bcbf216f9a2b24358c85e5a14b236f89531c11deeef85a4f5f043c54436ca5c4590eaa058a4182c8c5211e4afa9953525ba403ec5f5ef51ff992d3756b7d2c3044e124792b6f0f03289d5fb68874d5c79cf01b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xa06c2b67e7435ce25a5969e49983ec3304d8e787"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000001037dbc37970000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000823ea5eac62a5be76c3e8c872d07541f2c857b83ae115ddc801f8c9c5d9db663ca70e55bc44922ea8abf8c676a015c00bcbf216f9a2b24358c85e5a14b236f89531c11deeef85a4f5f043c54436ca5c4590eaa058a4182c8c5211e4afa9953525ba403ec5f5ef51ff992d3756b7d2c3044e124792b6f0f03289d5fb68874d5c79cf01b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xa06c2b67e7435ce25a5969e49983ec3304d8e787":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xa06c2b67e7435ce25a5969e49983ec3304d8e787"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d8da6bf26964af9d7eed9e03e53415d37aa96045000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xa06c2b67e7435ce25a5969e49983ec3304d8e787"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xa06c2b67e7435ce25a5969e49983ec3304d8e787"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d8da6bf26964af9d7eed9e03e53415d37aa96045000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: shared-1
  call: "0xfeb016d0d14ac0fa6d69199608b0776d007203b2"
  fn: "getOwners()(address[])"
  is: ["0x38198e5b5bc3134e4137ce4f1459684e3d37da67", "0xd8da6bf26964af9d7eed9e03e53415d37aa96045", "0x220866b1a2219f40e72f5c628b65d54268ca3a9d", "0x399f01169cf5002bc98bff2e8b5d525424271a74"]
  says: "Safe 0xfeb016d0 has 2 of the same owners"
  for: [what, notes]
- id: shared-1-need
  call: "0xfeb016d0d14ac0fa6d69199608b0776d007203b2"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "and needs 2 of them"
  for: [what, notes]
- id: shared-1-holds
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xfeb016d0d14ac0fa6d69199608b0776d007203b2"]
  is: 54234175649
  says: "what 0xfeb016d0 holds in USDC, the group's largest holding"
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: [safe-feb016d0-owner-ecdsa-keys]
---

## What happens

This Safe obeys two of its three owners; two are ECDSA keys. Whoever derives two of them takes all it holds, above all 1,114,506 USDC. An owner can also send 50,000 USDC a day alone, through its Allowance Module. Two of the same keys also open one more Safe; the two hold about $1 million.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xa06c2b67e7435ce25a5969e49983ec3304d8e787#readProxyContract) needs two of its three owners; two are keys and one is itself a Safe.
- In a simulation, two test keys in the owners' places make the Safe send all its [USDC](https://etherscan.io/address/0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48?a=0xa06c2b67e7435ce25a5969e49983ec3304d8e787) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- Sourcify for 0xa06c2b67e7435ce25a5969e49983ec3304d8e787: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,740,000: 22.38 ETH + 2 priced tokens = $1,152,583
- An owner that is itself a Safe is not needed for the attack: the plain keys are enough. Its own owners have to swap their keys too, or the owners replace it.
- Allowance Module: 0x3eeb37ff (a key) may send 50,000 USDC a day.
- The module is a separate key set: changing this Safe's owners does not close it. No guard is set.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: USDC $1.1M, ETH $34k, WETH $4k; $1.2M in all. `value.usd` counts only ETH and the tokens our tool prices.
- Shared keys: one forgery reaches these Safes too, with their holdings by our price list at the block: 0xfeb016d0 $56k. With this one's $1.2M, $1.2M in all.
- The simulation writes test keys into the owner list and changes nothing else.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the list of Safes of $1M to $2M without a card.
