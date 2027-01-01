---
id: safe-e457e79f-owner-ecdsa-keys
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
  address: "0xe457e79f8b9050d8ad346d79fac7ef502d54fa98"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe457e79f8b9050d8ad346d79fac7ef502d54fa98#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 2410379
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
  call: "0xe457e79f8b9050d8ad346d79fac7ef502d54fa98"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xe457e79f8b9050d8ad346d79fac7ef502d54fa98"
  fn: "getOwners()(address[])"
  is: ["0xad5ed62d2d597235653984260cdcbb6821340a95", "0xf86fd8a091ab51c70807efff8e86631d6d73f274", "0x6774307942c45d787e528e5b6913c938346934a8", "0x707357b2a4562df5c7a10f4eb588348eb2f34a0e"]
  says: "the four owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xad5ed62d2d597235653984260cdcbb6821340a95"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xf86fd8a091ab51c70807efff8e86631d6d73f274"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x6774307942c45d787e528e5b6913c938346934a8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x707357b2a4562df5c7a10f4eb588348eb2f34a0e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xe457e79f8b9050d8ad346d79fac7ef502d54fa98"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xe457e79f8b9050d8ad346d79fac7ef502d54fa98"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xe457e79f8b9050d8ad346d79fac7ef502d54fa98"
  fn: "nonce()(uint256)"
  is: 45
  says: "the Safe has run 45 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xe457e79f8b9050d8ad346d79fac7ef502d54fa98"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xe457e79f8b9050d8ad346d79fac7ef502d54fa98"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xe457e79f8b9050d8ad346d79fac7ef502d54fa98"]
  is: 1252749412203322707911
  says: "the Safe holds 1,253 ETH"
  for: [what, evidence-3]
