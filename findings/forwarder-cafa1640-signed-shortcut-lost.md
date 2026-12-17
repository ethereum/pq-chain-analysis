---
id: forwarder-cafa1640-signed-shortcut-lost
format: 2
title: Relayed calls stop working for users whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only when a user moves its own account to real code; that user then loses the relayed path.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcafa164098ce984799413daa2ee7579eb9f471df'
  name: Forwarder
  code: verified
  code_url: https://etherscan.io/address/0xcafa164098ce984799413daa2ee7579eb9f471df#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell users to stop sending relayed requests from an account before it takes real code; this forwarder checks
  ECDSA only.
evidence_level: source
checks:
- id: sig
  source: '0xcafa164098ce984799413daa2ee7579eb9f471df'
  file: lib/opengsn/src/forwarder/Forwarder.sol
  line: 168
  has: 'require(tx.origin == DRY_RUN_ADDRESS || digest.recover(sig) == req.from, "FWD: signature mismatch");'
  says: the recovered ECDSA signer must be the request's sender, with no ERC-1271 path
  for:
  - action
  - evidence-1
  - justification
  - what
- id: exec
  source: '0xcafa164098ce984799413daa2ee7579eb9f471df'
  file: lib/opengsn/src/forwarder/Forwarder.sol
  lines:
  - 78
  - 79
  has: _verifySig(req, domainSeparator, requestTypeHash, suffixData, sig);
  says: execute checks the signature before anything else
  for:
  - evidence-1
  - what
- id: fwd
  source: '0xcafa164098ce984799413daa2ee7579eb9f471df'
  file: lib/opengsn/src/forwarder/Forwarder.sol
  lines:
  - 87
  - 90
  has: abi.encodePacked(req.data, req.from)
  says: the call to the target carries the sender's address appended to its data
  for:
  - what
- id: zero
  source: '0xcafa164098ce984799413daa2ee7579eb9f471df'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 139
  - 141
  has: if (signer == address(0)) {
  says: a recovery that returns nothing is treated as an invalid signature, and recover reverts
  for:
  - action
  - justification
  - what
- id: typehash
  call: '0xcafa164098ce984799413daa2ee7579eb9f471df'
  fn: typeHashes(bytes32)(bool)
  args:
  - '0xb91ae508e6f0e8e33913dec60d2fdcb39fe037ce56198c70a7927d7cd813fd96'
  is: true
  says: the default ForwardRequest type is registered at the block
  for:
  - notes
- id: domain
  source: '0xcafa164098ce984799413daa2ee7579eb9f471df'
  file: lib/opengsn/src/forwarder/Forwarder.sol
  lines:
  - 126
  - 140
  has: domains[domainHash] = true;
  says: anyone can register a domain separator; the function has no access check
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcafa164098ce984799413daa2ee7579eb9f471df'
  is: 0
  says: the forwarder holds no ETH at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-cafa1640, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-155, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Author and refuter agree: ECDSA-only signed path beside a direct call, a migration notice, INFORMATIONAL
    (was LOW).'
- who: "reader-155"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "3150439f73e4b9d927926a19bbdab721027d665d36e1846ad99b6928a9b39731"
related: []
---

## What happens

This forwarder runs a call for a user who signs a request with ECDSA, and passes that user's address on to the target. A user whose account takes real code no longer passes the signature check and loses this relayed path; an EIP-7702 delegation keeps working. It holds no ETH.

## Evidence

- [execute](https://etherscan.io/address/0xcafa164098ce984799413daa2ee7579eb9f471df#code) requires that the recovered ECDSA signer equals the request's sender, with no ERC-1271 path.

## Reviewer notes

### Mechanism

execute (Forwarder.sol lines 68-103) calls _verifySig (lines 151-169): the domain separator and type hash must be registered (lines 161-162), then digest.recover(sig) must equal req.from unless tx.origin is the zero address (line 168). OpenZeppelin ECDSA.recover reverts when ecrecover returns the zero address (ECDSA.sol lines 139-141, 88-92, 26-27), which is what EIP-8151 gives for a signer with real code. The nonce is then checked and raised, the deadline checked (line 81), and req.to is called with req.data and req.from appended (lines 87-90). The default ForwardRequest type hash is registered at the block, and registerDomainSeparator (lines 126-142) lets anyone register a domain, so the path is open.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a sender with code: _verifySig has none (line 168).
- Ruled out: the tx.origin == 0 bypass: no transaction has the zero address as its origin, so it does not help a sender with code.
- Ruled out: upgrade or owner: the tool read no proxy and no owner(); the contract has no admin functions, so nothing here can add another check.
- Ruled out: a fixed gas amount for the recovery: ECDSA.recover uses the plain ecrecover builtin, which forwards the available gas.
- Ruled out: the ETH refund at line 99 uses a 2,300-gas transfer to req.from, but a sender with real code fails the signature check before it is reached; the contract holds 0 ETH at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
