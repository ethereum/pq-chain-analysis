---
id: signeduniversalresolver-e8c5abb1-rotate-signer-before-migrating
format: 2
title: Nodle name lookups fail if the gateway signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the gateway signer's account takes real code; the owner can trust a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe8c5abb10e523bef466b80c24c25ddd79486bf50'
  name: SignedUniversalResolver
  project: nodle
  code: verified
  code_url: https://etherscan.io/address/0xe8c5abb10e523bef466b80c24c25ddd79486bf50#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd62f8593a65e9646b0d947ddc2cca427817c164e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Trust a new gateway key with trustSigner and revoke the old one before the current signer's account takes
  real code.
evidence_level: source
checks:
- id: recover
  source: '0xe8c5abb10e523bef466b80c24c25ddd79486bf50'
  file: src/nameservice/SignedUniversalResolver.sol
  line: 297
  has: address recovered = ECDSA.recover(digest, signature);
  says: resolveWithSig recovers the gateway's EIP-712 signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: trustcheck
  source: '0xe8c5abb10e523bef466b80c24c25ddd79486bf50'
  file: src/nameservice/SignedUniversalResolver.sol
  lines:
  - 299
  - 301
  has: if (!isTrustedSigner[recovered]) {
  says: the response is refused with InvalidSigner unless the recovered address is a trusted signer
  for:
  - evidence-1
  - justification
  - what
- id: offchain
  source: '0xe8c5abb10e523bef466b80c24c25ddd79486bf50'
  file: src/nameservice/SignedUniversalResolver.sol
  line: 270
  has: revert OffchainLookup(address(this), urls, callData, SignedUniversalResolver.resolveWithSig.selector, callData);
  says: a subname lookup is sent to the gateway and its answer back to resolveWithSig
  for:
  - what
- id: domains
  source: '0xe8c5abb10e523bef466b80c24c25ddd79486bf50'
  file: src/nameservice/SignedUniversalResolver.sol
  lines:
  - 240
  - 242
  has: '!isAllowedDomain[keccak256(bytes(dom))]'
  says: only allowed parent domains are served
  for:
  - what
- id: dom-nodl
  call: '0xe8c5abb10e523bef466b80c24c25ddd79486bf50'
  fn: isAllowedDomain(bytes32)(bool)
  args:
  - '0x21ebd7372fedaf5712ea7a7f77a83dd8a00157a26f5c80767e9e944060788a7c'
  is: 'true'
  says: the nodl domain is allowed
  for:
  - what
- id: dom-clk
  call: '0xe8c5abb10e523bef466b80c24c25ddd79486bf50'
  fn: isAllowedDomain(bytes32)(bool)
  args:
  - '0x3c5cc49c4c05caada7ffe8d159634bd3e1825c59241310705d45e578f33da648'
  is: 'true'
  says: the clk domain is allowed
  for:
  - what
- id: ens-nodl
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: resolver(bytes32)(address)
  args:
  - '0xea8dada14601fbf9f60dfac7309834e8a27dc3b1fdfd29cc914a66cde324361f'
  is: '0xe8c5abb10e523bef466b80c24c25ddd79486bf50'
  says: the ENS registry names this contract the resolver of nodl.eth
  for:
  - project
  - what
- id: ens-clk
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: resolver(bytes32)(address)
  args:
  - '0x71691213bee783e965b983e04ea3aac38f8277868655e40363711821e5422940'
  is: '0xe8c5abb10e523bef466b80c24c25ddd79486bf50'
  says: the ENS registry names this contract the resolver of clk.eth
  for:
  - what
- id: count
  call: '0xe8c5abb10e523bef466b80c24c25ddd79486bf50'
  fn: trustedSignerCount()(uint256)
  is: '1'
  says: one signer is trusted
  for:
  - what
- id: signer
  call: '0xe8c5abb10e523bef466b80c24c25ddd79486bf50'
  fn: isTrustedSigner(address)(bool)
  args:
  - '0x728d45b9a81d84dec7b75b5a8c01c42bcc496c43'
  is: 'true'
  says: 0x728d...6c43 is the trusted signer
  for:
  - what
- id: signercode
  code: '0x728d45b9a81d84dec7b75b5a8c01c42bcc496c43'
  is: empty
  says: the trusted signer has no code at the block
  for:
  - what
- id: signernonce
  nonce: '0x728d45b9a81d84dec7b75b5a8c01c42bcc496c43'
  is: 0
  says: the trusted signer has sent no transaction, so it is presumed live
  for:
  - notes
- id: zero-branch
  source: '0xe8c5abb10e523bef466b80c24c25ddd79486bf50'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 148
  - 150
  has: if (signer == address(0)) {
  says: a zero result of ecrecover is mapped to InvalidSignature
  for:
  - what
- id: zero-revert
  source: '0xe8c5abb10e523bef466b80c24c25ddd79486bf50'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 173
  has: revert ECDSAInvalidSignature();
  says: recover reverts with ECDSAInvalidSignature on InvalidSignature
  for:
  - what
- id: zero-call
  call: '0xe8c5abb10e523bef466b80c24c25ddd79486bf50'
  data: '0x4ed08f8f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000006afd0fc3000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000f0474657374046e6f646c0365746800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000243b3b57de369af1a183dec2311fa05d47b34ecaaa02547f9c0764581877f2c9e54386356300000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xf645eedf'
  says: a gateway response whose signature recovers zero makes resolveWithSig revert with ECDSAInvalidSignature
  for:
  - what
- id: untrusted-call
  call: '0xe8c5abb10e523bef466b80c24c25ddd79486bf50'
  data: '0x4ed08f8f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000006afd0fc30000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000417d2a5052563da3523296546bc0835a4aa4eb47da1c1944028dd944f5bdbf2660082128792f75920228e4a4c049b1a3db6d6e930a888d2c23c410d71257b3738f1b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000f0474657374046e6f646c0365746800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000243b3b57de369af1a183dec2311fa05d47b34ecaaa02547f9c0764581877f2c9e54386356300000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xbf18af43000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  says: a correctly signed response from an untrusted key is refused with InvalidSigner
  for:
  - evidence-1
  - what
- id: trusted-call
  call: '0xe8c5abb10e523bef466b80c24c25ddd79486bf50'
  data: '0x4ed08f8f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000006afd0fc30000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000417d2a5052563da3523296546bc0835a4aa4eb47da1c1944028dd944f5bdbf2660082128792f75920228e4a4c049b1a3db6d6e930a888d2c23c410d71257b3738f1b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000f0474657374046e6f646c0365746800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000243b3b57de369af1a183dec2311fa05d47b34ecaaa02547f9c0764581877f2c9e54386356300000000000000000000000000000000000000000000000000000000'
  override:
    '0xe8c5abb10e523bef466b80c24c25ddd79486bf50':
      stateDiff:
        '0xa216b631070bf6f9317435cc754a1c420aa67da33584785a0fc287e179d88794': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  says: the same response is accepted and its result returned once its key is marked trusted
  for:
  - what
- id: trust
  source: '0xe8c5abb10e523bef466b80c24c25ddd79486bf50'
  file: src/nameservice/SignedUniversalResolver.sol
  lines:
  - 131
  - 137
  has: function trustSigner(address signer) external onlyOwner {
  says: the owner can add a trusted signer
  for:
  - action
  - evidence-2
  - justification
- id: revoke
  source: '0xe8c5abb10e523bef466b80c24c25ddd79486bf50'
  file: src/nameservice/SignedUniversalResolver.sol
  lines:
  - 143
  - 150
  has: if (trustedSignerCount == 1) revert CannotDisableLastTrustedSigner();
  says: the owner can revoke a signer, but not the last one
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xe8c5abb10e523bef466b80c24c25ddd79486bf50'
  fn: owner()(address)
  is: '0xd62f8593a65e9646b0d947ddc2cca427817c164e'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0xd62f8593a65e9646b0d947ddc2cca427817c164e'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0xd62f8593a65e9646b0d947ddc2cca427817c164e'
  is: 6
  says: the owner has sent 6 transactions, so it is live
  for:
  - action
  - evidence-2
  - justification
- id: team
  ref: https://github.com/NodleCode/rollup/blob/5614c66a826e8d7b0f24b145806228c39fce0fdf/src/nameservice/doc/signed-resolver-protocol.md#L11
  says: Nodle's own repository documents this resolver for names on Nodle's L2 NameService
  for:
  - project
- id: ownernonce-then
  nonce: '0xd62f8593a65e9646b0d947ddc2cca427817c164e'
  is: 6
  at: 24945939
  says: the owner had already sent its 6 transactions by block 24,945,939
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
- who: r-e8c5abb1, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Nodle SignedUniversalResolver (ENS resolver for nodl.eth and clk.eth): returns a subname record
    only when the gateway''s EIP-712 signature recovers its one trusted key 0x728d (no code); a zero recovery reverts
    ECDSAInvalidSignature. The owner (EOA, nonce 6) can trustSigner a new key, then revoke the old. Lookups are
    read-only, so no transactions in 90 days is not idleness. LOW -> INFORMATIONAL PQ-17, liveness. The refuter
    agreed and recovered a live gateway signature to that key. No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source and pinned-block checks establish a live trusted-signature resolver, rejection on zero recovery, and owner-controlled signer rotation; no duplicate is listed."
  claims: "cd5364060062a03efe776c5d508ab92b8e93a1b6fc794a4e0b1c736567645e34"
related: []
---

## What happens

This resolver answers ENS lookups of names under nodl.eth and clk.eth with a gateway response it accepts only if a trusted key signed it. One key is trusted; if its account takes real code, every such lookup fails, while an EIP-7702 delegation keeps working.

## Evidence

- [resolveWithSig](https://etherscan.io/address/0xe8c5abb10e523bef466b80c24c25ddd79486bf50#code) recovers the gateway's EIP-712 signature with ECDSA and reverts unless the recovered key is a trusted signer.
- The [owner](https://etherscan.io/address/0xd62f8593a65e9646b0d947ddc2cca427817c164e) can trust a new key with trustSigner, then revoke the old one with revokeSigner.

## Reviewer notes

### Mechanism

resolve (lines 237-271) checks the parent domain against isAllowedDomain (nodl and clk are allowed) and, for a subname, reverts with OffchainLookup pointing the client to the gateway URL. The client sends the gateway's answer to resolveWithSig (277-304), which bounds expiresAt to five minutes, builds the EIP-712 digest of name, data, result and expiresAt, recovers it with OpenZeppelin ECDSA.recover and reverts InvalidSigner unless isTrustedSigner[recovered]. Under EIP-8151 ecrecover returns zero for a signer whose account has real code; ECDSA.tryRecover maps a zero result to InvalidSignature and recover reverts ECDSAInvalidSignature (shown with a zero-recovering signature at the block). At the block one signer is trusted, 0x728d...6c43, an account with no code and nonce 0, presumed live. The ENS registry names this contract the resolver of nodl.eth and clk.eth, so every subname lookup of those names depends on it; lookups are eth_calls, not transactions. trustSigner (131-138) and revokeSigner (143-151) are onlyOwner; revokeSigner refuses to remove the last signer, so rotation is trust new, then revoke old. The owner 0xd62f...164e is an account with no code that has sent 6 transactions; renounceOwnership always reverts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: resolveWithSig has none (lines 297-301), only ECDSA recovery against the trusted set.
- Ruled out: breaks by itself: recovery uses Solidity's ecrecover with all gas forwarded (ECDSA.sol line 148), and resolveWithSig is a view function called off-chain; no fixed gas amount.
- Ruled out: path closed or dormant: a signer is set, both domains are allowed and the ENS registry points nodl.eth and clk.eth here at the block, so the signed path is live.
- Ruled out: a direct path: a subname answer comes only through resolveWithSig; bare domains get a fixed no-record answer without a signature, which is not the signed act.
- Ruled out: zero transactions in 90 days does not mean unused: lookups are read-only calls that leave no transaction.
- Ruled out: the signer set has not changed since setup: the owner's nonce is 6 from block 24,945,939 to the pinned block, and only the owner can change signers.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
