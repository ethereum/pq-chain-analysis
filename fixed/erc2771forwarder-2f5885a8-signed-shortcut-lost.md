---
id: erc2771forwarder-2f5885a8-signed-shortcut-lost
format: 2
title: Keyring forwarder stops relaying for users whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only a user who moves its account to real code loses relaying; it can still call the target itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2f5885a892cff774df6051e70bac6ce552dc7e2a'
  name: ERC2771Forwarder
  project: keyring
  code: verified
  code_url: https://etherscan.io/address/0x3fab04220c37fdb7fe7845b31cc6c4308effedc1#code
  proxy_of: '0x3fab04220c37fdb7fe7845b31cc6c4308effedc1'
  copies: 2
  family: f0a21df14bf11373ac15e81d868e90e3
  upgradeable: 'yes'
  admin: '0x88e097c960ad0239b4eec6e8c5b4f74f898efda3'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell users that relayed requests stop once their account takes real code; a direct call to the target still
  works.
evidence_level: source
checks:
- id: recover
  source: '0x3fab04220c37fdb7fe7845b31cc6c4308effedc1'
  file: contracts/ERC2771Forwarder.sol
  lines:
  - 162
  - 181
  has: ).tryRecover(request.signature);
  says: the forwarder recovers the request's signer with ECDSA over the EIP-712 hash that includes the signer's
    nonce
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x3fab04220c37fdb7fe7845b31cc6c4308effedc1'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: tryRecover calls the ecrecover precompile
  for:
  - what
- id: match
  source: '0x3fab04220c37fdb7fe7845b31cc6c4308effedc1'
  file: contracts/ERC2771Forwarder.sol
  lines:
  - 143
  - 154
  has: isValid && recovered == request.from,
  says: a request is valid only when the target trusts the forwarder, the deadline holds and the recovered address
    equals from
  for:
  - action
  - evidence-1
  - justification
  - what
- id: revert
  source: '0x3fab04220c37fdb7fe7845b31cc6c4308effedc1'
  file: contracts/ERC2771Forwarder.sol
  lines:
  - 206
  - 218
  has: revert ERC2771ForwarderInvalidSigner(signer, request.from);
  says: execute reverts when the signer does not match
  for:
  - action
  - evidence-1
  - justification
  - what
- id: trusted
  source: '0x3fab04220c37fdb7fe7845b31cc6c4308effedc1'
  file: contracts/ERC2771Forwarder.sol
  line: 250
  has: abi.encodeCall(ERC2771Context.isTrustedForwarder, (address(this)))
  says: the target must answer isTrustedForwarder for this forwarder
  for:
  - notes
