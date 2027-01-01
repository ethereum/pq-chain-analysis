---
id: safe-d7537cdf-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-4 Safe"
status: confirmed
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xd7537cdfc497c8f7e80bf498de757b7006df7dfc"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd7537cdfc497c8f7e80bf498de757b7006df7dfc#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 7673416
  whose: mixed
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
  call: "0xd7537cdfc497c8f7e80bf498de757b7006df7dfc"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xd7537cdfc497c8f7e80bf498de757b7006df7dfc"
  fn: "getOwners()(address[])"
  is: ["0x83390774da9bf7364ef491099f22e340a1ce2dc7", "0xd149d4ec21c98bfe40a05f39e60dc2ba48c46d64", "0x6cc6633968c416859dbdc811d115e88fa4ccae2c", "0x318540eb0a7153d20397712b72325fb882e3cbad"]
  says: "the four owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x83390774da9bf7364ef491099f22e340a1ce2dc7"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xd149d4ec21c98bfe40a05f39e60dc2ba48c46d64"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x6cc6633968c416859dbdc811d115e88fa4ccae2c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x318540eb0a7153d20397712b72325fb882e3cbad"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xd7537cdfc497c8f7e80bf498de757b7006df7dfc"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xd7537cdfc497c8f7e80bf498de757b7006df7dfc"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xd7537cdfc497c8f7e80bf498de757b7006df7dfc"
  fn: "nonce()(uint256)"
  is: 36
  says: "the Safe has run 36 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xd7537cdfc497c8f7e80bf498de757b7006df7dfc"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xd7537cdfc497c8f7e80bf498de757b7006df7dfc"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xd7537cdfc497c8f7e80bf498de757b7006df7dfc"]
  is: 7522443483519
  says: "the Safe holds 7,522,443 USDC"
  for: [what, evidence-3]
- id: taken
  call: "0xd7537cdfc497c8f7e80bf498de757b7006df7dfc"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000006d77492597f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000823c027e1ae9adc0e1f0bb05aa6144f54b7f81fa52894ac417adf91c869dcfa6ec6f89488213b0cc1344a3f6897aa0de73b0b08acebda9c784cec1471a78098ca91c23cd9f96f72b57747aab444d7d9f105520d3de555c0bd12454da9b14072311cf04811836270e0cdbb31577169663e5dad4cbf09cf4fb37f0e5129487459a074b1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xd7537cdfc497c8f7e80bf498de757b7006df7dfc":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the USDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xd7537cdfc497c8f7e80bf498de757b7006df7dfc"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000006d77492597f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000823c027e1ae9adc0e1f0bb05aa6144f54b7f81fa52894ac417adf91c869dcfa6ec6f89488213b0cc1344a3f6897aa0de73b0b08acebda9c784cec1471a78098ca91c23cd9f96f72b57747aab444d7d9f105520d3de555c0bd12454da9b14072311cf04811836270e0cdbb31577169663e5dad4cbf09cf4fb37f0e5129487459a074b1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xd7537cdfc497c8f7e80bf498de757b7006df7dfc"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000006d77492597f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000823c027e1ae9adc0e1f0bb05aa6144f54b7f81fa52894ac417adf91c869dcfa6ec6f89488213b0cc1344a3f6897aa0de73b0b08acebda9c784cec1471a78098ca91c23cd9f96f72b57747aab444d7d9f105520d3de555c0bd12454da9b14072311cf04811836270e0cdbb31577169663e5dad4cbf09cf4fb37f0e5129487459a074b1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xd7537cdfc497c8f7e80bf498de757b7006df7dfc":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xd7537cdfc497c8f7e80bf498de757b7006df7dfc"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000083390774da9bf7364ef491099f22e340a1ce2dc7000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xd7537cdfc497c8f7e80bf498de757b7006df7dfc"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xd7537cdfc497c8f7e80bf498de757b7006df7dfc"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000083390774da9bf7364ef491099f22e340a1ce2dc7000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/ce106ba4ad818ff059c6b9b5db43e409f350e792/safe-cards/whose/group-46d3-1.md"
  says: "who paid in and took out"
  for: [notes]
- id: whose-reading
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/7cd22513cccefc81d01c16e230900e3fb446f73b/whose-7292/holdings.txt"
  says: "what it holds today by source: owners 59.8%, 0x9bbb7d07 14.4%, CoW payouts 16.9%, 0xa9d1e08c 8.9% proportionally"
  for: [whose, notes]
