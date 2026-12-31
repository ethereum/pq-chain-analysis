---
id: gnosissafe-cafef00d-admin-owner-keys
format: 2
title: "Three forged keys can empty Mantle's bridge through SP1's PLONK gateway"
status: candidate
severity: MEDIUM
justification: "Two owner keys and one of each app's sender take its pool; the owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xcafef00d348adbd57c37d1b77e0619c6244c6878"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xcafef00d348adbd57c37d1b77e0619c6244c6878#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: 
  admin:
value:
  usd: 391729062
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Swap each owner of this Safe for a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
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
  call: "0xcafef00d348adbd57c37d1b77e0619c6244c6878"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0xcafef00d348adbd57c37d1b77e0619c6244c6878"
  fn: "getOwners()(address[])"
  is: ["0xbab2c2af5b91695e65955da60d63ad1b2ae81126", "0x72ff26d9517324eefa89a48b75c5df41132c4f54", "0x9395e83720bf2d8ac6435f9c520b48e289cb8885"]
  says: "the three owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0xbab2c2af5b91695e65955da60d63ad1b2ae81126"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2
  code: "0x72ff26d9517324eefa89a48b75c5df41132c4f54"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0x9395e83720bf2d8ac6435f9c520b48e289cb8885"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-1-live
  nonce: "0xbab2c2af5b91695e65955da60d63ad1b2ae81126"
  min: 140
  says: "this key has sent 140 transactions, so it is live"
  for: [action, notes]
- id: owner-3-live
  nonce: "0x9395e83720bf2d8ac6435f9c520b48e289cb8885"
  min: 4
  says: "this key has sent 4 transactions, so it is live"
  for: [action, notes]
- id: nonce
  call: "0xcafef00d348adbd57c37d1b77e0619c6244c6878"
  fn: "nonce()(uint256)"
  is: 18
  says: "the Safe has run 18 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0xcafef00d348adbd57c37d1b77e0619c6244c6878"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: no-modules
  call: "0xcafef00d348adbd57c37d1b77e0619c6244c6878"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled on the Safe"
  for: [notes]
- id: no-guard
  storage: "0xcafef00d348adbd57c37d1b77e0619c6244c6878"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: controls
  call: "0x3b6041173b80e77f038f3f2c0f9744f04837185e"
  fn: "owner()(address)"
  is: "0xcafef00d348adbd57c37d1b77e0619c6244c6878"
  says: "this Safe owns SP1's PLONK gateway"
  for: [what, evidence-2, justification]
- id: order
  call: "0x3b6041173b80e77f038f3f2c0f9744f04837185e"
  data: "0x8c95ff1e000000000000000000000000b69f2584cbcff99a58c4e7002e8b89af54a6f4e2"
  from: "0xcafef00d348adbd57c37d1b77e0619c6244c6878"
  is: "0x"
  says: "the Safe can add a route to another verifier at once"
  for: [what, evidence-2, notes]
- id: order-stranger
  call: "0x3b6041173b80e77f038f3f2c0f9744f04837185e"
  data: "0x8c95ff1e000000000000000000000000b69f2584cbcff99a58c4e7002e8b89af54a6f4e2"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: add
  source: "0x3b6041173b80e77f038f3f2c0f9744f04837185e"
  file: "src/SP1VerifierGateway.sol"
  line: 48
  has: "route.verifier = verifier;"
  says: "the owner names the verifier, and nothing checks what it accepts"
  for: [what, evidence-2, notes]
- id: route-by-proof
  source: "0x3b6041173b80e77f038f3f2c0f9744f04837185e"
  file: "src/SP1VerifierGateway.sol"
  line: 25
  has: "bytes4 selector = bytes4(proofBytes[:4]);"
  says: "whoever sends the proof picks the route by its first four bytes"
  for: [what, evidence-2, notes]
- id: controls-groth16
  call: "0x397a5f7f3dbd538f23de225b51f532c34448da9b"
  fn: "owner()(address)"
  is: "0xcafef00d348adbd57c37d1b77e0619c6244c6878"
  says: "it owns SP1's Groth16 gateway too"
  for: [notes]
- id: mantle-asks
  call: "0x31d543e7be1da6efdc2206ef7822879045b9f481"
  fn: "verifier()(address)"
  is: "0x3b6041173b80e77f038f3f2c0f9744f04837185e"
  says: "Mantle's state oracle checks its proofs with this gateway"
  for: [what, evidence-3, notes]
- id: mantle-sender
  call: "0x31d543e7be1da6efdc2206ef7822879045b9f481"
  fn: "approvedProposers(address)(bool)"
  args: ["0xbc6ff929c644e4293f87df0da8387670cddc0834"]
  is: true
  says: "0xbc6ff929 may send states to that oracle"
  for: [what, justification, notes]
- id: mantle-key
  code: "0xbc6ff929c644e4293f87df0da8387670cddc0834"
  is: empty
  says: "it has no code: a plain ECDSA key"
  for: [what, justification, notes]