- id: taken
  call: "0xe457e79f8b9050d8ad346d79fac7ef502d54fa98"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000043e963f90c4e748fc7000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008262e9139105506f4ec150bed3039c4e108ed23278f8982d5b79ac76d14b43a8ad5dacab6491853ca4294121a09dce92ff44698d62cc8ad60a8cd9d73d3f74e7fc1c8af6a77b2552a58ac9231e4bc111d8ccee13a58850069be29c0b98caaab799325bd9e0ef3657fcfb7c0366e12083838733ff68520f452b2feab8eea89aa3cd031c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xe457e79f8b9050d8ad346d79fac7ef502d54fa98":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the ETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xe457e79f8b9050d8ad346d79fac7ef502d54fa98"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000043e963f90c4e748fc7000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008262e9139105506f4ec150bed3039c4e108ed23278f8982d5b79ac76d14b43a8ad5dacab6491853ca4294121a09dce92ff44698d62cc8ad60a8cd9d73d3f74e7fc1c8af6a77b2552a58ac9231e4bc111d8ccee13a58850069be29c0b98caaab799325bd9e0ef3657fcfb7c0366e12083838733ff68520f452b2feab8eea89aa3cd031c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xe457e79f8b9050d8ad346d79fac7ef502d54fa98"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000043e963f90c4e748fc7000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008262e9139105506f4ec150bed3039c4e108ed23278f8982d5b79ac76d14b43a8ad5dacab6491853ca4294121a09dce92ff44698d62cc8ad60a8cd9d73d3f74e7fc1c8af6a77b2552a58ac9231e4bc111d8ccee13a58850069be29c0b98caaab799325bd9e0ef3657fcfb7c0366e12083838733ff68520f452b2feab8eea89aa3cd031c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xe457e79f8b9050d8ad346d79fac7ef502d54fa98":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xe457e79f8b9050d8ad346d79fac7ef502d54fa98"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ad5ed62d2d597235653984260cdcbb6821340a95000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xe457e79f8b9050d8ad346d79fac7ef502d54fa98"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xe457e79f8b9050d8ad346d79fac7ef502d54fa98"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ad5ed62d2d597235653984260cdcbb6821340a95000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe457e79f8b9050d8ad346d79fac7ef502d54fa98"]
  is: 1000009350
  says: "and 10.00 WBTC"
  for: [what, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/036c5b53486671f72f3f26f3d39234f403a451bc/safe-cards/whose/group-46d3-5.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [whose, notes]
- id: mint-7c
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xab8530f87dc9b59234c4623bf917212bb2536d647574c8e7e5da92c2ede0c9f8"
  topics: ["0x000000000000000000000000fd78ee919681417d192449715b2594ab58f5d002", "0x0000000000000000000000007c5370624ec28eaaf6683eea975c0995c774c92e"]
  from: 23563551
  to: 23563551
  min: 1
  has: "0000000000000000000000000000000000000000000000000000003a33abcbc0"
  says: "0x7c537062's USDC was minted to it by 0xfd78ee91, Circle's CCTP TokenMinterV2 (a bridge), 249,975 USDC"
  for: [whose, notes]
- id: mint-fef-gw
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xab8530f87dc9b59234c4623bf917212bb2536d647574c8e7e5da92c2ede0c9f8"
  topics: ["0x0000000000000000000000002222222d7164433c4c09b0b0d809a9b52c04c205", "0x000000000000000000000000fefea9427bef554cc572bc4e887a0b9642fd8f4e"]
  from: 25921556
  to: 25921556
  min: 1
  has: "00000000000000000000000000000000000000000000000000000089e87f1c8f"
  says: "0xfefea942's USDC was minted to it by 0x2222222d, Circle's GatewayMinter (a bridge), 592,311 USDC"
  for: [whose, notes]
- id: mint-fef-tm-1
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xab8530f87dc9b59234c4623bf917212bb2536d647574c8e7e5da92c2ede0c9f8"
  topics: ["0x000000000000000000000000c4922d64a24675e16e1586e3e3aa56c06fabe907", "0x000000000000000000000000fefea9427bef554cc572bc4e887a0b9642fd8f4e"]
  from: 20240765
  to: 20240765
  min: 1
  has: "00000000000000000000000000000000000000000000000000000000173b6ada"
  says: "0xfefea942's USDC was also minted to it by 0xc4922d64, Circle's CCTP TokenMinter (a bridge), 389.84 USDC"
  for: [whose, notes]
- id: mint-fef-tm-2
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xab8530f87dc9b59234c4623bf917212bb2536d647574c8e7e5da92c2ede0c9f8"
  topics: ["0x000000000000000000000000c4922d64a24675e16e1586e3e3aa56c06fabe907", "0x000000000000000000000000fefea9427bef554cc572bc4e887a0b9642fd8f4e"]
  from: 23133703
  to: 23133703
  min: 1
  has: "0000000000000000000000000000000000000000000000000000000464a6ad9f"
  says: "and by the same CCTP TokenMinter, 18,868.44 USDC"
  for: [whose, notes]
- id: src-tm2
  source: "0xfd78ee919681417d192449715b2594ab58f5d002"
  file: src/v2/TokenMinterV2.sol
  line: 32
  has: "contract TokenMinterV2 is ITokenMinterV2, TokenMinter"
  says: "the minter 0xfd78ee91 is Circle's CCTP TokenMinterV2, a bridge contract"
  for: [whose, notes]
- id: src-tm1
  source: "0xc4922d64a24675e16e1586e3e3aa56c06fabe907"
  file: TokenMinter.sol
  line: 3389
  has: "contract TokenMinter is ITokenMinter, TokenController, Pausable, Rescuable"
  says: "the minter 0xc4922d64 is Circle's CCTP TokenMinter, a bridge contract"
  for: [whose, notes]
- id: src-gw
  source: "0xc2ff68068362aea1ca22a3896d05b2b812ce51b1"
  file: src/GatewayMinter.sol
  line: 28
  has: "contract GatewayMinter is GatewayCommon, Mints"
  says: "the implementation behind minter 0x2222222d is Circle's GatewayMinter, a bridge contract"
  for: [whose, notes]
- id: gw-impl
  storage: "0x2222222d7164433c4c09b0b0d809a9b52c04c205"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000c2ff68068362aea1ca22a3896d05b2b812ce51b1"
  says: "the minter 0x2222222d runs the GatewayMinter implementation"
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
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the Safe needs two of four plain ECDSA owners, ecrecover only checks membership, no module or guard is set, swapOwner lets the owners put a contract signer in place, and the simulation sends the ETH with test keys and is refused with the real owners; the USDC mints to two payers are bridge mints by Circle's TokenMinterV2, GatewayMinter and TokenMinter, matching the cited source lines and the GatewayMinter implementation slot."
  claims: "e73121adefd77825798dc184cea00eea901532779c80a856d8b48ed1fedb4bbc"
related: []
---

## What happens

This Safe runs any transaction that two of its four owners sign. All four owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 1,253 ETH and 10.00 WBTC.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xe457e79f8b9050d8ad346d79fac7ef502d54fa98#readProxyContract) needs two of its four owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [ETH](https://etherscan.io/address/0xe457e79f8b9050d8ad346d79fac7ef502d54fa98) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- Sourcify for 0xe457e79f8b9050d8ad346d79fac7ef502d54fa98: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 1,252.75 ETH + 3 priced tokens = $2,410,379
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: ETH $1.9M, WBTC $482k; $2.4M in all. `value.usd` counts only ETH and the tokens our tool prices.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). Two owners paid in $399k and took out $254k, 0xad5ed62d the most. One former owner counts as owner. $221k of the $2.2M that the owners' side paid in had reached the payer from other accounts in the week before, the most from 0x919c65ee, so it doesn't count as the owners'. Of what it holds today, 43 to 44% is the owners' by three ways of counting. The rest came from other accounts, the most from 0x7c537062 ($1.1M), 0xfefea942 ($686k), 0x91493996 ($288k); nothing shows whose it is. Two of those payers' USDC was minted to them, not bought: 0x7c537062's by Circle's CCTP TokenMinterV2 0xfd78ee91 (249,975 USDC) and 0xfefea942's by Circle's GatewayMinter 0x2222222d (592,311 USDC) and CCTP's TokenMinter 0xc4922d64 (19,258 USDC), bridge mints that repeat USDC burned on another chain; both accounts stay untied. So part is the owners' own and part isn't shown to be.

### History

- 2027-01-01: filed for #6610, from the list of 243 Safes of $2M to $5M without a card.
