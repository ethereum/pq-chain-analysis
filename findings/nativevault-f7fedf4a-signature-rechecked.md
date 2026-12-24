---
id: nativevault-f7fedf4a-signature-rechecked
format: 2
title: A payee can lose its delivery when a trade signer's account takes real code
status: confirmed
severity: CRITICAL
justification: The presign is checked after the payee delivers; real code at its signer fails the check and leaves
  the payee unpaid.
category: voided-by-migration
pattern: PQ-15
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf7fedf4a250157010807e6ea60258e3b768149ff'
  name: NativeVault
  project: optimex
  code: verified
  code_url: https://etherscan.io/address/0xf7fedf4a250157010807e6ea60258e3b768149ff#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 9
  whose: users
  basis: held
activity: {}
impact: funds-loss
action: Deliver against a presign only after its settlement has passed; real code at the presign signer voids it
  and leaves the payee unpaid.
evidence_level: source
checks:
- id: settle-presign
  source: '0xf7fedf4a250157010807e6ea60258e3b768149ff'
  file: contracts/asset-chain/NativeVault.sol
  line: 125
  has: if (signer != detail.ephemeralAssetAddress) revert InvalidPresign();
  says: the settlement recovers the presign and requires the signer to equal the trade's recorded ephemeral asset
    address, else it reverts
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: presign-binds
  source: '0xf7fedf4a250157010807e6ea60258e3b768149ff'
  file: contracts/asset-chain/NativeVault.sol
  lines:
  - 120
  - 124
  has: keccak256(abi.encode(toAddress, detail.amount))
  says: the presign message binds the settlement's payee and amount
  for:
  - what
- id: settle-mpc
  source: '0xf7fedf4a250157010807e6ea60258e3b768149ff'
  file: contracts/asset-chain/NativeVault.sol
  line: 129
  has: if (signer != detail.mpc) revert InvalidMPCSign();
  says: the settlement recovers the settlement signature and requires the signer to equal the trade's recorded MPC
    address, else it reverts
  for:
  - evidence-1
  - what
- id: mpc-helper
  source: '0xf7fedf4a250157010807e6ea60258e3b768149ff'
  file: contracts/asset-chain/utils/BaseVault.sol
  lines:
  - 148
  - 150
  has: keccak256(abi.encode(_SETTLEMENT, protocolFee, keccak256(presign)))
  says: the settlement signature is recovered over the fee and the presign it authorizes
  for:
  - notes
- id: presign-helper
  source: '0xf7fedf4a250157010807e6ea60258e3b768149ff'
  file: contracts/asset-chain/utils/BaseVault.sol
  lines:
  - 138
  - 140
  has: ).recover(signature);
  says: the presign's signer is recovered from the signature over the typed trade and payee hash
  for:
  - notes
- id: bound-at-deposit
  source: '0xf7fedf4a250157010807e6ea60258e3b768149ff'
  file: contracts/asset-chain/NativeVault.sol
  line: 79
  has: _tradeHashes[tradeId] = _getTradeHash(data);
  says: the deposit records the trade's detail hash once, binding the signer addresses the detail carries
  for:
  - notes
- id: get-trade-hash
  source: '0xf7fedf4a250157010807e6ea60258e3b768149ff'
  file: contracts/asset-chain/utils/BaseVault.sol
  lines:
  - 127
  - 130
  has: return keccak256(abi.encode(data));
  says: the recorded value is the hash of the whole trade detail, so any change to a signer address changes it
  for:
  - notes
- id: hash-match
  source: '0xf7fedf4a250157010807e6ea60258e3b768149ff'
  file: contracts/asset-chain/NativeVault.sol
  lines:
  - 114
  - 115
  has: revert TradeDetailNotMatched();
  says: a settlement or claim whose detail differs from the recorded one is refused, so the recorded signer addresses
    cannot be swapped
  for:
  - evidence-1
  - what
- id: deposit-locks
  source: '0xf7fedf4a250157010807e6ea60258e3b768149ff'
  file: contracts/asset-chain/NativeVault.sol
  lines:
  - 62
  - 66
  has: msg.value != data.amount ||
  says: the deposit locks the caller's payment of the trade's amount in the vault
  for:
  - what
  - whose
- id: payout
  source: '0xf7fedf4a250157010807e6ea60258e3b768149ff'
  file: contracts/asset-chain/NativeVault.sol
  lines:
  - 136
  - 143
  has: _transfer(WRAPPED_TOKEN, toAddress, settleAmount);
  says: the settlement pays the fee to the protocol's fee receiver and the remainder, wrapped, to the payee
  for:
  - what
- id: refund-path
  source: '0xf7fedf4a250157010807e6ea60258e3b768149ff'
  file: contracts/asset-chain/NativeVault.sol
  lines:
  - 168
  - 172
  has: _transfer(address(0), detail.refundAddress, detail.amount);
  says: after the trade's timeout the deposit is paid to the recorded refund address and no signature is checked
  for:
  - action
  - evidence-3
  - what
