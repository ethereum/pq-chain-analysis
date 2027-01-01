---
id: gnosissafe-c5174bbf-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-5 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xc5174bbf649a92f9941e981af68aaa14dd814f85"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc5174bbf649a92f9941e981af68aaa14dd814f85#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 4428357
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
  call: "0xc5174bbf649a92f9941e981af68aaa14dd814f85"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xc5174bbf649a92f9941e981af68aaa14dd814f85"
  fn: "getOwners()(address[])"
  is: ["0xad064ddd0330990765cf39b663c7d10d3e19e82f", "0x62b990cda0b94037d9257a7626d0e48712d3bf45", "0xef90b28d3e575863816a0fb281f7aef9b33706bb", "0x96156ffc3e81a943ec4ef53f61d27fa991d3a4c7", "0xa628f0b29e0f0339b7d81f1dd197ba978e064b79"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xad064ddd0330990765cf39b663c7d10d3e19e82f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x62b990cda0b94037d9257a7626d0e48712d3bf45"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xef90b28d3e575863816a0fb281f7aef9b33706bb"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x96156ffc3e81a943ec4ef53f61d27fa991d3a4c7"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xa628f0b29e0f0339b7d81f1dd197ba978e064b79"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xc5174bbf649a92f9941e981af68aaa14dd814f85"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0xc5174bbf649a92f9941e981af68aaa14dd814f85"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xc5174bbf649a92f9941e981af68aaa14dd814f85"
  fn: "nonce()(uint256)"
  is: 93
  says: "the Safe has run 93 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xc5174bbf649a92f9941e981af68aaa14dd814f85"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xc5174bbf649a92f9941e981af68aaa14dd814f85"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xc5174bbf649a92f9941e981af68aaa14dd814f85"]
  is: 4429504209679
  says: "the Safe holds 4,429,504 USDC"
  for: [what, evidence-3]
- id: taken
  call: "0xc5174bbf649a92f9941e981af68aaa14dd814f85"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000004075306630f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c38d90208b95d2015cefc5dcb26bfa86d2dcd963f5082af0d07b87262d9f2d349157538a49dcdf88420fd340885696271200bd1f22051d5a5cfaaaaeb82ebb47941cfc74744c861811c4c36ecd094ecf12cb020843a4c8c9323b4519b89e117a7b767eeeb2142b063a1db02784be95007328900f0a618bd3fb192a6c591921e0cc9b1cdd73951221949556d3e9cb10c727843fd01905fdfcd6033cff3f333d115ac7c459b2d3e814442f575a501a1c37826792fe09f1ef9d216c47cd85f464344bb5301b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xc5174bbf649a92f9941e981af68aaa14dd814f85":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the USDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xc5174bbf649a92f9941e981af68aaa14dd814f85"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000004075306630f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c38d90208b95d2015cefc5dcb26bfa86d2dcd963f5082af0d07b87262d9f2d349157538a49dcdf88420fd340885696271200bd1f22051d5a5cfaaaaeb82ebb47941cfc74744c861811c4c36ecd094ecf12cb020843a4c8c9323b4519b89e117a7b767eeeb2142b063a1db02784be95007328900f0a618bd3fb192a6c591921e0cc9b1cdd73951221949556d3e9cb10c727843fd01905fdfcd6033cff3f333d115ac7c459b2d3e814442f575a501a1c37826792fe09f1ef9d216c47cd85f464344bb5301b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xc5174bbf649a92f9941e981af68aaa14dd814f85"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000004075306630f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c38d90208b95d2015cefc5dcb26bfa86d2dcd963f5082af0d07b87262d9f2d349157538a49dcdf88420fd340885696271200bd1f22051d5a5cfaaaaeb82ebb47941cfc74744c861811c4c36ecd094ecf12cb020843a4c8c9323b4519b89e117a7b767eeeb2142b063a1db02784be95007328900f0a618bd3fb192a6c591921e0cc9b1cdd73951221949556d3e9cb10c727843fd01905fdfcd6033cff3f333d115ac7c459b2d3e814442f575a501a1c37826792fe09f1ef9d216c47cd85f464344bb5301b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xc5174bbf649a92f9941e981af68aaa14dd814f85":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xc5174bbf649a92f9941e981af68aaa14dd814f85"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ad064ddd0330990765cf39b663c7d10d3e19e82f000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xc5174bbf649a92f9941e981af68aaa14dd814f85"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xc5174bbf649a92f9941e981af68aaa14dd814f85"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ad064ddd0330990765cf39b663c7d10d3e19e82f000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/4084df16e294b7cd96ec68dd60a979610843375a/safe-cards/whose/group-46d3-3.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
- id: receiver
  call: "0xe010ec500720be9ef3f82129e7ed2ee1fb7955f2"
  fn: "USDC_RECEIVER()(address)"
  is: "0xc5174bbf649a92f9941e981af68aaa14dd814f85"
  says: "Glow's token USDG sends the USDC of its buyers to this Safe"
  for: [notes]
- id: buy
  source: "0xe010ec500720be9ef3f82129e7ed2ee1fb7955f2"
  file: src/USDG.sol
  lines: [129, 133]
  has: "USDC.transferFrom(msg.sender, USDC_RECEIVER, amount);"
  says: "a buyer pays USDC and gets as much USDG"
  for: [notes]
- id: usdg-out
  call: "0xe010ec500720be9ef3f82129e7ed2ee1fb7955f2"
  fn: "totalSupply()(uint256)"
  is: 44145929359009
  says: "44,145,929 USDG are out"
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

This Safe runs any transaction that three of its five owners sign. All five owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 4,429,504 USDC.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xc5174bbf649a92f9941e981af68aaa14dd814f85#readProxyContract) needs three of its five owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [USDC](https://etherscan.io/address/0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48?a=0xc5174bbf649a92f9941e981af68aaa14dd814f85) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- Sourcify for 0xc5174bbf649a92f9941e981af68aaa14dd814f85: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,740,000: 0.00 ETH + 1 priced token = $4,428,357
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: USDC $4.4M; $4.4M in all. `value.usd` counts only ETH and the tokens our tool prices.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. 0x5e230fed paid in $10k, and gave an owner most of its ETH before that owner ran the Safe. Three former owners count as owners. $9k of the $10k that the owners' side paid in had reached the payer from other accounts in the week before, the most from 0x18a0ba01, so it doesn't count as the owners'. None of what it holds today is the owners' by three ways of counting. It came from other accounts, the most from 0x2ba338dc ($13.4M), 0x1802a0b2 ($3.4M), 0xcf9b03bd ($983k). Nothing shows whose that is.

### Questions

- Whose money is it? It is what buyers of Glow's token USDG paid, one USDC for each (receiver, buy). 44.1 million USDG are out and the Safe holds 4.4 million USDC (usdg-out). USDG's code has no function that pays USDC back, so the chain doesn't show that the buyers can still claim it. The rating does not depend on it.

### History

- 2027-01-01: filed for #6610, from the list of 243 Safes of $2M to $5M without a card.
