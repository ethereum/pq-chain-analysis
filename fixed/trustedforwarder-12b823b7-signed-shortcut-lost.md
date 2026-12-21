---
id: trustedforwarder-12b823b7-signed-shortcut-lost
format: 2
title: Relayed calls stop for users whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a user who moves its own account to real code loses relaying; a direct call to the target still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x12b823b7446bf660862a7d32dc329a5715a32429'
  name: TrustedForwarder
  code: verified
  code_url: https://etherscan.io/address/0x12b823b7446bf660862a7d32dc329a5715a32429#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell users to call the target directly once their accounts take real code; an EIP-7702 delegation keeps
  relaying.
evidence_level: source
checks:
- id: ecdsa
  source: '0x12b823b7446bf660862a7d32dc329a5715a32429'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 67
  has: address signer = ecrecover(hash, v, r, s);
  says: the signature is recovered with ecrecover, with no ERC-1271 path
  for:
  - evidence-1
  - justification
  - what
- id: match-from
  source: '0x12b823b7446bf660862a7d32dc329a5715a32429'
  file: /home/nailkhaf/github/san-rewards/contracts/gsn/MinimalForwarder.sol
  line: 55
  has: return !_nonces[req.from][req.nonce] && signer == req.from;
  says: the recovered signer must equal the user named in the request
  for:
  - action
  - evidence-1
  - justification
  - what
- id: forward
  source: '0x12b823b7446bf660862a7d32dc329a5715a32429'
  file: /home/nailkhaf/github/san-rewards/contracts/gsn/MinimalForwarder.sol
  line: 69
  has: (bool success, bytes memory returndata) = req.to.call(abi.encodePacked(req.data, req.from));
  says: the forwarder calls the target with the signer's address appended
  for:
  - what
- id: relayer-gate
  source: '0x12b823b7446bf660862a7d32dc329a5715a32429'
  file: /home/nailkhaf/github/san-rewards/contracts/gsn/TrustedForwarder.sol
  line: 53
  has: onlyRole(RELAYER_ROLE)
  says: only a holder of RELAYER_ROLE can submit a signed request
  for:
  - what
- id: registered-gate
  source: '0x12b823b7446bf660862a7d32dc329a5715a32429'
  file: /home/nailkhaf/github/san-rewards/contracts/gsn/TrustedForwarder.sol
  line: 45
  has: require(registeredContracts[req.to], "Contract must be registered");
  says: a request is forwarded only to a registered target
  for:
  - what
- id: registered
  call: '0x12b823b7446bf660862a7d32dc329a5715a32429'
  fn: registeredContracts(address)(bool)
  args:
  - '0xbcc92f1f6a17a9043c81dc36a43a6e17674e151b'
  is: true
  says: the target 0xbcc92f1f... is registered at the block
  for:
  - what
- id: relayer
  call: '0x12b823b7446bf660862a7d32dc329a5715a32429'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2b7fb3b832174769106daebcfd6d1970523240dda11281102db9363b83b0dc4'
  - '0x08622f6e5d39c2b87e38d37f65e861c46a025778'
  is: true
  says: the relayer 0x08622f6e... holds RELAYER_ROLE at the block
  for:
  - what
- id: trusted
  call: '0xbcc92f1f6a17a9043c81dc36a43a6e17674e151b'
  fn: isTrustedForwarder(address)(bool)
  args:
  - '0x12b823b7446bf660862a7d32dc329a5715a32429'
  is: true
  says: the target still takes the appended sender from this forwarder
  for:
  - evidence-2
  - what
- id: twin-call
  call: '0xbcc92f1f6a17a9043c81dc36a43a6e17674e151b'
  fn: submitRequest(address)(uint256)
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  is: 22
  says: a user calling the target directly passes its sender check (submitRequest returns the new request id)
  for:
  - action
  - evidence-2
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-12b823b7, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-116, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TrustedForwarder: relays a request only when the ECDSA signer is req.from; its registered target
    trusts it and accepts the same call directly; live. PQ-19 migration notice, INFORMATIONAL (was LOW). Refuter
    agreed.'
- who: "reader-116"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify requires ECDSA signer == req.from, no 1271; target registered and trusts the forwarder, relayer role held; direct submitRequest works"
  claims: "91ce29a1a2468e75e1547ecc73dc2cfc1ebbc0a9b0a5c21c3e000742ccb2f6df"
related: []
---

## What happens

This forwarder lets a relayer submit a user's ECDSA-signed request and calls the registered target as that user. Its registered target trusts it, and a relayer holds the role at the block. A user whose account has real code stops recovering and loses relaying; an EIP-7702 delegation keeps working.

## Evidence

- [verify](https://etherscan.io/address/0x12b823b7446bf660862a7d32dc329a5715a32429#code) accepts a request only if the ECDSA signer equals req.from, with no ERC-1271 path.
- The [target](https://etherscan.io/address/0xbcc92f1f6a17a9043c81dc36a43a6e17674e151b#code) trusts this forwarder and also accepts the same request sent directly by the user.

## Reviewer notes

### Mechanism

execute (TrustedForwarder.sol 50-60) is onlyRole(RELAYER_ROLE). verify (39-48) requires registeredContracts[req.to], then MinimalForwarder.verify (34-56) recovers the EIP-712 hash with OZ ECDSA.recover and requires signer == req.from and an unused nonce. MinimalForwarder.execute (58-72) marks the nonce and calls req.to with req.from appended. The registered target 0xbcc92f1f... is a proxy running WalletHunters (verified on Etherscan at 0x7d8978a9...), an ERC2771ContextUpgradeable recipient: _msgSender is the appended address only when msg.sender is its trusted forwarder, else msg.sender. Its user functions check x == _msgSender() (submitRequest, line 167), so a direct call does the same act; the twin-call check runs submitRequest from the hunter itself. registerContracts (62-77) is DEFAULT_ADMIN_ROLE-only; the target's admin can change its forwarder (setTrustedForwarder, WalletHunters.sol 720-725).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: the source has no isValidSignature and no SignatureChecker; recover goes straight to ecrecover (ECDSA.sol 67).
- Ruled out: PQ-16/PQ-17: the recovered address is compared with req.from, not a stored key, and the target accepts the same calls directly.
- Ruled out: a fixed gas amount: ECDSA.recover calls ecrecover through Solidity with all gas, so nothing fails at activation.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
