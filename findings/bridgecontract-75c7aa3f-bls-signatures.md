---
id: bridgecontract-75c7aa3f-bls-signatures
format: 2
title: WGNK bridge releases funds on BLS12-381 group keys a quantum computer recovers
status: confirmed
severity: MEDIUM
justification: "Once opened, forged group keys pay out and mint; unopened, its owner can still pay out behind a one-time key."
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x75c7aa3f81533b870cabf97d00330f448f0c719a"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x75c7aa3f81533b870cabf97d00330f448f0c719a#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xc0ef863b1c566f82da3cd2dd083c6716963452bf"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
  last:
impact: funds-loss
action: "Don't open the bridge with a BLS group key; pay out what it holds behind an owner contract with a post-quantum check."
evidence_level: executed
checks:
- id: withdraw
  source: "0x75c7aa3f81533b870cabf97d00330f448f0c719a"
  file: BridgeContract.sol
  line: 1449
  has: "function withdraw(WithdrawalCommand calldata cmd) external nonReentrant onlyNormalOperation {"
  says: withdraw releases ETH or tokens on a signed command
  for: [what, evidence-1]
- id: sig
  source: "0x75c7aa3f81533b870cabf97d00330f448f0c719a"
  file: BridgeContract.sol
  line: 1480
  has: "if (!_verifyBLSSignature(groupKey, messageHash, cmd.signature)) {"
  says: the command needs the epoch group's BLS signature
  for: [what, evidence-1]
- id: pay
  source: "0x75c7aa3f81533b870cabf97d00330f448f0c719a"
  file: BridgeContract.sol
  line: 1497
  has: "IERC20(cmd.tokenContract).safeTransfer(cmd.recipient, cmd.amount);"
  says: a verified withdrawal pays the signed recipient
  for: [what, evidence-1]
- id: mint
  source: "0x75c7aa3f81533b870cabf97d00330f448f0c719a"
  file: BridgeContract.sol
  line: 1551
  has: "_mint(cmd.recipient, cmd.amount);"
  says: mintWithSignature mints WGNK on the same kind of signature
  for: [what, evidence-1]
- id: rotate
  source: "0x75c7aa3f81533b870cabf97d00330f448f0c719a"
  file: BridgeContract.sol
  line: 1426
  has: "require(_verifyTransitionSignature(prevGroupKeyStruct, newGroupKeyStruct, validationSig, epochId - 1), \"Invalid transition signature\");"
  says: a new epoch's key is accepted on the previous group's signature
  for: [notes]
- id: pairing
  bytecode: "0x75c7aa3f81533b870cabf97d00330f448f0c719a"
  has: "600f6001600160a01b"
  says: the code calls the BLS12-381 pairing precompile 0x0f
  for: [what]
- id: no-proxy
  storage: "0x75c7aa3f81533b870cabf97d00330f448f0c719a"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: not an EIP-1967 proxy
  for: [justification, action]
- id: gonka-chain
  call: "0x75c7aa3f81533b870cabf97d00330f448f0c719a"
  fn: "GONKA_CHAIN_ID()(bytes32)"
  is: "0x27c767b59757cbc34932bb1e316f012a7360878c0b48ddd99ea1db3e6b3a63fb"
  says: the bridge's source chain is the Gonka chain
  for: [notes]
- id: wrapped-gonka
  source: "0x75c7aa3f81533b870cabf97d00330f448f0c719a"
  file: BridgeContract.sol
  line: 1308
  has: 'constructor(bytes32 _gonkaChainId, bytes32 _ethereumChainId) ERC20("Wrapped Gonka", "WGNK") {'
  says: the contract is the WGNK token of the Gonka bridge
  for: [notes]
- id: no-supply
  call: "0x75c7aa3f81533b870cabf97d00330f448f0c719a"
  fn: "totalSupply()(uint256)"
  is: 0
  says: no WGNK has been minted at the block
  for: [notes]