- id: derive-asks
  call: "0xd330145c17fb6ef2a21acf1275ce683a305f58bb"
  fn: "verifier()(address)"
  is: "0x3b6041173b80e77f038f3f2c0f9744f04837185e"
  says: "Derive's exchange checks its batches with this gateway"
  for: [what, evidence-3, notes]
- id: derive-sender
  call: "0xd330145c17fb6ef2a21acf1275ce683a305f58bb"
  fn: "batchSubmitter()(address)"
  is: "0x000000c88c2c8a7f8317783f2268eb2b9b41257e"
  says: "0x000000c8 alone may send those batches"
  for: [what, justification, notes]
- id: derive-key
  code: "0x000000c88c2c8a7f8317783f2268eb2b9b41257e"
  is: empty
  says: "it has no code: a plain ECDSA key"
  for: [what, justification, notes]
- id: celo-game
  call: "0xfbac162162f4009bb007c6debc36b1dac10af683"
  fn: "gameImpls(uint32)(address)"
  args: [42]
  is: "0x1736c1014bdca32abe1bd67762ba97673701ede7"
  says: "Celo settles its states with this contract"
  for: [what, evidence-3, notes]
- id: celo-asks
  call: "0x1736c1014bdca32abe1bd67762ba97673701ede7"
  fn: "sp1Verifier()(address)"
  is: "0x3b6041173b80e77f038f3f2c0f9744f04837185e"
  says: "which checks proofs with this gateway"
  for: [what, evidence-3, notes]
- id: celo-sender
  call: "0x2c4e8f333224139193790fb27fc99b926061d889"
  fn: "isAllowedProposer(address)(bool)"
  args: ["0x0b7de3f505ad7fc9b38207cd8e2adc7a604bfe62"]
  is: true
  says: "0x0b7de3f5 may post states for Celo"
  for: [what, justification, notes]
- id: celo-key
  code: "0x0b7de3f505ad7fc9b38207cd8e2adc7a604bfe62"
  is: empty
  says: "it has no code: a plain ECDSA key"
  for: [what, justification, notes]
- id: avail-asks
  call: "0x02993cdc11213985b9b13224f3af289f03bf298d"
  fn: "verifier()(address)"
  is: "0x3b6041173b80e77f038f3f2c0f9744f04837185e"
  says: "the light client of Avail's bridge checks its proofs with this gateway"
  for: [notes]
- id: avail-sender
  call: "0x02993cdc11213985b9b13224f3af289f03bf298d"
  fn: "approvedRelayers(address)(bool)"
  args: ["0x61ab85bae30435f43a276d51968d3fa947093966"]
  is: true
  says: "0x61ab85ba may send those proofs"
  for: [notes]
- id: app-value
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xad92fa18eb74e46db844240623124bf46589db4c"]
  is: 88894751805966224060
  says: "chain 4153's portal holds 88.89 ETH"
  for: [notes]
- id: mantle-eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xc54cb22944f2be476e02decfcd7e3e7d3e15a8fb"]
  is: 137525644611391594201551
  says: "Mantle's portal holds 137,525.64 ETH"
  for: [what, evidence-3, whose, notes]
- id: run-derive-celo
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/650fc287a830a843e105a851cb1de4243a2219e2/admin-safes/output-sp1-derive-celo.txt"
  says: "the same route on Derive's vault and on Celo's bridge and portal"
  for: [what, evidence-3, justification, whose, notes]
- id: run-avail
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/650fc287a830a843e105a851cb1de4243a2219e2/admin-safes/output-sp1-avail.txt"
  says: "the same route mints AVAIL without limit, with the relayer key"
  for: [notes]
- id: taken-over
  call: "0xcafef00d348adbd57c37d1b77e0619c6244c6878"
  data: "0x6a7612020000000000000000000000003b6041173b80e77f038f3f2c0f9744f04837185e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000248c95ff1e000000000000000000000000b69f2584cbcff99a58c4e7002e8b89af54a6f4e20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000827d9ab4b42bfee23aba7259c4fee382f73fe62be4ecab7c8a29406ecfc06da69d370838ac882239964eb6c2e6e990c8c9bfcfc0a0deb5d087c34caf9a0d6cab9f1be7cd248b433275e07202d76373153d12ac4d641ce3fc9d91f93eda027dbbb1934654e9fae1a68f62698d73528b1697690cdd60f2616180fd14a58416f636e4501c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xcafef00d348adbd57c37d1b77e0619c6244c6878":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys as owners, the Safe gives the order"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xcafef00d348adbd57c37d1b77e0619c6244c6878"
  data: "0x6a7612020000000000000000000000003b6041173b80e77f038f3f2c0f9744f04837185e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000248c95ff1e000000000000000000000000b69f2584cbcff99a58c4e7002e8b89af54a6f4e20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000827d9ab4b42bfee23aba7259c4fee382f73fe62be4ecab7c8a29406ecfc06da69d370838ac882239964eb6c2e6e990c8c9bfcfc0a0deb5d087c34caf9a0d6cab9f1be7cd248b433275e07202d76373153d12ac4d641ce3fc9d91f93eda027dbbb1934654e9fae1a68f62698d73528b1697690cdd60f2616180fd14a58416f636e4501c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same order is refused"
  for: [notes]
