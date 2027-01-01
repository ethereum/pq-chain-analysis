---
id: gnosissafe-f3dbf5be-owner-ecdsa-keys
format: 2
title: "One forged owner key can empty this 1-of-1 Safe"
status: confirmed
severity: MEDIUM
justification: "One forged owner key moves all it holds; its owner can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xf3dbf5be1021b47df9d907c03bf29d11ed87a099"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf3dbf5be1021b47df9d907c03bf29d11ed87a099#code
  proxy_of: "0x34cfac646f301356faa8b21e94227e3583fe3f5f"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 5009356
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace the ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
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
  call: "0xf3dbf5be1021b47df9d907c03bf29d11ed87a099"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "one owner approval runs a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xf3dbf5be1021b47df9d907c03bf29d11ed87a099"
  fn: "getOwners()(address[])"
  is: ["0xa7b12101ac438206b87dca404af4456a7f141e17"]
  says: "the one owner"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xa7b12101ac438206b87dca404af4456a7f141e17"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xf3dbf5be1021b47df9d907c03bf29d11ed87a099"
  fn: "VERSION()(string)"
  is: "1.1.1"
  says: "the Safe runs version 1.1.1"
  for: [notes]
- id: singleton
  storage: "0xf3dbf5be1021b47df9d907c03bf29d11ed87a099"
  slot: "0x0"
  is: "0x00000000000000000000000034cfac646f301356faa8b21e94227e3583fe3f5f"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xf3dbf5be1021b47df9d907c03bf29d11ed87a099"
  fn: "nonce()(uint256)"
  is: 41
  says: "the Safe has run 41 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xf3dbf5be1021b47df9d907c03bf29d11ed87a099"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xf3dbf5be1021b47df9d907c03bf29d11ed87a099"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: "balanceOf(address)(uint256)"
  args: ["0xf3dbf5be1021b47df9d907c03bf29d11ed87a099"]
  is: 3253914479909505529303
  says: "the Safe holds 3,254 WETH"
  for: [what, evidence-3]
- id: taken
  call: "0xf3dbf5be1021b47df9d907c03bf29d11ed87a099"
  data: "0x6a761202000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000b065227b7ffa02f5d70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000412d1264c9bed21d76a362858c84ce6192534e209bb4437602cab6d2497fcc73015eb1cc42ffda49815be5e1933a23ed7322da52e3cf6d82ff47505e679e8034de1c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xf3dbf5be1021b47df9d907c03bf29d11ed87a099":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with one test key set as owner, its signature sends all of the WETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xf3dbf5be1021b47df9d907c03bf29d11ed87a099"
  data: "0x6a761202000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000b065227b7ffa02f5d70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000412d1264c9bed21d76a362858c84ce6192534e209bb4437602cab6d2497fcc73015eb1cc42ffda49815be5e1933a23ed7322da52e3cf6d82ff47505e679e8034de1c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xf3dbf5be1021b47df9d907c03bf29d11ed87a099"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a7b12101ac438206b87dca404af4456a7f141e17000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xf3dbf5be1021b47df9d907c03bf29d11ed87a099"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xf3dbf5be1021b47df9d907c03bf29d11ed87a099"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a7b12101ac438206b87dca404af4456a7f141e17000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/8f90216fbad25747c8ac06cb2bb5aaf2bd021521/safe-cards/whose/group-3.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [whose, notes]
- id: whose-read
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/18a1cc20103e5327078e1dc4f7e9a3d5df4ccf2b/whose-7282/f3dbf5be.txt"
  says: "the owner's payments, the prediction-market position they bought, its payouts, and where the owner's WETH came from"
  for: [whose, notes]
- id: owner-in
  tx: "0xf9f96f1fc24cfa7e931e5dcb3ffcd54975c936dfab91137c8aa7c7e653ba1130"
  to: "0xf3dbf5be1021b47df9d907c03bf29d11ed87a099"
  ok: true
  says: "the owner runs the Safe to pay in 3,023.38 WETH and put it into market maker 0x00031c96, block 11,347,389"
  for: [whose, notes]