- id: "owner-hands-over"
  call: "0x75c7aa3f81533b870cabf97d00330f448f0c719a"
  fn: "transferOwnership(address)()"
  args: ["0xca11bde05977b3631167028862be2a173976ca11"]
  from: "0xc0ef863b1c566f82da3cd2dd083c6716963452bf"
  is: []
  at: 26700000
  says: "the owner can hand its role to a contract"
  for:
  - justification
  - action
  - notes
- id: "owner-key-set"
  source: "0x75c7aa3f81533b870cabf97d00330f448f0c719a"
  file: "BridgeContract.sol"
  lines: [1346, 1349]
  has: ") external onlyOwner onlyAdminControl {"
  says: "while the bridge is closed, only the owner installs a group key"
  for:
  - justification
  - action
  - notes
- id: "owner-opens"
  source: "0x75c7aa3f81533b870cabf97d00330f448f0c719a"
  file: "BridgeContract.sol"
  line: 1381
  has: "function resetToNormalOperation() external onlyOwner onlyAdminControl {"
  says: "only the owner opens it again"
  for:
  - justification
  - action
  - notes
- id: "state-now"
  call: "0x75c7aa3f81533b870cabf97d00330f448f0c719a"
  fn: "getCurrentState()(uint8)"
  is: 0
  at: 26716000
  says: "the bridge is closed: it was never opened"
  for: [justification, action, notes]
- id: "latest-epoch"
  call: "0x75c7aa3f81533b870cabf97d00330f448f0c719a"
  fn: "epochMeta()(uint64,uint64,uint8,uint120)"
  is: [0, 1778695211, 0, 0]
  at: 26716000
  says: "no group key was ever set"
  for: [justification, action, notes]
- id: "route-run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/2e90895877ee49d74ca89296b3890e5380ada107/gonka-bridges/README.md"
  says: "the route on a fork: set a key, wait 30 days closed, pay in one transaction; that key then refused"
  for: [justification, action, notes]
- id: "epoch-1-refused"
  call: "0x75c7aa3f81533b870cabf97d00330f448f0c719a"
  data: "0x969731f6000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000024aa2b2f08f0a91260805272dc51051c6e47ad4fa403b02b4510b647ae3d1770bac0326a805bbefd48056c8c121bdb80000000000000000000000000000000013e02b6052719f607dacd3a088274f65596bd0d09920b61ab5da61bbdc7f5049334cf11213945d57e5ac7d055d042b7e000000000000000000000000000000000ce5d527727d6e118cc9cdc6da2e351aadfd9baa8cbdd3a76d429a695160d12c923ac9cc3baca289e193548608b82801000000000000000000000000000000000606c4a02ea734cc32acd2b02bc28b99cb3e287e85a763af267492ab572e99ab3f370d275cec1da1aaa9075ff05f79be00000000000000000000000000000000000000000000000000000000000000801111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "0x2745ed2e"
  at: 26716000
  says: "while the bridge has no key, nobody can submit a first epoch (BridgeNotOperational)"
  for: [justification, action, notes]
- id: "epoch-2-refused"
  call: "0x75c7aa3f81533b870cabf97d00330f448f0c719a"
  data: "0x969731f6000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000024aa2b2f08f0a91260805272dc51051c6e47ad4fa403b02b4510b647ae3d1770bac0326a805bbefd48056c8c121bdb80000000000000000000000000000000013e02b6052719f607dacd3a088274f65596bd0d09920b61ab5da61bbdc7f5049334cf11213945d57e5ac7d055d042b7e000000000000000000000000000000000ce5d527727d6e118cc9cdc6da2e351aadfd9baa8cbdd3a76d429a695160d12c923ac9cc3baca289e193548608b82801000000000000000000000000000000000606c4a02ea734cc32acd2b02bc28b99cb3e287e85a763af267492ab572e99ab3f370d275cec1da1aaa9075ff05f79be00000000000000000000000000000000000000000000000000000000000000801111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "0x2745ed2e"
  at: 26716000
  says: "nor a later one, so nobody can block the owner's route"
  for: [justification, action, notes]
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw and mintWithSignature check the epoch group's BLS12-381 signature (BridgeContract.sol:1480) before paying or minting; not a proxy, and the four copies hold 0 ETH and 0 WGNK."
  claims: "da981cf286e8f3f94b57f814d4f66948f648fa679c4fcede0094a362e179939e"
