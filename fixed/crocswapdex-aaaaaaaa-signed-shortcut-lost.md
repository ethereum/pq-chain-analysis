---
id: crocswapdex-aaaaaaaa-signed-shortcut-lost
format: 2
title: CrocSwap relayed commands stop for clients whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only signed routes of clients with real code stop; userCmd runs the same command directly, and approve
  replaces permit.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaaaaaaaaa24eeeb8d57d431224f73832bc34f688'
  name: CrocSwapDex
  code: verified
  code_url: https://etherscan.io/address/0xaaaaaaaaa24eeeb8d57d431224f73832bc34f688#code
  copies: 1
value:
  usd: 164598
  whose: users
  basis: held
activity:
  txs_90d: 15241
impact: liveness
action: Tell clients whose accounts will take real code to use userCmd or an approved router, not signed relays,
  and approve instead of permit.
evidence_level: source
checks:
- id: relayer
  source: '0xaaaaaaaaa24eeeb8d57d431224f73832bc34f688'
  file: contracts/CrocSwapDex.sol
  lines:
  - 136
  - 144
  has: reEntrantAgent(CrocRelayerCall(callpath, cmd, conds, relayerTip), signature)
  says: userCmdRelayer runs the command for the client found by the signature check, then tips the relayer
  for:
  - evidence-1
  - justification
  - what
- id: agent
  source: '0xaaaaaaaaa24eeeb8d57d431224f73832bc34f688'
  file: contracts/mixins/AgentMask.sol
  lines:
  - 66
  - 73
  has: lockHolder_ = lockSigner(call, signature);
  says: the relayed command acts for the address the signature recovers to
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0xaaaaaaaaa24eeeb8d57d431224f73832bc34f688'
  file: contracts/mixins/AgentMask.sol
  lines:
  - 148
  - 156
  has: client = ecrecover(checksum, v, r, s);
  says: the client is whoever ecrecover returns for the EIP-712 hash
  for:
  - evidence-1
  - justification
  - what
- id: usercmd
  source: '0xaaaaaaaaa24eeeb8d57d431224f73832bc34f688'
  file: contracts/CrocSwapDex.sol
  lines:
  - 115
  - 118
  has: return callUserCmd(callpath, cmd);
  says: userCmd runs the same command path with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: lock
  source: '0xaaaaaaaaa24eeeb8d57d431224f73832bc34f688'
  file: contracts/mixins/AgentMask.sol
  lines:
  - 20
  - 26
  has: lockHolder_ = msg.sender;
  says: a direct userCmd acts for its caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: router
  source: '0xaaaaaaaaa24eeeb8d57d431224f73832bc34f688'
  file: contracts/CrocSwapDex.sol
  lines:
  - 155
  - 159
  has: reEntrantApproved(client, callpath) public payable
  says: userCmdRouter runs a command for a client that approved the calling router
  for:
  - action
- id: disburse-src
  source: '0xaaaaaaaaa24eeeb8d57d431224f73832bc34f688'
  file: contracts/mixins/DepositDesk.sol
  lines:
  - 67
  - 76
  has: bytes32 key = tokenKey(lockHolder_, token);
  says: surplus balances are kept per user and paid out to the user acting
  for:
  - evidence-2
  - whose
- id: disburse-call
  call: '0xaaaaaaaaa24eeeb8d57d431224f73832bc34f688'
  data: '0xa15112f9000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000004a000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  says: a plain address withdrawing its surplus with userCmd on the cold path succeeds without a signature
  for:
  - action
  - evidence-2
- id: no-1271
  bytecode: '0xaaaaaaaaa24eeeb8d57d431224f73832bc34f688'
  has: 1626ba7e
  absent: true
  says: the dex code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: tx-relay
  tx: '0xa7a9e0acc6f6d25b08a0893b59ff22afcd0f23d34084866099d702d1bde4c4d1'
  to: '0xaaaaaaaaa24eeeb8d57d431224f73832bc34f688'
  ok: true
  says: a real userCmdRelayer call succeeded
  for:
  - evidence-3
- id: sel-relay
  selector: '0xaaaaaaaaa24eeeb8d57d431224f73832bc34f688'
  fn: userCmdRelayer(uint16,bytes,bytes,bytes,bytes)
  says: the deployed dex has userCmdRelayer
  for:
  - notes
- id: slot-dad
  storage: '0xaaaaaaaaa24eeeb8d57d431224f73832bc34f688'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000dad'
  is: '0x000000000000000000000000519dc71b2aa630f2d8bdee4c5a693520a582e175'
  says: slot 0xdad is proxyPaths_[3500], the knockout-cross sidecar
  for:
  - notes