- id: value
  source: '0x3fab04220c37fdb7fe7845b31cc6c4308effedc1'
  file: contracts/ERC2771Forwarder.sol
  line: 130
  has: if (msg.value != request.value) {
  says: execute requires msg.value to equal the request's value
  for:
  - notes
- id: nonce
  source: '0x3fab04220c37fdb7fe7845b31cc6c4308effedc1'
  file: contracts/ERC2771Forwarder.sol
  line: 223
  has: uint256 currentNonce = _useNonce(signer);
  says: each relayed request uses the signer's nonce
  for:
  - notes
- id: execute-fn
  selector: '0x3fab04220c37fdb7fe7845b31cc6c4308effedc1'
  fn: execute((address,address,uint256,uint256,uint48,bytes,bytes))
  says: the implementation has the execute function
  for:
  - evidence-1
- id: no-1271
  bytecode: '0x3fab04220c37fdb7fe7845b31cc6c4308effedc1'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x3fab04220c37fdb7fe7845b31cc6c4308effedc1'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - what
- id: direct
  source: '0x3fab04220c37fdb7fe7845b31cc6c4308effedc1'
  file: '@openzeppelin/contracts/metatx/ERC2771Context.sol'
  lines:
  - 55
  - 63
  has: return super._msgSender();
  says: a target built on the ERC-2771 context treats a direct caller as the sender
  for:
  - action
  - evidence-2
  - justification
- id: domain
  call: '0x2f5885a892cff774df6051e70bac6ce552dc7e2a'
  data: '0x84b0196e'
  is: '0x0f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000010000000000000000000000002f5885a892cff774df6051e70bac6ce552dc7e2a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000f4b657972696e67204e6574776f726b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000131000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: eip712Domain through the proxy names Keyring Network, version 1, chain 1, with the proxy as verifying contract
  for:
  - project
- id: admin-owner
  call: '0x88e097c960ad0239b4eec6e8c5b4f74f898efda3'
  fn: owner()(address)
  is: '0x97457fDcE0DfD0249982Bb6D21D2351B4F49070a'
  says: the proxy's admin contract is owned by this account
  for:
  - notes
- id: owner-code
  code: '0x97457fdce0dfd0249982bb6d21d2351b4f49070a'
  is: empty
  says: the admin's owner is an account with no code
  for:
  - notes
- id: owner-nonce
  nonce: '0x97457fdce0dfd0249982bb6d21d2351b4f49070a'
  is: 194
  says: the admin's owner has sent 194 transactions
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2f5885a892cff774df6051e70bac6ce552dc7e2a'
  is: '0'
  says: the proxy holds no ETH at the block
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
- who: r-2f5885a8, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-118, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 notice, INFORMATIONAL, candidate (open question: which targets trust the forwarder); ERC2771Forwarder
    proxy (Keyring Network), execute recovers req.from, targets still accept direct calls; path live; refuter agrees'
- who: "reader-118"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: execute reverts with InvalidSigner unless ecrecover returns from (ERC2771Forwarder.sol:143-154, 206-218); no 1271 selector; ERC2771Context._msgSender (55-63) keeps the direct call; path live."
  claims: "7c011e591ffb4367649b1effb10cca77bd0532f5ecec2a3c03debb4b38b4e357"
related: []
---

## What happens

This forwarder relays a call to a target contract on behalf of a user whose ECDSA signature it recovers; it never asks the user's account. A user whose account takes real code can no longer be relayed; an EIP-7702 delegation keeps working.

## Evidence

- [execute](https://etherscan.io/address/0x3fab04220c37fdb7fe7845b31cc6c4308effedc1#code) reverts unless the ECDSA signature recovers the request's from address.
- [_msgSender](https://etherscan.io/address/0x3fab04220c37fdb7fe7845b31cc6c4308effedc1#code) of the ERC-2771 context falls back to the caller, so a target built on it takes the user's own direct call.

## Reviewer notes

### Mechanism

The address is an EIP-1967 transparent proxy whose implementation is OpenZeppelin's ERC2771Forwarder (v5.0.0, without executeBatch). execute (lines 126-137) requires msg.value to equal request.value, then _execute (lines 198-241) calls _validate (lines 143-154): _recoverForwardRequestSigner hashes the EIP-712 ForwardRequest with the signer's current nonce and calls ECDSA.tryRecover (line 178), which uses the ecrecover precompile (ECDSA.sol line 142). The request passes only if the target answers isTrustedForwarder(this) (lines 249-268), the deadline has not passed, and the recovered address equals request.from; otherwise it reverts (lines 206-218). It then uses the nonce and calls the target with request.from appended. Under EIP-8151 a from account with real code recovers nothing, so the request reverts with ERC2771ForwarderInvalidSigner. Neither isValidSignature selector is in the implementation's code. The guards are the target's trust, the signed deadline, the per-signer nonce and the value match; the forwarder has no pause or owner gate, so the path is live wherever a target trusts it. The proxy's admin is a ProxyAdmin owned by an account with no code that has sent 194 transactions, so the code can be upgraded. The EIP-712 domain name read through the proxy is Keyring Network.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a from account with code: neither 1626ba7e nor 20c13b0b is in the implementation's runtime code.
- Ruled out: a fixed gas amount to the precompile: tryRecover uses Solidity's ecrecover, which passes all remaining gas.
- Ruled out: an unused implementation: this address is the proxy users call, and the forwarder needs no initialization (its name is an immutable and the domain is rebuilt for the proxy's address, as eip712Domain shows).
- Ruled out: a closed path: the forwarder has no pause, no owner check and no cap on execute; its only guards are per request.
- Ruled out: holdings: the proxy holds no ETH at the block; a forwarder passes msg.value straight to the target.

### Questions

- Which target contracts trust this forwarder (isTrustedForwarder returns true for it), and has it ever emitted ExecutedForwardRequest? This needs logs over its whole life; with none, the address may be a retired copy, and the study's tables list one other address from the same deployer running the same forwarder code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
