---
id: stakingcontract-1e68238c-stored-bls-key
format: 2
title: Kiln staking proxy deposits stored BLS keys that exit after the fork
status: confirmed
severity: LOW
justification: "Deposits use the stored 48-byte keys; operators can add new keys and the proxy admin can upgrade the code."
category: breaks-at-activation
pattern: PQ-25
study:
as_of: 2026-12-20
block: 26670009
contract:
  address: "0x1e68238ce926dec62b3fbc99ab06eb1d85ce0270"
  name: "StakingContract"
  project: kiln
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1e68238ce926dec62b3fbc99ab06eb1d85ce0270#code
  proxy_of: "0x0a7272e8573aea8359fec143ac02aed90f822bd0"
  copies: 10
  family: "0xce199762f35b0abac79b903315669bfe07aeab73372612f830c3aee1ceb91c67"
  upgradeable: "yes"
  admin: "0xd235d4eb3a483743c506c8ab6ee50f4ebfdef4d8"
value:
  usd: 0
  whose: 
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "At the fork, stop deposits, remove stored keys not yet funded and add the validators' new keys; or upgrade the proxy to refuse BLS keys."
evidence_level: source
checks:
- id: impl-name
  source: "0x0a7272e8573aea8359fec143ac02aed90f822bd0"
  file: src/contracts/StakingContract.sol
  line: 13
  has: "contract StakingContract {"
  says: "the implementation is the StakingContract contract"
  for: [name]
- id: proxy-impl
  call: "0x1e68238ce926dec62b3fbc99ab06eb1d85ce0270"
  fn: "implementation()(address)"
  from: "0xd235d4eb3a483743c506c8ab6ee50f4ebfdef4d8"
  says: "the proxy points at the StakingContract implementation"
  for: [proxy_of]
  is: "0x0a7272e8573aea8359fec143ac02aed90f822bd0"
- id: proxy-admin
  call: "0x1e68238ce926dec62b3fbc99ab06eb1d85ce0270"
  fn: "admin()(address)"
  from: "0xd235d4eb3a483743c506c8ab6ee50f4ebfdef4d8"
  says: "the proxy's admin"
  for: [admin, justification, action]
  is: "0xd235d4eb3a483743c506c8ab6ee50f4ebfdef4d8"
- id: proxy-upgrade
  source: "0x1e68238ce926dec62b3fbc99ab06eb1d85ce0270"
  file: TUPProxy.sol
  line: 10
  has: "contract TUPProxy is TransparentUpgradeableProxy {"
  says: "the proxy is a transparent upgradeable proxy"
  for: [upgradeable, justification, action]
- id: upgrade-fn
  source: "0x1e68238ce926dec62b3fbc99ab06eb1d85ce0270"
  file: TransparentUpgradeableProxy.sol
  line: 96
  has: "function upgradeTo(address newImplementation) external ifAdmin {"
  says: "the proxy admin can replace the implementation"
  for: [upgradeable, action, justification]
- id: add-validators
  source: "0x0a7272e8573aea8359fec143ac02aed90f822bd0"
  file: src/contracts/StakingContract.sol
  line: 530
  has: "function addValidators("
  says: "an operator adds validator keys and signatures"
  for: [what, action]
- id: remove-validators
  source: "0x0a7272e8573aea8359fec143ac02aed90f822bd0"
  file: src/contracts/StakingContract.sol
  lines: [587, 603]
  has: "revert FundedValidatorDeletionAttempt();"
  says: "an operator or the admin removes stored keys that are not funded yet"
  for: [action, notes]
- id: stop-deposits
  source: "0x0a7272e8573aea8359fec143ac02aed90f822bd0"
  file: src/contracts/StakingContract.sol
  line: 741
  has: "function setDepositsStopped(bool val) external onlyAdmin {"
  says: "the contract's admin can stop deposits"
  for: [action, notes]
- id: operator-limit
  source: "0x0a7272e8573aea8359fec143ac02aed90f822bd0"
  file: src/contracts/StakingContract.sol
  lines: [798, 803]
  has: "newAvailableCount = uint32(cap - validatorFundingInfo.funded);"
  says: "added keys become available for deposits only up to the operator's limit"
  for: [notes]
