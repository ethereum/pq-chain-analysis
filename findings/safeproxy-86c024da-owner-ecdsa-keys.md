---
id: safeproxy-86c024da-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-3 Safe"
status: confirmed
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x86c024da9d79593e666ec685437315c35bd5cdc8"
  name: "SafeProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x86c024da9d79593e666ec685437315c35bd5cdc8#code
  proxy_of: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 2078797
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace each ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes32,bytes)."
evidence_level: executed
checks:
- id: exec
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 147
  has: checkSignatures(msg.sender, txHash, signatures);
  says: execTransaction checks the owners' signatures over the transaction hash
  for: [what, justification]
- id: exec-call
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 180
  has: success = execute(to, value, data, operation,
  says: then it executes whatever call or delegatecall the owners signed
  for: [what, justification]
- id: ecdsa
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 336
  has: currentOwner = ecrecover(dataHash, uint8(v), r, s);
  says: an owner's signature is recovered with ECDSA
  for: [what, evidence-1, justification]
- id: ethsign
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 332
  has: currentOwner = ecrecover(keccak256(abi.encodePacked(
  says: an eth_sign signature is recovered with ECDSA too
  for: [evidence-1, notes]
- id: isowner
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 338
  has: owners[currentOwner] == address(0)
  says: each recovered or named address must be an owner
  for: [what, evidence-1, justification]
- id: approve
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 328
  has: if (executor != currentOwner && approvedHashes[currentOwner][dataHash] == 0)
  says: an owner also counts if it sends the transaction or approved the hash on-chain
  for: [notes]
- id: erc1271
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 270
  has: ISignatureValidator(owner).isValidSignature(dataHash, contractSignature) != EIP1271_MAGIC_VALUE
  says: a contract owner is asked through isValidSignature(bytes32,bytes) with the full signature
  for: [action, justification, notes]
- id: magic
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 7
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x1626ba7e;
  says: the answer it wants is the final ERC-1271 magic value
  for: [action, notes]
- id: magic-code
  bytecode: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  has: 631626ba7e
  says: the singleton's code holds the final ERC-1271 selector
  for: [action, notes]
- id: legacy-absent
  bytecode: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  has: 20c13b0b
  absent: true
  says: the singleton's code does not hold the legacy isValidSignature(bytes,bytes) value
  for: [action, notes]
- id: swap
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/base/OwnerManager.sol
  lines:
  - 90
  - 102
  has: owners[newOwner] = owners[oldOwner]; owners[prevOwner] = newOwner; owners[oldOwner] = address(0);
  says: swapOwner puts a new owner in place of an old one
  for: [action, justification]
- id: swap-auth
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/base/OwnerManager.sol
  line: 90
  has: function swapOwner(address prevOwner, address oldOwner, address newOwner) public override authorized
  says: swapOwner is authorized only
  for: [action]
- id: self
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/common/SelfAuthorized.sol
  line: 12
  has: if (msg.sender != address(this)) revertWithError("GS031");
  says: authorized functions run only when the Safe calls itself, that is through an owner-approved transaction
  for: [action, justification]
- id: threshold
  call: "0x86c024da9d79593e666ec685437315c35bd5cdc8"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x86c024da9d79593e666ec685437315c35bd5cdc8"
  fn: "getOwners()(address[])"
  is: ["0x25ba6894d2ec3853424ecc86ae71ad293b3147d0", "0xe506d54d0f3e720619a97c4fdf801221e694d52e", "0x93b54d9f48075df3e268d1d561119cc895d9ded9"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x25ba6894d2ec3853424ecc86ae71ad293b3147d0"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xe506d54d0f3e720619a97c4fdf801221e694d52e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x93b54d9f48075df3e268d1d561119cc895d9ded9"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x86c024da9d79593e666ec685437315c35bd5cdc8"
  fn: "VERSION()(string)"
  is: "1.5.0"
  says: "the Safe runs version 1.5.0"
  for: [notes]
- id: singleton
  storage: "0x86c024da9d79593e666ec685437315c35bd5cdc8"
  slot: "0x0"
  is: "0x000000000000000000000000ff51a5898e281db6dfc7855790607438df2ca44b"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x86c024da9d79593e666ec685437315c35bd5cdc8"
  fn: "nonce()(uint256)"
  is: 2
  says: "the Safe has run 2 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x86c024da9d79593e666ec685437315c35bd5cdc8"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x86c024da9d79593e666ec685437315c35bd5cdc8"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x86c024da9d79593e666ec685437315c35bd5cdc8"]
  is: 2079335822313
  says: "the Safe holds 2,079,336 USDC"
  for: [what, evidence-3]
- id: taken
  call: "0x86c024da9d79593e666ec685437315c35bd5cdc8"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000001e42212b3e90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000826071379ba5c6c426d2343ce8558e354087a5479fcde619d0602854a266ede8673179c5b418e7508138a1d019a475ff2632d3599bc0687eb4febba63ed51da1d91bf70716a2da41f844eca2db146322cc80ac5415a88527b40172c86784f2f1722a72b2fcd5fbf28d7c68f4babce48d40d810bb3c190a1e880f4da0a236cec60c661b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x86c024da9d79593e666ec685437315c35bd5cdc8":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the USDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x86c024da9d79593e666ec685437315c35bd5cdc8"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000001e42212b3e90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000826071379ba5c6c426d2343ce8558e354087a5479fcde619d0602854a266ede8673179c5b418e7508138a1d019a475ff2632d3599bc0687eb4febba63ed51da1d91bf70716a2da41f844eca2db146322cc80ac5415a88527b40172c86784f2f1722a72b2fcd5fbf28d7c68f4babce48d40d810bb3c190a1e880f4da0a236cec60c661b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x86c024da9d79593e666ec685437315c35bd5cdc8"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000001e42212b3e90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000826071379ba5c6c426d2343ce8558e354087a5479fcde619d0602854a266ede8673179c5b418e7508138a1d019a475ff2632d3599bc0687eb4febba63ed51da1d91bf70716a2da41f844eca2db146322cc80ac5415a88527b40172c86784f2f1722a72b2fcd5fbf28d7c68f4babce48d40d810bb3c190a1e880f4da0a236cec60c661b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x86c024da9d79593e666ec685437315c35bd5cdc8":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x86c024da9d79593e666ec685437315c35bd5cdc8"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000025ba6894d2ec3853424ecc86ae71ad293b3147d0000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x86c024da9d79593e666ec685437315c35bd5cdc8"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x86c024da9d79593e666ec685437315c35bd5cdc8"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000025ba6894d2ec3853424ecc86ae71ad293b3147d0000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/036c5b53486671f72f3f26f3d39234f403a451bc/safe-cards/whose/group-46d3-5.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [whose, notes]
- id: mint
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xab8530f87dc9b59234c4623bf917212bb2536d647574c8e7e5da92c2ede0c9f8"
  topics: ["0x000000000000000000000000fd78ee919681417d192449715b2594ab58f5d002", "0x00000000000000000000000025ba6894d2ec3853424ecc86ae71ad293b3147d0"]
  from: 26376689
  to: 26376689
  min: 1
  has: "000000000000000000000000000000000000000000000000000003b5ceb32949"
  says: "the owner 0x25ba6894's USDC was minted to it by 0xfd78ee91, Circle's CCTP TokenMinterV2 (a bridge), 4,079,391.81 USDC"
  for: [whose, notes]
- id: src-tm2
  source: "0xfd78ee919681417d192449715b2594ab58f5d002"
  file: src/v2/TokenMinterV2.sol
  line: 32
  has: "contract TokenMinterV2 is ITokenMinterV2, TokenMinter"
  says: "the minter 0xfd78ee91 is Circle's CCTP TokenMinterV2, a bridge contract"
  for: [whose, notes]
- id: cctp-msg
  logs: "0x81d40f21f12a8f0e3252bccb954d722d4c464b64"
  topic: "0xff48c13eda96b1cceacc6b9edeedc9e9db9d6226afbc30146b720c19d3addb1c"
  from: 26376689
  to: 26376689
  min: 1
  has: "00000000000000000000000025ba6894d2ec3853424ecc86ae71ad293b3147d0000000000000000000000000000000000000000000000000000003b5ceb329490000000000000000000000001231deb6f5749ef6ce6943a275a1d3e7486f4eae"
  says: "the mint repeats a CCTP message from Arbitrum (domain 3) whose message sender is 0x1231deb6, LI.FI's diamond, with mint recipient 0x25ba6894"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2d257-bc8e-7488-9f6a-606c4a491085, DeepSeek"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the Safe needs two of three plain ECDSA owners, ecrecover only checks membership, no module or guard is set, swapOwner lets the owners put a contract signer in place, and the simulation sends the USDC with test keys and is refused with the real owners; whose is operator: the owner paid in $2.1M and no other account left money here, its USDC was minted over CCTP by TokenMinterV2 and the Arbitrum burn was the owner's own act, with nothing passed through in the week before (five Hyperliquid Deposit Bridge 2 withdrawals to the owner's own Hyperliquid account and 11 USDC from 1inch)."
  claims: "552aef4e76c315fa28eb803502a9ae6cd85ef8da72b0dae6f48e2eac3f58ac7f"
related: []
---

## What happens

This Safe runs any transaction that two of its three owners sign. All three owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 2,079,336 USDC.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xff51a5898e281db6dfc7855790607438df2ca44b#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x86c024da9d79593e666ec685437315c35bd5cdc8#readProxyContract) needs two of its three owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [USDC](https://etherscan.io/address/0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48?a=0x86c024da9d79593e666ec685437315c35bd5cdc8) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes32,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- Sourcify for 0x86c024da9d79593e666ec685437315c35bd5cdc8: verified, name SafeProxy
- value at block 26,740,000: 0.00 ETH + 1 priced token = $2,078,797
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: USDC $2.1M; $2.1M in all. `value.usd` counts only ETH and the tokens our tool prices.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: the owners' own. Read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid): the owner 0x25ba6894 paid in $2.1M, the owners took out nothing, no owner was ever removed, and no other account left money here. Its USDC was minted to it over Circle's CCTP (TokenMinterV2 0xfd78ee91, check mint; message in check cctp-msg), a bridge mint and not a purchase. The burn on Arbitrum (domain 3, Arbitrum block 522,643,008, transaction 0x7e88b1c79b3038cd47552f2e75f748ef907cf6375133c6264b73e29f4713d039) was sent by the owner's own address 0x25ba6894 through LI.FI's diamond 0x1231deb6, the owner's own act. In the week before that burn, what reached 0x25ba6894 on Arbitrum came from Hyperliquid's Deposit Bridge 2 (0x2df1c51e09aecf9cacb7bc98cb1742757f163df7) in five withdrawals requested for the owner's own Hyperliquid account 0x25ba6894 (RequestedWithdrawal user 0x25ba6894, Arbitrum blocks 522,087,219 to 522,266,221, 4,079,391.81 USDC in all) and 11 USDC from 1inch; nothing passed through from another account. So the money is the owners' own.

### History

- 2027-01-01: filed for #6610, from the list of 243 Safes of $2M to $5M without a card.
