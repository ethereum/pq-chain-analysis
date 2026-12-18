---
id: gateway-998d7c17-signed-shortcut-lost
format: 2
title: Across Gateway users with real code lose signed transferFrom funding
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing locks: the same funding stays open by a direct call or by Permit2, which asks accounts with
  code.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x998d7c178a1f9607b47ea3a8e22426451b3ce707'
  name: Gateway
  code: verified
  code_url: https://etherscan.io/address/0x64cfa63acd51ab86ff1f4f2adb3c8da1d7d42ab0#code
  proxy_of: '0x64cfa63acd51ab86ff1f4f2adb3c8da1d7d42ab0'
  copies: 1
  upgradeable: 'yes'
  admin: '0x4c45f70b1d9a7a6d1984daccad74d0e973b73f01'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have users whose accounts take real code fund steps by direct transferFrom or Permit2 instead of a signed
  transferFrom.
evidence_level: source
checks:
- id: impl
  storage: '0x998d7c178a1f9607b47ea3a8e22426451b3ce707'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000064cfa63acd51ab86ff1f4f2adb3c8da1d7d42ab0'
  says: the proxy runs implementation 0x64cf...2ab0
  for:
  - what
- id: sig
  source: '0x64cfa63acd51ab86ff1f4f2adb3c8da1d7d42ab0'
  file: src/modules/GatewayFunding.sol
  has: _pullSignedTransferFrom(stepId, entry.data, to);
  says: the signed transferFrom is one funding type
  lines:
  - 109
  - 110
  for:
  - what
- id: rec
  source: '0x64cfa63acd51ab86ff1f4f2adb3c8da1d7d42ab0'
  file: src/modules/GatewayFunding.sol
  has: if (signer != from) revert IGateway.InvalidSignedTransferSignature();
  says: the ECDSA-recovered signer must be `from`
  lines:
  - 220
  - 221
  for:
  - evidence-1
  - what
- id: pull
  source: '0x64cfa63acd51ab86ff1f4f2adb3c8da1d7d42ab0'
  file: src/modules/GatewayFunding.sol
  has: IERC20(token).safeTransferFrom(from, to, amount);
  says: the signed path pulls the user's tokens
  line: 224
  for:
  - what
- id: direct
  source: '0x64cfa63acd51ab86ff1f4f2adb3c8da1d7d42ab0'
  file: src/modules/GatewayFunding.sol
  has: IERC20(token).safeTransferFrom(msg.sender, to, amount);
  says: direct funding pulls from the caller
  lines:
  - 120
  - 122
  for:
  - action
  - evidence-1
  - justification
  - what
- id: p2
  source: '0x64cfa63acd51ab86ff1f4f2adb3c8da1d7d42ab0'
  file: src/modules/GatewayFunding.sol
  has: unwrapped inner signature via EIP-1271.
  says: Permit2 funding asks contract signers through ERC-1271
  lines:
  - 125
  - 129
  for:
  - action
  - justification
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x998d7c178a1f9607b47ea3a8e22426451b3ce707'
  is: '0'
  says: the Gateway holds no ETH
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-998d7c17-2, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Across Gateway users with real code lose signed transferFrom funding. Across''s Gateway can pull
    a user''s tokens for a step on that user''s ECDSA-signed transferFrom authorization, relayed by anyone. A user
    whose account takes real code loses this signed path and keeps direct funding and Permit2; an EIP-7702 delegation
    keeps all three. Have users whose accounts take real code fund steps by direct transferFrom or Permit2 instead
    of a signed INFORMATIONAL PQ-19 (confirmed), moved from the old INFORMATIONAL entry. Refuter agreed.'
related: []
---

## What happens

Across's Gateway can pull a user's tokens for a step on that user's ECDSA-signed transferFrom authorization, relayed by anyone. A user whose account takes real code loses this signed path and keeps direct funding and Permit2; an EIP-7702 delegation keeps all three.

## Evidence

- [_pullSignedTransferFrom](https://etherscan.io/address/0x64cfa63acd51ab86ff1f4f2adb3c8da1d7d42ab0#code) requires the ECDSA-recovered signer to equal `from`; _pullTransferFrom pulls from the caller.

## Reviewer notes

### Mechanism

The proxy runs implementation 0x64cf...2ab0. Its funding dispatcher (GatewayFunding.sol lines 101-113) routes FUNDING_SIGNED_TRANSFER_FROM to _pullSignedTransferFrom (lines 204-225), which recovers an EIP-712 authorization with ECDSA.recover, requires it to equal `from` and then transfers from `from`. _pullTransferFrom (lines 120-123) pulls from msg.sender with no signature, and _pullPermit2Witness (lines 129-130) uses Permit2, which asks contract signers through ERC-1271.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path in the signed transferFrom: it uses ECDSA.recover only (line 220).
- Ruled out: a lock: direct and Permit2 funding remain for accounts with real code.
- Ruled out: EIP-2612 and EIP-3009 funding: their signatures are checked by the token, not here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
