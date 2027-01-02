---
id: gnosissafel2-814eefc6-owner-ecdsa-keys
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
  address: "0x814eefc6ebedf943f115bcdbcf928f39e908d7ea"
  name: "GnosisSafeL2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x814eefc6ebedf943f115bcdbcf928f39e908d7ea#code
  proxy_of: "0xfb1bffc9d739b8d520daf37df666da4c687191ea"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1518844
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
  source: '0xfb1bffc9d739b8d520daf37df666da4c687191ea'
  file: contracts/GnosisSafe.sol
  line: 145
  has: checkSignatures(txHash, txHashData, signatures);
  says: execTransaction checks the owners' signatures before it executes
  for: [what, justification]
- id: execute
  source: '0xfb1bffc9d739b8d520daf37df666da4c687191ea'
  file: contracts/GnosisSafe.sol
  line: 176
  has: success = execute(to, value, data, operation
  says: then it executes the signed call or delegatecall
  for: [what, justification]
- id: legacy1271
  source: '0xfb1bffc9d739b8d520daf37df666da4c687191ea'
  file: contracts/GnosisSafe.sol
  line: 285
  has: require(ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE,
    "GS024");
  says: a contract signature (v == 0) is checked by the owner's isValidSignature(bytes,bytes)
  for: [action, justification, notes]
- id: magic
  source: '0xfb1bffc9d739b8d520daf37df666da4c687191ea'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 6
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: the magic value is the legacy one of isValidSignature(bytes,bytes)
  for: [action, notes]
- id: approved
  source: '0xfb1bffc9d739b8d520daf37df666da4c687191ea'
  file: contracts/GnosisSafe.sol
  line: 291
  has: require(msg.sender == currentOwner || approvedHashes[currentOwner][dataHash] != 0, "GS025");
  says: v == 1 accepts an owner that sends the transaction or approved the hash on-chain
  for: [notes]
- id: ethsign
  source: '0xfb1bffc9d739b8d520daf37df666da4c687191ea'
  file: contracts/GnosisSafe.sol
  line: 295
  has: currentOwner = ecrecover(keccak256(abi.encodePacked(
  says: v > 30 recovers an eth_sign signature with ecrecover
  for: [evidence-1, notes]
- id: ecdsa
  source: '0xfb1bffc9d739b8d520daf37df666da4c687191ea'
  file: contracts/GnosisSafe.sol
  line: 299
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: otherwise the owner is recovered with ecrecover from the transaction hash
  for: [what, evidence-1, justification]
- id: member
  source: '0xfb1bffc9d739b8d520daf37df666da4c687191ea'
  file: contracts/GnosisSafe.sol
  line: 301
  has: require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS,
    "GS026");
  says: the recovered or named address only has to be an owner
  for: [what, evidence-1, justification]
- id: sel-legacy
  selector: '0xfb1bffc9d739b8d520daf37df666da4c687191ea'
  fn: isValidSignature(bytes,bytes)
  says: the singleton's code holds the legacy selector 0x20c13b0b
  for: [action, notes]
- id: sel-final
  selector: '0xfb1bffc9d739b8d520daf37df666da4c687191ea'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector 0x1626ba7e is not in the singleton's code
  for: [action, notes]
- id: swap
  source: '0xfb1bffc9d739b8d520daf37df666da4c687191ea'
  file: contracts/base/OwnerManager.sol
  lines:
  - 94
  - 98
  has: function swapOwner( address prevOwner, address oldOwner, address newOwner ) public authorized {
  says: swapOwner replaces an owner and is authorized only
  for: [action, justification]
- id: selfauth
  source: '0xfb1bffc9d739b8d520daf37df666da4c687191ea'
  file: contracts/common/SelfAuthorized.sol
  line: 8
  has: require(msg.sender == address(this), "GS031");
  says: authorized means a call from the Safe itself
  for: [action, justification]
- id: threshold
  call: "0x814eefc6ebedf943f115bcdbcf928f39e908d7ea"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x814eefc6ebedf943f115bcdbcf928f39e908d7ea"
  fn: "getOwners()(address[])"
  is: ["0x155ddac174dc33a1c7054b90ae8c31228776d147", "0x8579ccc53518d28161b8346a37ce1b13f5108adf", "0x5bdf2df91ca26331e718ae3ac7cdba360ee6b950"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x155ddac174dc33a1c7054b90ae8c31228776d147"
  is: delegation
  says: "this owner has an EIP-7702 delegation; its ECDSA key still signs here"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x8579ccc53518d28161b8346a37ce1b13f5108adf"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x5bdf2df91ca26331e718ae3ac7cdba360ee6b950"
  is: delegation
  says: "this owner has an EIP-7702 delegation; its ECDSA key still signs here"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x814eefc6ebedf943f115bcdbcf928f39e908d7ea"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x814eefc6ebedf943f115bcdbcf928f39e908d7ea"
  slot: "0x0"
  is: "0x000000000000000000000000fb1bffc9d739b8d520daf37df666da4c687191ea"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x814eefc6ebedf943f115bcdbcf928f39e908d7ea"
  fn: "nonce()(uint256)"
  is: 148
  says: "the Safe has run 148 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x814eefc6ebedf943f115bcdbcf928f39e908d7ea"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x814eefc6ebedf943f115bcdbcf928f39e908d7ea"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  fn: "balanceOf(address)(uint256)"
  args: ["0x814eefc6ebedf943f115bcdbcf928f39e908d7ea"]
  is: 2995720744
  says: "the Safe holds 29.96 WBTC"
  for: [what, evidence-3]
- id: taken
  call: "0x814eefc6ebedf943f115bcdbcf928f39e908d7ea"
  data: "0x6a7612020000000000000000000000002260fac5e5542a773aa44fbcfedf7c193bc2c5990000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000b28f1228000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082ae9e61b1b39f42e3991b0dcfb7eed4dd5575bb6ac8e1c875cbfc1baf62f11a0c46b25dfa6fbdd826078c9fcadc9c8b5910bfaeebec2051e60b5788a2a1c2c34a1bf7055f8a13a0387ee0ffb7a9e392175ddeb84c9ac1daa6014f72984393903167051bb87f3764d6bf1b9ebdb3f936bcff4cedfb086e483b0fae86a44e1f7acc511b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x814eefc6ebedf943f115bcdbcf928f39e908d7ea":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the WBTC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x814eefc6ebedf943f115bcdbcf928f39e908d7ea"
  data: "0x6a7612020000000000000000000000002260fac5e5542a773aa44fbcfedf7c193bc2c5990000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000b28f1228000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082ae9e61b1b39f42e3991b0dcfb7eed4dd5575bb6ac8e1c875cbfc1baf62f11a0c46b25dfa6fbdd826078c9fcadc9c8b5910bfaeebec2051e60b5788a2a1c2c34a1bf7055f8a13a0387ee0ffb7a9e392175ddeb84c9ac1daa6014f72984393903167051bb87f3764d6bf1b9ebdb3f936bcff4cedfb086e483b0fae86a44e1f7acc511b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x814eefc6ebedf943f115bcdbcf928f39e908d7ea"
  data: "0x6a7612020000000000000000000000002260fac5e5542a773aa44fbcfedf7c193bc2c5990000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000b28f1228000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082ae9e61b1b39f42e3991b0dcfb7eed4dd5575bb6ac8e1c875cbfc1baf62f11a0c46b25dfa6fbdd826078c9fcadc9c8b5910bfaeebec2051e60b5788a2a1c2c34a1bf7055f8a13a0387ee0ffb7a9e392175ddeb84c9ac1daa6014f72984393903167051bb87f3764d6bf1b9ebdb3f936bcff4cedfb086e483b0fae86a44e1f7acc511b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x814eefc6ebedf943f115bcdbcf928f39e908d7ea":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x814eefc6ebedf943f115bcdbcf928f39e908d7ea"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000155ddac174dc33a1c7054b90ae8c31228776d147000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x814eefc6ebedf943f115bcdbcf928f39e908d7ea"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x814eefc6ebedf943f115bcdbcf928f39e908d7ea"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000155ddac174dc33a1c7054b90ae8c31228776d147000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/368c9a00388d6734fc673bd23859b54980a4a1e4/safe-cards/whose/group-b2.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2d5ac-5df6-745c-addc-55cae3f229e9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: getThreshold 2, three owners (two 7702), ecrecover in checkNSignatures and the run sending all 29.96 WBTC settle it; reading gives owners 83-85%"
  claims: "5799f9d204b0fc6f1fade1e7424b610c63cca27cb708b0a852568a62b314ef0d"
related: []
---

## What happens

This Safe runs any transaction that two of its three owners sign. All three owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 29.96 WBTC.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xfb1bffc9d739b8d520daf37df666da4c687191ea#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x814eefc6ebedf943f115bcdbcf928f39e908d7ea#readProxyContract) needs two of its three owners; two of them carry an EIP-7702 delegation.
- In a simulation, two test keys in the owners' places make the Safe send all its [WBTC](https://etherscan.io/address/0x2260fac5e5542a773aa44fbcfedf7c193bc2c599?a=0x814eefc6ebedf943f115bcdbcf928f39e908d7ea) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xfb1bffc9d739b8d520daf37df666da4c687191ea
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0x814eefc6ebedf943f115bcdbcf928f39e908d7ea: verified, name GnosisSafeProxy
- Sourcify for 0xfb1bffc9d739b8d520daf37df666da4c687191ea: verified, name GnosisSafeL2
- value at block 26,740,000: 0.00 ETH + 2 priced tokens = $1,518,844
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts: WBTC $1.44M, WETH $76k. `value.usd` doesn't count sd-ETH+ETH-vault $80k, sd-msETHWETH-f-vault $71k. Those prices are the vault's own rate, times the price of what it takes in.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). Two owners paid in $2.9M and took out $842k, 0x5bdf2df9 the most. No owner was ever removed. Of what it holds today, 83 to 85% is the owners' by three ways of counting. The rest came from other accounts, the most from 0xa9d1e08c ($322k), 0x9511c8fb ($52k), 0xac140648 ($1k); nothing shows whose it is. So part is the owners' own and part isn't shown to be.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
