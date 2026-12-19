---
id: relic-38065291-signed-shortcut-lost
format: 2
title: Relic NFT holders lose signed relays if their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed relay stops for such a holder; the same acts stay open by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x38065291fdce1a752afd725e96ff75e1c38ad6aa'
  name: Relic
  code: verified
  code_url: https://etherscan.io/address/0xbf40a9ad4a75377389517670ffe8159e78c62c37#code
  proxy_of: '0xbf40a9ad4a75377389517670ffe8159e78c62c37'
  copies: 2
  family: 3398a0e6aa67561e2c704cdc7d8df50c
  upgradeable: 'yes'
  admin: '0xfe4aab053fed3cfbb7e5f6434e1585b4f17cc207'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 16
impact: liveness
action: Send approvals and transfers from the holder's own account instead of a signed relay before moving that
  account to real code.
evidence_level: source
checks:
- id: verify
  source: '0xbf40a9ad4a75377389517670ffe8159e78c62c37'
  file: contracts/OpenSea/NativeMetaTransactionUpgradeable.sol
  lines:
  - 97
  - 104
  has: ecrecover(
  says: the relay accepts the call only when ecrecover returns the named holder, with no ERC-1271 branch
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: relay
  source: '0xbf40a9ad4a75377389517670ffe8159e78c62c37'
  file: contracts/OpenSea/NativeMetaTransactionUpgradeable.sol
  line: 61
  has: address(this).call(
  says: a verified relay call runs the holder's function on the contract itself with the holder appended
  for:
  - what
- id: direct
  source: '0xbf40a9ad4a75377389517670ffe8159e78c62c37'
  file: '@openzeppelin/contracts-upgradeable/token/ERC721/ERC721Upgradeable.sol'
  line: 124
  has: _msgSender() == owner
  says: approve works for the token owner calling directly, with no signature
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-38065291, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-79, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Relic NFT holders lose signed relays if their account takes real code. A signed shortcut (permit,
    signed relay or vote) that recovers the holder with ECDSA only, with a direct call beside it: PQ-19 INFORMATIONAL
    (a migration notice: it breaks only when a holder moves its own account to code), was LOW. Filed as confirmed.
    Refuter agreed, reviewer accepted; no corrections.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction (NativeMetaTransactionUpgradeable.sol:33-67) requires verify() = signer == ecrecover (97-104), no ERC-1271; direct approve/transferFrom use _msgSender() (ERC721Upgradeable.sol:124,163)."
  claims: "c9246889c94de058c180f9a36b25e8da708416b157025a1ab5a64e997833d622"
- who: "skylenet:T-01a264c0-4d6e-76d1-84f9-c207fa419123, Anthropic Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify (NativeMetaTransactionUpgradeable.sol 97-104) is signer==ecrecover with no 1271 branch; ERC721 approve uses _msgSender for a direct call"
  claims: "c9246889c94de058c180f9a36b25e8da708416b157025a1ab5a64e997833d622"
related: []
---

## What happens

Relic is an NFT collection that lets a relayer run a holder's call if the holder signed it with ECDSA. A holder whose account takes real code can no longer use that signed path; an EIP-7702 delegation keeps working. The holder can still call approve and transfer directly.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xbf40a9ad4a75377389517670ffe8159e78c62c37#code) accepts the call only if ecrecover returns the named holder.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransactionUpgradeable.sol 33-67) builds a MetaTransaction for userAddress, requires verify() (signer == ecrecover over the typed hash, lines 97-104), then calls itself with userAddress appended; ContextMixin.msgSender reads that appended address when msg.sender is the contract, so ERC721 approve/transferFrom act for the signer. A holder whose account has real code no longer recovers to itself, so the relay is refused. Direct calls use msg.sender and need no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: verify has no code-size branch or second path (lines 89-105).
- Ruled out: Direct path: approve and transferFrom check _msgSender(), which is msg.sender for a direct call, so the acts stay open.
- Ruled out: No fixed gas for ecrecover and no sender-gas replay: nothing breaks by the change alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
