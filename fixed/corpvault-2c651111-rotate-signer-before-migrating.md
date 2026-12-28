---
id: corpvault-2c651111-rotate-signer-before-migrating
format: 2
title: Game vault stops acting if its AI signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the AI signer's account takes real code, and the owner can replace that key
  in one call.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2c65111103e7ef07159d401ea3533970157110fb'
  name: CorpVault
  code: verified
  code_url: https://etherscan.io/address/0x2c65111103e7ef07159d401ea3533970157110fb#code
  copies: 4
  family: 46b2ee9412768736c9cdb7b774d8a01f
  upgradeable: 'no'
  admin: '0x98ae86978aa5122187dce05f8668317109595161'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Replace the AI signer with setAiSigner before moving that key's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x2c65111103e7ef07159d401ea3533970157110fb'
  file: contracts/corp-miner/CorpVault.sol
  line: 486
  has: if (signer == address(0) || _recoverSigner(action, signature) != signer) revert BadSignature();
  says: an action runs only when the recovered signer equals the stored aiSigner
  for:
  - evidence-1
  - justification
  - what
- id: recover-fn
  source: '0x2c65111103e7ef07159d401ea3533970157110fb'
  file: contracts/corp-miner/CorpVault.sol
  lines:
  - 552
  - 556
  has: return ECDSA.recover(digest, signatureFromCalldata(signature));
  says: the signer is recovered with ECDSA from the EIP-712 digest of the action
  for:
  - evidence-1
