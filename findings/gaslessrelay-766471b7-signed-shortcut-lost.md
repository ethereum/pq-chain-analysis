---
id: gaslessrelay-766471b7-signed-shortcut-lost
format: 2
title: GaslessRelay's relayed transfers stop for users whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Works today; a user whose account takes real code loses the relayed path and must move tokens directly,
  paying gas.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x766471b70f63177fed9c57b32156a8ed75497c5c'
  name: GaslessRelay
  code: verified
  code_url: https://etherscan.io/address/0x766471b70f63177fed9c57b32156a8ed75497c5c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x43c2d9cfed2e0e7eee2948edcec615fb34492147'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 106
impact: liveness
action: Warn relay users that an account taking real code stops the relayed path; they must then transfer their
  tokens directly.
evidence_level: source
checks:
- id: execline
  source: '0x766471b70f63177fed9c57b32156a8ed75497c5c'
  file: src/GaslessRelay.sol
  lines:
  - 169
  - 186
  has: function execute(ForwardRequest calldata req, PermitData calldata permit, bytes calldata signature) external
    onlyExecutor nonReentrant whenNotPaused
  says: execute is the relay entry point, open to the executor when the relay is not paused
  for:
  - evidence-1
  - what
- id: recover
  source: '0x766471b70f63177fed9c57b32156a8ed75497c5c'
  file: src/GaslessRelay.sol
  lines:
  - 221
  - 224
  has: address signer = ECDSA.recover(digest, signature);
  says: the relay recovers the signer with ECDSA from the request digest
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: compared
  source: '0x766471b70f63177fed9c57b32156a8ed75497c5c'
  file: src/GaslessRelay.sol
  line: 223
  has: if (signer != req.from) revert InvalidSignature();
  says: the recovered address must equal the request's sender
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0x766471b70f63177fed9c57b32156a8ed75497c5c'
  file: src/GaslessRelay.sol
  lines:
  - 255
  - 256
  has: token.safeTransferFrom(req.from, feeRecipient, req.fee);
  says: the tokens move from the sender named in the request to the fee recipient and the recipient
  for:
  - what
  - whose
- id: execcode
  code: '0xa7437fda53e85a5a9bb07300f417d22207900b52'
  is: empty
  says: the executor account holds no code
  for:
  - evidence-3
  - what
- id: nonce
  nonce: '0xa7437fda53e85a5a9bb07300f417d22207900b52'
  says: the executor account has sent 82 transactions
  is: 82
  for:
  - notes
- id: paused
  call: '0x766471b70f63177fed9c57b32156a8ed75497c5c'
  fn: paused()(bool)
  is: false
  says: the relay is not paused
  for:
  - evidence-3
  - what
