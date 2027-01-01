---
id: bridgev2-55239859-mpc-signer
format: 2
title: Symbiosis BridgeV2 trusts one MPC ECDSA key a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: One secp256k1 MPC key authorizes bridge calls; owner Safe can switch mpc to a PQ ERC-1271 verifier,
  not built yet.
category: quantum-exposure
pattern: PQ-4
study: top-callers-classification
as_of: 2026-12-30
block: 26740000
contract:
  address: '0x5523985926aa12ba58dc5ad00ddca99678d7227e'
  name: BridgeV2
  project: symbiosis
  code: verified
  code_url: https://etherscan.io/address/0x1995bb51aabe557ce119249289c37e0bf5282f32#code
  proxy_of: '0x1995bb51aabe557ce119249289c37e0bf5282f32'
  copies: 1
  upgradeable: 'yes'
  admin: '0x1da522b35363c1eda4833bc121c8f3c67b2caa75'
value:
  usd: 1434772
  whose: users
  basis: escrow
activity:
  txs_90d: 35235
impact: funds-loss
action: Point mpc via changeMPC at an ERC-1271 contract verifying a post-quantum threshold signature from the relayers.
evidence_level: source
checks:
- id: c1
  source: '0x1995bb51aabe557ce119249289c37e0bf5282f32'
  file: contracts/synth-core/bridge/BridgeV2.sol
  line: 73
  has: 'require(SignatureChecker.isValidSignatureNow(mpc(), hash, signature), "BridgeV2: invalid signature");'
  says: onlySignedByMPC checks the signature against mpc() via SignatureChecker.
  for:
  - evidence-1
  - justification
  - what
- id: c5
  source: '0x1995bb51aabe557ce119249289c37e0bf5282f32'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  line: 26
  has: (address recovered, ECDSA.RecoverError error) = ECDSA.tryRecover(hash, signature);
  says: SignatureChecker first recovers an ECDSA signer.
  for:
  - justification
  - what
