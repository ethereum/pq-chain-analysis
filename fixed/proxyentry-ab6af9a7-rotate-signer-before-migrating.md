---
id: proxyentry-ab6af9a7-rotate-signer-before-migrating
format: 2
title: Registration signers must be replaced before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a signer's account takes real code; the live owner can replace that signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xab6af9a773f9cba6b15db625ac51daa2f1a894e7'
  name: ProxyEntry
  code: bytecode
  code_url: https://etherscan.io/address/0xab6af9a773f9cba6b15db625ac51daa2f1a894e7#code
  proxy_of: '0x287ed35ece368ad559ed6e493167c0d69889361a'
  copies: 1
  upgradeable: 'yes'
  admin: '0x9f29f2f4d2b243c11c094ae98f84775fb6659037'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace a signer with setBifrostAddr before that signer's account takes real code.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0x287ed35ece368ad559ed6e493167c0d69889361a'
  has: 6020604051602081039080840390855afa
  says: the implementation calls the ecrecover precompile with STATICCALL, forwarding all gas
  for:
  - evidence-1
  - justification
  - what
- id: signer-check
  bytecode: '0x287ed35ece368ad559ed6e493167c0d69889361a'
  has: 6005602052919091205490935015159050610c3d57
  says: the recovered address is looked up in mapping slot 5 and must be nonzero
  for:
  - evidence-1
  - what
- id: no-1271
  selector: '0x287ed35ece368ad559ed6e493167c0d69889361a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 entry, so a signer with real code is never asked
  for:
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x287ed35ece368ad559ed6e493167c0d69889361a'
  has: 20c13b0b
  absent: true
  says: the implementation has no legacy isValidSignature selector
  for:
  - what
- id: reg-fail
  call: '0xab6af9a773f9cba6b15db625ac51daa2f1a894e7'
  data: '0x549349f5000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000a100000000000000000000000000000000000000000000000000000000000000a200000000000000000000000000000000000000000000000000000000000000a300000000000000000000000000000000000000000000000000000000000000a40000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001bee309330789c959f2809495c53f2e433a625bb4e1dd1a3881dabef5b1ade594c4495a86227c2e207682231d10d6c897aa7232f15ad7852c4ac4a34c0c00694b900000000000000000000000000000000000000000000000000000000000000b4'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: ecrecover fail
  says: registerUser on the proxy refuses a signature whose signer is not in the list
  for:
  - evidence-1
  - what
- id: reg-ok
  call: '0xab6af9a773f9cba6b15db625ac51daa2f1a894e7'
  data: '0x549349f5000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000a100000000000000000000000000000000000000000000000000000000000000a200000000000000000000000000000000000000000000000000000000000000a300000000000000000000000000000000000000000000000000000000000000a40000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001bee309330789c959f2809495c53f2e433a625bb4e1dd1a3881dabef5b1ade594c4495a86227c2e207682231d10d6c897aa7232f15ad7852c4ac4a34c0c00694b900000000000000000000000000000000000000000000000000000000000000b4'
  from: '0x000000000000000000000000000000000000beef'
  override:
    '0xab6af9a773f9cba6b15db625ac51daa2f1a894e7':
      stateDiff:
        '0xa216b631070bf6f9317435cc754a1c420aa67da33584785a0fc287e179d88794': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: with the signer 0xf39f…2266 entered in mapping slot 5, the same registerUser call succeeds on the proxy
  for:
  - evidence-1
  - what
- id: remove-tx
  tx: '0x2bd7c15f282b80e7a261a4df61594bc3d9075ca91767a671117d2c26477cfd37'
  to: '0xab6af9a773f9cba6b15db625ac51daa2f1a894e7'
  ok: true
  says: the setBifrostAddr call of 2022-07-09 that set signer 0x8d520f5b's entry to 0 succeeded
  for:
  - evidence-2
  - what
- id: reg-tx
  tx: '0x3b5c163bb1008bf09313ce9be812757365a10b74e4203eaa3bdae3d5861dd49e'
  to: '0xab6af9a773f9cba6b15db625ac51daa2f1a894e7'
  ok: true
  says: a registerUser call on the proxy succeeded on 2022-07-09
  for:
  - evidence-2
- id: signer-unset
  storage: '0xab6af9a773f9cba6b15db625ac51daa2f1a894e7'
  slot: '0x29b2b24bf27b2d9569cc95a8fca0e6901c603bb9fcac13a17e3d8ae1c2003815'
  is: 0
  says: signer 0x8d520f5bd199877cd6117045374ed2527e2efcea has a zero entry in mapping slot 5 at the block
  for:
  - evidence-2
  - what
- id: last-sig-unset
  call: '0xab6af9a773f9cba6b15db625ac51daa2f1a894e7'
  data: '0x549349f500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000040000000000000000000000002bdaa7e7c4192101326d7077fb04c6405d8b1df90000000000000000000000007545489d942be4eefe78416ace2f44154ec3280300000000000000000000000062b14a4da42493eac99d653866ab0143b44386a000000000000000000000000014c34f4aa4cd3038135008dc56a6042c205158380000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001c6fcb4c5484f80d2a2d43d8f039a977bf189af057eef549fcd23ec75227c238fc429737fbcee5debdc2634f6024d147697dd3170d57a80bae9f045f08bc3b92cd'
  from: '0x76db19433271733bb50b05846fd30deaf578ee61'
  reverts_with: ecrecover fail
  says: 'the 2022-07-09 registration''s signature is refused at the block: its signer is no longer in the list'
  for:
  - evidence-2
  - what
