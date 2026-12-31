---
id: gnosissafe-cafef00d-admin-owner-keys
format: 2
title: "Three forged keys can empty Mantle's bridge through SP1's PLONK gateway"
status: confirmed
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
- id: freeze-source
  source: "0x3b6041173b80e77f038f3f2c0f9744f04837185e"
  file: "src/SP1VerifierGateway.sol"
  line: 54
  has: "function freezeRoute(bytes4 selector) external onlyOwner {"
  says: "the gateway's owner, and only it, can freeze a route"
  for: [what, notes]
- id: freeze-verify
  source: "0x3b6041173b80e77f038f3f2c0f9744f04837185e"
  file: "src/SP1VerifierGateway.sol"
  line: 30
  has: "revert RouteIsFrozen(selector);"
  says: "a frozen route refuses proofs"
  for: [notes]
- id: freeze-missing
  source: "0x3b6041173b80e77f038f3f2c0f9744f04837185e"
  file: "src/SP1VerifierGateway.sol"
  line: 57
  has: "revert RouteNotFound(selector);"
  says: "a freeze needs an existing route"
  for: [notes]
- id: no-unfreeze
  selector: "0x3b6041173b80e77f038f3f2c0f9744f04837185e"
  fn: "unfreezeRoute(bytes4)"
  absent: true
  says: "the gateway has no function to unfreeze a route"
  for: [notes]
- id: freeze-safe
  call: "0x3b6041173b80e77f038f3f2c0f9744f04837185e"
  data: "0x814856f45a093a2f00000000000000000000000000000000000000000000000000000000"
  from: "0xcafef00d348adbd57c37d1b77e0619c6244c6878"
  is: "0x"
  says: "the Safe can freeze a route at once"
  for: [notes]
- id: freeze-stranger
  call: "0x3b6041173b80e77f038f3f2c0f9744f04837185e"
  data: "0x814856f45a093a2f00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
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
- id: mantle-challenger
  call: "0x31d543e7be1da6efdc2206ef7822879045b9f481"
  fn: "challenger()(address)"
  is: "0x2f44bd2a54ac3fb20cd7783cf94334069641dac9"
  says: "Mantle's challenger, which can delete a state, is 0x2f44bd2a"
  for: [notes]
- id: mantle-guardian
  call: "0xc54cb22944f2be476e02decfcd7e3e7d3e15a8fb"
  fn: "GUARDIAN()(address)"
  is: "0x2f44bd2a54ac3fb20cd7783cf94334069641dac9"
  says: "the portal's guardian is the same account, which can pause"
  for: [notes]
- id: mantle-paused
  call: "0xc54cb22944f2be476e02decfcd7e3e7d3e15a8fb"
  fn: "paused()(bool)"
  is: false
  says: "the portal is not paused"
  for: [notes]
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
- id: derive-pause
  source: "0xda213f6af45a7d6dc728bab03fa4a1d81ff2b418"
  file: "WithdrawalOutbox.sol"
  line: 189
  has: "if (!pausers[msg.sender] && msg.sender != guardian && msg.sender != owner()) revert NotPauser();"
  says: "a pauser, the guardian or the owner can pause payouts"
  for: [notes]
- id: derive-guardian
  call: "0x7c743d79c9c595ce332314503d84cbbb4e85fa63"
  fn: "guardian()(address)"
  is: "0x682cd085ac63739a9f44e069e91bb6aa09a312e8"
  says: "the outbox's guardian is 0x682cd085"
  for: [notes]
- id: derive-owner
  call: "0x7c743d79c9c595ce332314503d84cbbb4e85fa63"
  fn: "owner()(address)"
  is: "0x62c004a89edbd7becbdf54e14779b7e7f5b390f7"
  says: "its owner is Safe 0x62c004a8"
  for: [notes]
- id: derive-paused
  call: "0x7c743d79c9c595ce332314503d84cbbb4e85fa63"
  fn: "paused()(bool)"
  is: false
  says: "payouts are not paused"
  for: [notes]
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
- id: celo-guardian
  call: "0xc5c5d157928bdbd2acf6d0777626b6c75a9eaedc"
  fn: "guardian()(address)"
  is: "0x9eb44da23433b5caa1c87e35594d15fceb08d34d"
  says: "Celo's guardian is Safe 0x9eb44da2"
  for: [notes]
- id: celo-guardian-threshold
  call: "0x9eb44da23433b5caa1c87e35594d15fceb08d34d"
  fn: "getThreshold()(uint256)"
  is: 6
  says: "the guardian Safe acts on six signatures"
  for: [notes]
- id: celo-paused
  call: "0xc5c5d157928bdbd2acf6d0777626b6c75a9eaedc"
  fn: "paused()(bool)"
  is: false
  says: "the portal is not paused"
  for: [notes]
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
- id: avail-pause
  source: "0x737539737b44493f65c17eafe165197b6410d254"
  file: "src/AvailBridgeV1.sol"
  lines: [112, 116]
  has: "function setPaused(bool status) external onlyRole(PAUSER_ROLE) {"
  says: "the bridge's pauser can stop transfers"
  for: [notes]
- id: avail-freeze
  source: "0xc6217f1549cab6f22ac4ac56d42e6c248731a33d"
  file: "src/SP1Vector.sol"
  lines: [145, 147]
  has: "function updateFreeze(bool _freeze) external onlyGuardian {"
  says: "the light client's guardian can freeze it"
  for: [notes]
- id: avail-paused
  call: "0x054fd961708d8e2b9c10a63f6157c74458889f0a"
  fn: "paused()(bool)"
  is: false
  says: "the bridge is not paused"
  for: [notes]
