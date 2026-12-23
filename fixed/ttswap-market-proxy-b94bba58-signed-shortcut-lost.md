---
id: ttswap-market-proxy-b94bba58-signed-shortcut-lost
format: 2
title: TTSwap traders whose accounts take real code lose relayed swaps
status: confirmed
severity: INFORMATIONAL
justification: Only the relayed path fails for a trader whose account takes real code; a direct call still swaps.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb94bba58d4fd3c67006bcfe6b2872f587e2e6963'
  name: TTSwap_Market_Proxy
  code: verified
  code_url: https://etherscan.io/address/0xd0c10f91823ec912233b9a190f57c9f5a83105d9#code
  proxy_of: '0xd0c10f91823ec912233b9a190f57c9f5a83105d9'
  copies: 2
  family: 9950e916175ac9229f578fd7f5863943
  upgradeable: 'yes'
value:
  usd: 882
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Tell traders to call buyGood and payGood directly once their accounts take real code.
evidence_level: source
checks:
- id: skip
  source: '0xd0c10f91823ec912233b9a190f57c9f5a83105d9'
  file: src/TTSwap_Market.sol
  lines:
  - 414
  - 415
  has: if (msg.sender != _trader)
  says: buyGood checks a signature only when the caller is not the trader
  for:
  - action
  - evidence-1
  - justification
  - what
- id: skip2
  source: '0xd0c10f91823ec912233b9a190f57c9f5a83105d9'
  file: src/TTSwap_Market.sol
  lines:
  - 558
  - 559
  has: if (msg.sender != _trader)
  says: payGood checks a signature only when the caller is not the trader
  for:
  - action
  - evidence-1
  - what
- id: verify
  source: '0xd0c10f91823ec912233b9a190f57c9f5a83105d9'
  file: src/libraries/L_SignatureVerification.sol
  lines:
  - 54
  - 56
  has: if (signer != claimedSigner) revert InvalidSigner();
  says: the recovered address must equal the trader
  for:
  - justification
  - what
- id: ecdsa
  source: '0xd0c10f91823ec912233b9a190f57c9f5a83105d9'
  file: src/libraries/L_SignatureVerification.sol
  line: 54
  has: address signer = ecrecover(hash, v, r, s);
  says: the signature is recovered with ecrecover, with no ERC-1271 path
  for:
  - justification
  - what
- id: impl
  call: '0xb94bba58d4fd3c67006bcfe6b2872f587e2e6963'
  fn: implementation()(address)
  is: '0xd0c10f91823ec912233b9a190f57c9f5a83105d9'
  says: the proxy runs this implementation at the block
  for:
  - proxy_of
- id: upg
  call: '0xb94bba58d4fd3c67006bcfe6b2872f587e2e6963'
  fn: upgradeable()(bool)
  is: 'true'
  says: upgrades are still enabled
  for:
  - upgradeable
- id: upgfn
  source: '0xb94bba58d4fd3c67006bcfe6b2872f587e2e6963'
  file: src/TTSwap_Market_Proxy.sol
  lines:
  - 65
  - 66
  has: implementation = _implementation;
  says: a market admin can replace the implementation
  for:
  - upgradeable
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b94bba58, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-33, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TTSwap market proxy (implementation 0xd0c10f91 in slot 0, upgradeable by a market admin): buyGood
    and payGood check a trader''s ECDSA signature only when someone else sends the trade (no ERC-1271), so a trader
    with real code can still trade directly. Re-rated from LOW to INFORMATIONAL PQ-19. The refuter agreed.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The re-run source and call checks back every claim: buyGood and payGood verify an ecrecover signature only when the caller is not the trader, have no ERC-1271 path and no EOA-only check, so a direct call stays open. PQ-19, migration-notice, INFORMATIONAL, liveness and the action follow the rules."
  claims: "7c7657c7c4e3d3a11bba7075c04799c8c6f788dd61204c60ae8aa3de89356177"
related: []
---

## What happens

TTSwap's market lets a relayer submit a trader's swap with the trader's ECDSA signature; the trader can also call the same functions directly. A trader whose account takes real code can no longer sign for a relayer; an EIP-7702 delegation keeps working.

## Evidence

- [buyGood](https://sourcify.dev/server/repo-ui/1/0xd0c10f91823ec912233b9a190f57c9f5a83105d9) checks the trader's signature only when the caller is not the trader; payGood does the same.

## Reviewer notes

### Mechanism

The proxy delegates every call to the implementation stored in its first slot. buyGood (lines 395-436) and payGood (lines 534-575) of the implementation call verify only when msg.sender differs from _trader; verify (L_SignatureVerification, lines 54-56) recovers with ecrecover and requires the result to equal _trader. When the trader sends the transaction itself no signature is checked.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: verify has none and compares the recovered address only (lines 54-56).
- Ruled out: a fixed gas amount: the recovery is the Solidity ecrecover builtin, which forwards all gas.
- Ruled out: an unused address: the proxy points at the implementation at the block and has upgradeable set.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