- id: funded-in-order
  source: "0x0a7272e8573aea8359fec143ac02aed90f822bd0"
  file: src/contracts/StakingContract.sol
  line: 834
  has: "for (uint256 i = vfi.funded; i < vfi.funded + _validatorCount; ) {"
  says: "keys are deposited in the order they were stored, so older unfunded keys go first"
  for: [action, notes]
- id: store-keys
  source: "0x0a7272e8573aea8359fec143ac02aed90f822bd0"
  file: src/contracts/StakingContract.sol
  lines: [556, 557]
  has: "operators.value[_operatorIndex].publicKeys.push(publicKey); operators.value[_operatorIndex].signatures.push(signature);"
  says: "the contract stores each validator's key and signature"
  for: [what, evidence-1]
- id: key-48
  source: "0x0a7272e8573aea8359fec143ac02aed90f822bd0"
  file: src/contracts/StakingContract.sol
  line: 19
  has: "uint256 public constant PUBLIC_KEY_LENGTH = 48;"
  says: "stored validator keys are 48 bytes, the BLS key field"
  for: [what]
- id: pubkey-root
  source: "0x0a7272e8573aea8359fec143ac02aed90f822bd0"
  file: src/contracts/StakingContract.sol
  lines: [775, 776]
  has: "function _getPubKeyRoot(bytes memory _publicKey) internal pure returns (bytes32) { return sha256(abi.encodePacked(_publicKey, bytes16(0)));"
  says: "keys and withdrawers are indexed by the hash of the 48-byte key padded to 64 bytes"
  for: [what]
- id: deposit-path
  source: "0x0a7272e8573aea8359fec143ac02aed90f822bd0"
  file: src/contracts/StakingContract.sol
  line: 827
  has: "function _depositValidatorsOfOperator(uint256 _operatorIndex, uint256 _validatorCount) internal {"
  says: "deposits take each operator's stored keys"
  for: [what, evidence-1]
- id: read-stored
  source: "0x0a7272e8573aea8359fec143ac02aed90f822bd0"
  file: src/contracts/StakingContract.sol
  lines: [835, 836]
  has: "bytes memory publicKey = operator.publicKeys[i]; bytes memory signature = operator.signatures[i];"
  says: "the deposit reads the stored key and signature"
  for: [what, evidence-1]
- id: deposit-send
  source: "0x0a7272e8573aea8359fec143ac02aed90f822bd0"
  file: src/contracts/StakingContract.sol
  line: 881
  has: "IDepositContract(StakingContractStorageLib.getDepositContract()).deposit{value: DEPOSIT_SIZE}("
  says: "the contract deposits the stored key to the beacon chain deposit contract"
  for: [what, evidence-1]
- id: record-withdrawer
  source: "0x0a7272e8573aea8359fec143ac02aed90f822bd0"
  file: src/contracts/StakingContract.sol
  line: 841
  has: "StakingContractStorageLib.getWithdrawers().value[pubkeyRoot] = msg.sender;"
  says: "the deposit records the caller as the key's withdrawer"
  for: [what, evidence-1]
- id: exit-path
  source: "0x0a7272e8573aea8359fec143ac02aed90f822bd0"
  file: src/contracts/StakingContract.sol
  line: 721
  has: "function requestValidatorsExit(bytes calldata _publicKeys) external {"
  says: "exit requests take 48-byte validator keys"
  for: [what, evidence-2]
- id: exit-check
  source: "0x0a7272e8573aea8359fec143ac02aed90f822bd0"
  file: src/contracts/StakingContract.sol
  lines: [727, 730]
  has: "bytes32 pubKeyRoot = _getPubKeyRoot(publicKey); address withdrawer = _getWithdrawer(pubKeyRoot); if (msg.sender != withdrawer) { revert Unauthorized();"
  says: "an exit request requires the caller to be the withdrawer recorded for the supplied key's hash"
  for: [what, evidence-2]
