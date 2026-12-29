---
id: verifier-fbfff08f-data-streams-report-signers
format: 2
title: Chainlink Data Streams accepts reports signed by six forgeable keys
status: confirmed
severity: MEDIUM
justification: "Forged signer keys pass any report as verified; the owner Safe can register a new verifier and take this one off."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xfbfff08fe4169853f7b1b5ac67ec10dc8806801d"
  name: Verifier
  project: chainlink
  label:
  code: verified
  code_url: https://etherscan.io/address/0xfbfff08fe4169853f7b1b5ac67ec10dc8806801d#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x5c4785fdb3252a6fa2a05873c80af23ee0996aac"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Register a verifier that checks a post-quantum signature in the VerifierProxy, then call unsetVerifier for this one's digests."
evidence_level: source
checks:
- id: ecrecover
  source: "0xfbfff08fe4169853f7b1b5ac67ec10dc8806801d"
  file: src/v0.8/llo-feeds/v0.5.0/Verifier.sol
  line: 231
  has: signerAddress = ecrecover(h, uint8(rawVs[i]) + 27, rs[i], ss[i]);
  says: each report signature is recovered with ecrecover
  for:
  - what
  - evidence-1
  - justification
- id: signer-role
  source: "0xfbfff08fe4169853f7b1b5ac67ec10dc8806801d"
  file: src/v0.8/llo-feeds/v0.5.0/Verifier.sol
  line: 233
  has: if (o.role != Role.Signer) revert BadVerification();
  says: the recovered address must be a signer in the report's config
  for:
  - what
  - evidence-1
- id: f-plus-one
  source: "0xfbfff08fe4169853f7b1b5ac67ec10dc8806801d"
  file: src/v0.8/llo-feeds/v0.5.0/Verifier.sol
  line: 200
  has: uint8 expectedNumSignatures = config.f + 1;
  says: a report carries exactly f+1 signatures
  for:
  - what
  - evidence-2
- id: count-check
  source: "0xfbfff08fe4169853f7b1b5ac67ec10dc8806801d"
  file: src/v0.8/llo-feeds/v0.5.0/Verifier.sol
  line: 203
  has: if (rs.length != expectedNumSignatures) revert IncorrectSignatureCount(rs.length, expectedNumSignatures);
  says: any other number of signatures is refused
  for:
  - what