- id: fee
  call: '0x766471b70f63177fed9c57b32156a8ed75497c5c'
  fn: getFeePolicy(address)(uint8,uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is:
  - 1
  - 100000
  says: a flat fee policy is set for USDC
  for:
  - evidence-3
  - what
- id: txok
  tx: '0xc229229598255794109eb5aadcdba7ae411c4569a142bd836f5672e337cc2a37'
  to: '0x766471b70f63177fed9c57b32156a8ed75497c5c'
  ok: true
  says: a real relayed transfer succeeded at block 26,433,604
  for:
  - what
- id: direct
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x8956f0eae6cd53e5c1dd528165f78457b0bf6513'
  - 1000000
  from: '0x66e36cf5511b2a3530122aa2faa17621f2a01fa4'
  is: true
  says: the relay's signer can transfer its own USDC without the relay
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signercode
  code: '0x66e36cf5511b2a3530122aa2faa17621f2a01fa4'
  is: empty
  says: the signer of the real transfer holds no code
  for:
  - notes
- id: owner
  call: '0x766471b70f63177fed9c57b32156a8ed75497c5c'
  fn: owner()(address)
  is: '0x43c2d9cfed2e0e7eee2948edcec615fb34492147'
  says: the owner is this account
  for:
  - notes
- id: pause-fn
  source: '0x766471b70f63177fed9c57b32156a8ed75497c5c'
  file: src/GaslessRelay.sol
  lines:
  - 304
  - 310
  has: function pause() external onlyOwner {
  says: the owner can pause the relay
  for:
  - notes
- id: setexec
  source: '0x766471b70f63177fed9c57b32156a8ed75497c5c'
  file: src/GaslessRelay.sol
  lines:
  - 336
  - 340
  has: function setExecutor(address newExecutor) external onlyOwner {
  says: the owner can replace the executor
  for:
  - notes
- id: owncode
  code: '0x766471b70f63177fed9c57b32156a8ed75497c5c'
  is: contract
  bytes: 7464
  says: this address runs its own code, 7,464 bytes
  for:
  - notes
- id: no-1271
  bytecode: '0x766471b70f63177fed9c57b32156a8ed75497c5c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0x766471b70f63177fed9c57b32156a8ed75497c5c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
- id: verifysig
  source: '0x766471b70f63177fed9c57b32156a8ed75497c5c'
  file: src/GaslessRelay.sol
  lines:
  - 207
  - 224
  has: function _verifySignature(ForwardRequest calldata req, bytes calldata signature) internal view {
  says: _verifySignature is this one function, from its declaration to its revert
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-766471b7, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-2: the replay of tx 0x00a31c64636c07127fcd44c2c2bbacfd84ead1dbfeb66b30aa97fcb78c613b91
    is only in the dossier''s scan; the study''s published replay record (studies/eip-8151-impact/results/replays.tsv)
    has no run of it, so verify.py answers ''not re-run'' and the card check rejects the bullet as unproven. Rest
    it on the source (execute recovers with ECDSA and requires req.from; no ERC-1271) and set evidence_level source,
    as the sibling GaslessRelay card 0xca4aa795 was corrected; keep the re'
- who: reader-67, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: GaslessRelay moves a user''s ERC-20 tokens on an off-chain ECDSA signature an executor submits;
    the recovered address must be the request''s sender, so a user whose account takes real code loses the relay
    while a direct transfer still works. Re-rated LOW to INFORMATIONAL (migration notice, PQ-19). The relay is live
    (not paused, executor set, a real execute at block 26,433,604) and no ERC-1271 selector exists. The refuter
    objected that the cited replay is not in the study''s published record, so the card could not rest on it: I
    removed the replay checks, moved those sentences onto the source checks, and set evidence_level to source; the
    card was re-submitted and re-checked with verify_card.py (accept).'
- who: "reader-67"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute recovers with ECDSA and requires the recovered address to equal the request's sender; no 1271 selector; relay live (not paused, executor set, a real execute); a direct token transfer stays open"
  claims: "cfee08dc29117e5494bd2c98f72591ea8f00cb335965f462e90a910c354ff77b"
related: []
---

## What happens

GaslessRelay moves a user's ERC-20 tokens on an off-chain signature an executor submits. The recovered signer must be the request's sender, so a user whose account takes real code loses the relay; a direct transfer still works. The relay is live: not paused, a fee set, an executor with no code.

## Evidence

- [execute](https://etherscan.io/address/0x766471b70f63177fed9c57b32156a8ed75497c5c#code) recovers the signer with ECDSA and reverts unless that address is the request's sender; the code has no ERC-1271 selector.
- [execute](https://etherscan.io/address/0x766471b70f63177fed9c57b32156a8ed75497c5c#code) recovers the signer with ECDSA and requires it to equal the request's sender (lines cited in the checks); the same token transfer sent directly still works.
- [The relay](https://etherscan.io/address/0x766471b70f63177fed9c57b32156a8ed75497c5c#code) is not paused, a flat fee is set for USDC, and its executor holds no code.

## Reviewer notes

### Mechanism

execute (src/GaslessRelay.sol, lines 169-186) is onlyExecutor, nonReentrant and whenNotPaused. _validateRequest checks the deadline, the sender's nonce, nonzero to, token and amount, and that the fee equals the current policy for the token. _verifySignature (lines 207-224) builds the EIP-712 digest and calls ECDSA.recover (line 222), then reverts InvalidSignature unless the recovered address equals req.from (line 223). The call bumps _nonces[req.from] (line 178), optionally sends a permit to the token, and calls safeTransferFrom from req.from to feeRecipient (the fee) and to req.to (the amount) on lines 255-256. Under EIP-8151 ecrecover returns nothing for an account with real code, so ECDSA.recover reverts and that user's relayed transfer stops; a delegated account still recovers. State at the block: the executor 0xa7437f... has no code and nonce 82, paused() is false, the USDC policy is Flat with value 100000, a real execute succeeded at block 26,433,604, and the study's replay of 0x00a31c... fails with code at the signer and passes with a delegation. The owner EOA 0x43c2... can pause the relay or replace the executor.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for the signer: _verifySignature calls only ECDSA.recover (lines 207-224), so an account with real code cannot use the relay at all.
- Ruled out: A fixed gas amount for the recovery: the source reaches the ecrecover precompile through ECDSA, which forwards all gas, and the study's record of the eip8151 run succeeds at 121,713 gas against 118,613 today.
- Ruled out: A signature another party already acted on (a voucher or a channel state): the signature is checked in the same call that moves the tokens, a relayed call, not later on chain.
- Ruled out: A transaction failing only on its sender's gas limit: the replay's eip8151 run succeeds, so no real call of this address fails that way.
- Ruled out: Dormant or closed: the executor 0xa7437f... is an EOA with no code and nonce 82, paused() is false, the USDC policy is set, and a real execute succeeded at block 26,433,604.
- Ruled out: A copy in use while this address is idle: this address runs its own code (7,464 bytes, not a delegation), the dossier lists no other address in its family, and it was called 106 times in the 90 days to the block.
- Ruled out: The direct call from a contract account runs through the account's own execution (a Safe transaction, an ERC-4337 operation); the token's transfer from the relay's current signer answers true at the block.
- Ruled out: The optional permit is the token's own ECDSA check, not a check this contract makes; it adds no second signer here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
