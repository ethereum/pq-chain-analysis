---
id: rwaidwildcardresolverv2-765fb675-rotate-signer-before-migrating
format: 2
title: RWA ID resolver gateway key must be rotated before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the gateway key's account takes real code; the owner Safe can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x765fb675ac33a85ccb455d4cb0b5fb1f2d345eb1'
  name: RwaIdWildcardResolverV2
  project: rwa-id
  code: verified
  code_url: https://etherscan.io/address/0x765fb675ac33a85ccb455d4cb0b5fb1f2d345eb1#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa28743bd38c9c951910d8fa9812c48ab5cdf75ab'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the gateway signer with setTrustedSigner before moving that key's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x765fb675ac33a85ccb455d4cb0b5fb1f2d345eb1'
  file: contracts/RwaIdWildcardResolverV2.sol
  line: 217
  has: return ecrecover(ethSignedHash, v, r, s);
  says: the gateway signature is recovered with ecrecover
  for:
  - justification
  - what
- id: compare
  source: '0x765fb675ac33a85ccb455d4cb0b5fb1f2d345eb1'
  file: contracts/RwaIdWildcardResolverV2.sol
  lines:
  - 171
  - 172
  has: require(recovered == trustedSigner, "bad sig");
  says: resolveWithProof reverts unless the recovered address equals the stored trustedSigner
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x765fb675ac33a85ccb455d4cb0b5fb1f2d345eb1'
  file: contracts/RwaIdWildcardResolverV2.sol
  lines:
  - 89
  - 94
  has: function setTrustedSigner(address signer_) external onlyOwner {
  says: the owner can replace the trusted signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x765fb675ac33a85ccb455d4cb0b5fb1f2d345eb1'
  fn: trustedSigner()(address)
  is: '0xc9faccf3a77b553375017effee441d9770faa723'
  says: the trusted signer is set at the block
  for:
  - what
- id: signercode
  code: '0xc9faccf3a77b553375017effee441d9770faa723'
  is: empty
  says: the trusted signer's account has no code at the block
  for:
  - what
- id: owner
  call: '0x765fb675ac33a85ccb455d4cb0b5fb1f2d345eb1'
  fn: owner()(address)
  is: '0xa28743bd38c9c951910d8fa9812c48ab5cdf75ab'
  says: the owner is the Safe 0xa287…75ab
  for:
  - action
  - justification
- id: threshold
  call: '0xa28743bd38c9c951910d8fa9812c48ab5cdf75ab'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner is a live Safe with threshold 2
  for:
  - action
  - justification
- id: team
  source: '0x765fb675ac33a85ccb455d4cb0b5fb1f2d345eb1'
  file: contracts/RwaIdWildcardResolverV2.sol
  line: 7
  has: RWA ID v2
  says: the verified source names itself RWA ID
  for:
  - project
- id: moved
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: resolver(bytes32)(address)
  args:
  - '0xe560d9c28239bdc04a0064c1a6473ce3a69ac03d1a8a39daedbdf2296db4892f'
  is: '0x5bf038c11a81e84795f1078a30a6ecf64fd5e5e0'
  says: rwa-id.eth, the one name that used this resolver, now points at its successor
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-765fb675-2, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: the check reads only rwa-id.eth''s resolver; ''No name uses it now'' is not shown. Say
    instead: rwa-id.eth, the name it served, now uses another resolver. (the card was edited after this answer)'
- who: reader-60, the reader who settled the row (also its author)
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: RwaIdWildcardResolverV2, an ENS resolver whose gateway answers need the signature of one stored key;
    the owner, a 2-of-3 Safe, can replace it. PQ-17, INFORMATIONAL. rwa-id.eth, the only name in XATU''s NewResolver
    logs that ever used it, points at another resolver at the block. The reader first proposed a removal as a retired
    version; a refuter was unsure, and the resolver stays open to any name, so the reader kept the author''s card
    with the idle state added. The next refuter objected that ''No name uses it now'' claimed more than its check
    shows; the sentence now says only that rwa-id.eth has moved.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: resolveWithProof requires the recovered signer to equal trustedSigner; the 2-of-3 owner Safe can replace it; rwa-id.eth reads another resolver at the block."
  claims: "a8477dbffd50cb15316fb117174ecc430c16d752f31a3572808e960937fa015c"
related: []
---

## What happens

This RWA ID name resolver returns an address only when the gateway's response is signed by one stored key, recovered with ECDSA. If that key's account moves to real code, every lookup fails until the owner sets a new key; an EIP-7702 delegation keeps working. Its name, rwa-id.eth, has moved.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0x765fb675ac33a85ccb455d4cb0b5fb1f2d345eb1#code) requires the recovered signer to equal trustedSigner; setTrustedSigner, owner only, replaces it.

## Reviewer notes

### Mechanism

resolve() always reverts with OffchainLookup pointing at the gateway URL (line 126). The client then calls resolveWithProof (view), which decodes the gateway response, recovers the signer through _recoverSigner (Solidity ecrecover, line 217, all gas forwarded) and requires it to equal the stored trustedSigner (line 172). setTrustedSigner (lines 89-94, onlyOwner) replaces the key. At the block the key is an account with no code and nonce 0, and the owner is a Safe 1.4.1 with threshold 2 of 3 owners. The only ENS name that ever named this resolver is rwa-id.eth (the registry's NewResolver logs in blocks 9,380,000 to 26,438,999, XATU); at the block it points at 0x5bf038c1, which has its own cards. The resolver itself stays open: any name can still point at it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: resolveWithProof has none (lines 151-183).
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards all gas.
- Ruled out: funds at stake: resolveWithProof is a view function and the contract holds no ETH or priced token; nothing is moved through the signature.
- Ruled out: an unreachable owner: owner() is a 2-of-3 Safe 1.4.1, so setTrustedSigner can be called.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