- id: set-config
  source: "0xfbfff08fe4169853f7b1b5ac67ec10dc8806801d"
  file: src/v0.8/llo-feeds/v0.5.0/Verifier.sol
  lines:
  - 274
  - 280
  has: function setConfig(
  says: the owner sets the signer set and f for a config digest
  for:
  - what
  - action
  - notes
- id: version
  call: "0xfbfff08fe4169853f7b1b5ac67ec10dc8806801d"
  fn: typeAndVersion()(string)
  is: Verifier 2.0.0
  says: this is Chainlink's Data Streams verifier
  for:
  - what
  - notes
- id: owner
  call: "0xfbfff08fe4169853f7b1b5ac67ec10dc8806801d"
  fn: owner()(address)
  is: "0x5c4785fdb3252a6fa2a05873c80af23ee0996aac"
  says: the owner that sets configs is 0x5c4785fd
  for:
  - action
  - justification
- id: safe
  call: "0x5c4785fdb3252a6fa2a05873c80af23ee0996aac"
  fn: getThreshold()(uint256)
  is: '4'
  says: the owner is a Safe that needs 4 signatures
  for:
  - action
  - notes
- id: proxy-route
  call: "0x5a1634a86e9b7bfef33f0f3f3ea3b1abbc4cc85f"
  fn: getVerifier(bytes32)(address)
  args:
  - "0x0006c24e71afca1e27b4023c09d04ec89fa52f74daf5655fd7b37d7d5644db56"
  is: "0xfbfff08fe4169853f7b1b5ac67ec10dc8806801d"
  says: the VerifierProxy routes this config digest to this Verifier
  for:
  - what
  - notes
- id: proxy-verify
  source: "0x5a1634a86e9b7bfef33f0f3f3ea3b1abbc4cc85f"
  file: src/v0.8/llo-feeds/v0.5.0/VerifierProxy.sol
  line: 165
  has: return IVerifier(verifierAddress).verify(payload, msg.sender);
  says: a verify call is checked by the verifier the digest names
  for:
  - what
- id: config
  logs: "0xfbfff08fe4169853f7b1b5ac67ec10dc8806801d"
  topic: "0x5b1f376eb2bda670fa39339616d0a73f45b61bec8faeba8ca834f2ebb49676e0"
  from: 21789881
  to: 21789881
  min: 1
  has: '00000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000000000000000000010'
  says: a ConfigSet names f=5 over 16 signers, so six signatures pass a report
  for:
  - what
  - evidence-2
  - justification
- id: report
  logs: "0xfbfff08fe4169853f7b1b5ac67ec10dc8806801d"
  topic: "0x58ca9502e98a536e06e72d680fcc251e5d10b72291a281665a2c2dc0ac30fcc5"
  from: 26408014
  to: 26408014
  count: 1
  has: "df4ab20fa7752be52e41e42f1fd667f37964d6a3"
  says: the FeedVerifier at 0xdf4ab20f asked this verifier for a report in that block
  for:
  - what
  - evidence-3
- id: consumer
  source: "0xbc6023cb49f8e8ca6cef563d5fd97ba4c6a5d937"
  file: contracts/FeedVerifier.sol
  lines:
  - 213
  - 214
  has: 'bytes memory verified = verifierProxy.verify{value: nativeFee}(unverifiedReport, parameterPayload);'
  says: a consumer verifies a report through the proxy and stores the returned price
  for:
  - what
  - evidence-3
  - justification
- id: project
  ref: https://github.com/smartcontractkit/chainlink/blob/e6287bd5ec0cb86925584b050b6aed0fa9b1b2e8/contracts/src/v0.8/llo-feeds/v0.5.0/Verifier.sol
  says: Chainlink's own repository holds this verifier's source under llo-feeds
  for:
  - project
- id: state
  storage: "0xfbfff08fe4169853f7b1b5ac67ec10dc8806801d"
  slot: "0x1f3ef1bade728e1224a69e3f6704c6074262ff899a149ad7042941816b034e95"
  is: "0x00000000000000000000000000000000000000000000000000100501014c7cb9"
  says: 'the routed digest''s state at the block: 16 signers, f = 5, active, last set at block 21,789,881'
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: consumer-proxy
  storage: "0xdf4ab20fa7752be52e41e42f1fd667f37964d6a3"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000bc6023cb49f8e8ca6cef563d5fd97ba4c6a5d937"
  says: the requester 0xdf4ab20f is a proxy that runs the FeedVerifier code at 0xbc6023cb
  for:
  - evidence-3
  - notes
- id: proxy-owner
  call: "0x5a1634a86e9b7bfef33f0f3f3ea3b1abbc4cc85f"
  fn: owner()(address)
  is: "0x5c4785fdb3252a6fa2a05873c80af23ee0996aac"
  says: the VerifierProxy's owner, who registers a new verifier, is the same Safe
  for:
  - action
  - justification
  - notes
- id: fix-init
  call: "0x5a1634a86e9b7bfef33f0f3f3ea3b1abbc4cc85f"
  data: "0x8c2a4d530000000000000000000000000000000000000000000000000000000000000abc"
  from: "0x5c4785fdb3252a6fa2a05873c80af23ee0996aac"
  override: {"0x0000000000000000000000000000000000000abc": {"code": "0x60015f5260205ff3"}}
  is: "0x"
  says: "called by the Safe, the proxy takes a new verifier; a stub that answers supportsInterface stands in for it"
  for: [action, justification, notes]
- id: fix-adds
  source: "0x5a1634a86e9b7bfef33f0f3f3ea3b1abbc4cc85f"
  file: "src/v0.8/llo-feeds/VerifierProxy.sol"
  line: 182
  has: "s_verifiersByConfig[newConfigDigest] = msg.sender;"
  says: "a new verifier is stored under its own digest, so the old digests keep theirs"
  for: [action, notes]
- id: fix-unset
  call: "0x5a1634a86e9b7bfef33f0f3f3ea3b1abbc4cc85f"
  data: "0x6e9140940006c24e71afca1e27b4023c09d04ec89fa52f74daf5655fd7b37d7d5644db56"
  from: "0x5c4785fdb3252a6fa2a05873c80af23ee0996aac"
  is: "0x"
  says: "called by the Safe, the proxy drops this verifier for the live digest"
  for: [action, justification, notes]
- id: fix-unset-other
  call: "0x5a1634a86e9b7bfef33f0f3f3ea3b1abbc4cc85f"
  data: "0x6e9140940006c24e71afca1e27b4023c09d04ec89fa52f74daf5655fd7b37d7d5644db56"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "Only callable by owner"
  says: "the same call from another account is refused"
  for: [notes]
- id: safe-owners
  call: "0x5c4785fdb3252a6fa2a05873c80af23ee0996aac"
  fn: getOwners()(address[])
  is: ["0x8bdb066eb1f74327c77b43bf73d1cb8323765f7d", "0x3f7ddd3b34d69365ad6ccf4814de6cc9af52ac85", "0x0c7371171de0bc72f808e146cb9d171ab190994f", "0x92630216aa63e2051f0e6e314c016e97b1fff8e5", "0xb65b6d224351cd61f856c227b2d5cfc611e9b2d8", "0xe77a08d69ee098e36a8ab3e05ba5517dedb27e22", "0xf3ed8b1c6cf66f4e215a0da0d8096eb3e9ff9b17", "0x7c12a50da11f8a03e47ba21fb4e25cf3f74af764"]
  says: "eight accounts own the Safe, and any four act for it"
  for: [action, justification, notes]
- id: safe-version
  call: "0x5c4785fdb3252a6fa2a05873c80af23ee0996aac"
  fn: VERSION()(string)
  is: "1.3.0"
  says: "the Safe is version 1.3.0"
  for: [notes]
sources:
- who: skylenet:T-01a27852-1b27-7258-bd6b-48687906d27c
  date: 2026-12-15
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude (Anthropic)"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verifier.sol 200-233 needs f+1 ecrecover'd Signer sigs; routed digest's slot packs 16 signers, f=5, active; FeedVerifier stores the verified price (213-214, 325)"
  claims: "807f136c3a14b67511c4b5e1240c1b43c82104b4dde6968b68d1e7319b067b8b"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The fix is the owner Safe (4 of 8, read) registering a new verifier in the VerifierProxy it also owns and calling unsetVerifier for the old digests; both runs pass, refused for others. MEDIUM fits"
  claims: "e5f8bacba1cf34b050181df0dedf525c9b52d28e39800290fb784b15c77b7b83"
related: []
---

## What happens

Chainlink's Data Streams verifier accepts a report only with f+1 signatures, each recovered by ecrecover and matched to a signer in the report's config. A quantum attacker who derives six of the sixteen signer keys signs any report, and each consumer that stores the price gets a false one.

## Evidence

- [Verifier.sol](https://etherscan.io/address/0xfbfff08fe4169853f7b1b5ac67ec10dc8806801d#code) recovers every report signature with ecrecover and refuses one that is not a Signer.
- The verifier takes exactly f+1 signatures; its [config](https://etherscan.io/address/0xfbfff08fe4169853f7b1b5ac67ec10dc8806801d#code) sets f=5 over 16 signers, so six keys pass a report.
- A [FeedVerifier](https://etherscan.io/address/0xbc6023cb49f8e8ca6cef563d5fd97ba4c6a5d937#code), run by proxy 0xdf4ab20f, verifies a report through the verifier proxy and stores its price.

## Reviewer notes

### Mechanism

VerifierProxy._verify reads the first 32 bytes of the payload as the config digest, looks up the verifier for it (VerifierProxy.sol 159-165) and calls Verifier.verify. verify decodes reportContext, reportData, rs, ss and rawVs (Verifier.sol 158-176); _validateReport requires rs.length == config.f + 1 (200-203); _verifySignatures hashes keccak256(hashedReport, reportContext), recovers each signature with ecrecover (231), requires Role.Signer (233) and a distinct index, and returns reportData. setConfig and updateConfig are onlyOwner (243, 274). The owner is a Safe 1.3.0 with threshold 4. Every ConfigSet event read names 16 signers and f=5, so six keys pass a report. The FeedVerifier at 0xdf4ab20f calls proxy.verify and stores the returned report as a price. So the fix is a new deployment, not a signer rotation.

### Checks

- eth_getCode at block 26,600,000: 7,285 bytes; not a proxy (no EIP-1967 slot, no DELEGATECALL, no upgrade selector).
- owner() at block 26,600,000: 0x5c4785fdb3252a6fa2a05873c80af23ee0996aac, a Safe 1.3.0 that acts on four of its eight owners (safe, safe-owners).
- The proxy's getVerifier for config digest 0x0006c24e71afca1e27b4023c09d04ec89fa52f74daf5655fd7b37d7d5644db56 is this verifier.
- ConfigSet at block 21,789,881: f=5, 16 signers. ReportVerified at block 26,408,014 names 0xdf4ab20f as the requester.
- The signed path is live at the block: the proxy routes config digest 0x0006c24e71afca1e27b4023c09d04ec89fa52f74daf5655fd7b37d7d5644db56 to this verifier, and the FeedVerifier verified a report in block 26,408,014.
- Ruled out: a key set the owner cannot replace. setConfig and updateConfig are onlyOwner, and the owner can register a new verifier in the proxy.
- Value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0.
- The routed digest's state at the block (state, one storage slot of s_verifierStates) packs 16 signers, f = 5, active, and 21,789,881 as the block it was last set, so no updateConfig changed the ConfigSet since.
- 0xdf4ab20f is an EIP-1967 proxy whose implementation is the FeedVerifier code 0xbc6023cb (consumer-proxy).
- The VerifierProxy's owner is the same Safe (proxy-owner), so it can register a new verifier. The proxy keeps one verifier per config digest and the report names the digest, so reports under this verifier's digests pass until the Safe calls unsetVerifier for them (fix-adds, fix-unset).
### History

- 2026-12-15: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-15: written from the verified source, the ConfigSet and ReportVerified logs, and the proxy route.
- 2026-12-15: second reading (casparschwa): the digest's signer count, f and active flag read from storage at the block; the consumer proxy named.
- 2026-12-28: the action also takes the old digests off, since a new verifier leaves them in place; both calls simulated (#6124). MEDIUM kept: a new verifier has to be built first.
- 2026-12-28: step 7: the Safe's owners are read (#6194).
