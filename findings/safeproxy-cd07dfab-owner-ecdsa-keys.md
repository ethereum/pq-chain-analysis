---
id: safeproxy-cd07dfab-owner-ecdsa-keys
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
  address: "0xcd07dfabbea1c651775cefd5593867916bc812fb"
  name: "SafeProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xcd07dfabbea1c651775cefd5593867916bc812fb#code
  proxy_of: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1038014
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
  call: "0xcd07dfabbea1c651775cefd5593867916bc812fb"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xcd07dfabbea1c651775cefd5593867916bc812fb"
  fn: "getOwners()(address[])"
  is: ["0x0ce6d7842f42e7d8f47b243e8a753b388e699119", "0x73efb3b70de5363ea310d0ee7b98adb12e037ac0", "0xe2023bafcb6e54763dc01aa9e6cb01d19fa7ff94"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x0ce6d7842f42e7d8f47b243e8a753b388e699119"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x73efb3b70de5363ea310d0ee7b98adb12e037ac0"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xe2023bafcb6e54763dc01aa9e6cb01d19fa7ff94"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xcd07dfabbea1c651775cefd5593867916bc812fb"
  fn: "VERSION()(string)"
  is: "1.5.0"
  says: "the Safe runs version 1.5.0"
  for: [notes]
- id: singleton
  storage: "0xcd07dfabbea1c651775cefd5593867916bc812fb"
  slot: "0x0"
  is: "0x000000000000000000000000ff51a5898e281db6dfc7855790607438df2ca44b"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xcd07dfabbea1c651775cefd5593867916bc812fb"
  fn: "nonce()(uint256)"
  is: 13
  says: "the Safe has run 13 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xcd07dfabbea1c651775cefd5593867916bc812fb"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xcd07dfabbea1c651775cefd5593867916bc812fb"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xb576765fb15505433af24fee2c0325895c559fb2"
  fn: "balanceOf(address)(uint256)"
  args: ["0xcd07dfabbea1c651775cefd5593867916bc812fb"]
  is: 510420318067919592320458
  says: "the Safe holds 510,420 senPYUSDmain"
  for: [what, evidence-3]
- id: aave4-supplied
  call: "0x94e7a5dcbe816e498b89ab752661904e2f56c485"
  fn: "getUserSuppliedAssets(uint256,address)(uint256)"
  args: [7, "0xcd07dfabbea1c651775cefd5593867916bc812fb"]
  is: 2830063477376
  says: "the Safe has 2,830,063 USDC supplied on this Aave v4 spoke"
  for: [what, notes]
- id: aave4-asset
  call: "0x94e7a5dcbe816e498b89ab752661904e2f56c485"
  data: "0x77778db30000000000000000000000000000000000000000000000000000000000000007"
  is: "0x000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000cca852bc40e560adc3b1cc58ca5b55638ce826c9000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000001"
  says: "that reserve is USDC: the reserve's first word names it"
  for: [what, notes]
- id: aave4-debt
  call: "0x94e7a5dcbe816e498b89ab752661904e2f56c485"
  fn: "getUserTotalDebt(uint256,address)(uint256)"
  args: [7, "0xcd07dfabbea1c651775cefd5593867916bc812fb"]
  is: 0
  says: "the Safe owes nothing on that reserve"
  for: [notes]
- id: aave4-withdraw
  call: "0x94e7a5dcbe816e498b89ab752661904e2f56c485"
  data: "0x0ad58d2f000000000000000000000000000000000000000000000000000000000000000700000000000000000000000000000000000000000000000000000292eceda280000000000000000000000000cd07dfabbea1c651775cefd5593867916bc812fb"
  from: "0xcd07dfabbea1c651775cefd5593867916bc812fb"
  is: "0x0000000000000000000000000000000000000000000000000000027fa30a898f00000000000000000000000000000000000000000000000000000292eceda280"
  says: "the Safe itself can withdraw all 2,830,063 USDC, so a transaction its owners sign can"
  for: [what, notes]
- id: aave4-withdraw-stranger
  call: "0x94e7a5dcbe816e498b89ab752661904e2f56c485"
  data: "0x0ad58d2f000000000000000000000000000000000000000000000000000000000000000700000000000000000000000000000000000000000000000000000292eceda280000000000000000000000000cd07dfabbea1c651775cefd5593867916bc812fb"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can withdraw it for the Safe"
  for: [notes]
- id: taken
  call: "0xcd07dfabbea1c651775cefd5593867916bc812fb"
  data: "0x6a761202000000000000000000000000b576765fb15505433af24fee2c0325895c559fb20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000006c15f0ddf006948f6dca0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000826bca0c62ca40464f1303edbde2ca8aca164d38c582a692c81c531543cf1cc4ee2aa9f9b14edbea912ae57ccd006bdd70997bee4273481cfd431e460707d1335c1c29bc657a91b3d150b85619a221819e5d113ce58b001da358606bcd8c668948362473ce24fc181d471a672f8e43dab2b98e63433d51621d3274b64c17cbe34c4e1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xcd07dfabbea1c651775cefd5593867916bc812fb":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the senPYUSDmain to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xcd07dfabbea1c651775cefd5593867916bc812fb"
  data: "0x6a761202000000000000000000000000b576765fb15505433af24fee2c0325895c559fb20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000006c15f0ddf006948f6dca0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000826bca0c62ca40464f1303edbde2ca8aca164d38c582a692c81c531543cf1cc4ee2aa9f9b14edbea912ae57ccd006bdd70997bee4273481cfd431e460707d1335c1c29bc657a91b3d150b85619a221819e5d113ce58b001da358606bcd8c668948362473ce24fc181d471a672f8e43dab2b98e63433d51621d3274b64c17cbe34c4e1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xcd07dfabbea1c651775cefd5593867916bc812fb"
  data: "0x6a761202000000000000000000000000b576765fb15505433af24fee2c0325895c559fb20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000006c15f0ddf006948f6dca0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000826bca0c62ca40464f1303edbde2ca8aca164d38c582a692c81c531543cf1cc4ee2aa9f9b14edbea912ae57ccd006bdd70997bee4273481cfd431e460707d1335c1c29bc657a91b3d150b85619a221819e5d113ce58b001da358606bcd8c668948362473ce24fc181d471a672f8e43dab2b98e63433d51621d3274b64c17cbe34c4e1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xcd07dfabbea1c651775cefd5593867916bc812fb":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xcd07dfabbea1c651775cefd5593867916bc812fb"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000ce6d7842f42e7d8f47b243e8a753b388e699119000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xcd07dfabbea1c651775cefd5593867916bc812fb"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xcd07dfabbea1c651775cefd5593867916bc812fb"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000ce6d7842f42e7d8f47b243e8a753b388e699119000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b3c8fbee3932e4cbc0f4983f7e0ea1b4dab0d369/safe-cards/whose/group-c1.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2d592-9ddf-7270-a375-b35fc7fe4528, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 2-of-3 Safe 1.5.0, keyless owners; aave4-supplied/withdraw show 2,830,063 USDC the Safe alone can withdraw; taken moves all senPYUSDmain with two test keys only"
  claims: "115c62898a4a4b3b3aa7b6d7209ed8ca01ae4ab79665cc0326301b6aa9f311d8"
related: []
---

## What happens

This Safe runs any transaction that two of its three owners sign. All three owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 2,830,063 USDC it has lent on Aave v4 and 510,420 senPYUSDmain.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xff51a5898e281db6dfc7855790607438df2ca44b#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xcd07dfabbea1c651775cefd5593867916bc812fb#readProxyContract) needs two of its three owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [senPYUSDmain](https://etherscan.io/address/0xb576765fb15505433af24fee2c0325895c559fb2?a=0xcd07dfabbea1c651775cefd5593867916bc812fb) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes32,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 123 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0xcd07dfabbea1c651775cefd5593867916bc812fb: verified, name SafeProxy
- value at block 26,740,000: 0.00 ETH + 1 priced token = $1,038,014, of it $1,038,014 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts: senPYUSDmain $1.04M. `value.usd` doesn't count stkAAVE $256k. That price is DefiLlama's for the time of block 26,740,000 (2026-12-30 02:00 UTC).
- Aave v4, which our tool doesn't read: 2,830,063 USDC lent on reserve 7 of spoke 0x94e7a5dc, with nothing owed there (checks aave4-supplied, aave4-asset, aave4-debt). The Safe itself can withdraw all of it and a stranger can't (checks aave4-withdraw, aave4-withdraw-stranger). `value.usd` leaves it out. Every reserve of the 11 spokes of hub 0xcca852bc was read for this Safe; this is its only position there. Compound v3, Liquity v1, Maker and Uniswap v3 and v4 positions: none. The receipts of its 13 own transactions name no other protocol.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. 0x2a0e3a59 paid in $4.1M, and gave an owner most of its ETH before that owner ran the Safe. One former owner counts as owner. Other accounts left $7k, under 1%. The reading counts the $2.82M that went to Aave v4 (hub 0xcca852bc) as taken out; it came from the same payments, so counting it as held changes nothing: others' $7k stays under 1% of the $4.1M the owners' side paid in. So the money is read as the owners' own.

### History

- 2027-01-02: filed for #6610, from a search of the Safes with version 1.5.0's short proxy.
- 2027-01-02: confirmed for #7515; the front and checks now name the 2,830,063 USDC it has lent on Aave v4, which the filing had missed. The rating stands.
