---
id: safeproxy-9f96687b-owner-ecdsa-keys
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
  address: "0x9f96687b31d09a3277529fd99e513bc3b9d1f93c"
  name: "SafeProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9f96687b31d09a3277529fd99e513bc3b9d1f93c#code
  proxy_of: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 411914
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
  call: "0x9f96687b31d09a3277529fd99e513bc3b9d1f93c"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x9f96687b31d09a3277529fd99e513bc3b9d1f93c"
  fn: "getOwners()(address[])"
  is: ["0xa4a1ae640df6625d28aa87740a32bff7e15437e1", "0x352f3a205a117763ec2dc3351122a2c540b473be", "0x89a8c4c5cd5cd93a155b81987d4fd0602e34c720", "0xeac9c2c1a386fc7750841e289ff521535ea24bd1"]
  says: "the four owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xa4a1ae640df6625d28aa87740a32bff7e15437e1"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x352f3a205a117763ec2dc3351122a2c540b473be"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x89a8c4c5cd5cd93a155b81987d4fd0602e34c720"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xeac9c2c1a386fc7750841e289ff521535ea24bd1"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x9f96687b31d09a3277529fd99e513bc3b9d1f93c"
  fn: "VERSION()(string)"
  is: "1.5.0"
  says: "the Safe runs version 1.5.0"
  for: [notes]
- id: singleton
  storage: "0x9f96687b31d09a3277529fd99e513bc3b9d1f93c"
  slot: "0x0"
  is: "0x000000000000000000000000ff51a5898e281db6dfc7855790607438df2ca44b"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x9f96687b31d09a3277529fd99e513bc3b9d1f93c"
  fn: "nonce()(uint256)"
  is: 11
  says: "the Safe has run 11 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x9f96687b31d09a3277529fd99e513bc3b9d1f93c"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x9f96687b31d09a3277529fd99e513bc3b9d1f93c"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xe3190143eb552456f88464662f0c0c4ac67a77eb"
  fn: "balanceOf(address)(uint256)"
  args: ["0x9f96687b31d09a3277529fd99e513bc3b9d1f93c"]
  is: 1798033592230080747010500
  says: "the Safe holds 1,798,034 aHorRwaRLUSD"
  for: [what, evidence-3]