- who: "CPerezz:census-01a28342-StampG, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Never opened: state 0, no epoch, 0 ETH and 0 supply (node, 26588000 and 26716000). submitGroupKey needs NORMAL (line 1406), only the owner opens, so nothing blocks the owner route; MEDIUM follows."
  claims: "a142a629f792c18cc902f13459ac8c79d1743ed049f24151d5368cd70078561c"
related: []
---

## What happens

This bridge contract holds bridged ETH and tokens and mints its wrapped WGNK token on commands signed by an epoch's
BLS12-381 group key. A quantum computer recovers the group's secret key from its public key and signs withdrawals
and mints of anything.

## Evidence

- In the [source](https://eth.blockscout.com/address/0x75c7aa3f81533b870cabf97d00330f448f0c719a?tab=contract), withdraw and mintWithSignature run `_verifyBLSSignature` against the epoch's group key, then pay or mint to the signed recipient.

## Reviewer notes

### Mechanism

withdraw (BridgeContract.sol 1449-1511) checks the epoch, the request id and the group's BLS signature over the
command, then sends ETH or tokens; mintWithSignature (1513-1559) mints WGNK the same way. submitGroupKey accepts the next
epoch's key on a transition signature by the previous group; setGroupKey (owner) works only in admin-control mode after
a timeout. Not a proxy. Four addresses run this identical code, each filed on its own. It still takes ETH in. Rated MEDIUM (step 3; the owner's census session, 2026-12-26; the one-time-signer route, the owner, 2026-12-26): the owner can fix it.

The fix: the bridge was never opened and holds no key, so nothing can be forged yet. The owner hands its role to a contract with a post-quantum check of its own. That contract sets a made-up group key, waits 30 days with the bridge closed, then reopens, pays and closes in one transaction. Run on a fork from block 26,716,000: a user was paid, and the key was refused before and after. This ends if the owner opens the bridge with the network's key: it then can't be closed within 30 days of an epoch, and the key of any stored epoch pays out.

### Checks

- Block 26,588,000: the source lines (Blockscout), the pairing marker, no implementation slot; the scaffold's value.
- Activity from XATU traces.

### History

- 2026-12-09: filed from issue #415 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
- 2026-12-09: both questions answered from the source and the chain: the group is the Gonka chain's validators. The contract is WGNK, "Wrapped Gonka", with GONKA_CHAIN_ID and ETHEREUM_CHAIN_ID fixed in the constructor; epoch 1's key is set by the owner through setGroupKey in admin-control mode, and later epochs are accepted on the previous group's transition signature. At block 26,588,000 every one of the four copies holds 0 ETH and has totalSupply 0, and at the head (26,595,831) still 0 ETH and 0 supply.
- 2026-12-09: confirmed at block 26,588,000: the signed withdraw and mint paths, the pairing marker, no implementation slot, no proxy and no WGNK supply; wording read for a classical BLS12-381 attacker.
- 2026-12-26: MEDIUM kept (the owner's census session, 2026-12-26: rate by design); the reason is now the owner's one-time-key route, run on a fork. Etherscan has the source of a contract with the same bytecode (0x972a7a92), so the code is marked bytecode.
- 2026-12-26: the census reader doubted the owner's route (#5633). Run again from the owner's real position, no time skipped: the bridge never opened, so the owner can start at will. MEDIUM kept.
- 2026-12-26: check added that an epoch is refused while the bridge has no key (the owner's census session, #5633); MEDIUM stands.