- id: market-ct
  call: "0x00031c96aae99eb00376e273e10c82d0ee77305d"
  fn: "conditionalTokens()(address)"
  is: "0xc59b0e4de5f1248c1140964e0ff287b192407e0c"
  says: "that market maker's positions are held in ConditionalTokens 0xc59b0e4d"
  for: [whose, notes]
- id: market-weth
  call: "0x00031c96aae99eb00376e273e10c82d0ee77305d"
  fn: "collateralToken()(address)"
  is: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  says: "and it pays out in WETH"
  for: [whose, notes]
- id: payout
  tx: "0xb534269566346777aacdcde768ae6eaa8891294b29d2f7229c8a9ef0f64c985e"
  to: "0xf3dbf5be1021b47df9d907c03bf29d11ed87a099"
  ok: true
  says: "the owner runs the Safe to collect 3,203.20 WETH from ConditionalTokens, block 15,889,270"
  for: [whose, notes]
- id: uni-sale
  tx: "0x0bdf0f77a740b97d6de0fd5a9be3caa2edb311c1693c954a2e1106378acdf2cd"
  to: "0x11111254369792b2ca5d084ab5eea397ca8fa48b"
  ok: true
  says: "the owner sells UNI he claimed from Uniswap's staking for 426.51 ETH through 1inch, block 11,139,830"
  for: [whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose-7282/f3dbf5be.txt traces the 3,252.87 of 3,253.91 WETH held to ConditionalTokens' payout of a position the owner's own WETH bought; group-3.md's others' residue is $1,538, under 0.1%"
  claims: "c263a68fae3d8aa6a2212f410dccfad2789e72da2f5b76bbd19f7f9ba840fc35"
related: []
---

## What happens

This Safe runs any transaction that its one owner signs. Its one owner is an ECDSA key. A quantum attacker who derives that key can take all it holds, above all 3,254 WETH.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x34cfac646f301356faa8b21e94227e3583fe3f5f#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xf3dbf5be1021b47df9d907c03bf29d11ed87a099#readProxyContract) needs its one owner, a plain key.
- In a simulation, one test key in the owner's place makes the Safe send all its [WETH](https://etherscan.io/address/0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2?a=0xf3dbf5be1021b47df9d907c03bf29d11ed87a099) to a stranger; with its real owner it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 1 valid owner approval, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 170 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x34cfac646f301356faa8b21e94227e3583fe3f5f
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0xf3dbf5be1021b47df9d907c03bf29d11ed87a099: verified, name Proxy
- Sourcify for 0x34cfac646f301356faa8b21e94227e3583fe3f5f: verified, name GnosisSafe
- value at block 26,740,000: 0.00 ETH + 1 priced token = $5,009,356
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts, at the block's prices: WETH $5.01M.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). The owner 0xa7b12101 paid in $6.2M; the owners took out $1.3M. One former owner counts as owner. With 3,023 WETH of that, at block 11,347,389, the Safe added liquidity to a prediction market (0x00031c96) for pool shares, and it holds the 3,203 WETH they paid out at block 15,889,270 (0xc59b0e4d, Gnosis's ConditionalTokens). The other payers are 0x00031c96 and two 45-byte contracts (0x95b22710, which the Safe had paid $378,180, and 0xf2f5db14) and an auction settlement; the table counts $1,538 of theirs as not the owners'. So the money is read as the owners' own.
- The position, read again (whose-read, owner-in, market-ct, market-weth, payout): the owner's 500, 50 and 3,023.38 WETH went through the Safe into the market maker, whose positions ConditionalTokens holds in WETH. ConditionalTokens paid back 524 WETH that went on to him, then 3,203.20 and 49.67 WETH, which the Safe holds. His 500 and 50 WETH were the proceeds of UNI he earned on Uniswap's staking and sold (uni-sale), and nothing reached him in the week before the 3,023.38. So all of it is the owner's, with the position's gains on it.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
- 2027-01-01: confirmed; the WETH it holds is the payout of a position bought with the owner's own WETH (#7268).
