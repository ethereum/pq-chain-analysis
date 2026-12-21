---
id: resolvercontenthashsignerens-15269c51-fixed-signer
format: 2
title: 'ENS contenthash resolver: its fixed signer must not move to real code'
status: confirmed
severity: INFORMATIONAL
justification: Updates need the one signer set at deployment; if its account takes real code, the record is frozen.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x15269c511dd43d97d71740ea364cfc964b605cdf'
  name: ResolverContenthashSignerENS
  code: verified
  code_url: https://etherscan.io/address/0x15269c511dd43d97d71740ea364cfc964b605cdf#code
  copies: 2
  family: b30880b926c6db8744f4ca525763c382
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Keep the signer's account free of real code, or deploy a new resolver with a new signer before it moves.
evidence_level: source
checks:
- id: recover
  source: '0x15269c511dd43d97d71740ea364cfc964b605cdf'
  file: ResolverContenthashSignerENS.sol
  lines:
  - 168
  - 173
  has: return ecrecover(
  says: verify recovers the signing address with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: require
  source: '0x15269c511dd43d97d71740ea364cfc964b605cdf'
  file: ResolverContenthashSignerENS.sol
  lines:
  - 133
  - 144
  has: signer == verify(
  says: setContenthashBySignature requires the recovered address to equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: written
  source: '0x15269c511dd43d97d71740ea364cfc964b605cdf'
  file: ResolverContenthashSignerENS.sol
  lines:
  - 83
  - 85
  has: signer = signerAddr;
  says: the constructor writes the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: slot
  storage: '0x15269c511dd43d97d71740ea364cfc964b605cdf'
  slot: '0x0'
  is: '0x00000000000000000000000004c912071643adba7d26ffbf95abe8c423e89594'
  says: the stored signer is 0x04c9...9594
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x04c912071643adba7d26ffbf95abe8c423e89594'
  is: empty
  says: the signer account has no code, so an ECDSA key controls it
  for:
  - action
  - evidence-2
  - what
- id: content
  call: '0x15269c511dd43d97d71740ea364cfc964b605cdf'
  fn: contenthash(bytes32)(bytes)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0xe3010170122072abcb1e0e0da1e989c2627ee749b31dc41b6bf1234e90bbda90ad65b5d53d11'
  says: the resolver serves a contenthash at the block
  for:
  - what
- id: no-1271
  bytecode: '0x15269c511dd43d97d71740ea364cfc964b605cdf'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x15269c511dd43d97d71740ea364cfc964b605cdf'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: unsigned-update
  call: '0x15269c511dd43d97d71740ea364cfc964b605cdf'
  data: '0x6830a49500000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b1111111111111111111111111111111111111111111111111111111111111111222222222222222222222222222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000010100000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Invalid signature
  says: an update signed by another key reverts with Invalid signature
  for:
  - what
- id: signer-nonce
  nonce: '0x04c912071643adba7d26ffbf95abe8c423e89594'
  is: 0
  says: the signer has sent no transaction, so it is presumed live
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x15269c511dd43d97d71740ea364cfc964b605cdf'
  is: 0
  says: the resolver holds no ETH
  for:
  - notes
- id: direct-update
  call: '0x15269c511dd43d97d71740ea364cfc964b605cdf'
  data: '0x304e6ade0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010100000000000000000000000000000000000000000000000000000000000000'
  reverts: true
  says: a direct ENS setContenthash call without a signature reverts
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
- who: r-15269c51, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-142, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: ENS contenthash resolver (ResolverContenthashSignerENS): an update needs an ECDSA signature of the
    signer the constructor sets, with no ERC-1271 path; live at the block. Moved by the author from rotate-signer-before-migrating
    to fixed-signer. Migration notice, PQ-17, INFORMATIONAL. Refuter agreed. Corrections by the reader after verify_card
    rejections: narrowed what no function writes to what the constructor writes, and added as checks an update signed
    by another key and a direct setContenthash call (both revert), the signer''s nonce and the ETH balance.'
- who: "reader-142"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signer fixed in constructor (line 84), compared at lines 133-144 via ecrecover only; slot 0 signer has no code, nonce 0; no 1271 selector; no setter in source"
  claims: "4f7c888d0d53fb106f1328ccc2f2fa0f83eb2fc2f50900f1c2e8b38c557b51f5"
related: []
---

## What happens

This ENS resolver serves one contenthash; an update needs an ECDSA signature from the one signer set at deployment. The path is live: the signer is set and has no code. If its account takes real code, updates fail and the record is frozen; an EIP-7702 delegation keeps working.

## Evidence

- [setContenthashBySignature](https://etherscan.io/address/0x15269c511dd43d97d71740ea364cfc964b605cdf#code) requires the recovered address to equal the stored signer, set in the constructor.
- The signer is [0x04c9…9594](https://etherscan.io/address/0x04c912071643adba7d26ffbf95abe8c423e89594), an account without code.

## Reviewer notes

### Mechanism

setContenthashBySignature (lines 127-152) hashes the new contenthash and version, adds the Ethereum signed-message prefix and recovers an address with ecrecover in verify (lines 156-174). Line 134 requires it to equal the stored signer, else it reverts with Invalid signature; a higher version then replaces the record. The constructor writes the signer to slot 0 (line 84). The contract's functions are CONTRACT_VERSION, contenthash, supportsInterface and setContenthashBySignature; there is no owner and the code is not a proxy. Under EIP-8151 a signer with real code recovers nothing, so every update reverts and the served contenthash stays as it is. An update signed by another key reverts with Invalid signature at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector is in the code.
- Ruled out: a direct update without a signature: setContenthash is commented out (lines 93-100), and a direct setContenthash call reverts.
- Ruled out: funds: the address holds 0 ETH and no priced tokens; it guards a name record, not value.
- Ruled out: the signer key is set (slot 0 is non-zero) and has no code; it has sent no transaction (nonce 0), as it signs off-chain.
- Ruled out: the study lists one more address running this code; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
