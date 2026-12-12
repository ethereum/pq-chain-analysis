# signed-shortcut-lost | 0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737 — phase 1 (offline)

## What the contract is

- Unverified. The dossier has no source and no decompiled code. Runtime code fetched from Blockscout
  (`/api/v2/smart-contracts/0x9d12…`, field `deployed_bytecode`; Blockscout answered 500/429 many times before it
  served it) and saved as `runtime.hex`: 4,067 bytes, keccak `0xe6ffdd3a…502b` = the dossier's `code_hash`.
  Metadata tail: solc 0.8.22 (`0x000816`).
- Blockscout (search and `/api/v2/tokens/…`, a lead): ERC-20 named "Ethereum", symbol "ETH", 18 decimals, total
  supply 1e44 base units (1e26 tokens), 154 holders, unverified. The row's name "FROZEN" comes from verified copies
  of the family, not from this address; `facts.name` is empty. No `project` and no `label` on the card.
- Dispatcher (16 functions): name, approve, totalSupply, transferFrom, decimals, DOMAIN_SEPARATOR, balanceOf,
  renounceOwnership, nonces, eip712Domain, owner, symbol, transfer, permit, allowance, transferOwnership. The other
  PUSH4 values are OpenZeppelin 5 custom errors (several in solc's shifted form, e.g. 0x25c00723<<1 =
  ERC2612InvalidSigner 0x4b800e46). It is OpenZeppelin 5 ERC20 + ERC20Permit + Ownable, with no mint, pause, burn or
  hook in `_update` (0x0965-0x0a8a is the plain OZ 5 `_update`).
- Not a proxy: no DELEGATECALL in the code; the token's own state lives here. In use: 4 transactions in the 90 days to
  the block (dossier lead, last block 26,037,756), holders per Blockscout.

## Signature recovery

One recovery site, OpenZeppelin ECDSA.tryRecover inside permit:

- permit `0xd505accf` → 0x0212 → body 0x03d8.
  - 0x03da: `TIMESTAMP GT … ERC2612ExpiredSignature` — deadline (argument).
  - 0x0438-0x0449: `nonces[owner]` (mapping slot 7) read and incremented (`_useNonce`, no revert).
  - 0x083b: `_hashTypedDataV4`; 0x0867 → 0x0b34: tryRecover; s-value bound check (0x0b38), then STATICCALL to
    address 1 with `GAS` (0x0b99-0x0baf; all remaining gas, no fixed amount). 0x0bfc: `_throwError`
    (ECDSAInvalidSignature / Length / S).
  - 0x04b8-0x04de: recovered == `owner` argument, else `ERC2612InvalidSigner(signer, owner)`.
  - 0x04fd: jump to internal `_approve(owner, spender, value)` at 0x0550 → 0x0893 (`_approve(…, true)`: rejects zero
    owner/spender, writes `_allowances` slot 1, emits Approval).
- The recovered address is compared with the **owner argument** (the token holder). It is not stored; nobody sets or
  replaces it. ERC-1271: none. `1626ba7e` and its shifted form `0b135d3f` are both absent from the code. OZ 5
  ERC20Permit uses ECDSA only (no SignatureChecker).

## Direct twin

approve `0x095ea7b3` → 0x011d → 0x0300: `CALLER` as owner, then the same 0x0550 `_approve`. So the holder can do
the same act by a plain call → PQ-19, not PQ-17/PQ-16. (transferFrom spends the same allowance either way.)

## Guards on the signed path (entry → last state change)

| Guard | Where | Read |
|---|---|---|
| deadline ≥ block.timestamp | 0x03da | argument, nothing stored |
| nonce = nonces[owner] (in the signed digest) | slot 7 mapping, 0x0438 | per-holder, advanced only by the holder's own permits |
| recovered == owner | 0x04cc | — |
| owner ≠ 0, spender ≠ 0 | 0x0893-0x08e4 | arguments |
| EIP-712 domain (cached separator, rebuilt if chainid or address differ) | 0x083b | `DOMAIN_SEPARATOR()` (read 5) |

No pause, flag, window, cap, phase, or owner gate. onlyOwner (0x0763: slot 8 == CALLER) is used only by
renounceOwnership (0x034a → 0x034e) and transferOwnership (0x0513 → 0x0517). Nothing can close or reopen the path:
**live** at the block (depends on reads 1 and 5: code present, domain answers).

## Root issue, pattern, severity, impact

- `signed-shortcut-lost`, PQ-19, migration-notice, **INFORMATIONAL**. A holder whose account takes real code loses
  permit (its ECDSA signature no longer recovers under EIP-8151); approve by a direct call stays. An EIP-7702
  delegation keeps permit working. Nothing is locked; impact `liveness`.
- Not PQ-14 (all gas forwarded), not PQ-15 (signature used in the same call), not PQ-18 (no replays in the dossier).
- `whose`: left null (the balances are holders', but no check states it cleanly; optional).
- Evidence level `bytecode` → stays a candidate.
- Not written anywhere: "holds nothing", "only exit" (no token list read).

## Sentences that depend on reads

- What 1 ("names itself Ethereum (ETH)") depends on reads 2 and 3. If either differs, rewrite with the read value.
- Every `selector`/`bytecode` check depends on read 1 (the code at the block is the code read offline).
- Mechanism "owner … cannot pause, mint or change permit" names no owner address; read 6 backs the notes only.
- "Live" depends on reads 1 and 5.

## Read list (block 26,438,999)

1. `code 0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737` — contract, 4,067 bytes, same bytes as `runtime.hex`; settles
   checks `code`, `sel-*`, and every `bytecode` check (permit-cmp, precompile-call, no-1271, permit-approve,
   approve-caller, approve-internal, deadline, nonce).
2. `call 0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737 'name()(string)'` — expect "Ethereum" (check `name`).
3. `call 0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737 'symbol()(string)'` — expect "ETH" (check `symbol`).
4. `call 0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737 'totalSupply()(uint256)'` — expect
   100000000000000000000000000000000000000000000 (check `supply`): tokens in circulation, the address is in use.
5. `call 0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737 'DOMAIN_SEPARATOR()(bytes32)'` — a nonzero value; fill `is` in
   check `domain` (placeholder `EXPECTED_NONZERO_BYTES32`): the permit domain answers, path live.
6. `call 0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737 'owner()(address)'` — expect
   0xe757fb168a653ec85109de57313b408f991259ee (facts.admin) (check `owner`); if zero, say ownership is renounced in
   the notes (no effect on permit).

## Before phase 2

- Fill `domain.is` from read 5; drop `to_read`.
- `whose` is null by choice; set `users` only if the reader wants it and a check can back it.