- id: c6
  source: '0x1995bb51aabe557ce119249289c37e0bf5282f32'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  line: 27
  has: if (error == ECDSA.RecoverError.NoError && recovered == signer) {
  says: An ECDSA signature recovering to mpc() is accepted.
  for:
  - what
- id: sendmpc
  source: '0x1995bb51aabe557ce119249289c37e0bf5282f32'
  file: contracts/synth-core/bridge/BridgeV2.sol
  has: 'require(msg.sender == mpc(), "BridgeV2: forbidden");'
  line: 55
  says: receiveRequestV2 accepts calls sent from the mpc address.
  for:
  - what
- id: proc
  source: '0x1995bb51aabe557ce119249289c37e0bf5282f32'
  file: contracts/synth-core/bridge/BridgeV2.sol
  has: 'require(isTransmitter[_receiveSide], "BridgeV2: untrusted transmitter");'
  line: 250
  says: Requests run only against whitelisted receive sides.
  for:
  - evidence-2
  - what
- id: call
  source: '0x1995bb51aabe557ce119249289c37e0bf5282f32'
  file: contracts/synth-core/bridge/BridgeV2.sol
  has: (bool success, bytes memory data) = _receiveSide.call(_callData);
  line: 252
  says: The request calldata is forwarded to the receive side.
  for:
  - evidence-2
- id: chgs
  source: '0x1995bb51aabe557ce119249289c37e0bf5282f32'
  file: contracts/synth-core/bridge/BridgeV2.sol
  has: onlySignedByMPC(this.getMpcHash(_newMPC), signature)
  line: 219
  says: changeMPCSigned replaces the MPC on an MPC signature.
  for:
  - evidence-3
  - what
- id: chg
  source: '0x1995bb51aabe557ce119249289c37e0bf5282f32'
  file: contracts/synth-core/bridge/BridgeV2.sol
  has: function changeMPC(address _newMPC) external onlyOwnerOrMPC returns (bool) {
  line: 210
  says: The owner can set a new MPC address.
  for:
  - action
  - justification
- id: whose
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5523985926aa12ba58dc5ad00ddca99678d7227e'
  is: '389200000'
  says: the contract holds this USDC at the block, the funds it pays out to its users
  for:
  - whose
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/366dd334dba1df144bba5d5442766ef2ae5e31e7/multisig-power/fork/second-escrows-symbiosis.txt"
  says: "on a fork, requests signed by one test key in the MPC key's place empty the Portal's priced tokens; another key is refused"
  for: [what, evidence-2, justification, notes]
- id: run-script
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/366dd334dba1df144bba5d5442766ef2ae5e31e7/multisig-power/fork/second-escrows-gnosis.py"
  says: "the script that made it"
  for: [notes]
- id: portal-bridge
  call: "0xb8f275fbf7a959f4bce59999a2ef122a099e81a8"
  fn: "bridge()(address)"
  is: "0x5523985926aa12ba58dc5ad00ddca99678d7227e"
  says: "the Portal pays out only for this bridge"
  for: [what, evidence-2, notes]
- id: portal-listed
  call: "0x5523985926aa12ba58dc5ad00ddca99678d7227e"
  fn: "isTransmitter(address)(bool)"
  args: ["0xb8f275fbf7a959f4bce59999a2ef122a099e81a8"]
  is: true
  says: "and this bridge may call it"
  for: [what, notes]
- id: portal-pays
  source: "0x4387bd011de13db2e7f22878337e4152d870e89b"
  file: "contracts/synth-core/Portal.sol"
  line: 305
  has: "TransferHelper.safeTransfer(_token, _to, _amount - _stableBridgingFee);"
  says: "the Portal pays the named token to the named recipient"
  for: [what, notes]
- id: portal-depositors
  source: "0x4387bd011de13db2e7f22878337e4152d870e89b"
  file: "contracts/synth-core/Portal.sol"
  line: 196
  has: "TransferHelper.safeTransferFrom("
  says: "a user who sends tokens to another chain pays them into the Portal"
  for: [whose, notes]
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review06 (Claude), 2026-11-17 review
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the contract holds this USDC at the block, the funds it pays out to its users, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "1e4234747cd78cf74328c528583488949db0504178ad0f2a9aafe052b949c954"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The Portal names this BridgeV2 as its bridge and lists it as a transmitter; its priced tokens ($1,434,803 by my sum, card $1,434,772) match the run: one key empties them, another is refused."
  claims: "e5ca09702f6a3281adbca82e064000b8e6ee297b448e12599593b5678b075ed3"
related: []
---

## What happens

BridgeV2 executes cross-chain requests on whitelisted receive sides when they are signed by, or sent from, the mpc() address. A quantum attacker who derives the MPC key forges them: the Portal, which locks users' tokens, pays him $1.4 million, and he can name a new MPC.

## Evidence

- [onlySignedByMPC](https://etherscan.io/address/0x1995bb51aabe557ce119249289c37e0bf5282f32#code) accepts a request when SignatureChecker validates the signature for mpc().
- [_processRequest](https://etherscan.io/address/0x1995bb51aabe557ce119249289c37e0bf5282f32#code) calls the receive side with the signed calldata. In [a run on a fork](https://github.com/ethereum/pq-chain-analysis/blob/366dd334dba1df144bba5d5442766ef2ae5e31e7/multisig-power/fork/second-escrows-symbiosis.txt) one test key empties [the Portal](https://etherscan.io/address/0xb8f275fbf7a959f4bce59999a2ef122a099e81a8) this way; another key is refused.
- [changeMPCSigned](https://etherscan.io/address/0x1995bb51aabe557ce119249289c37e0bf5282f32#code) lets a signature from the current MPC set a new MPC.

## Reviewer notes

### Mechanism

receiveRequestV2Signed (line 137) is guarded by onlySignedByMPC (line 72-75), which calls OpenZeppelin SignatureChecker.isValidSignatureNow(mpc(), getRequestHash(...), signature); that tries ECDSA.tryRecover (ecrecover, ECDSA.sol line 173) first and accepts if the recovered address equals mpc(). receiveRequestV2 (line 126) accepts the same when msg.sender == mpc() (onlyMPC, line 55). _processRequest (line 247) requires isTransmitter[_receiveSide] and then does _receiveSide.call(_callData) (line 252), so the MPC key controls arbitrary calls into trusted receive sides such as the Portal that unlocks tokens. changeMPCSigned (line 217) lets an MPC signature install a new MPC; changeMPC (line 210) is open to owner or MPC, which is the fix path: set mpc() to a contract verifying a post-quantum scheme via ERC-1271.

### Checks

- Header facts: this address alone, at block 26,740,000.
- Value: $1.43 million, as escrow: the Portal's priced tokens (card portal-b8f275fb-mpc-signer counts them too). BridgeV2 itself holds under $1,000, which isn't counted. No limit or wait applies. Whose money: users', who lock it to have it on another chain.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
- 2027-01-01: value 849 to 1,434,772: what forged requests release from the Portal, from a run, by the census's ruling on #209 (8274906180); the block moved to 26,740,000. MEDIUM stands.