- id: last-sig-set
  call: '0xab6af9a773f9cba6b15db625ac51daa2f1a894e7'
  data: '0x549349f500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000040000000000000000000000002bdaa7e7c4192101326d7077fb04c6405d8b1df90000000000000000000000007545489d942be4eefe78416ace2f44154ec3280300000000000000000000000062b14a4da42493eac99d653866ab0143b44386a000000000000000000000000014c34f4aa4cd3038135008dc56a6042c205158380000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001c6fcb4c5484f80d2a2d43d8f039a977bf189af057eef549fcd23ec75227c238fc429737fbcee5debdc2634f6024d147697dd3170d57a80bae9f045f08bc3b92cd'
  from: '0x76db19433271733bb50b05846fd30deaf578ee61'
  override:
    '0xab6af9a773f9cba6b15db625ac51daa2f1a894e7':
      stateDiff:
        '0x29b2b24bf27b2d9569cc95a8fca0e6901c603bb9fcac13a17e3d8ae1c2003815': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'err: BTC addr collision'
  says: with 0x8d520f5b's entry set, that signature passes the signer check and stops only at the already-registered
    check
  for:
  - evidence-2
  - what
- id: setbifrost-slot5
  bytecode: '0x287ed35ece368ad559ed6e493167c0d69889361a'
  has: 6001600160a01b0390911660009081526005602052604090205556
  says: setBifrostAddr writes the signer mapping in storage slot 5
  for:
  - action
  - evidence-3
  - justification
  - what
- id: setbifrost-owner-ok
  call: '0xab6af9a773f9cba6b15db625ac51daa2f1a894e7'
  data: '0xd715bb57000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb922660000000000000000000000000000000000000000000000000000000000000001'
  from: '0x9f29f2f4d2b243c11c094ae98f84775fb6659037'
  is: 0x
  says: the owner can call setBifrostAddr on the proxy at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: setbifrost-nonowner
  call: '0xab6af9a773f9cba6b15db625ac51daa2f1a894e7'
  data: '0xd715bb57000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb922660000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: only Admin
  says: a caller that is neither the owner nor an admin is refused
  for:
  - evidence-3
- id: owner
  call: '0xab6af9a773f9cba6b15db625ac51daa2f1a894e7'
  fn: owner()(address)
  is: '0x9f29f2f4d2b243c11c094ae98f84775fb6659037'
  says: the proxy's owner is 0x9f29f2f4d2b243c11c094ae98f84775fb6659037
  for:
  - action
  - evidence-3
  - justification
  - upgradeable
  - what
- id: owner-code
  code: '0x9f29f2f4d2b243c11c094ae98f84775fb6659037'
  is: empty
  says: the owner account has no code
  for:
  - evidence-3
  - justification
  - what
- id: owner-nonce
  nonce: '0x9f29f2f4d2b243c11c094ae98f84775fb6659037'
  is: 25
  says: the owner has sent 25 transactions, so its key is live
  for:
  - action
  - evidence-3
  - justification
  - upgradeable
  - what
- id: proxy-slot3
  storage: '0xab6af9a773f9cba6b15db625ac51daa2f1a894e7'
  slot: '0x3'
  is: '0x000000000000000000000000287ed35ece368ad559ed6e493167c0d69889361a'
  says: the proxy's implementation slot 3 holds 0x287ed35e
  for:
  - proxy_of
- id: proxy-delegatecall
  bytecode: '0xab6af9a773f9cba6b15db625ac51daa2f1a894e7'
  has: 6003546001600160a01b03163660008037600080366000845af4
  says: the proxy reads slot 3 and delegatecalls it
  for:
  - proxy_of
- id: src-fallback
  source: '0xab6af9a773f9cba6b15db625ac51daa2f1a894e7'
  file: ProxyEntry.sol
  lines:
  - 114
  - 118
  has: let result := delegatecall(gas(), addr, 0, calldatasize(), 0, 0)
  says: the fallback delegatecalls the stored implementation
  for:
  - proxy_of
