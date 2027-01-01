---
id: gnosissafe-f525da0b-owner-ecdsa-keys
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
  address: "0xf525da0b267550e9912968732dccec188dc81b90"
  name: "GnosisSafe"
  project: district0x
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf525da0b267550e9912968732dccec188dc81b90#code
  proxy_of: "0x34cfac646f301356faa8b21e94227e3583fe3f5f"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 5146390
  whose: operator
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
  call: "0xf525da0b267550e9912968732dccec188dc81b90"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xf525da0b267550e9912968732dccec188dc81b90"
  fn: "getOwners()(address[])"
  is: ["0x0e90d8f85fc3107df47d20444244feaa824d1082", "0xa8dc2b53ecebeaa641ebb0601a69fbf936ee04f4", "0xcdced53e82315b8660108832fe2566aea9038510"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x0e90d8f85fc3107df47d20444244feaa824d1082"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xa8dc2b53ecebeaa641ebb0601a69fbf936ee04f4"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xcdced53e82315b8660108832fe2566aea9038510"
  is: contract
  says: "this owner is itself a contract wallet"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xf525da0b267550e9912968732dccec188dc81b90"
  fn: "VERSION()(string)"
  is: "1.1.1"
  says: "the Safe runs version 1.1.1"
  for: [notes]
- id: singleton
  storage: "0xf525da0b267550e9912968732dccec188dc81b90"
  slot: "0x0"
  is: "0x00000000000000000000000034cfac646f301356faa8b21e94227e3583fe3f5f"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xf525da0b267550e9912968732dccec188dc81b90"
  fn: "nonce()(uint256)"
  is: 54
  says: "the Safe has run 54 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xf525da0b267550e9912968732dccec188dc81b90"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xf525da0b267550e9912968732dccec188dc81b90"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xcbb7c0000ab88b473b1f5afd9ef808440eed33bf"
  fn: "balanceOf(address)(uint256)"
  args: ["0xf525da0b267550e9912968732dccec188dc81b90"]
  is: 7499980661
  says: "the Safe holds 75.00 cbBTC"
  for: [what, evidence-3]
- id: taken
  call: "0xf525da0b267550e9912968732dccec188dc81b90"
  data: "0x6a761202000000000000000000000000cbb7c0000ab88b473b1f5afd9ef808440eed33bf0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000001bf089f750000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000821a4f3eacae48c4251b289fdc102a7c3fc07ca31659528c06951f52ad615f18ad4bfcd53887c451a3ad9d5d02ea1fb0e6c53169dbf81ffee62bc1632a32f52b261c2d9197dbbe90cf7f5b7e75386dfd6650aa7f2f42db481706051fdc1a80bc21494b218c5f56b3c887bb177d823a687605ac91cd182c0a8ae697754106554fb84d1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xf525da0b267550e9912968732dccec188dc81b90":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the cbBTC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xf525da0b267550e9912968732dccec188dc81b90"
  data: "0x6a761202000000000000000000000000cbb7c0000ab88b473b1f5afd9ef808440eed33bf0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000001bf089f750000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000821a4f3eacae48c4251b289fdc102a7c3fc07ca31659528c06951f52ad615f18ad4bfcd53887c451a3ad9d5d02ea1fb0e6c53169dbf81ffee62bc1632a32f52b261c2d9197dbbe90cf7f5b7e75386dfd6650aa7f2f42db481706051fdc1a80bc21494b218c5f56b3c887bb177d823a687605ac91cd182c0a8ae697754106554fb84d1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xf525da0b267550e9912968732dccec188dc81b90"
  data: "0x6a761202000000000000000000000000cbb7c0000ab88b473b1f5afd9ef808440eed33bf0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000001bf089f750000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000821a4f3eacae48c4251b289fdc102a7c3fc07ca31659528c06951f52ad615f18ad4bfcd53887c451a3ad9d5d02ea1fb0e6c53169dbf81ffee62bc1632a32f52b261c2d9197dbbe90cf7f5b7e75386dfd6650aa7f2f42db481706051fdc1a80bc21494b218c5f56b3c887bb177d823a687605ac91cd182c0a8ae697754106554fb84d1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xf525da0b267550e9912968732dccec188dc81b90":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xf525da0b267550e9912968732dccec188dc81b90"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000e90d8f85fc3107df47d20444244feaa824d1082000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xf525da0b267550e9912968732dccec188dc81b90"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xf525da0b267550e9912968732dccec188dc81b90"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000e90d8f85fc3107df47d20444244feaa824d1082000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"
  fn: "balanceOf(address)(uint256)"
  args: ["0xf525da0b267550e9912968732dccec188dc81b90"]
  is: 998273195908633243849
  says: "and 998 stETH"
  for: [what, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/ce106ba4ad818ff059c6b9b5db43e409f350e792/safe-cards/whose/group-46d3-2.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [whose, notes]
- id: named
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/68d7a2729d7a0783dd823ec2b7921e0083f7038f/money-owners/project-pages/README.md"
  says: "district0x's transparency page links this exact address as its project wallet; and who paid in"
  for: [project, whose, notes]
- id: sale-eth
  tx: "0xaefc87ebf739f53d404c4a59dbb26e146076aefe2e2ea21711d4f94d2227d3bc"
  to: "0xd20e4d854c71de2428e1268167753e4c7070ae68"
  ok: true
  says: "the multisig of district0x's 2017 token sale paid in 1,457.88 ETH"
  for: [whose, notes]
- id: team-page
  ref: "https://github.com/district0x/district0x-landing-page/blob/bf118350b5fbff3c0993f19e9cd329c2c7fe4033/transparency/index.html#L277-L280"
  says: "district0x's transparency page stores project contributions in a multisig and links this exact address"
  for: [project, whose, notes]
- id: whose-read
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/18a1cc20103e5327078e1dc4f7e9a3d5df4ccf2b/whose-7282/district0x.txt"
  says: "what it holds today by source, the tie tests, and where 0x09732c94's DNT came from"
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
  note: "tools/verify_card.py, another model, from --prepare: district0x's transparency page (L277-280) names this Safe as its project wallet; payers are the sale's multisig and 0x09732c94 it funded, no deposits; 2-of-3 with two plain keys, taken/refused ran"
  claims: "c7be701c3a6cba1343782b8330f25d2980789894d38c148fc1440453c7294682"
related: []
---

## What happens

This Safe runs any transaction that two of its three owners sign. Two owners are ECDSA keys, and one is itself a contract wallet. A quantum attacker who derives two of them can take all it holds, above all 75.00 cbBTC and 998 stETH.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x34cfac646f301356faa8b21e94227e3583fe3f5f#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xf525da0b267550e9912968732dccec188dc81b90#readProxyContract) needs two of its three owners; two are keys and one is itself a contract wallet.
- In a simulation, two test keys in the owners' places make the Safe send all its [cbBTC](https://etherscan.io/address/0xcbb7c0000ab88b473b1f5afd9ef808440eed33bf?a=0xf525da0b267550e9912968732dccec188dc81b90) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x34cfac646f301356faa8b21e94227e3583fe3f5f
- Sourcify for 0xf525da0b267550e9912968732dccec188dc81b90: verified, name Proxy
- Sourcify for 0x34cfac646f301356faa8b21e94227e3583fe3f5f: verified, name GnosisSafe
- value at block 26,740,000: 1.12 ETH + 3 priced tokens = $5,146,390
- The owners that are contract wallets are not needed for the attack: the plain keys are enough. Who controls them was not read; they have to change their own keys too, or the owners replace them.
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: cbBTC $3.6M, stETH $1.5M, DNT $494k, ETH $2k; $5.6M in all. `value.usd` counts only ETH and the tokens our tool prices, so it leaves out DNT ($494k).
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: district0x's own. Its transparency page says "Project contributions are stored in a multisig wallet at a single address" and links this one (named). The multisig that took the ETH of its 2017 token sale paid in first (sale-eth). Nearly all the rest came from 0x09732c94, an account that trades the same money: the sale's multisig sent it 11,000 ETH before (the record of check named). A project's own treasury or budget counts as the operator's (the census on #6753).
- What it holds today (whose-read, named, team-page): all of it came from 0x09732c94 proportionally, newest first and owners' withdrawals first; counting returns from positions first, 6.5% to 18.9% came from the sale's multisig 0xd20e4d85 and the rest from 0x09732c94. That account got 361.9M DNT and 11,000 ETH from the sale's multisig, and this Safe sent it 904 ETH, 100 WBTC, 3,000 stETH and 25 cbBTC, mostly to trade; it also trades large sums on Aave and with other accounts. Nothing in the Safe is a deposit anyone takes back.

### History

- 2027-01-01: filed for #6610, from the list of 95 Safes without a card.
- 2027-01-01: whose money: open, now `operator`; the project's own page names this Safe as its treasury.
- 2027-01-01: confirmed, with district0x's transparency page cited at its lines (#7282).
