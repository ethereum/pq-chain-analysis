# a-d730df52, phase 1 (offline): rotate-signer-before-migrating | 0xd730df52f2575da8560d02d84fe39fbf518f5497

## What the contract is

- `0xd730…5497` is an OpenZeppelin 5.x `TransparentUpgradeableProxy` (verified source in the dossier, compiler 0.8.29).
  Its EIP-1967 implementation (dossier `facts.proxy_of`) is `0x5875…3459`, **unverified** (no source on Blockscout or
  Sourcify; Sourcify `match: null`). Proxy admin (dossier) `0x95f7…85d3`; Blockscout's decoded constructor args name
  `initialOwner` `0x7032aa32a1ddf26f717a14a869a68dbfaec4cfca` (the ProxyAdmin's owner, a lead).
- The constructor's init call is `initialize(address[],uint256,address)` (`0x72483bf9`) with relayers
  `[0x9dc2c2cf…568b, 0xe8f7b146…6c5c, 0x9dee4e0d…eeb6, 0xadb54b05…3d04]`, a `uint256` of 4 and the address
  `0xe617e604db5ef0018b11b25fdf6d62234e974b39` (the safe it pays from, slot 0x10). Lead only: from Blockscout's
  decoded constructor arguments.
- Function names (Sourcify 4byte lookup, leads): a batch bridge's release side: `executeTransfer(address[] tokens,
  address[] recipients, uint256[] amounts, uint256[] depositNonces, uint256 batchNonce, bytes[] signatures)`
  (`0x51db0518`), relayer set management (`addRelayer`, `removeRelayer`, `renounceRelayer`, `getRelayers`,
  `isRelayer`, `getRelayer`, `getRelayersCount`), `quorum`/`setQuorum`, `pause`/`unpause`/`paused`, `admin`,
  `transferAdmin`, `renounceAdmin`, views over the safe (`getBatch`, `getDeposits`, `getBatchDeposits`,
  `crossTransferStatuses`, `getStatusesAfterExecution`, `wasBatchExecuted`, `executedBatches`) and
  `setBatchSettleLimit`. The shape matches a public batch-bridge design; **no project is named** (no verified
  source, no chain name), so `project` stays empty.
- Code: the dossier has no source for the implementation. Blockscout's `smart-contracts` endpoint answered
  "Internal server error" for it, so the runtime code was fetched with `eth_getCode` from Blockscout's public API
  (not the lane gateway) and saved as `implementation-0x587507a6-runtime.hex`; its keccak is
  `0x867473c4…6c6d`, equal to the dossier's `implementation.facts.code_hash`. Read with `cast disassemble`.
  The card is `evidence_level: bytecode` and stays a candidate.
- Storage layout read from the bytecode: slot 0 admin (getter `0x03d8`), slots 1–2 the relayer EnumerableSet
  (`0x0914` → contains at `0x1352` with base 1), slot 3 byte 0 paused (`0x026d`), slot 4 `batchSettleBlockCount`
  (`0x01c6`), slot 5 quorum (`0x0178`), slot 0x10 the safe, mapping 0x11 `executedBatches`, mapping 0x12
  `crossTransferStatuses` (status + block).

## The recovery (bytecode offsets in the implementation)

One recovery site, `0x1761`–`0x1846`:
- `0x1761`: signature length must be 65, else "Malformed signature".
- `0x17ab`–`0x17df`: r, s, v read; v of 0 or 1 is raised by 27. No s-range check.
- `0x17e0`: the output word is zeroed first (`6040805160008152`), then `0x180b`–`0x1821`: `STATICCALL` to address 1
  with `GAS` (all gas; no fixed gas, so not PQ-14); `0x1832`: the result is read from that zeroed word. Under
  EIP-8151 a signer with real code returns empty output, so the recovered value is `address(0)`.
- Caller: `_validateQuorum` at `0x11d4`–`0x1351`: for each signature, `signer = recover(sig, hash)` (`0x1229`–`0x124d`),
  `if (!isRelayer(signer)) continue` (`0x124d`–`0x125d`, `isRelayer` = set at slot 1), skip duplicates (`0x1262`–`0x12b2`),
  count; after the loop `require(count >= quorum)` "Quorum was not met" (`0x1304`–`0x134c`, slot 5).
- Hash: `0x0727`–`0x073a` abi-encodes (recipients, tokens, amounts, depositNonces, batchNonce, "ExecuteBatchedTransfer")
  and `0x1166`–`0x11d3` hashes it under the "\x19Ethereum Signed Message:\n32" prefix.
- **Compared with**: the stored relayer set (slot 1/2) and the stored quorum (slot 5).
- **ERC-1271**: none. `1626ba7e` and its shifted form `0b135d3f` are both absent from the runtime code; `20c13b0b`
  absent; the only `EXTCODESIZE` (`0x0a46`) is `ADDRESS EXTCODESIZE` in the initializer. No SignatureChecker library.
- A relayer whose account takes real code recovers to `address(0)`, is not in the set, and is skipped: no revert,
  its signature just stops counting. An EIP-7702 delegation still recovers.

## Who sets the compared values

- `addRelayer(address)` (`0x0f12`): `require(msg.sender == admin)` (slot 0) then `_addRelayer` (`0x1574`).
- `removeRelayer(address)` (`0x09c2`): admin only, then `_removeRelayer` (`0x10c8`).
- `renounceRelayer(address)` (`0x04d1`): `require(arg == msg.sender)` ("can only renounce role for self"), then
  `_removeRelayer`.
- `setQuorum(uint256)` (`0x0d84`): admin only, `require(q >= 3)` ("Quorum is too low."), `sstore(5, q)`.
  It does not check the quorum against the set size.
- `transferAdmin(address)` (`0x0b09`, admin only, non-zero), `renounceAdmin()` (`0x0c7d`, admin only): admin can be
  given away or dropped; a dropped admin means nobody can add relayers.
- All eight admin checks use the same error encoder `0x1f54` ("Access Control: sender is not Admin"):
  unpause `0x044e`, removeRelayer `0x09c2`, transferAdmin `0x0b09`, pause `0x0c04`, renounceAdmin `0x0c7d`,
  setQuorum `0x0d84`, addRelayer `0x0f12`, setBatchSettleLimit `0x0f54`.
- Upgrade: the proxy's ProxyAdmin (dossier admin `0x95f7…85d3`) can replace the whole implementation.

## Direct twin

None. No function moves funds from the safe without the relayers' quorum: `executeTransfer` is the only caller of
`safe.transfer` (`dbba0f01` appears once, at `0x079e`). The admin functions change who signs, they do not pay out.
So PQ-17 (stored key set, replaceable), not PQ-19. A relayer that takes real code can still *submit* (the caller
check is `msg.sender`, not a signature), but its signature no longer counts toward the quorum.

## Guards on the signed path (external entry → last state change)

| # | Guard | Where | Read at block |
|---|---|---|---|
| G1 | not paused | `0x054a` slot 3 byte 0, "Pausable: paused" | `paused()` (read 1) |
| G2 | caller is a relayer | `0x0590` `isRelayer(msg.sender)` | `getRelayers()` (read 3) |
| G3 | `signatures.length >= quorum` | `0x05f3` slot 5 | `quorum()` (read 2) |
| G4 | batch not executed before | `0x0655` mapping 0x11, then set | per batch, not a global guard |
| G5 | recovered relayers (distinct) `>= quorum` | `0x1304` | reads 2, 3 |
| G6 | `safe.transfer(token, amount, recipient)` per entry; a reverting call reverts the batch, a `false` marks it Rejected | `0x0792`–`0x08d9`, safe at slot 0x10 | reads 6, 8–10 (the safe's own checks) |
| — | who can reopen / rotate: admin (slot 0) | | reads 4, 5 |

No time window, no cap, no per-sender counter on this path. `batchSettleBlockCount` (slot 4) is used by the view
functions and `setBatchSettleLimit`, not by `executeTransfer`.

## Likely verdict

- Verdict `finding`, issue `rotate-signer-before-migrating`, pattern PQ-17, category migration-notice, severity
  `INFORMATIONAL`, impact `liveness`, evidence `bytecode` (candidate).
- Root issue: payouts need ECDSA signatures from a quorum of a stored relayer set; a relayer whose account takes
  real code stops counting. With 4 relayers and quorum 3 (expected), one migrating relayer leaves payouts working;
  two stop them until the admin replaces relayers. Funds stay in the safe (another contract); nothing is lost.
- Whose: users (the safe pays bridge recipients' tokens: `safe.transfer(token, amount, recipient)`).
- Address in use: yes. The proxy itself recovered signatures in 18 calls / 6 transactions in the study's window
  (to block 26,422,032), and 24 transactions called it in the 90 days to the block (dossier `use`, `scan.window`).
  The implementation `0x5875…3459` is only the code; this proxy is the address in use. The family has 2 addresses;
  the other one is not named in the dossier (`copies: []`).
- Expected state: **live** (not paused, quorum met by relayers, last batch two days before the block) — depends on
  reads 1, 2, 3, 7 and 9–10.

## Not done / leads only

- The safe's own guards (its `transfer` caller check and any pause) are not read: the safe is a proxy whose
  implementation I saw only as an address at `latest` on Blockscout (`0xd0ce0a53f8e98d6b170945b955d5d75fe5448c68`,
  a lead from one public `eth_getStorageAt`, not at the block); its code fetch failed. Reads 8–10 settle it.
- The dossier's old note says a real transaction reverts with code at the signer, but `scan.families.*.replays` is
  empty: no `replay` check is possible; evidence stays `bytecode`.
- Relayer accounts' code at the block is in the dossier for three of the four (`empty`); the card does not state it,
  so it is not on the read list. If phase 2 has a spare read, `code 0x9dee4e0de416a1c1c7fe4f1727fcc554800deeb6`.

## Read list (block 26,438,999)

1. `call 0xd730df52f2575da8560d02d84fe39fbf518f5497 'paused()(bool)'` — G1; expect `false`. Decides live vs dormant.
2. `call 0xd730df52f2575da8560d02d84fe39fbf518f5497 'quorum()(uint256)'` — G3/G5; expect `3` (init passed 4; recent
   batches carry 3 signatures). Sentences "3 of 4" depend on this read.
3. `call 0xd730df52f2575da8560d02d84fe39fbf518f5497 'getRelayers()(address[])'` — the stored set; expect the four
   init relayers. Decides "of 4" and that the quorum is reachable.
4. `call 0xd730df52f2575da8560d02d84fe39fbf518f5497 'admin()(address)'` — who can rotate relayers, pause, unpause;
   expect non-zero (lead: `0x7032aa32a1ddf26f717a14a869a68dbfaec4cfca`). Zero would mean nobody can add relayers.
5. `code <admin from read 4>` — EOA, delegation or contract (a Safe?) — whether the admin can act; the action and
   "the admin can replace relayers" depend on it.
6. `storage 0xd730df52f2575da8560d02d84fe39fbf518f5497 0x10` — the safe the batch pays from; expect
   `0x…e617e604db5ef0018b11b25fdf6d62234e974b39`. Backs `whose` and G6.
7. `tx 0x4b3c0e52e15b872891bde80d03f6b99801c48bcf99741115161cc571b9f0f9b9` — a recent `executeTransfer` (lead: up to
   block 26,422,032); expect `to` = the proxy, status ok, selector `0x51db0518`. Backs "in use" and that the full
   path, the safe included, ran shortly before the block. If its block is not the latest one, take tx
   `0x6805b4aa808a2ed9d270c36fe4c4d68a4af036d0d530c57a9a22697d71200f8d` instead (no extra read unless needed).
8. `storage 0xe617e604db5ef0018b11b25fdf6d62234e974b39 0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc`
   — the safe's implementation at the block (lead `0xd0ce…8c68`).
9. `code <safe implementation from read 8>` — find `transfer(address,uint256,address)`'s guards (caller = bridge,
   any pause) offline.
10. `call 0xe617e604db5ef0018b11b25fdf6d62234e974b39 '<guard getter found in read 9>'` (e.g. `paused()(bool)` expect
    `false`, or `bridge()(address)` expect the proxy) — G6 at the block. Pick the getter that returns a value; skip
    if read 9 shows `transfer` has no guard but the caller check, and read 7's success suffices.

## Depends on reads

- "at the block it runs" / live: reads 1, 2, 3, 7 (and 10 for the safe).
- "needs 3 of its 4 relayers": reads 2 and 3.
- "the admin can replace relayers": read 4 (non-zero) and 5.
- `whose: users`: read 6 with the bytecode check of the `safe.transfer` call.
