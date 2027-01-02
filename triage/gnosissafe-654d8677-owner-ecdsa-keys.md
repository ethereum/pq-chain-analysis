---
id: gnosissafe-654d8677-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can take the money of this 3-of-6 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move what it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x654d8677a6a3776a70f0d453b46cf6223ad52686"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x654d8677a6a3776a70f0d453b46cf6223ad52686#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 5058000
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
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 145
  has: checkSignatures(txHash, txHashData, signatures);
  says: execTransaction checks the owners' signatures before it executes
  for: [what, justification]
- id: execute
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 176
  has: success = execute(to, value, data, operation
  says: then it executes the signed call or delegatecall
  for: [what, justification]
- id: legacy1271
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 285
  has: require(ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE,
    "GS024");
  says: a contract signature (v == 0) is checked by the owner's isValidSignature(bytes,bytes)
  for: [action, justification, notes]
- id: magic
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 6
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: the magic value is the legacy one of isValidSignature(bytes,bytes)
  for: [action, notes]
- id: approved
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 291
  has: require(msg.sender == currentOwner || approvedHashes[currentOwner][dataHash] != 0, "GS025");
  says: v == 1 accepts an owner that sends the transaction or approved the hash on-chain
  for: [notes]
- id: ethsign
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 295
  has: currentOwner = ecrecover(keccak256(abi.encodePacked(
  says: v > 30 recovers an eth_sign signature with ecrecover
  for: [evidence-1, notes]
- id: ecdsa
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 299
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: otherwise the owner is recovered with ecrecover from the transaction hash
  for: [what, evidence-1, justification]
- id: member
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 301
  has: require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS,
    "GS026");
  says: the recovered or named address only has to be an owner
  for: [what, evidence-1, justification]
- id: sel-legacy
  selector: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  fn: isValidSignature(bytes,bytes)
  says: the singleton's code holds the legacy selector 0x20c13b0b
  for: [action, notes]
- id: sel-final
  selector: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector 0x1626ba7e is not in the singleton's code
  for: [action, notes]
- id: swap
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/base/OwnerManager.sol
  lines:
  - 94
  - 98
  has: function swapOwner( address prevOwner, address oldOwner, address newOwner ) public authorized {
  says: swapOwner replaces an owner and is authorized only
  for: [action, justification]
- id: selfauth
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/common/SelfAuthorized.sol
  line: 8
  has: require(msg.sender == address(this), "GS031");
  says: authorized means a call from the Safe itself
  for: [action, justification]
- id: threshold
  call: "0x654d8677a6a3776a70f0d453b46cf6223ad52686"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x654d8677a6a3776a70f0d453b46cf6223ad52686"
  fn: "getOwners()(address[])"
  is: ["0x22808a9daa81accdf740fc7b6da144528b1cd962", "0xf40968dccdf1d33ed6eeb40b925ead551fa2bea9", "0xac0418d311ecbe721b309a76b6de99ed7017d7d2", "0xdc0f5e3afbcf589fa58eb30ad339b46ed337ef40", "0x66dfcc242fe635f0cb0473a303298432fd1f2e37", "0x2d9483b59d0cd42b67a03afc4bc7bb750fcdae3a"]
  says: "the six owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x22808a9daa81accdf740fc7b6da144528b1cd962"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xf40968dccdf1d33ed6eeb40b925ead551fa2bea9"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xac0418d311ecbe721b309a76b6de99ed7017d7d2"
  is: delegation
  says: "this owner has an EIP-7702 delegation; its ECDSA key still signs here"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xdc0f5e3afbcf589fa58eb30ad339b46ed337ef40"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x66dfcc242fe635f0cb0473a303298432fd1f2e37"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x2d9483b59d0cd42b67a03afc4bc7bb750fcdae3a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x654d8677a6a3776a70f0d453b46cf6223ad52686"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x654d8677a6a3776a70f0d453b46cf6223ad52686"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x654d8677a6a3776a70f0d453b46cf6223ad52686"
  fn: "nonce()(uint256)"
  is: 93
  says: "the Safe has run 93 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x654d8677a6a3776a70f0d453b46cf6223ad52686"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x654d8677a6a3776a70f0d453b46cf6223ad52686"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xb82fa9f31612989525992fcfbb09ab22eff5c85a"
  fn: "balanceOf(address)(uint256)"
  args: ["0x654d8677a6a3776a70f0d453b46cf6223ad52686"]
  is: 108785237523976268612434
  says: "the Safe holds 108,785 aEthcrvUSD"
  for: [what, evidence-3]
- id: taken
  call: "0x654d8677a6a3776a70f0d453b46cf6223ad52686"
  data: "0x6a761202000000000000000000000000b82fa9f31612989525992fcfbb09ab22eff5c85a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000017094271672a7c4503520000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c30afff46483f17011ef4c5ebceb14bec4d2df5ef5c93f2b56521e73d2051a62c435d5a375b43f8b29c00441a3213f5e89a0bf21b6bbdb6869063d28bb7234f8671b1372cc4ef7d888b321a8e4914e8083d888078f098b336ec6c54e2934204be1e96f8eca66196b4370cd580ac7d0d965f481b09b43a73ea7c078fd623541442cf51bc00e084b12a5d11ccc9a4dc6a026dc96703e2bd4cab45caef4ed8d028cd2618338b79ea44f655c5df70bf8ecb450d42467e08781548293d08112d340253b48451c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x654d8677a6a3776a70f0d453b46cf6223ad52686":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the aEthcrvUSD to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x654d8677a6a3776a70f0d453b46cf6223ad52686"
  data: "0x6a761202000000000000000000000000b82fa9f31612989525992fcfbb09ab22eff5c85a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000017094271672a7c4503520000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c30afff46483f17011ef4c5ebceb14bec4d2df5ef5c93f2b56521e73d2051a62c435d5a375b43f8b29c00441a3213f5e89a0bf21b6bbdb6869063d28bb7234f8671b1372cc4ef7d888b321a8e4914e8083d888078f098b336ec6c54e2934204be1e96f8eca66196b4370cd580ac7d0d965f481b09b43a73ea7c078fd623541442cf51bc00e084b12a5d11ccc9a4dc6a026dc96703e2bd4cab45caef4ed8d028cd2618338b79ea44f655c5df70bf8ecb450d42467e08781548293d08112d340253b48451c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x654d8677a6a3776a70f0d453b46cf6223ad52686"
  data: "0x6a761202000000000000000000000000b82fa9f31612989525992fcfbb09ab22eff5c85a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000017094271672a7c4503520000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c30afff46483f17011ef4c5ebceb14bec4d2df5ef5c93f2b56521e73d2051a62c435d5a375b43f8b29c00441a3213f5e89a0bf21b6bbdb6869063d28bb7234f8671b1372cc4ef7d888b321a8e4914e8083d888078f098b336ec6c54e2934204be1e96f8eca66196b4370cd580ac7d0d965f481b09b43a73ea7c078fd623541442cf51bc00e084b12a5d11ccc9a4dc6a026dc96703e2bd4cab45caef4ed8d028cd2618338b79ea44f655c5df70bf8ecb450d42467e08781548293d08112d340253b48451c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x654d8677a6a3776a70f0d453b46cf6223ad52686":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x654d8677a6a3776a70f0d453b46cf6223ad52686"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000022808a9daa81accdf740fc7b6da144528b1cd962000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x654d8677a6a3776a70f0d453b46cf6223ad52686"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x654d8677a6a3776a70f0d453b46cf6223ad52686"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000022808a9daa81accdf740fc7b6da144528b1cd962000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0x654d8677a6a3776a70f0d453b46cf6223ad52686"]
  is: [700746588100578, 368656411450189, 184863318490457, 8199, 7899, 1558657075295411287]
  says: "Aave counts $7.0M of this Safe's deposits and $3.7M of its debt"
  for: [what, justification, notes]
- id: holds-1
  call: "0x0b925ed163218f6662a35e0f0371ac234f9e9371"
  fn: "balanceOf(address)(uint256)"
  args: ["0x654d8677a6a3776a70f0d453b46cf6223ad52686"]
  is: 3645117697727173746927
  says: "the Safe holds 3,645 aEthwstETH"
  for: [what, notes]
- id: holds-2
  call: "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"
  fn: "balanceOf(address)(uint256)"
  args: ["0x654d8677a6a3776a70f0d453b46cf6223ad52686"]
  is: 1006763834965578719243
  says: "the Safe holds 1,007 stETH"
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

This Safe runs any transaction that three of its six owners sign. All six owners are ECDSA keys. A quantum attacker who derives three of them can take what it holds, above all 3,645 aEthwstETH and 1,007 stETH, less the $3.7M it owes Aave.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x654d8677a6a3776a70f0d453b46cf6223ad52686#readProxyContract) needs three of its six owners; one of them carries an EIP-7702 delegation.
- In a simulation, three test keys in the owners' places make the Safe send all its [aEthcrvUSD](https://etherscan.io/address/0xb82fa9f31612989525992fcfbb09ab22eff5c85a?a=0x654d8677a6a3776a70f0d453b46cf6223ad52686) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x654d8677a6a3776a70f0d453b46cf6223ad52686: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 3.99 ETH + 7 priced tokens = $5,058,000, of it $3,408,836 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 3,645 aEthwstETH ($7.0M), 1,007 stETH ($1.5M), 108,785 aEthcrvUSD ($0.1M), 100,000 USDC ($100k). It owes $3.7M to Aave. `value.usd` counts ETH, the tokens our tool prices, and deposits in Aave, Spark and large vaults, net of debt. The other prices are DefiLlama's or the protocols' own at the block.
- Aave counts $7.0M of deposits against $3.7M of debt, so $3.3M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-31: the front names the largest holdings and the debt, from the scan for #6709.
- 2027-01-01: a line taken out that no check backed, on how much of a deposit can leave before the debt is repaid (#7096).
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