- id: src-setlogic
  source: '0xab6af9a773f9cba6b15db625ac51daa2f1a894e7'
  file: ProxyEntry.sol
  lines:
  - 107
  - 112
  has: function setProxyLogic(address logicAddr) onlyOwner override external returns(bool) {
  says: the owner can replace the implementation with setProxyLogic
  for:
  - upgradeable
- id: setlogic-owner-ok
  call: '0xab6af9a773f9cba6b15db625ac51daa2f1a894e7'
  data: '0x25bb8a04000000000000000000000000287ed35ece368ad559ed6e493167c0d69889361a'
  from: '0x9f29f2f4d2b243c11c094ae98f84775fb6659037'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: setProxyLogic succeeds from the owner at the block
  for:
  - upgradeable
- id: setlogic-nonowner
  call: '0xab6af9a773f9cba6b15db625ac51daa2f1a894e7'
  data: '0x25bb8a04000000000000000000000000287ed35ece368ad559ed6e493167c0d69889361a'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: only Owner
  says: setProxyLogic is refused for anyone but the owner
  for:
  - upgradeable
- id: impl-unused
  ref: https://github.com/ethereum/pq-chain-analysis/blob/e13c0e712e7b282b858fc88857f0820f9adae34c/implementation-removals/README.md#L32
  says: 'the search of storage and calls over all blocks: only this proxy runs the implementation, and nobody called it directly'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-ab6af9a7, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-126, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ProxyEntry (slot-3 proxy, added for implementation 0x287ed35e, unverified): registerUser accepts
    only an ECDSA signature from a signer in the slot-5 mapping (no ERC-1271 path); the live owner sets signers
    with setBifrostAddr. Dormant: the only signer ever added (registerBifrost, 2021) was zeroed on 2022-07-09; the
    refuter read every owner''s transactions and found no other. Re-rated LOW to INFORMATIONAL (migration notice).
    Stays a candidate: bytecode evidence, and a signer written by an internal call cannot be ruled out. The refuter
    agreed with no objections.'
- who: "reader-126"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode and calls back each claim: ecrecover vs owner-set signer list, signer removed 2022, live owner setBifrostAddr. Candidate with its open question; PQ-17 INF fits."
  claims: "e0b26c31d5f714b0bab41c51b3ecb4d4ae568bf36a3c5a7a39ba420a153bce42"
related: []
---

## What happens

registerUser lets a user register addresses only with an ECDSA signature from a signer in a list the owner sets. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. The signer that approved registrations was removed in 2022; the live owner can set one again.

## Evidence

- [registerUser](https://etherscan.io/address/0x287ed35ece368ad559ed6e493167c0d69889361a#code) recovers a signer with ecrecover and refuses one not in the signer list ("ecrecover fail").
- The owner [removed](https://etherscan.io/tx/0x2bd7c15f282b80e7a261a4df61594bc3d9075ca91767a671117d2c26477cfd37) signer 0x8d520f…fcea on 2022-07-09, the key that signed [this registration](https://etherscan.io/tx/0x3b5c163bb1008bf09313ce9be812757365a10b74e4203eaa3bdae3d5861dd49e).
- [setBifrostAddr](https://etherscan.io/address/0x287ed35ece368ad559ed6e493167c0d69889361a#code) lets the owner 0x9f29f2…9037, an account without code, set or replace a signer.

## Reviewer notes

### Mechanism

The address is ProxyEntry (verified): its fallback delegatecalls the address in storage slot 3, 0x287ed35ece368ad559ed6e493167c0d69889361a, whose code is unverified; setProxyLogic, callable only by the owner, replaces it. registerUser (0x549349f5) recovers a signer with the ecrecover precompile, forwarding all gas (GAS before STATICCALL), and requires a nonzero entry for it in mapping slot 5, else it reverts 'ecrecover fail'; it then writes the user's entries through the database 0x1543da6368937d7d377707d8a3663a024fd4ae66 in slot 4. setBifrostAddr (0xd715bb57) writes mapping slot 5 and requires the owner (slot 0) or an admin (mapping slot 2). The owner removed signer 0x8d520f5bd199877cd6117045374ed2527e2efcea by setting its entry to 0 on 2022-07-09; with that entry set, the signature of registration tx 0x3b5c16… passes the signer check and stops at 'err: BTC addr collision' (already registered), without it it reverts 'ecrecover fail'. At the block the owner is 0x9f29f2f4d2b243c11c094ae98f84775fb6659037 (no code, nonce 25), and setBifrostAddr and setProxyLogic succeed from it. The path looks dormant: no signer entry is known to be set at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with real code: neither isValidSignature selector is in the implementation's code, so the 65-byte ERC-1271 rule does not apply.
- Ruled out: a fixed gas amount: the ecrecover staticcall forwards all gas, so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: a closed path: the last known signer's entry is zero, but the owner, a live account without code, can set a signer with setBifrostAddr, so the path is dormant, not closed.
- Ruled out: a direct path for users: a caller without the signer's approval is refused ('ecrecover fail'); the owner can also call setETHUser and setBTCuser (calls from the owner succeed, from others revert 'only Admin'), an operator path whose exact effect is read only from unverified code.
- Ruled out: an unused implementation: this address is the proxy in use, with the database set in slot 4; nobody uses the implementation 0x287ed35e on its own.
- Ruled out: holdings: the address holds 0 ETH and 0 BFC (the token in its BFC slot) at the block.

### Questions

- Is any signer entry other than 0x8d520f5bd199877cd6117045374ed2527e2efcea nonzero at block 26,438,999? The mapping cannot be listed; the proxy's top-level transactions show only registerBifrost and setBifrostAddr for that one key, so the path looks dormant, but a write through an internal call would not show there.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
- 2026-12-29: the note on the implementation is corrected, because its own card is removed: its address is not used on its own (#6053).