- id: exit-event
  source: "0x0a7272e8573aea8359fec143ac02aed90f822bd0"
  file: src/contracts/StakingContract.sol
  lines: [732, 733]
  has: "_setExitRequest(pubKeyRoot, true); emit ExitRequest(withdrawer, publicKey);"
  says: "an exit request only records the request and emits an event naming the key"
  for: [evidence-2, notes]
- id: operator0
  call: "0x1e68238ce926dec62b3fbc99ab06eb1d85ce0270"
  fn: "getOperator(uint256)(address,address,uint256,uint256,uint256,uint256,bool)"
  args:
  - 0
  says: "operator 0 has added 25,909 keys and all are funded"
  for: [notes]
  is: ["0xfafcba8f8f4282c4c629a6bb4b98226a7c3e989f", "0xfafcba8f8f4282c4c629a6bb4b98226a7c3e989f", 25909, 25909, 25909, 0, false]
- id: operator0-before
  call: "0x1e68238ce926dec62b3fbc99ab06eb1d85ce0270"
  fn: "getOperator(uint256)(address,address,uint256,uint256,uint256,uint256,bool)"
  args:
  - 0
  at: 23430009
  says: "about 450 days earlier operator 0 had the same 25,909 keys, all funded"
  for: [notes]
  is: ["0xfafcba8f8f4282c4c629a6bb4b98226a7c3e989f", "0xfafcba8f8f4282c4c629a6bb4b98226a7c3e989f", 25909, 25909, 25909, 0, false]
- id: second-proxy
  call: "0x746d8a8fcab7f829fa500504f60d89c5cc1ea973"
  fn: "getOperator(uint256)(address,address,uint256,uint256,uint256,uint256,bool)"
  args:
  - 0
  says: "a second proxy sharing the implementation has 335 keys under operator 0"
  for: [notes]
  is: ["0xfafcba8f8f4282c4c629a6bb4b98226a7c3e989f", "0xfafcba8f8f4282c4c629a6bb4b98226a7c3e989f", 335, 335, 335, 0, false]
- id: spec-fork
  ref: "https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/fork.md"
  says: "at the fork each validator takes its registered XMSS key (16 zero bytes and the 32-byte key in the 48-byte field) or exits"
  for: [what, evidence-3]
- id: spec-deposit
  ref: "https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#modified-apply_pending_deposit"
  says: "a deposit naming a BLS key is credited to the key derived from it, and a new validator exits at once"
  for: [what, evidence-3]
- id: spec-before-fork
  ref: "https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/electra/beacon-chain.md#new-apply_pending_deposit"
  says: "before the fork a deposit creates a validator only with a valid BLS signature"
  for: [action, notes]
- id: project
  source: "0x0a7272e8573aea8359fec143ac02aed90f822bd0"
  file: src/contracts/StakingContract.sol
  line: 11
  has: "@author Kiln"
  says: "the verified source names Kiln as its author"
  for: [project]
- id: copy-0816df55
  storage: "0x0816df553a89c4bff7ebfd778a9706a989dd3ce3"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000000a7272e8573aea8359fec143ac02aed90f822bd0"
  says: "this proxy points at the StakingContract implementation at the block"
  for: [notes]
- id: copy-746d8a8f
  storage: "0x746d8a8fcab7f829fa500504f60d89c5cc1ea973"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000000a7272e8573aea8359fec143ac02aed90f822bd0"
  says: "this proxy points at the StakingContract implementation at the block"
  for: [notes]
- id: copy-776d522a
  code: "0x776d522a773c7faa870774fbc411f3c5efe49f0d"
  is: contract
  bytes: 23342
  says: "this address runs 23,342 bytes of code at the block"
  for: [notes]
- id: copy-776d522a-code
  bytecode: "0x776d522a773c7faa870774fbc411f3c5efe49f0d"
  has: "565b3480156107dd57600080fd5b5061030e6107ec366004615388565b613290565b3480156107fd57600080fd5b5061030e61080c3660046155b3565b61348c565b34801561081d57600080fd5b5061046c61082c3660046152ab565b6135ef565b34801561083d57600080fd5b5061030e61084c3660046152ab565b613633"
  says: "the code carries a segment of the StakingContract implementation's runtime code at the block"
  for: [notes]