- id: payee-first
  ref: https://mempool.space/tx/83566c75747cdae90046d2edec377bf3135ab8fb1d277e3690f938d1d93f7523
  says: the settled trade's bitcoin reached the user in a block of 09:41:11 UTC, 2026-01-28; its OP_RETURN is the hash of the trade id
  for:
  - evidence-2
  - justification
  - what
- id: payment-format
  ref: https://github.com/optimex-xyz/market-maker-sdk/blob/a039b7779eb536ed110f1d75aa613a3d2ef0fe5b/README.md
  says: the team's market maker SDK puts the hash of the trade ids in a bitcoin payment's OP_RETURN
  for:
  - evidence-2
  - notes
- id: deposit-tx
  tx: '0x2e2f683d4690c8fcf608330cd59f36edba92baf64404080082ab327f0b014948'
  to: '0xf7fedf4a250157010807e6ea60258e3b768149ff'
  ok: true
  says: the same trade's deposit, 09:24:47 UTC; its input names the bitcoin address that was paid
  for:
  - evidence-2
  - notes
- id: same-trade
  logs: '0xf7fedf4a250157010807e6ea60258e3b768149ff'
  topic: '0x71be2a15cf9fa3274f373780d96c4e649ded827c0954a09699a26d953c790c98'
  from: 24332520
  to: 24332520
  has: '0x5b534b14d47b76b052ef11d102d1259a91a079828dcf1c28ecaae31ad5368b00'
  says: the settlement at 09:43:23 UTC, two minutes after the bitcoin block, is of that trade id
  for:
  - evidence-2
  - justification
  - what
- id: payee-name
  source: '0xf7fedf4a250157010807e6ea60258e3b768149ff'
  file: contracts/asset-chain/NativeVault.sol
  line: 95
  has: The address of the selected PMM (`pmmRecvAddress`).
  says: the settlement's recipient is the selected market maker's receiving address
  for:
  - what
- id: recover-precompile
  source: '0xf7fedf4a250157010807e6ea60258e3b768149ff'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: both recoveries run the built-in ecrecover with all gas, with no fixed gas amount in front of the precompile
  for:
  - action
  - what
- id: setprotocol
  source: '0xf7fedf4a250157010807e6ea60258e3b768149ff'
  file: contracts/asset-chain/utils/BaseVault.sol
  lines:
  - 72
  - 76
  has: if (msg.sender != protocol.owner()) revert Unauthorized();
  says: the only configuration setter replaces the protocol address and is guarded by the protocol contract's owner
  for:
  - notes
- id: use
  logs: '0xf7fedf4a250157010807e6ea60258e3b768149ff'
  topic: '0x71be2a15cf9fa3274f373780d96c4e649ded827c0954a09699a26d953c790c98'
  from: 24331520
  to: 24333520
  min: 1
  says: 'the vault emitted its Settled event once in this range: a settlement completed and paid a payee'
  for:
  - evidence-2
- id: use-tx
  tx: '0x962968a1afe52771cad217c5fb20ab6a63b37fa8361941472daf8db2f14e5a59'
  to: '0xf7fedf4a250157010807e6ea60258e3b768149ff'
  ok: true
  says: the settlement transaction called this vault directly and succeeded
  for:
  - evidence-2
- id: team
  ref: https://raw.githubusercontent.com/optimex-xyz/evm-smartcontract/12825528b9e4cc9934bd4a6631410421af09182c/contracts/asset-chain/NativeVault.sol
  says: the team's own repository publishes this contract's source, with the settlement function at the same line
  for:
  - project
- id: project-protocol
  call: '0xf7fedf4a250157010807e6ea60258e3b768149ff'
  fn: protocol()(address)
  is: '0xe7f59e0d589142dfa1b7cc1f160e0015a5fe57c6'
  says: the vault names its protocol contract
  for:
  - project
- id: project-source
  source: '0xe7f59e0d589142dfa1b7cc1f160e0015a5fe57c6'
  file: contracts/asset-chain/OptimexProtocol.sol
  line: 10
  has: contract OptimexProtocol is AccessControlDefaultAdminRules, OptimexDomain {
  says: that protocol contract's verified source is Optimex's OptimexProtocol
  for:
  - project
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f7fedf4a, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-176, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 'moved: Optimex NativeVault, verified source: settlement() re-checks two signatures (a presign binding payee
    and amount, recorded per trade at deposit, and the settlement signature) and pays the payee; the stage order
    makes the payee deliver before the re-check, with no cancel and a claim only after a timeout. The census read
    the row as a fixed-signer notice; the author moved it to signature-rechecked (PQ-15) and CRITICAL - the payee
    relies on the presign, delivers, and stays unpaid while the deposit refunds when a trade signer''s account takes
    real code, and the vault is immutable (only setProtocol, which cannot touch the checks), so a relied party loses
    with no update path. The refuter agreed on every part and all 13 attempts, with 14 checks re-run; a recorded
    settlement of block 24332520 shows the path live. project optimex from the team''s own repository at a pinned
    commit.'