- id: avail-admin
  call: "0x054fd961708d8e2b9c10a63f6157c74458889f0a"
  fn: "defaultAdmin()(address)"
  is: "0x45828180bbe489350d621d002968a0585406d487"
  says: "the bridge's admin is the timelock 0x45828180"
  for: [notes]
- id: app-value
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xad92fa18eb74e46db844240623124bf46589db4c"]
  is: 88894751805966224060
  says: "chain 4153's portal holds 88.89 ETH"
  for: [notes]
- id: c4153-factory
  call: "0xad92fa18eb74e46db844240623124bf46589db4c"
  fn: "disputeGameFactory()(address)"
  is: "0x6a4139810986cf13408330e14c4ac9daf0511aa3"
  says: "chain 4153's portal settles withdrawals on games from the factory 0x6a413981"
  for: [notes]
- id: c4153-type
  call: "0xad92fa18eb74e46db844240623124bf46589db4c"
  fn: "respectedGameType()(uint32)"
  is: 42
  says: "the portal accepts games of type 42"
  for: [notes]
- id: c4153-game
  call: "0x6a4139810986cf13408330e14c4ac9daf0511aa3"
  fn: "gameImpls(uint32)(address)"
  args: [42]
  is: "0xbf60dbc272833cd25f0426983c3175c32c8e5a7a"
  says: "the factory builds type-42 games from 0xbf60dbc2"
  for: [notes]
- id: c4153-gateway
  call: "0xbf60dbc272833cd25f0426983c3175c32c8e5a7a"
  fn: "sp1Verifier()(address)"
  is: "0x3b6041173b80e77f038f3f2c0f9744f04837185e"
  says: "that game checks its proofs through this gateway"
  for: [notes]
- id: c4153-guardian
  call: "0xad92fa18eb74e46db844240623124bf46589db4c"
  fn: "guardian()(address)"
  is: "0x03b85faa108c10f6effec1d91954de99da32fb46"
  says: "chain 4153's guardian is 0x03b85faa"
  for: [notes]
- id: c4153-paused
  call: "0xad92fa18eb74e46db844240623124bf46589db4c"
  fn: "paused()(bool)"
  is: false
  says: "the portal is not paused"
  for: [notes]
- id: taiko-gateway
  call: "0x73a0db393ef87ce781ac7957be10d6628432100f"
  fn: "sp1RemoteVerifier()(address)"
  is: "0x3b6041173b80e77f038f3f2c0f9744f04837185e"
  says: "Taiko's SP1Verifier checks proofs through this gateway"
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
reviews:
- who: "skylenet:T-01a2c9f8-2568-7686-b8d3-a18a7f0e29c5, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 2-of-3 Safe, three plain-key owners; owns SP1's PLONK gateway and can add or freeze routes; no module or guard; two test keys add a route and the fork runs take Mantle, Derive and Celo pools; whose users stated; action matches Safe 1.3.0."
  claims: "6e74dd4e636371c63640a851a87bb2f9feb7b4d64812f2814d7982f7739977bc"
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

addRoute takes any contract as a verifier under the four bytes it gives; a proof with those bytes passes for every app that asks this gateway. Each app takes proofs only from its own sender, a plain key, so three forged keys are needed per app. A post-quantum verifier added there doesn't close this, as the attacker adds its own next to it.

The gateway's owner, this Safe, can also freeze a route; a frozen route never reopens. freezeRoute is owner-only and needs an existing route, so the same two forged keys add or freeze it; no other account can, and there is no guardian.

- Mantle: its proposer's key, then 12 hours; challenger 0x2f44bd2a can delete the state and, as guardian, pause.
- Derive: its submitter's key; $2M at once, then about $1M an hour; a pauser, guardian 0x682cd085 or owner Safe 0x62c004a8 can pause.
- Celo: a proposer's key, then seven days; guardian Safe 0x9eb44da2 (six signatures) can blacklist the game or pause.
- Avail: a relayer's key mints any amount of AVAIL at once; the bridge's pauser can pause, its light client's guardian freeze.
- Chain 4153: same type-42 game and gateway, guardian 0x03b85faa; not run.

Rating: the owners can swap to post-quantum signer contracts in place. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xcafef00d348adbd57c37d1b77e0619c6244c6878: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- `value.usd`, by the tool's prices: Mantle's portal and bridge $296,597,208, Derive's vault $93,508,976, Celo's bridge $1,486,592, chain 4153's portal $136,286, each counted once; MNT, CELO (999.8M in Celo's portal) and AVAIL unpriced.
- Chain 4153 runs the same type-42 game (guardian 0x03b85faa, not paused); Taiko asks too but needs an SGX key and a prover's key: not counted. Owns SP1's Groth16 gateway 0x397a5f7f too.
- Whose money: users' deposits in Mantle's portal and bridge, Derive's vault, Celo's bridge and chain 4153's portal, paid out by a forged route; the Safe holds none.
- The Mantle run takes all 137,525.64 ETH, 345,966,504 MNT, 26,568.44 mETH, 4,989.84 XAUt, 15,095,191.66 USDC and 7,867,441.86 USDT; 5.03 USDC and 14.04 USDT stay.
- Guards read: Mantle 0x2f44bd2a, Derive 0x682cd085/0x62c004a8, Celo 0x9eb44da2 (6 sigs), chain 4153 0x03b85faa, all unpaused; Avail pauser and guardian.
- Nothing stands between the owners and the fix: no module, no guard, no contract owner; swap-run shows the swap. Two owners have sent transactions, showing their public keys.

### History

- 2026-12-31: found by reading who controls the contracts of the cards on main (#209).