- id: taken
  call: "0x9f96687b31d09a3277529fd99e513bc3b9d1f93c"
  data: "0x6a761202000000000000000000000000e3190143eb552456f88464662f0c0c4ac67a77eb0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000017cbf98aa0f010fddf9c40000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3ddcc5ed74d0083214a3c154896c7e39d421a5f072e40cba1081bca531e3c9f3762ee2f6a7ec9ebffa98e90a19f9033ce73a9faf88aee43417fa2f926810b04491c70e5a922b8a7fecc98e14f71d98d6307a25bab5c88b29781c79e0bc3ba20d3366c73466eed4b7b726e12976ac3c1b43bde0f1cede2c1ec7493932b3c0a65f05b1b108a88fa7ac16a8926a2f2369e9af5d4a72ebb3b639f36e5c7ddcf15d7053d28693aa4ee2531a23ea7ef2407dc7e923277fd17ba1cebc368fbf5d318a00724ae1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x9f96687b31d09a3277529fd99e513bc3b9d1f93c":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the aHorRwaRLUSD to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x9f96687b31d09a3277529fd99e513bc3b9d1f93c"
  data: "0x6a761202000000000000000000000000e3190143eb552456f88464662f0c0c4ac67a77eb0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000017cbf98aa0f010fddf9c40000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3ddcc5ed74d0083214a3c154896c7e39d421a5f072e40cba1081bca531e3c9f3762ee2f6a7ec9ebffa98e90a19f9033ce73a9faf88aee43417fa2f926810b04491c70e5a922b8a7fecc98e14f71d98d6307a25bab5c88b29781c79e0bc3ba20d3366c73466eed4b7b726e12976ac3c1b43bde0f1cede2c1ec7493932b3c0a65f05b1b108a88fa7ac16a8926a2f2369e9af5d4a72ebb3b639f36e5c7ddcf15d7053d28693aa4ee2531a23ea7ef2407dc7e923277fd17ba1cebc368fbf5d318a00724ae1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x9f96687b31d09a3277529fd99e513bc3b9d1f93c"
  data: "0x6a761202000000000000000000000000e3190143eb552456f88464662f0c0c4ac67a77eb0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000017cbf98aa0f010fddf9c40000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3ddcc5ed74d0083214a3c154896c7e39d421a5f072e40cba1081bca531e3c9f3762ee2f6a7ec9ebffa98e90a19f9033ce73a9faf88aee43417fa2f926810b04491c70e5a922b8a7fecc98e14f71d98d6307a25bab5c88b29781c79e0bc3ba20d3366c73466eed4b7b726e12976ac3c1b43bde0f1cede2c1ec7493932b3c0a65f05b1b108a88fa7ac16a8926a2f2369e9af5d4a72ebb3b639f36e5c7ddcf15d7053d28693aa4ee2531a23ea7ef2407dc7e923277fd17ba1cebc368fbf5d318a00724ae1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x9f96687b31d09a3277529fd99e513bc3b9d1f93c":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x9f96687b31d09a3277529fd99e513bc3b9d1f93c"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a4a1ae640df6625d28aa87740a32bff7e15437e1000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9f96687b31d09a3277529fd99e513bc3b9d1f93c"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x9f96687b31d09a3277529fd99e513bc3b9d1f93c"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a4a1ae640df6625d28aa87740a32bff7e15437e1000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: horizon-debt
  call: "0xae05cd22df81871bc7cc2a04becfb516bfe332c8"
  data: "0xbf92857c0000000000000000000000009f96687b31d09a3277529fd99e513bc3b9d1f93c"
  is: "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff"
  says: "the Safe owes nothing on Aave Horizon, where its aHorRwaRLUSD is lent: the second word, its debt, is 0"
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: 3-of-4 Safe 1.5.0, four keyless owners; taken/refused/one-short move all 1,798,034 aHorRwaRLUSD only with three test keys; horizon-debt reads no debt; who-paid gives owners 99.9%"
  claims: "1a9c0d2651fb74cb68d4cd7ca9558d6302daaece9f55977a71674c555f70cf58"
related: []
---

## What happens

This Safe runs any transaction that three of its four owners sign. All four owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 1,798,034 aHorRwaRLUSD.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xff51a5898e281db6dfc7855790607438df2ca44b#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x9f96687b31d09a3277529fd99e513bc3b9d1f93c#readProxyContract) needs three of its four owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [aHorRwaRLUSD](https://etherscan.io/address/0xe3190143eb552456f88464662f0c0c4ac67a77eb?a=0x9f96687b31d09a3277529fd99e513bc3b9d1f93c) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes32,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 123 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0x9f96687b31d09a3277529fd99e513bc3b9d1f93c: verified, name SafeProxy
- value at block 26,740,000: 0.00 ETH + 3 priced tokens = $411,914
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts: XAUt $412k. `value.usd` doesn't count aHorRwaRLUSD $1.80M, RLUSD lent on Aave Horizon at 1:1, which our tool doesn't read; nothing is owed there (check horizon-debt). That price is DefiLlama's for the time of block 26,740,000 (2026-12-30 02:00 UTC).
- Compound v3, Liquity v1, Maker, Uniswap v3 and v4, Aave v4: no position. The receipts of its own transactions name only Aave Horizon and a rewards distributor.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). Two owners paid in $11.1M and took out $6.2M, 0xa4a1ae64 the most. No owner was ever removed. Other accounts left $1k, under 1%. So the money is read as the owners' own.

### History

- 2027-01-02: filed for #6610, from a search of the Safes with version 1.5.0's short proxy.
- 2027-01-02: confirmed for #7515. The rating stands.