- who: "reader-176"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Settlement's double re-check after the payee's delivery stage, the hash-bound signers and the signature-free refund path settle every claim; the vault is immutable."
  claims: "b5a60f2845491bfe4c25aaa5012ac8331e6dd05815af13e1e9f539dc5f24d2f9"
- who: "CPerezz:lead-01a252b1.TeamNames4199, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the settlement and signature checks re-run ok, and the project claim (optimex) is now backed by two re-run checks: the vault names its protocol contract, whose verified source is Optimex's own OptimexProtocol, replacing the prior ref-only backing."
  claims: "4a1c3c26dc7af35199d634f151270c0ff152bb65aa2c419473fd2ddbf4110369"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: in the cited trade the bitcoin payment carries the hash of the trade id, reached the address the deposit names, and was mined before the settlement recovered both signatures; the vault is immutable, only the refund remains"
  claims: "9b2deccf5b1c5fa908a0d4973811f20e498c1d41051db9b3e115366941cfca6a"
related: []
---

## What happens

Settlement pays a locked deposit to the selected payee only when the presign recovers the trade's ephemeral address and the settlement signature its MPC address. The payee delivers first; if either signer's account takes real code, the trade cannot settle and the deposit refunds after timeout.

## Evidence

- [Settlement](https://sourcify.dev/#/lookup/0xf7fedf4a250157010807e6ea60258e3b768149ff) pays only when the presign recovers the trade's recorded ephemeral and MPC addresses.
- In a settled trade, [the payee's bitcoin](https://mempool.space/tx/83566c75747cdae90046d2edec377bf3135ab8fb1d277e3690f938d1d93f7523) reached the user two minutes before [the settlement](https://etherscan.io/tx/0x962968a1afe52771cad217c5fb20ab6a63b37fa8361941472daf8db2f14e5a59) checked both signatures and paid the payee.
- [Claim](https://sourcify.dev/#/lookup/0xf7fedf4a250157010807e6ea60258e3b768149ff) refunds the recorded refund address after the trade's timeout and needs no signature.

## Reviewer notes

### Mechanism

deposit requires the caller to be the trade's user address, locks its payment and records the detail's hash under the trade's id; the detail carries the amount, timeout, MPC address, ephemeral asset address and refund address, all supplied in the deposit call and refused when zero. settlement matches the recorded hash, requires the time to be within the trade's timeout, recovers the presign over the typed Presign(tradeId, keccak256(abi.encode(toAddress, amount))) and requires the detail's ephemeral asset address, then recovers the settlement signature over Settlement(totalFee, keccak256(presign)) and requires the detail's MPC address. On success it deletes the record, pays the fee to the protocol's fee receiver and the remainder, wrapped, to the payee. claim, after the timeout, pays the recorded refund address and needs no signature. The presign binds the payee and amount. The payee delivers on the user's destination chain before the settlement checks it, as the cited trade shows: deposit at 09:24:47 UTC, bitcoin to the address named in the deposit in a block of 09:41:11, settlement at 09:43:23. The payment's OP_RETURN equals keccak256(abi.encode(bytes32[])) of that one trade id. Under EIP-8151 a recovery of an account with real code returns nothing, so such a trade can no longer settle: the payee has delivered and only the refund remains. Both recoveries run the built-in ecrecover with all gas. The only setter, setProtocol, guarded by the protocol contract's owner, replaces the protocol address, not a trade's signers. The source doesn't say who holds the ephemeral key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with code: neither check asks the signer's account; both compare the recovered address with the trade's recorded value (settle-presign, settle-mpc).
- Ruled out: A fixed gas amount on the way to the precompile: both recoveries run the built-in ecrecover with all gas (recover-precompile).
- Ruled out: A replaceable key: the two signer addresses live in the trade detail hashed at deposit, and a detail that differs is refused; the only setter, setProtocol, replaces the protocol address, guarded by the protocol contract's owner (bound-at-deposit, get-trade-hash, hash-match, setprotocol).
- Ruled out: The signer taking the voucher back without migrating: no function cancels or replaces a trade's detail; only settlement or claim deletes the record (settle-presign, refund-path).
- Ruled out: The amended text's vouch: only the signer's own code can vouch, and the signer gains when the check fails.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-22: team name backed by a re-run check (#4199).
- 2026-12-24: that the payee delivers first now rests on a settled trade and its bitcoin payment, not on an unused enum. Rating unchanged.
