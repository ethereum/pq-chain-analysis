---
id: erc2771forwarder-c558be30-signed-shortcut-lost
format: 2
title: DealBlock forwarder senders whose accounts take real code lose relayed calls
status: confirmed
severity: INFORMATIONAL
justification: Breaks only when a sender moves its account to real code, and only the relayed request is refused.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc558be3047fddab042d0755fbe7d4a0a938d2e31'
  name: ERC2771Forwarder
  code: verified
  code_url: https://etherscan.io/address/0xc558be3047fddab042d0755fbe7d4a0a938d2e31#code
  copies: 2
  family: 7e000fc0791905974456e95773ad44f2
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: rec
  source: '0xc558be3047fddab042d0755fbe7d4a0a938d2e31'
  file: '@openzeppelin/contracts/metatx/ERC2771Forwarder.sol'
  line: 235
  has: ).tryRecover(request.signature);
  says: the request's signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xc558be3047fddab042d0755fbe7d4a0a938d2e31'
  file: '@openzeppelin/contracts/metatx/ERC2771Forwarder.sol'
  line: 208
  has: isValid && recovered == request.from
  says: a request is valid only if the recovered signer equals its sender
  for:
  - evidence-1
  - justification
  - what
- id: revert
  source: '0xc558be3047fddab042d0755fbe7d4a0a938d2e31'
  file: '@openzeppelin/contracts/metatx/ERC2771Forwarder.sol'
  lines:
  - 272
  - 274
  has: revert ERC2771ForwarderInvalidSigner(signer, request.from);
  says: execute reverts when the signer does not match
  for:
  - evidence-1
  - justification
  - what
- id: ecr0
  source: '0xc558be3047fddab042d0755fbe7d4a0a938d2e31'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 148
  - 149
  has: if (signer == address(0)) {
  says: recovery uses ecrecover, and an empty result is reported as an invalid signature
  for:
  - justification
  - what
- id: no1271
  selector: '0xc558be3047fddab042d0755fbe7d4a0a938d2e31'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the forwarder never asks a sender through ERC-1271
  for:
  - evidence-1
  - what
- id: no1271legacy
  selector: '0xc558be3047fddab042d0755fbe7d4a0a938d2e31'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 interface
  for:
  - what
- id: noadmin
  source: '0xc558be3047fddab042d0755fbe7d4a0a938d2e31'
  file: '@openzeppelin/contracts/metatx/ERC2771Forwarder.sol'
  line: 51
  has: contract ERC2771Forwarder is EIP712, Nonces {
  says: the forwarder inherits only EIP712 and Nonces, with no owner or pause
  for:
  - what
- id: noproxy
  storage: '0xc558be3047fddab042d0755fbe7d4a0a938d2e31'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - what
- id: domain
  call: '0xc558be3047fddab042d0755fbe7d4a0a938d2e31'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - DealBlockForwarder
  - '1'
  - 1
  - '0xc558be3047fddab042d0755fbe7d4a0a938d2e31'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: the forwarder's signing domain is named DealBlockForwarder
  for:
  - what
- id: trusted
  call: '0xbaf73bf0c470f211f233d1cc3157217ffd046c25'
  fn: isTrustedForwarder(address)(bool)
  args:
  - '0xc558be3047fddab042d0755fbe7d4a0a938d2e31'
  is: true
  says: the contract at 0xbaf73bf0 trusts this forwarder
  for:
  - evidence-2
  - what
- id: slot15
  storage: '0xbaf73bf0c470f211f233d1cc3157217ffd046c25'
  slot: '0xf'
  is: '0x000000000000000000000000c558be3047fddab042d0755fbe7d4a0a938d2e31'
  says: the trusting contract holds this forwarder's address in its storage
  for:
  - evidence-2
  - what
- id: targetimpl
  storage: '0xbaf73bf0c470f211f233d1cc3157217ffd046c25'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000fced27ea05a3424bcf43e6c158ac6858aba6365d'
  says: the trusting contract is a proxy for implementation 0xfced27ea
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc558be3047fddab042d0755fbe7d4a0a938d2e31'
  is: 0
  says: the forwarder holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: reader-155, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DealBlock ERC-2771 forwarder: relays only when the ECDSA signer equals the sender, no ERC-1271
    path, no owner; a migration notice, INFORMATIONAL (was LOW). The refuter was unsure that the trusting contract
    (0xbaf73bf0, unverified implementation) keeps a direct path. Reader resolution: an index of mainnet calls and
    logs shows the forwarder was never used since deployment. The card names no direct path and gives no action,
    and its open questions moved to the ruled-out notes, as for forwarder 0xc97b5287.'
- who: "reader-155"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "dbf122a7ed70104e430e7f4ff355b222e9f51b654b7e9775d69814da8799e3b8"
related: []
---

## What happens

This DealBlock forwarder relays a request only when the ECDSA-recovered signer equals the request's sender. It has no owner or upgrade path, and an upgradeable contract at 0xbaf73bf0 trusts it. A sender whose account takes real code can no longer sign here; an EIP-7702 delegation keeps working.

## Evidence

- [The forwarder](https://etherscan.io/address/0xc558be3047fddab042d0755fbe7d4a0a938d2e31#code) recovers the signer with ECDSA only and reverts unless it equals the request's sender.
- [The contract that trusts it](https://etherscan.io/address/0xbaf73bf0c470f211f233d1cc3157217ffd046c25) answers true to isTrustedForwarder for this forwarder.

## Reviewer notes

### Mechanism

execute and executeBatch call _execute, which calls _validate (ERC2771Forwarder.sol lines 200-211). _recoverForwardRequestSigner hashes the EIP-712 request and recovers it with ECDSA tryRecover (line 235); signerMatch requires no error and recovered == request.from (line 208); execute reverts with ERC2771ForwarderInvalidSigner otherwise (lines 272-274), and executeBatch skips the request. ECDSA.tryRecover reports an error when ecrecover returns the zero address (ECDSA.sol lines 148-149), which is what EIP-8151 gives for a signer with real code. Neither ERC-1271 selector is in the runtime code. The forwarder inherits only EIP712 and Nonces (line 51) and its EIP-1967 slot is empty, so nobody can change it. Its EIP-712 domain name is DealBlockForwarder. The proxy 0xbaf73bf0c470f211f233d1cc3157217ffd046c25 (implementation 0xfced27ea05a3424bcf43e6c158ac6858aba6365d, unverified) answers true to isTrustedForwarder(this forwarder) and holds this forwarder in storage slot 15. The recovery forwards all remaining gas; request.gas goes only to the target call (line 290).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for senders with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code, and _validate has none (lines 200-211).
- Ruled out: a fixed gas amount for the recovery: ECDSA calls ecrecover with all remaining gas; request.gas is only the target call's budget.
- Ruled out: a rechecked signature: execute consumes the request at once and bumps the signer's nonce (line 280); nothing is checked later.
- Ruled out: a copy: the row names one more address running this code; the dossier lists no copy, so none is judged here.
- Ruled out: funds held: the forwarder holds 0 ETH at the block, and executeBatch refunds the value of failed requests.
- Ruled out: use of this forwarder: an index of mainnet transactions, internal calls and logs (XATU, a lead read by the reader) shows no call to it and no ExecutedForwardRequest since deployment; the card claims nothing about a direct path at the proxy that trusts it, whose code is unverified.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
