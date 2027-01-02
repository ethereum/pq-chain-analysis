---
id: gnosissafe-20a426d3-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-5 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can disable the module and change signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x20a426d335a04c913f1bc2b0296305327a567690"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x20a426d335a04c913f1bc2b0296305327a567690#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1583001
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
  call: "0x20a426d335a04c913f1bc2b0296305327a567690"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x20a426d335a04c913f1bc2b0296305327a567690"
  fn: "getOwners()(address[])"
  is: ["0xbe83ce55ee335b0942237b58abcb69ca80f9bd98", "0xfdfc45d3ff28670c140be2e1c42eb00a7eac0667", "0x9f7dfab2222a473284205cddf08a677726d786a0", "0x958470a2ade72b7a01a2e160f3286767b9623ad7", "0x796c3f536c6bf5cb7661c9a0570da0e1ecd303dd"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xbe83ce55ee335b0942237b58abcb69ca80f9bd98"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xfdfc45d3ff28670c140be2e1c42eb00a7eac0667"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x9f7dfab2222a473284205cddf08a677726d786a0"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x958470a2ade72b7a01a2e160f3286767b9623ad7"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x796c3f536c6bf5cb7661c9a0570da0e1ecd303dd"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x20a426d335a04c913f1bc2b0296305327a567690"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x20a426d335a04c913f1bc2b0296305327a567690"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x20a426d335a04c913f1bc2b0296305327a567690"
  fn: "nonce()(uint256)"
  is: 981
  says: "the Safe has run 981 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0x20a426d335a04c913f1bc2b0296305327a567690"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled: the Allowance Module"
  for: [what, action, notes]
- id: allow-delegates
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getDelegates(address,uint48,uint8)(address[],uint48)"
  args: ["0x20a426d335a04c913f1bc2b0296305327a567690", 0, 50]
  is: [["0x803ec19d84db319b4c973f9d799db33eaf32ba1f"], 0]
  says: "one account may send from it"
  for: [what, action, notes]
- id: allow-delegate-1
  call: "0x803ec19d84db319b4c973f9d799db33eaf32ba1f"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "0x803ec19d is a Safe that acts on one owner approval"
  for: [what, action, notes]
- id: allow-delegate-1-owners
  call: "0x803ec19d84db319b4c973f9d799db33eaf32ba1f"
  fn: "getOwners()(address[])"
  is: ["0x958470a2ade72b7a01a2e160f3286767b9623ad7", "0x02a6d5161f2791f3b250c382656ce9210d271c8f", "0xb0bb5366da9dc43506eac446d826c54771fdee69", "0x9734bd6db14601cf9e3e8a6c74ad1f75407e5266", "0xcd1fec764dc948d8dbb7e7c99c6dc3b118b43319"]
  says: "the five owners of that Safe"
  for: [what, notes]
- id: allow-1-eth
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x20a426d335a04c913f1bc2b0296305327a567690", "0x803ec19d84db319b4c973f9d799db33eaf32ba1f", "0x0000000000000000000000000000000000000000"]
  is: [100000000000000000000, 0, 1440, 29975804, 1]
  says: "0x803ec19d may send 100 ETH a day"
  for: [what, action, notes]
- id: allow-1-usdc
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x20a426d335a04c913f1bc2b0296305327a567690", "0x803ec19d84db319b4c973f9d799db33eaf32ba1f", "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"]
  is: [50000000000, 0, 1440, 29975544, 1]
  says: "0x803ec19d may send 50,000 USDC a day"
  for: [what, action, notes]
- id: allow-1-usdt
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x20a426d335a04c913f1bc2b0296305327a567690", "0x803ec19d84db319b4c973f9d799db33eaf32ba1f", "0xdac17f958d2ee523a2206206994597c13d831ec7"]
  is: [50000000000, 0, 1440, 29976096, 1]
  says: "0x803ec19d may send 50,000 USDT a day"
  for: [what, action, notes]
- id: allow-1-
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x20a426d335a04c913f1bc2b0296305327a567690", "0x803ec19d84db319b4c973f9d799db33eaf32ba1f", "0x56ebdae96d179549f279ea0cfea3b3432b8cd2bc"]
  is: [25000000000000000000000, 0, 1440, 29975880, 1]
  says: "0x803ec19d may send 25,000  a day"
  for: [what, action, notes]
- id: allow-ecdsa
  source: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  file: AlowanceModule.sol
  line: 270
  has: "owner = ecrecover(keccak256(transferHashData), v, r, s);"
  says: "a delegate's signature is recovered with ECDSA"
  for: [what, notes]
- id: module-off
  call: "0x20a426d335a04c913f1bc2b0296305327a567690"
  data: "0xe009cfde0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000cfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  from: "0x20a426d335a04c913f1bc2b0296305327a567690"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0x20a426d335a04c913f1bc2b0296305327a567690"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x20a426d335a04c913f1bc2b0296305327a567690"]
  is: 946783582762060219496
  says: "the Safe holds 947 ETH"
  for: [what, evidence-3]
- id: taken
  call: "0x20a426d335a04c913f1bc2b0296305327a567690"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000335342fc3f6840046800000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c371c502fd92310d2bca0adde2e8eee744fab59830eb7e9adea1f872416f6db6163cd20ed894dc89abc85db83a53e322b63e9c1bd1499fe03bd704795ed8ff98d71ce9a4c3b7fbeb2b196ba2bf7d366a55fe44a3fdce3c4c4e6bd599f24834033f2c232545dafa5dec841dc5653cfb0a930f99e44b55f291306b9802ca9890b7317d1b4c446d8bf11f78c2562a139e4b0b8e31904871a44cd47fade9129ad08257ddc6103321b9879d24e1ce389eb6b3cde554a25123f27cc63c3cd1f45e469b352c6d1c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x20a426d335a04c913f1bc2b0296305327a567690":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the ETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x20a426d335a04c913f1bc2b0296305327a567690"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000335342fc3f6840046800000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c371c502fd92310d2bca0adde2e8eee744fab59830eb7e9adea1f872416f6db6163cd20ed894dc89abc85db83a53e322b63e9c1bd1499fe03bd704795ed8ff98d71ce9a4c3b7fbeb2b196ba2bf7d366a55fe44a3fdce3c4c4e6bd599f24834033f2c232545dafa5dec841dc5653cfb0a930f99e44b55f291306b9802ca9890b7317d1b4c446d8bf11f78c2562a139e4b0b8e31904871a44cd47fade9129ad08257ddc6103321b9879d24e1ce389eb6b3cde554a25123f27cc63c3cd1f45e469b352c6d1c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x20a426d335a04c913f1bc2b0296305327a567690"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000335342fc3f6840046800000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c371c502fd92310d2bca0adde2e8eee744fab59830eb7e9adea1f872416f6db6163cd20ed894dc89abc85db83a53e322b63e9c1bd1499fe03bd704795ed8ff98d71ce9a4c3b7fbeb2b196ba2bf7d366a55fe44a3fdce3c4c4e6bd599f24834033f2c232545dafa5dec841dc5653cfb0a930f99e44b55f291306b9802ca9890b7317d1b4c446d8bf11f78c2562a139e4b0b8e31904871a44cd47fade9129ad08257ddc6103321b9879d24e1ce389eb6b3cde554a25123f27cc63c3cd1f45e469b352c6d1c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x20a426d335a04c913f1bc2b0296305327a567690":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x20a426d335a04c913f1bc2b0296305327a567690"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000be83ce55ee335b0942237b58abcb69ca80f9bd98000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x20a426d335a04c913f1bc2b0296305327a567690"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x20a426d335a04c913f1bc2b0296305327a567690"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000be83ce55ee335b0942237b58abcb69ca80f9bd98000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0x4d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e8"
  fn: "balanceOf(address)(uint256)"
  args: ["0x20a426d335a04c913f1bc2b0296305327a567690"]
  is: 130007429380231391042
  says: "and 130 aEthWETH"
  for: [what, notes]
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

This Safe obeys three of its five owners, all ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 947 ETH and 130 aEthWETH. Another Safe (1 of 5) can also send set sums alone, through its Allowance Module.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x20a426d335a04c913f1bc2b0296305327a567690#readProxyContract) needs three of its five owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [ETH](https://etherscan.io/address/0x20a426d335a04c913f1bc2b0296305327a567690) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- Sourcify for 0x20a426d335a04c913f1bc2b0296305327a567690: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,740,000: 946.78 ETH + 6 priced tokens = $1,583,001, of it $100,655 on deposit, net of debt
- Allowance Module: 0x803ec19d (a Safe) may send 100 ETH a day; 0x803ec19d (a Safe) may send 50,000 USDC a day; 0x803ec19d (a Safe) may send 50,000 USDT a day; 0x803ec19d (a Safe) may send 25,000  a day.
- The module is a separate key set: changing this Safe's owners does not close it. No guard is set.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: ETH $1.5M, aEthWETH $199k, WBTC $14k, USDC $6k, USDT $5k, FUEL $3k; $1.7M in all. It owes $99k (aave3 debt). `value.usd` counts only ETH and the tokens our tool prices, so it leaves out the WETH at Aave and the debt there.
- The simulation writes test keys into the owner list and changes nothing else.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the list of Safes of $1M to $2M without a card.