- id: copy-dc71affc
  code: "0xdc71affc862fceb6ad32be58e098423a7727bebd"
  is: contract
  bytes: 23342
  says: "this address runs 23,342 bytes of code at the block"
  for: [notes]
- id: copy-dc71affc-code
  bytecode: "0xdc71affc862fceb6ad32be58e098423a7727bebd"
  has: "565b3480156107dd57600080fd5b5061030e6107ec366004615388565b613290565b3480156107fd57600080fd5b5061030e61080c3660046155b3565b61348c565b34801561081d57600080fd5b5061046c61082c3660046152ab565b6135ef565b34801561083d57600080fd5b5061030e61084c3660046152ab565b613633"
  says: "the code carries a segment of the StakingContract implementation's runtime code at the block"
  for: [notes]
- id: copy-f2f4744c
  code: "0xf2f4744c0f23f72753402ca9ddcf648dc306df25"
  is: contract
  bytes: 23342
  says: "this address runs 23,342 bytes of code at the block"
  for: [notes]
- id: copy-f2f4744c-code
  bytecode: "0xf2f4744c0f23f72753402ca9ddcf648dc306df25"
  has: "565b3480156107dd57600080fd5b5061030e6107ec366004615388565b613290565b3480156107fd57600080fd5b5061030e61080c3660046155b3565b61348c565b34801561081d57600080fd5b5061046c61082c3660046152ab565b6135ef565b34801561083d57600080fd5b5061030e61084c3660046152ab565b613633"
  says: "the code carries a segment of the StakingContract implementation's runtime code at the block"
  for: [notes]
- id: copy-c9db9bf0
  code: "0xc9db9bf0c9c8fa30b09c45233e6a2d5eeff9abf3"
  is: contract
  bytes: 23342
  says: "this address runs 23,342 bytes of code at the block"
  for: [notes]
- id: copy-c9db9bf0-code
  bytecode: "0xc9db9bf0c9c8fa30b09c45233e6a2d5eeff9abf3"
  has: "565b3480156107dd57600080fd5b5061030e6107ec366004615388565b613290565b3480156107fd57600080fd5b5061030e61080c3660046155b3565b61348c565b34801561081d57600080fd5b5061046c61082c3660046152ab565b6135ef565b34801561083d57600080fd5b5061030e61084c3660046152ab565b613633"
  says: "the code carries a segment of the StakingContract implementation's runtime code at the block"
  for: [notes]
- id: copy-bbb56e07
  code: "0xbbb56e071f33e020daeb0a1dd2249b8bbdb69fb8"
  is: contract
  bytes: 23342
  says: "this address runs 23,342 bytes of code at the block"
  for: [notes]
- id: copy-bbb56e07-code
  bytecode: "0xbbb56e071f33e020daeb0a1dd2249b8bbdb69fb8"
  has: "565b3480156107dd57600080fd5b5061030e6107ec366004615388565b613290565b3480156107fd57600080fd5b5061030e61080c3660046155b3565b61348c565b34801561081d57600080fd5b5061046c61082c3660046152ab565b6135ef565b34801561083d57600080fd5b5061030e61084c3660046152ab565b613633"
  says: "the code carries a segment of the StakingContract implementation's runtime code at the block"
  for: [notes]
- id: available
  call: "0x1e68238ce926dec62b3fbc99ab06eb1d85ce0270"
  fn: "getAvailableValidatorCount()(uint256)"
  is: 0
  says: "no stored key is available to deposit at the block"
  for: [notes]
- id: deposit-gate
  source: "0x0a7272e8573aea8359fec143ac02aed90f822bd0"
  file: src/contracts/StakingContract.sol
  lines: [905, 908]
  has: "uint256 totalAvailableValidators = StakingContractStorageLib.getTotalAvailableValidators(); uint256 depositCount = msg.value / DEPOSIT_SIZE; if (depositCount > totalAvailableValidators) { revert NotEnoughValidators();"
  says: "a deposit reverts when no stored key is available"
  for: [notes]