- id: one-short
  call: "0xcafef00d348adbd57c37d1b77e0619c6244c6878"
  data: "0x6a7612020000000000000000000000003b6041173b80e77f038f3f2c0f9744f04837185e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000248c95ff1e000000000000000000000000b69f2584cbcff99a58c4e7002e8b89af54a6f4e20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000827d9ab4b42bfee23aba7259c4fee382f73fe62be4ecab7c8a29406ecfc06da69d370838ac882239964eb6c2e6e990c8c9bfcfc0a0deb5d087c34caf9a0d6cab9f1be7cd248b433275e07202d76373153d12ac4d641ce3fc9d91f93eda027dbbb1934654e9fae1a68f62698d73528b1697690cdd60f2616180fd14a58416f636e4501c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xcafef00d348adbd57c37d1b77e0619c6244c6878":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused too"
  for: [notes]
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/650fc287a830a843e105a851cb1de4243a2219e2/admin-safes/output-sp1-gateway.txt"
  says: "the run on a fork: two test keys, and what they take"
  for: [what, evidence-3, justification, whose, notes]
- id: run-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/650fc287a830a843e105a851cb1de4243a2219e2/admin-safes/Sp1Route.t.sol"
  says: "the test that made it"
  for: [notes]
- id: swap-run
  call: "0xcafef00d348adbd57c37d1b77e0619c6244c6878"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000bab2c2af5b91695e65955da60d63ad1b2ae81126000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xcafef00d348adbd57c37d1b77e0619c6244c6878"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0xcafef00d348adbd57c37d1b77e0619c6244c6878"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000bab2c2af5b91695e65955da60d63ad1b2ae81126000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: [sp1verifiergateway-3b604117-plonk-gateway-frozen-routes, opsuccinctl2outputoracle-31d543e7-sp1-proof-release, spotvault-2e7df4fa-sp1-proof-release, optimismportal2-c5c5d157-snark-proof-release, availbridgev1-054fd961-snark-proof-release, sp1verifiergateway-397a5f7f-sp1-gateway-route]
---

## What happens

This Safe picks the verifiers behind SP1's PLONK gateway. With two of its three ECDSA keys, a quantum attacker adds one that accepts any proof. With one key more for each app, it then takes the funds of Mantle, Derive and Celo, about $392 million, within hours to seven days.

## Evidence

- [This Safe](https://etherscan.io/address/0xcafef00d348adbd57c37d1b77e0619c6244c6878#readProxyContract) needs two of its three owners, all ECDSA keys.
- It owns [the gateway](https://etherscan.io/address/0x3b6041173b80e77f038f3f2c0f9744f04837185e#code), where the owner can add any verifier at once and whoever sends a proof picks the route.
- In [a run on a fork](https://github.com/ethereum/pq-chain-analysis/blob/650fc287a830a843e105a851cb1de4243a2219e2/admin-safes/output-sp1-gateway.txt), two test keys add the route and Mantle pays all its 137,525.64 ETH. [Derive and Celo](https://github.com/ethereum/pq-chain-analysis/blob/650fc287a830a843e105a851cb1de4243a2219e2/admin-safes/output-sp1-derive-celo.txt) pay on it too. With one key they refuse.

## Reviewer notes

### Mechanism

addRoute takes any contract as a verifier and files it under the four bytes that contract gives. A proof with those bytes then passes for every app that asks this gateway. Each app takes proofs only from its own sender, a plain key, so three forged keys are needed per app. Adding a post-quantum verifier there doesn't close this way, because the attacker adds its own next to it.

- Mantle: its proposer's key, then 12 hours. The challenger can delete the state meanwhile.
- Derive: its submitter's key. $2 million leave at once and about $1 million an hour after; a pause stops it.
- Celo: a proposer's key, then seven days, in which its guardian can stop it.
- Avail: a relayer's key mints any amount of AVAIL at once.

Rating: the owners can swap to post-quantum signer contracts in place. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xcafef00d348adbd57c37d1b77e0619c6244c6878: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- `value.usd`, by the tool's prices: Mantle's portal and bridge $296,597,208, Derive's vault $93,508,976, Celo's bridge $1,486,592, chain 4153's portal $136,286. Each is counted once, and their own cards count it too. MNT, CELO (999.8 million in Celo's portal) and AVAIL have no price there.
- Chain 4153 runs the same kind of game as Celo; it wasn't run. Taiko asks this gateway too, but needs an SGX key and a prover's key besides: not counted.
- The Safe also owns SP1's Groth16 gateway 0x397a5f7f, with the same function.
- Nothing stands between the owners and the fix: no module, no guard, no owner that is a contract, and swap-run shows the swap. Two of the three owners have sent transactions of their own, which shows their public keys.

### History

- 2026-12-31: found by reading who controls the contracts of the cards on main (#209).
