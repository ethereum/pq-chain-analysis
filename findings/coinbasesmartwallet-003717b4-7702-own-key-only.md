---
id: coinbasesmartwallet-003717b4-7702-own-key-only
format: 2
title: Account's EIP-7702 delegate stops working if the account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes real code; its holder can keep the delegation. A guardian can still
  act.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x003717b41801f3444ef79bc9c704e28200c5f9d0'
  name: CoinbaseSmartWallet
  code: bytecode
  code_url: https://etherscan.io/address/0x37f0f29696cf81b41ed5a35ea7a278f6c8409a90#code
  copies: 20
  family: '0x9c371216928511230bc3700f2b34966ffe897f5504ee570882a25fdc6805d91e'
  upgradeable: null
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the delegation, or move to logic with another key, before the account takes real code; review its guardian.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x003717b41801f3444ef79bc9c704e28200c5f9d0'
  is: delegation
  target: '0x37f0f29696cf81b41ed5a35ea7a278f6c8409a90'
  says: the account's code is an EIP-7702 delegation to the executor delegate
  for:
  - action
  - evidence-2
  - justification
  - what
- id: selbatch
  bytecode: '0x37f0f29696cf81b41ed5a35ea7a278f6c8409a90'
  has: 63b3c18adc
  says: the delegate dispatches the signed batch selector 0xb3c18adc
  for:
  - what
- id: signed
  bytecode: '0x37f0f29696cf81b41ed5a35ea7a278f6c8409a90'
  has: 496e76616c6964207369676e6174757265
  says: the delegate has an Invalid signature revert on its ecrecover path
  for:
  - evidence-1
  - justification
  - what
- id: nonceerr
  bytecode: '0x37f0f29696cf81b41ed5a35ea7a278f6c8409a90'
  has: 496e76616c69642064656c65676174696f6e206e6f6e6365
  says: the delegate checks a delegation nonce
  for:
  - evidence-1
- id: own
  bytecode: '0x37f0f29696cf81b41ed5a35ea7a278f6c8409a90'
  has: 4e6f7420617574686f72697a656420677561726469616e
  says: the delegate has a Not authorized guardian check (caller must be the account itself)
  for:
  - what
- id: no1271
  selector: '0x37f0f29696cf81b41ed5a35ea7a278f6c8409a90'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the delegate has no ERC-1271 isValidSignature
  for:
  - what
- id: noslot
  bytecode: '0x37f0f29696cf81b41ed5a35ea7a278f6c8409a90'
  has: 360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc
  absent: true
  says: the delegate never reads the EIP-1967 implementation slot
  for:
  - proxy_of
- id: guardian-call
  call: '0x003717b41801f3444ef79bc9c704e28200c5f9d0'
  fn: executeCall(address,bytes,uint256)(bool,bytes)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - 0x
  - '0'
  from: '0x2dce0f3de9852f994189e16773642d2cf7b47b37'
  is:
  - true
  - 0x
  says: the guardian can call executeCall with no signature
  for:
  - justification
  - what
- id: stranger-reverts
  call: '0x003717b41801f3444ef79bc9c704e28200c5f9d0'
  fn: executeCall(address,bytes,uint256)(bool,bytes)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - 0x
  - '0'
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: Not authorized guardian
  says: a stranger is refused
  for:
  - what
- id: registry-guardian
  call: '0x38be69e20374e55c2b1fb2a44db2efebf26aa6ae'
  data: '0x65da1264000000000000000000000000003717b41801f3444ef79bc9c704e28200c5f9d0'
  is: '0x0000000000000000000000002dce0f3de9852f994189e16773642d2cf7b47b37'
  says: registry names the guardian of the account
  for:
  - action
  - what