- id: layout
  source: '0xaaaaaaaaa24eeeb8d57d431224f73832bc34f688'
  file: contracts/mixins/StorageLayout.sol
  lines:
  - 37
  - 58
  has: address[65536] internal proxyPaths_;
  says: proxyPaths_ follows one packed slot, so index i sits at slot i + 1
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xaaaaaaaaa24eeeb8d57d431224f73832bc34f688'
  is: '57355773876075728490'
  says: the dex holds 57.36 ETH
  for:
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-aaaaaaaa, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2 and justification: ''loses only the relayed route'' / ''Only signed relays ... stop''
    is not literally true. The cold path in use (proxyPaths_[3] = 0xdfc42190…e830) also offers DEPOSIT_PERMIT (ColdPath.sol
    91-92 -> DepositDesk.sol 49), which passes the client''s EIP-2612 signature to the token''s permit; for tokens
    whose permit takes only ECDSA, a client with real code loses that signed deposit too. Suggested what-2: ''A
    client whose account takes real code loses the relayed route, and permit de (the card was edited after this
    answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CrocSwapDex (Ambient): userCmdRelayer runs a command for whoever ecrecover returns (no ERC-1271);
    userCmd runs the same callUserCmd for the caller, so PQ-19; RESET_NONCE voids pending relays directly. Its cold
    path''s DEPOSIT_PERMIT forwards to the token''s own permit (the token''s row), so a client with real code also
    loses permit deposits for ECDSA-only tokens; approve replaces it. Slot 0xdad is a proxyPaths_ module, not EIP-1967.
    57.36 ETH of users. Re-rated LOW -> INFORMATIONAL PQ-19, liveness. Refuter objected only that ''loses only the
    relayed route'' omitted permit deposits; the reader reworded what-2, justification and action and resubmitted
    ACCEPTED.'
related: []
---

## What happens

CrocSwapDex runs a user's command when the user sends it with userCmd, or when a relayer submits it with the user's ECDSA signature. A client whose account takes real code loses the relayed route (and permit deposits where the token's permit is ECDSA-only); an EIP-7702 delegation keeps both.

## Evidence

- [userCmdRelayer](https://etherscan.io/address/0xaaaaaaaaa24eeeb8d57d431224f73832bc34f688#code) acts for whoever ecrecover returns from the signed command; there is no ERC-1271 branch.
- [userCmd](https://etherscan.io/address/0xaaaaaaaaa24eeeb8d57d431224f73832bc34f688#code) runs the same command for its caller with no signature; a plain address withdrawing its surplus this way succeeds.
- [A relayed command](https://etherscan.io/tx/0xa7a9e0acc6f6d25b08a0893b59ff22afcd0f23d34084866099d702d1bde4c4d1) went through userCmdRelayer and succeeded in block 17,732,837.

## Reviewer notes

### Mechanism

userCmdRelayer (CrocSwapDex.sol lines 136-144) runs behind the reEntrantAgent modifier (AgentMask.sol 66-73), which sets lockHolder_ to lockSigner: verifySignature (148-156) hashes the callpath, command, conditions and tip as EIP-712 and takes ecrecover's result as the client; checkRelayConditions (125-134) checks the deadline, the relayer and the client's nonce. The command then runs through callUserCmd for that client and tipRelayer pays the relayer from the client's surplus. userCmd (115-118) runs the same callUserCmd behind reEntrantLock (20-26), which sets lockHolder_ to msg.sender, so the client sends the same command itself; userCmdRouter (155-159) runs it for a client that approved the router. A client whose account takes real code makes ecrecover return nothing, so only its signed relays fail; its positions and surplus stay reachable by userCmd. The recovery sits in the dex's own code; the sidecars it delegatecalls (proxyPaths_ slots 1 to 3501) were read at the block and none calls the recovery precompile.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the dossier's note on slot 0xdad: it is proxyPaths_[3500], the knockout-cross sidecar slot (proxyPaths_ starts at slot 1), holding 0x519dc71b2aa630f2d8bdee4c5a693520a582e175; the address is the dex itself, not an EIP-1967 proxy, and the recovery runs in its own code.
- Ruled out: a second signed path in the sidecars: the code at proxyPaths_ slots 1-6, 8 and 3501, read at the block, makes no static call to the recovery precompile (its only static calls are token balanceOf and acceptCrocProxyRole) and holds no ERC-1271 selector; deposit with a permit calls the token's own permit.
- Ruled out: an ERC-1271 path for clients with code: verifySignature only calls ecrecover (AgentMask.sol line 154) and the dex code holds no 0x1626ba7e.
- Ruled out: a stored-key notice: the recovered address is not compared with any stored key; it becomes the client, who can send the same command with userCmd.
- Ruled out: a gas break with nobody migrating: ecrecover gets all remaining gas; the dossier lists no replay.
- Ruled out: the old card for this address (LOW, format 1) is this row; the rating becomes INFORMATIONAL under the migration-notice rule.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
