---
id: gnosissafel2-2c2f7642-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-3 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x2c2f76429eab8e2730be4085dcdd9370b8d1a96c"
  name: "GnosisSafeL2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2c2f76429eab8e2730be4085dcdd9370b8d1a96c#code
  proxy_of: "0xfb1bffc9d739b8d520daf37df666da4c687191ea"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 15095261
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
  call: "0x2c2f76429eab8e2730be4085dcdd9370b8d1a96c"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x2c2f76429eab8e2730be4085dcdd9370b8d1a96c"
  fn: "getOwners()(address[])"
  is: ["0xae52ed5554de336220e168398f9127e57740f454", "0x87e1c3becdd654c9b8777b616ef707e742ed0bfe", "0x55a9ee86e28129a13051b53dcc8c5459567ebe5a"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xae52ed5554de336220e168398f9127e57740f454"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x87e1c3becdd654c9b8777b616ef707e742ed0bfe"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x55a9ee86e28129a13051b53dcc8c5459567ebe5a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x2c2f76429eab8e2730be4085dcdd9370b8d1a96c"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x2c2f76429eab8e2730be4085dcdd9370b8d1a96c"
  slot: "0x0"
  is: "0x000000000000000000000000fb1bffc9d739b8d520daf37df666da4c687191ea"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x2c2f76429eab8e2730be4085dcdd9370b8d1a96c"
  fn: "nonce()(uint256)"
  is: 125
  says: "the Safe has run 125 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x2c2f76429eab8e2730be4085dcdd9370b8d1a96c"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x2c2f76429eab8e2730be4085dcdd9370b8d1a96c"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x35fa164735182de50811e8e2e824cfb9b6118ac2"
  fn: "balanceOf(address)(uint256)"
  args: ["0x2c2f76429eab8e2730be4085dcdd9370b8d1a96c"]
  is: 1219305229209403198005
  says: "the Safe holds 1,219 eETH"
  for: [what, evidence-3]
- id: taken
  call: "0x2c2f76429eab8e2730be4085dcdd9370b8d1a96c"
  data: "0x6a76120200000000000000000000000035fa164735182de50811e8e2e824cfb9b6118ac20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000004219425dcf5ab90a35000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082ca76fb9ae847cfb8a6053ca2c6c7c5a9f723e469c480531cec19aa280f6b37c82e1f10c8542b2dbc046bf14f53a5d5fd50d9bfc7dbe63c560f6d07f23e41ddfd1ba09855b89767d971c0c1551ca521185f78bf3c02c06e6a99038ed87fe71deb26218ff4c788ee003232a887f4eb60889bf5a2ecdf8589dff258952f6a6da2de831b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x2c2f76429eab8e2730be4085dcdd9370b8d1a96c":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the eETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x2c2f76429eab8e2730be4085dcdd9370b8d1a96c"
  data: "0x6a76120200000000000000000000000035fa164735182de50811e8e2e824cfb9b6118ac20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000004219425dcf5ab90a35000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082ca76fb9ae847cfb8a6053ca2c6c7c5a9f723e469c480531cec19aa280f6b37c82e1f10c8542b2dbc046bf14f53a5d5fd50d9bfc7dbe63c560f6d07f23e41ddfd1ba09855b89767d971c0c1551ca521185f78bf3c02c06e6a99038ed87fe71deb26218ff4c788ee003232a887f4eb60889bf5a2ecdf8589dff258952f6a6da2de831b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x2c2f76429eab8e2730be4085dcdd9370b8d1a96c"
  data: "0x6a76120200000000000000000000000035fa164735182de50811e8e2e824cfb9b6118ac20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000004219425dcf5ab90a35000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082ca76fb9ae847cfb8a6053ca2c6c7c5a9f723e469c480531cec19aa280f6b37c82e1f10c8542b2dbc046bf14f53a5d5fd50d9bfc7dbe63c560f6d07f23e41ddfd1ba09855b89767d971c0c1551ca521185f78bf3c02c06e6a99038ed87fe71deb26218ff4c788ee003232a887f4eb60889bf5a2ecdf8589dff258952f6a6da2de831b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x2c2f76429eab8e2730be4085dcdd9370b8d1a96c":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x2c2f76429eab8e2730be4085dcdd9370b8d1a96c"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ae52ed5554de336220e168398f9127e57740f454000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x2c2f76429eab8e2730be4085dcdd9370b8d1a96c"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x2c2f76429eab8e2730be4085dcdd9370b8d1a96c"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ae52ed5554de336220e168398f9127e57740f454000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-1
  call: "0x9d39a5de30e57443bff2a8307a4256c8797a3497"
  fn: "balanceOf(address)(uint256)"
  args: ["0x2c2f76429eab8e2730be4085dcdd9370b8d1a96c"]
  is: 5974768125838691039067720
  says: "the Safe holds 5,974,768 sUSDe"
  for: [what, notes]
- id: taken-2
  call: "0x2c2f76429eab8e2730be4085dcdd9370b8d1a96c"
  data: "0x6a7612020000000000000000000000009d39a5de30e57443bff2a8307a4256c8797a34970000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c00000000000000000000000000000000000000000004f134d440540ec4223e480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000827335c6335aedb40201cd03aa4bde9b3d47dc9d7fc2ba2dc03b7de99562eef54f2641d73693f626395d465a89f2a5725f97898b1954697d1c3676dd5c2045f1641c06063b63d3557874f5386f1c82a1f043425aa8a26bce948d9888211d79882e19704bace6a8e554384f81d0eb17182001de998780798ecfaa4a884419bcf6ec7a1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x2c2f76429eab8e2730be4085dcdd9370b8d1a96c":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send all 5,974,768 sUSDe to a stranger"
  for: [what, notes]
- id: holds-2
  call: "0xcd5fe23c85820f7b72d0926fc9b05b43e359b7ee"
  fn: "balanceOf(address)(uint256)"
  args: ["0x2c2f76429eab8e2730be4085dcdd9370b8d1a96c"]
  is: 3167059766168300390241
  says: "the Safe holds 3,167 weETH"
  for: [what, notes]
- id: holds-3
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x2c2f76429eab8e2730be4085dcdd9370b8d1a96c"]
  is: 2139237703494
  says: "the Safe holds 2,139,238 USDC"
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This Safe runs any transaction that two of its three owners sign. All three owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 5,974,768 sUSDe, 3,167 weETH and 2,139,238 USDC.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xfb1bffc9d739b8d520daf37df666da4c687191ea#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x2c2f76429eab8e2730be4085dcdd9370b8d1a96c#readProxyContract) needs two of its three owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [eETH](https://etherscan.io/address/0x35fa164735182de50811e8e2e824cfb9b6118ac2?a=0x2c2f76429eab8e2730be4085dcdd9370b8d1a96c) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xfb1bffc9d739b8d520daf37df666da4c687191ea
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x2c2f76429eab8e2730be4085dcdd9370b8d1a96c: verified, name GnosisSafeProxy
- Sourcify for 0xfb1bffc9d739b8d520daf37df666da4c687191ea: verified, name GnosisSafeL2
- value at block 26,738,500: 0.50 ETH + 4 priced tokens = $15,095,261
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 5,974,768 sUSDe ($7.6M), 3,167 weETH ($5.4M), 2,139,238 USDC ($2.1M), 1,219 eETH ($1.9M), 3,479,437 sETHFI ($1.3M). `value.usd` counts only ETH and the tokens our tool prices. The other prices are DefiLlama's or the protocols' own at the block.
- The simulation writes test keys into the owner list and changes nothing else.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-31: the front names the largest holdings, from the scan for #6709.