- id: name
  source: '0x000100abaad02f1cfc8bbe32bd5a564817339e72'
  file: src/CoinbaseSmartWallet.sol
  line: 22
  has: contract CoinbaseSmartWallet is ERC1271, IAccount, MultiOwnable, UUPSUpgradeable, Receiver {
  says: the wallet's verified implementation 0x000100abaad02f1cfc8bbe32bd5a564817339e72 names the contract
    CoinbaseSmartWallet in its source
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-003717b4, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2/what-3: the registry''s guardian can call executeCall/executeBatch/sweep/transfer without
    a signature; card omits it, pattern/severity (PQ-19?) need re-judging; header: name CoinbaseSmartWallet, Code
    link and Upgradeable yes come from a stale 1967 slot; the running code is the delegate 0x37f0f296; no idleness
    sentence: card says 0 txs in 90d but the study row has 37 calls to 2026-09-30; account nonce 51 at blocks 26000000
    and 26438999 (the card was edited after this answer)'
- who: reader-72, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter disagree; what-2: a registry-assigned guardian also acts on the account with no signature;
    the sentence ''only from the account itself or with its own signature'' omits i; what-3: with real code the
    guardian path still works, so the delegate does not simply stop working; action: does not mention the guardian,
    who can act whatever the holder does; facts: Upgradeable yes and name/code link come from a stale EIP-1967 slot
    in the account storage, not from the running code; justification: true for the signed path but silent on the
    guardian path; severity: INFORMATIONAL fits a notice only if the guardian does not already act directly; re-judge
    with the guardian; pattern: PQ-20 vs PQ-19: a direct path by the registry guardian exists, re-judge. Resolved:
    the card was corrected with the refuter''s checks and wording.'
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks ok: 7702 delegation to a delegate with a signed batch path recovering to address(this), no ERC-1271 (0x1626ba7e absent); guardian acts unsigned, a different party; no duplicate."
  claims: "48379aae5bdc4bba3842d7bd696494603fdde9e6bfcf947e68fb097a9718c180"
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks re-ran ok: the account is a 7702 delegation to a delegate whose signed batch recovers to address(this) with no ERC-1271, and the registry guardian acts unsigned as the card says."
  claims: "ed382f88b909d79ed28392589f353a19fdc25dd2b7ece97647c98a6f0d14fddf"
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-run at block all ok: 7702 delegation to a delegate whose only signed path recovers to address(this), no ERC-1271; guardian path stated; no duplicate filed."
  claims: "08537a81ada8a81713a3ce26805d8878d8cdac4180e5836389702ff364263161"
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-run at block all ok: 7702 delegation to a delegate whose only signed path recovers to address(this), no ERC-1271; guardian path stated; no duplicate filed."
  claims: "954227482bd687286495a5f3d7cf39510cea7e7d251bfd41ec96caabd601d9c0"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 20, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "c38893bd26dc6d03f4de753ad776b00ea50963d759bd4c76b88dd4efaf207168"
related: []
---

## What happens

This account is an EIP-7702 account that runs an executor delegate for batched calls. A call runs from the account itself, from its own signature (no ERC-1271 path) or from a registry-named guardian. With real code the signed path stops; the guardian still acts.

## Evidence

- The delegate's [bytecode](https://etherscan.io/address/0x37f0f29696cf81b41ed5a35ea7a278f6c8409a90#code) rejects a bad signature and keeps a nonce per signer.
- The account's [code](https://etherscan.io/address/0x003717b41801f3444ef79bc9c704e28200c5f9d0) is a delegation to that delegate.

## Reviewer notes

### Mechanism

The delegate (unverified, read from bytecode and a decompiler) has executeCall, executeBatch, sweep and transfer functions behind a Gas Firewall check, and one signed batch function (selector 0xb3c18adc: calls, nonce, v, r, s). That function keeps address(this) on its stack: a call from the account itself skips the signature; otherwise it builds an EIP-712 hash with address(this) as verifying contract and signer, ecrecovers, requires the recovered address equal that value ('Invalid signature'), and checks and bumps nonces[signer] ('Invalid delegation nonce'). No ERC-1271 selector appears. Leftover Coinbase proxy slot in the account's storage is not read by the delegate.

### Checks

- Header facts: this address alone, at block 26,438,999; 20 accounts delegate to this code.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b appears in the delegate.
- Ruled out: the Coinbase implementation in the account's EIP-1967 slot: the delegate never reads that slot, so the tool's proxy and name facts do not describe the running logic.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 21 -> 20, every account on the delegate at block 26,438,999 (#3670).