- id: ecdsa-zero
  source: '0x2c65111103e7ef07159d401ea3533970157110fb'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 148
  - 150
  has: if (signer == address(0)) {
  says: a zero recovery is an error, which recover turns into a revert
  for:
  - justification
  - what
- id: spend
  source: '0x2c65111103e7ef07159d401ea3533970157110fb'
  file: contracts/corp-miner/CorpVault.sol
  line: 509
  has: IERC20(action.spendToken).safeTransfer(action.spendRecipient, action.spendAmount);
  says: a signed action can pay an allowed token from the vault
  for:
  - what
- id: setter
  source: '0x2c65111103e7ef07159d401ea3533970157110fb'
  file: contracts/corp-miner/CorpVault.sol
  lines:
  - 226
  - 233
  has: aiSigner = newAiSigner;
  says: setAiSigner replaces the signer at once
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard
  source: '0x2c65111103e7ef07159d401ea3533970157110fb'
  file: contracts/corp-miner/CorpVault.sol
  line: 571
  has: if (msg.sender != owner() && msg.sender != ops) revert NotOpsOrOwner();
  says: the owner or ops may call setAiSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x2c65111103e7ef07159d401ea3533970157110fb'
  fn: owner()(address)
  is: '0x98ae86978aa5122187dce05f8668317109595161'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  nonce: '0x98ae86978aa5122187dce05f8668317109595161'
  min: 352
  says: the owner is an account that sends transactions
  for:
  - justification
- id: ops
  call: '0x2c65111103e7ef07159d401ea3533970157110fb'
  fn: ops()(address)
  is: '0xd2d587d750dd37dbbba3f49c84e6b5aca3f0651c'
  says: the ops account at the block
  for:
  - evidence-2
  - what
- id: ops-threshold
  call: '0xd2d587d750dd37dbbba3f49c84e6b5aca3f0651c'
  fn: getThreshold()(uint256)
  is: 2
  says: ops is a Safe that needs 2 of its owners
  for:
  - evidence-2
  - what
- id: aisigner
  call: '0x2c65111103e7ef07159d401ea3533970157110fb'
  fn: aiSigner()(address)
  is: '0xb96feb9dd125ac5e0ef75e3c261326f156236d0f'
  says: the signer key at the block
  for:
  - what
- id: last-actions
  logs: '0x2c65111103e7ef07159d401ea3533970157110fb'
  topic: '0x1584a7b813b9409eea435507e138ed2a96b3b0e7d3189901dc6929f10b2d0b15'
  from: 24599471
  to: 24599471
  count: 2
  has: f1cc419d58c117910c82c73a58dc60ae73ca0eb8
  says: signed actions ran through the vault, here a CMPT transfer and a staking notifyRewardAmount
  for:
  - what
- id: fund
  tx: '0xdedc69112c045d29b595fe4f4138aa2f88adebc5a9b9536eff0ea848b281cc84'
  to: '0x87ed164ac4c1fbad84d8b5b54c2097ab28912052'
  ok: true
  says: the owner's GAIA transfer of 900,000 to the vault
  for:
  - evidence-3
  - what
  - whose
- id: gaia-bal
  call: '0x87ed164ac4c1fbad84d8b5b54c2097ab28912052'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2c65111103e7ef07159d401ea3533970157110fb'
  is: '898000000000000000000000'
  says: the vault holds 898,000 GAIA
  for:
  - evidence-3
  - what
  - whose
- id: dep-owner
  call: '0x2c65111103e7ef07159d401ea3533970157110fb'
  fn: deposits(address)(uint256)
  args:
  - '0x98ae86978aa5122187dce05f8668317109595161'
  is: 0
  says: the owner's GAIA is not a recorded deposit that withdraw would repay
  for:
  - whose
- id: fund-log
  logs: '0x87ed164ac4c1fbad84d8b5b54c2097ab28912052'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 24584099
  to: 24584099
  topics:
  - '0x00000000000000000000000098ae86978aa5122187dce05f8668317109595161'
  - '0x0000000000000000000000002c65111103e7ef07159d401ea3533970157110fb'
  count: 1
  has: 00000000000000000000000000000000000000000000be951906eba2aa800000
  says: the owner transferred 900,000 GAIA to the vault in that block
  for:
  - evidence-3
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: reader-60, the reader who settled the row
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: CorpVault runs actions signed by one stored AI key; the owner and a 2-of-4 Safe (ops) can replace
    it by direct call. PQ-17, INFORMATIONAL. The refuter was unsure whether others had deposited GAIA. Answered
    by the reader from the full transfer logs: the owner''s 900,000 GAIA of block 24,584,099 is the only transfer
    in, so nobody else''s GAIA is inside.'
- who: "reader-60"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute requires the recovered signer to equal aiSigner; owner or the ops Safe replaces it directly; the GAIA balance and its transfer are read: PQ-17."
  claims: "548bdcf712809b0323a4ef613edfa38f0057cafcb2823a804bf6a1ce17bb8b2d"
related: []
---

## What happens

This vault spends its tokens on game actions, such as GPU buys and staking rewards, that its AI signer signs with ECDSA. If that key's account takes real code, actions stop until the owner or its multisig sets a new key; an EIP-7702 delegation still works. It holds 898,000 GAIA its owner sent.

## Evidence

- [execute](https://etherscan.io/address/0x2c65111103e7ef07159d401ea3533970157110fb#code) recovers the action's signer with ECDSA and reverts with BadSignature unless it is the stored aiSigner.
- [setAiSigner](https://etherscan.io/address/0x2c65111103e7ef07159d401ea3533970157110fb#code) replaces the signer at once when the owner or the ops account, a 2-of-4 Safe, calls it.
- The [owner's transfer](https://etherscan.io/tx/0xdedc69112c045d29b595fe4f4138aa2f88adebc5a9b9536eff0ea848b281cc84) sent the vault 900,000 GAIA; 898,000 remain.

## Reviewer notes

### Mechanism

execute and executeBatch (CorpVault.sol, lines 363-366 and 451-457) are open to the executor, a game contract 0x74cc...6ff5, or the owner, and run _execute (lines 459-533): it checks deadline, the strict nonce, the target and selector allowlist and the spend fields, then requires aiSigner to be set and equal to the address recovered from the EIP-712 Action digest by OpenZeppelin's ECDSA.recover (lines 485-486, 552-556), which reverts when ecrecover returns zero. A matching action may move an allowed token from the vault to a recipient within the epoch cap (line 509) and then calls the target (line 527). setAiSigner (lines 226-233) replaces aiSigner at once for the owner or ops (lines 570-572); startAiSignerRotation and acceptAiSigner offer a two-step path through signerManager. At the block the owner is an EOA with nonce 352, ops and signerManager are the same Safe 1.4.1 with threshold 2 of 4 owners (one is the owner EOA), the signer 0xb96f...6d0f is an EOA with nonce 0 set by the owner at block 24,584,147, and the vault is not paused. nextNonce is 62: 62 ActionExecuted logs between blocks 24,587,316 and 24,599,471, almost all relayed by the game contract (approve, CMPT transfer and notifyRewardAmount on a staking contract, buyGpus, and two GAIA spends of 1,000 each). The 900,000 GAIA came by a plain transfer from the owner at block 24,584,099, not through deposit, and deposits(owner) is 0.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a signer with code: _execute and _recoverSigner have none (lines 485-486, 552-556).
- Ruled out: an empty recovery taken as a match: aiSigner is checked non-zero and ECDSA.recover reverts on a zero result (ECDSA.sol, lines 148-150 and 173).
- Ruled out: a direct path that moves the vault's tokens without a signature: execute needs the signature even from the owner, and withdraw pays only a caller's own recorded deposit (lines 346-357); no sweep function exists.
- Ruled out: a gas amount fixed in the code: OpenZeppelin's ECDSA calls ecrecover with all remaining gas.
- Ruled out: money of others: the GAIA balance is the owner's 900,000 transfer less two 1,000 spends, and the owner has no recorded deposit; deposits by other accounts after block 24,601,000 were not scanned, but the balance matches the owner's funding exactly.
- Ruled out: the dossier lists no copies; the old row named 3 more addresses running this code, which were not read here; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-28: reviewed again and rewritten from checks that were re-run.