- id: recipient-root
  source: "0x0a7272e8573aea8359fec143ac02aed90f822bd0"
  file: src/contracts/StakingContract.sol
  lines: [928, 929]
  has: "bytes32 publicKeyRoot = _getPubKeyRoot(_publicKey); bytes32 salt = sha256(abi.encodePacked(_prefix, publicKeyRoot));"
  says: "each validator's fee and withdrawal recipient derives from the hash of its stored key, computed by the contract"
  for: [notes]
sources:
- who: "skylenet:T-01a2923c-ffd4-75ad-bc8a-f30acc5776d8"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source lines 827-881 deposit the stored 48-byte keys; the pinned pq spec exits a new validator with a BLS key at once; dormancy and the unchanged key count are read on the node"
  claims: "ead5ef254ff300e34d6bf8867ed415ff541a55041009511e06c427670512331b"
related: []
---

## What happens

This Kiln staking proxy deposits each operator's stored 48-byte keys and records withdrawers under each key's hash. At EIP-8530's fork validators take a new XMSS key or exit, so a deposit of a key stored before the fork creates a validator that exits at once.

## Evidence

- The [staking proxy](https://etherscan.io/address/0x1e68238ce926dec62b3fbc99ab06eb1d85ce0270#code) deposits each operator's stored 48-byte key and signature and records the withdrawer under the key's hash.
- An [exit request](https://etherscan.io/address/0x0a7272e8573aea8359fec143ac02aed90f822bd0#code) names the stored key, whose withdrawer check still passes, and only emits an event for the operator.
- Under the pq [fork](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/fork.md) each validator takes its registered XMSS key or exits, and a [deposit](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#modified-apply_pending_deposit) naming a BLS key creates a validator that exits at once.

## Reviewer notes

### Mechanism

StakingContract (impl 0x0a7272e8) stores each operator's validator keys and signatures: addValidators (StakingContract.sol 530) pushes each 48-byte key and 96-byte signature (556-557), keyed in operatorIndexPerValidator by _getPubKeyRoot(publicKey) = sha256(publicKey padded with 16 zero bytes) (775-776). _depositValidatorsOfOperator (827) reads the stored key and signature (835-836), deposits them through IDepositContract.deposit (881) and records the caller as the key's withdrawer under that root (841). requestValidatorsExit (721) looks up the withdrawer of each supplied 48-byte key by the same root (727-730) and reverts Unauthorized when the caller is not that withdrawer. Under the pq fork a deposit naming a BLS key goes to a validator that exits at once. An exit request naming the stored key passes and is only a flag and an event (732-733): exits do not stop. Keys are deposited in stored order (834), so an unfunded BLS key goes before any key added later: the operator or the contract's admin has to remove it first with removeValidators (587); the admin can stop deposits meanwhile (741), and raises the operator's limit so that added keys can be used (798-803). New keys belong in the list only once the fork is active, because until then a deposit still needs a BLS signature. Operators add keys with addValidators (530); the TUPProxy admin 0xd235d4eb3a483743c506c8ab6ee50f4ebfdef4d8 can upgrade the implementation (TransparentUpgradeableProxy.sol 96). At the block operator 0 has added 25,909 keys and all are funded (getOperator(0)). A second proxy 0x746d8A8F shares the implementation.

Dormant at the block: getAvailableValidatorCount() is 0, so deposits revert (905-908) until an operator adds keys. Operator 0's key count was the same about 450 days earlier, so whether any will be added before the fork is unknown; keys added before the fork and funded after it exit at once. Recipients and withdrawers use the stored key's hash, computed by the contract (928-929), so an existing validator's payouts still find their recipient.

### Checks

- eth_getCode at block 26,670,009: 2,561 bytes
- proxy and implementation both have verified source
- copies: 8 at block 26,670,009: three proxies on implementation 0x0a7272e8 and five direct deployments of its 23,342-byte code

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26670009.
- 2026-12-20: judgment written for issue #3917.
- 2026-12-20: #3950: second reader; dropped the claim that exits stop.
- 2026-12-20: #3983: the nobody-acting question answered (dormant at the block).
- 2026-12-20: copies settled to 8, each address backed by a check at the block.
- 2026-12-22: #4241: read against the source and the pq specification, and confirmed. Action corrected: unfunded BLS keys have to be removed and new keys added at the fork, not before it. The note that operators add keys routinely is dropped.