- id: whose-wf
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/7cd22513cccefc81d01c16e230900e3fb446f73b/whose-7292/withdrawals-first.txt"
  says: "the same shares with the owners' withdrawals taken off their side first"
  for: [whose, notes]
- id: whose-passthrough
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/7cd22513cccefc81d01c16e230900e3fb446f73b/whose-7292/passthrough.txt"
  says: "each owner-side payment's own part, and 2.8% / 3.2% / 2.8% with all that came in the week before passed through"
  for: [whose, notes]
- id: whose-tie
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/7cd22513cccefc81d01c16e230900e3fb446f73b/whose-7292/ties.txt"
  says: "0x9bbb7d07's ETH was most of what owner 0x83390774 held at a run of the Safe"
  for: [whose, notes]
- id: owner-pay
  tx: "0xcaef9f131e680a00deb3078076891f0ebde97a0f02d8aa3dfcc06d1c80673c04"
  to: "0xd7537cdfc497c8f7e80bf498de757b7006df7dfc"
  ok: true
  says: "owner 0x83390774 pays the Safe 1,968 ETH, block 20,837,746"
  for: [whose, notes]
- id: tie-eth
  tx: "0x6d3bfedd623e2741fda2a3e62a1da24fe0a1b26a8297143cb6363b1ac8b89cdb"
  to: "0x83390774da9bf7364ef491099f22e340a1ce2dc7"
  ok: true
  says: "0x9bbb7d07 sends owner 0x83390774 287 ETH, block 19,575,654"
  for: [whose, notes]
- id: tie-nonce
  nonce: "0x9bbb7d07a044eca40d321c005073aac08b614fd5"
  is: 111
  says: "0x9bbb7d07 is a key that has sent 111 transactions, not a paying service"
  for: [whose, notes]
- id: hotwallet-pay
  tx: "0x4c2a6c14eb842ca1cc314e032ba53906fb870ab9daa2e93a89c1bc5935e6c01d"
  to: "0xa9d1e08c7793af67e9d92fe308d5697fb81d3e43"
  ok: true
  says: "0xa9d1e08c sends the Safe 853,000 USDC, block 25,375,541"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose mixed holds: the whose-7292 records give the owners' side 74.2/100/74.2% (2.8/3.2/2.8% with pass-through), CoW 16.9% and 0xa9d1e08c 8.9% untied, 0x9bbb7d07 PASS; every node check ok"
  claims: "e099728bcacd86f62171a26dec1aca1a53862a8e4197803bf7f2fe9376e42e6b"
related: []
---

## What happens

This Safe runs any transaction that two of its four owners sign. All four owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 7,522,443 USDC.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xd7537cdfc497c8f7e80bf498de757b7006df7dfc#readProxyContract) needs two of its four owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [USDC](https://etherscan.io/address/0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48?a=0xd7537cdfc497c8f7e80bf498de757b7006df7dfc) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- Sourcify for 0xd7537cdfc497c8f7e80bf498de757b7006df7dfc: verified, name GnosisSafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 99.33 ETH + 2 priced tokens = $7,673,416
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: USDC $7.5M, ETH $153k; $7.7M in all. `value.usd` counts only ETH and the tokens our tool prices.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money (who-paid, whose-reading, whose-wf, whose-passthrough, whose-tie): the owner 0x83390774 paid in $13.9M, such as 1,968 ETH at block 20,837,746 (owner-pay); the owners took out $4.8M. 0x9bbb7d07, a key, paid in $4.1M; its ETH, such as 287 ETH at block 19,575,654 (tie-eth), was most of what that owner held at one of his runs. Of what it holds today the owners' side is 74.2% proportional, 100% newest first and 74.2% owners' withdrawals first. Counting all that reached either in the week before as passed through, swaps included, it is still 2.8% / 3.2% / 2.8%. The rest came from CoW's payouts beyond what the Safe sent (16.9%) and 853,000 USDC from 0xa9d1e08c (8.9%, hotwallet-pay), tied to no owner: `mixed`.

### History

- 2027-01-01: filed for #6610, from the list of 95 Safes without a card.
- 2027-01-01: confirmed; `whose` is `mixed`, read from today's holdings under three accountings and the pass-through test (#7292).
