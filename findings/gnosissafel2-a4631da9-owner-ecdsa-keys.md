---
id: gnosissafel2-a4631da9-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-4 Safe"
status: confirmed
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xa4631da953cffaab9c0f174ae8fe9e3947ed5861"
  name: "GnosisSafeL2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa4631da953cffaab9c0f174ae8fe9e3947ed5861#code
  proxy_of: "0x3e5c63644e683549055b9be8653de26e0b4cd36e"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 6410135
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace each ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
evidence_level: executed
checks:
- id: exec
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/GnosisSafe.sol
  line: 145
  has: checkSignatures(txHash, txHashData, signatures);
  says: execTransaction checks the owners' signatures before it executes
  for: [what, justification]
- id: execute
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/GnosisSafe.sol
  line: 176
  has: success = execute(to, value, data, operation
  says: then it executes the signed call or delegatecall
  for: [what, justification]
- id: legacy1271
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/GnosisSafe.sol
  line: 285
  has: require(ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE,
    "GS024");
  says: a contract signature (v == 0) is checked by the owner's isValidSignature(bytes,bytes)
  for: [action, justification, notes]
- id: magic
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 6
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: the magic value is the legacy one of isValidSignature(bytes,bytes)
  for: [action, notes]
- id: approved
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/GnosisSafe.sol
  line: 291
  has: require(msg.sender == currentOwner || approvedHashes[currentOwner][dataHash] != 0, "GS025");
  says: v == 1 accepts an owner that sends the transaction or approved the hash on-chain
  for: [notes]
- id: ethsign
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/GnosisSafe.sol
  line: 295
  has: currentOwner = ecrecover(keccak256(abi.encodePacked(
  says: v > 30 recovers an eth_sign signature with ecrecover
  for: [evidence-1, notes]
- id: ecdsa
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/GnosisSafe.sol
  line: 299
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: otherwise the owner is recovered with ecrecover from the transaction hash
  for: [what, evidence-1, justification]
- id: member
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/GnosisSafe.sol
  line: 301
  has: require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS,
    "GS026");
  says: the recovered or named address only has to be an owner
  for: [what, evidence-1, justification]
- id: sel-legacy
  selector: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  fn: isValidSignature(bytes,bytes)
  says: the singleton's code holds the legacy selector 0x20c13b0b
  for: [action, notes]
- id: sel-final
  selector: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector 0x1626ba7e is not in the singleton's code
  for: [action, notes]
- id: swap
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/base/OwnerManager.sol
  lines:
  - 94
  - 98
  has: function swapOwner( address prevOwner, address oldOwner, address newOwner ) public authorized {
  says: swapOwner replaces an owner and is authorized only
  for: [action, justification]
- id: selfauth
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/common/SelfAuthorized.sol
  line: 8
  has: require(msg.sender == address(this), "GS031");
  says: authorized means a call from the Safe itself
  for: [action, justification]
- id: threshold
  call: "0xa4631da953cffaab9c0f174ae8fe9e3947ed5861"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xa4631da953cffaab9c0f174ae8fe9e3947ed5861"
  fn: "getOwners()(address[])"
  is: ["0xa3d50f5131a8849529162ea2fe85762701e0a9fc", "0x7d33548520e7dd896334c3ad1bd8e12f6dfede14", "0xa640cfe919b459c7621051a4cf5c794dfbb90906", "0x5d181e454bd6a40c8d391d6be6a46c2eb585b8dc"]
  says: "the four owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xa3d50f5131a8849529162ea2fe85762701e0a9fc"
  is: delegation
  says: "this owner has an EIP-7702 delegation; its ECDSA key still signs here"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x7d33548520e7dd896334c3ad1bd8e12f6dfede14"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xa640cfe919b459c7621051a4cf5c794dfbb90906"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x5d181e454bd6a40c8d391d6be6a46c2eb585b8dc"
  is: delegation
  says: "this owner has an EIP-7702 delegation; its ECDSA key still signs here"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xa4631da953cffaab9c0f174ae8fe9e3947ed5861"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0xa4631da953cffaab9c0f174ae8fe9e3947ed5861"
  slot: "0x0"
  is: "0x0000000000000000000000003e5c63644e683549055b9be8653de26e0b4cd36e"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xa4631da953cffaab9c0f174ae8fe9e3947ed5861"
  fn: "nonce()(uint256)"
  is: 38
  says: "the Safe has run 38 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xa4631da953cffaab9c0f174ae8fe9e3947ed5861"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xa4631da953cffaab9c0f174ae8fe9e3947ed5861"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  fn: "balanceOf(address)(uint256)"
  args: ["0xa4631da953cffaab9c0f174ae8fe9e3947ed5861"]
  is: 7637551573
  says: "the Safe holds 76.38 WBTC"
  for: [what, evidence-3]
- id: taken
  call: "0xa4631da953cffaab9c0f174ae8fe9e3947ed5861"
  data: "0x6a7612020000000000000000000000002260fac5e5542a773aa44fbcfedf7c193bc2c5990000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000001c73bc9d50000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3d1dbae9dcefe1b6e32776b7aedf1deb70c9f8133d1271ad62f131109cec78fef72fbe5f3746f6edf81cb0e03f556e57914a9f13399f97d87c15b788a8b172c461bb43fa7c25500ed4b269431d01f8d5a3abb87f146286af4fe547a479ab623c4611f47db79ff9eaa82213c0c1a182227a6b2378219ea16ad85076a62c4f02faede1b962b20d9e154432726ecb81d652abef8424d8f04cd91798058df23e739a44dd15afef2143883a19932d414f025564f12c42d7b655226af3a8038dcbcc9c8722f1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xa4631da953cffaab9c0f174ae8fe9e3947ed5861":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the WBTC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xa4631da953cffaab9c0f174ae8fe9e3947ed5861"
  data: "0x6a7612020000000000000000000000002260fac5e5542a773aa44fbcfedf7c193bc2c5990000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000001c73bc9d50000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3d1dbae9dcefe1b6e32776b7aedf1deb70c9f8133d1271ad62f131109cec78fef72fbe5f3746f6edf81cb0e03f556e57914a9f13399f97d87c15b788a8b172c461bb43fa7c25500ed4b269431d01f8d5a3abb87f146286af4fe547a479ab623c4611f47db79ff9eaa82213c0c1a182227a6b2378219ea16ad85076a62c4f02faede1b962b20d9e154432726ecb81d652abef8424d8f04cd91798058df23e739a44dd15afef2143883a19932d414f025564f12c42d7b655226af3a8038dcbcc9c8722f1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xa4631da953cffaab9c0f174ae8fe9e3947ed5861"
  data: "0x6a7612020000000000000000000000002260fac5e5542a773aa44fbcfedf7c193bc2c5990000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000001c73bc9d50000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3d1dbae9dcefe1b6e32776b7aedf1deb70c9f8133d1271ad62f131109cec78fef72fbe5f3746f6edf81cb0e03f556e57914a9f13399f97d87c15b788a8b172c461bb43fa7c25500ed4b269431d01f8d5a3abb87f146286af4fe547a479ab623c4611f47db79ff9eaa82213c0c1a182227a6b2378219ea16ad85076a62c4f02faede1b962b20d9e154432726ecb81d652abef8424d8f04cd91798058df23e739a44dd15afef2143883a19932d414f025564f12c42d7b655226af3a8038dcbcc9c8722f1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xa4631da953cffaab9c0f174ae8fe9e3947ed5861":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xa4631da953cffaab9c0f174ae8fe9e3947ed5861"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a3d50f5131a8849529162ea2fe85762701e0a9fc000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xa4631da953cffaab9c0f174ae8fe9e3947ed5861"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xa4631da953cffaab9c0f174ae8fe9e3947ed5861"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a3d50f5131a8849529162ea2fe85762701e0a9fc000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b23a76a41860fed2f4b68c839094b66b62626d36/safe-cards/whose/group-2.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [whose, notes]
- id: shared-1
  call: "0x5cc40a0a699994dd1e57fe5862108df03dcd873c"
  fn: "getOwners()(address[])"
  is: ["0xa3d50f5131a8849529162ea2fe85762701e0a9fc", "0x7d33548520e7dd896334c3ad1bd8e12f6dfede14", "0x5d181e454bd6a40c8d391d6be6a46c2eb585b8dc", "0x0c5a9f6cafd64eec691fb28897361d384d47610a"]
  says: "Safe 0x5cc40a0a has three of the same owners"
  for: [what, notes]
- id: shared-1-need
  call: "0x5cc40a0a699994dd1e57fe5862108df03dcd873c"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "and needs three signatures"
  for: [what, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2d152-261f-70ac-8eac-9fc1f317e407, DeepSeek"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: A 3-of-4 Safe of four ECDSA owners (two EIP-7702-delegated); swapOwner and the 1.3.0 legacy selector hold; three test keys empty 76.38 WBTC and the real owners are refused; whose mixed, 6-9% after the $318k that passed through 0xa640cfe9."
  claims: "b7fef02965685d805066450b6de2de0401c912b3ac7d57c113014965db8cc847"
related: [gnosissafel2-5cc40a0a-owner-ecdsa-keys]
---

## What happens

This Safe runs any transaction that three of its four owners sign. All four owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 76.38 WBTC. Three of the same keys also open one more Safe.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x3e5c63644e683549055b9be8653de26e0b4cd36e#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xa4631da953cffaab9c0f174ae8fe9e3947ed5861#readProxyContract) needs three of its four owners; two of them carry an EIP-7702 delegation.
- In a simulation, three test keys in the owners' places make the Safe send all its [WBTC](https://etherscan.io/address/0x2260fac5e5542a773aa44fbcfedf7c193bc2c599?a=0xa4631da953cffaab9c0f174ae8fe9e3947ed5861) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x3e5c63644e683549055b9be8653de26e0b4cd36e
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0xa4631da953cffaab9c0f174ae8fe9e3947ed5861: verified, name GnosisSafeProxy
- Sourcify for 0x3e5c63644e683549055b9be8653de26e0b4cd36e: verified, name GnosisSafeL2
- value at block 26,740,000: 0.03 ETH + 2 priced tokens = $6,410,135
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts, at the block's prices: WBTC $3.68M, USDT $2.73M.
- Shared keys: one forgery of three keys reaches these Safes too, with holdings from our list of 1 January where they are on it: 0x5cc40a0a (gnosissafel2-5cc40a0a-owner-ecdsa-keys), $6.4M.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). Two owners paid in $878k and took out nothing, 0xa640cfe9 the most. No owner was ever removed. Of what it holds today, 10 to 14% is the owners' by three ways of counting before the money that passed through the owner: $318k of 0xa640cfe9's USDT payments had reached it from 0x66566304 within the week before it paid in, so that part counts as 0x66566304's; with it, 6 to 9% is the owners' (6.2%, 8.8%, 6.2%). The rest came from other accounts, the most from 0xdfd5293d ($2.8M), 0x21a31ee1 ($1.9M), 0x28c6c062 ($1.3M); nothing shows whose it is. So part is the owners' own and part isn't shown to be.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
