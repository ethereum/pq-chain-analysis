---
id: contract-81e54d11-signer-upgrade-only
format: 2
title: Proxy signers must be replaced by upgrade before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Works until a signer moves to real code; only an upgrade the signers approve replaces a signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x81e54d1198d5ab7df155ae5f0997c3c30f1bfa88'
  code: bytecode
  code_url: https://etherscan.io/address/0x81e54d1198d5ab7df155ae5f0997c3c30f1bfa88#code
  proxy_of: '0xb577741cec5b1dfe85561abc0a4f82d224091db0'
  copies: 4
  family: f4a8b68cad6658cadfc5cfd77bf5068e
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Approve an upgrade that replaces any signer before that signer moves its account to real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x81e54d1198d5ab7df155ae5f0997c3c30f1bfa88'
  has: 600060018d86868660405160008152602001604052604051610c569493929190611b04565b6020604051602081039080840390855afa
  says: the proxy calls precompile 0x01 (ecrecover) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: signerset
  bytecode: '0x81e54d1198d5ab7df155ae5f0997c3c30f1bfa88'
  has: 7205e0ddcd03ff98b0b963b522f08ebeccd4c4e6629f42d0d907ae576afb651e
  says: the proxy reads the recovered address in a mapping at a fixed hashed slot
  for:
  - evidence-1
  - justification
  - what
- id: execsel
  selector: '0x81e54d1198d5ab7df155ae5f0997c3c30f1bfa88'
  fn: execute(address,bytes,bytes)
  says: the proxy has a signed execute function
  for:
  - action
  - what
- id: upgsel
  selector: '0x81e54d1198d5ab7df155ae5f0997c3c30f1bfa88'
  fn: upgradeTo(address)
  says: the proxy has an upgrade function
  for:
  - action
  - evidence-2
  - what
- id: selfonly
  bytecode: '0x81e54d1198d5ab7df155ae5f0997c3c30f1bfa88'
  has: 4f6e6c792063616c6c61626c652066726f6d2077697468696e20636f6e747261
  says: upgrades revert with 'Only callable from within contract' unless the proxy calls itself
  for:
  - action
  - evidence-2
  - justification
  - what
- id: noslot
  bytecode: '0xb577741cec5b1dfe85561abc0a4f82d224091db0'
  has: 7205e0ddcd03ff98b0b963b522f08ebeccd4c4e6629f42d0d907ae576afb651e
  absent: true
  says: the implementation does not touch the proxy's signer mapping
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-81e54d11, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-24, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified proxy (implementation 0xb577741c): its own execute (0xd4fa4534) accepts ECDSA signatures
    from a stored signer set, recovered with all gas; the deployment sets two signers (0x00554ccc, 0x618bccf8, both
    plain) and requires both, and the set changes only by an upgrade callable only by the proxy itself, so it needs
    their signatures. Re-rated from MEDIUM to INFORMATIONAL PQ-17. Holds $0; no signed call has run. Stays a candidate
    (bytecode only). The refuter agreed and read the signers from the deployment input.'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks show the proxy recovers via precompile 0x01 against a fixed signer mapping, upgrades are self-only, and the implementation lacks the slot; fits PQ-17."
  claims: "ed6f22bbaaeae1cfb6d7c3bf3e94c6ec039891d46068aeb78234defbd33d400e"
related: []
---

## What happens

This proxy runs a call only when ECDSA signatures recover to addresses in its stored signer set. A signer whose account moves to real code stops counting; an EIP-7702 delegation keeps working. The set changes only by an upgrade, which itself needs the signers.

## Evidence

- The [proxy's bytecode](https://etherscan.io/address/0x81e54d1198d5ab7df155ae5f0997c3c30f1bfa88#code) calls the ECDSA precompile and checks the result against a stored signer mapping.
- Its [upgrade functions](https://etherscan.io/address/0x81e54d1198d5ab7df155ae5f0997c3c30f1bfa88#code) accept only calls from the proxy itself.

## Reviewer notes

### Mechanism

Unverified code. The proxy's own selector 0xd4fa4534 (execute(address,bytes,bytes)) hashes the call with a stored domain and nonce, recovers each signature through the ecrecover precompile (PUSH1 0x01 target, all remaining gas), requires the recovered addresses in ascending order and looks each up in a mapping at slot keccak-1 0x7205e0dd...651d; slot 0x1f71be69...c588 holds 2 (read as the required count, a lead). The proxy has only two SSTOREs: the EIP-1967 implementation slot (upgradeTo 0x3659cfe6 / upgradeToAndCall 0x4f1ef286, both require msg.sender == address(this), so reachable only through execute) and the nonce at 0x05c41041...6196, which is 0 at the block, so no signed call has run yet. Neither the proxy nor the implementation 0xb577741c holds the signer-mapping slot constant, so the set can change only through a new implementation installed by a signed call.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: fixed gas: the proxy's recovery passes GAS to the precompile, not a constant.
- Ruled out: ERC-1271 for signers with code: no such selector or EXTCODESIZE branch near the recovery in the proxy.
- Ruled out: a setter for the signer set: the proxy writes only the implementation slot and the nonce, and the implementation code does not contain the signer slot.

### Questions

- Who are the signers and is the count of 2 the threshold? The mapping can only be listed from the deployment's logs or constructor input.
- The implementation 0xb577741c has two recoveries of its own (pc 0x2997 and 0x300f) against its own storage; its getters revert when called through this proxy, so whether any of its signed functions can run here is not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
