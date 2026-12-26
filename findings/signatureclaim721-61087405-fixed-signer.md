---
id: signatureclaim721-61087405-fixed-signer
format: 2
title: Claimers lose wedding tokens if the fixed claim signer's account takes real code
status: confirmed
severity: CRITICAL
justification: Claimers submit the signer's signature; the key is fixed in code, and only the signer's account could
  vouch.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x610874058164b6b96df2a34e34bc48b5dc7248d1'
  name: SignatureClaim721
  code: verified
  code_url: https://etherscan.io/address/0x610874058164b6b96df2a34e34bc48b5dc7248d1#code
  copies: 1
  upgradeable: 'no'
  admin: '0xabcd4dc54d93386a65493700074ab11a5df47648'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: Keep the signer's account free of real code while tokens remain to claim; the key cannot change and claimers
  cannot make it vouch.
evidence_level: source
checks:
- id: recover
  source: '0x610874058164b6b96df2a34e34bc48b5dc7248d1'
  file: contracts/drops/eth/SignatureClaim721.sol
  line: 127
  has: return ecrecover(digest, _v, _r, _s) == signer;
  says: a claim is valid only when the recovered address equals the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: transfer
  source: '0x610874058164b6b96df2a34e34bc48b5dc7248d1'
  file: contracts/drops/eth/SignatureClaim721.sol
  lines:
  - 162
  - 172
  has: revert CannotClaimInvalidSignature();
  says: claim reverts on an invalid signature and otherwise sends token nextId to the caller
  for:
  - evidence-1
  - what
- id: immutable
  source: '0x610874058164b6b96df2a34e34bc48b5dc7248d1'
  file: contracts/drops/eth/SignatureClaim721.sol
  line: 50
  has: address public immutable signer;
  says: the signer is immutable
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x610874058164b6b96df2a34e34bc48b5dc7248d1'
  file: contracts/drops/eth/SignatureClaim721.sol
  line: 88
  has: signer = _signer;
  says: the signer is set only in the constructor
  for:
  - action
  - evidence-1
  - justification
- id: pushsigner
  bytecode: '0x610874058164b6b96df2a34e34bc48b5dc7248d1'
  has: 7f000000000000000000000000101079183d98c11d9c451da1549b9e973fffcd07
  says: the signer address is a constant in the runtime code
  for:
  - action
  - justification
- id: signer
  call: '0x610874058164b6b96df2a34e34bc48b5dc7248d1'
  fn: signer()(address)
  is: '0x101079183d98c11d9c451da1549b9e973fffcd07'
  says: the signer at the block
  for:
  - evidence-3
- id: signercode
  code: '0x101079183d98c11d9c451da1549b9e973fffcd07'
  is: empty
  says: the signer's account has no code at the block
  for:
  - action
  - evidence-3
- id: signernonce
  nonce: '0x101079183d98c11d9c451da1549b9e973fffcd07'
  is: 0
  says: the signer has never sent a transaction
  for:
  - evidence-3
- id: balance
  call: '0xe3591407609060f8b58f701d888cddc66261be7c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x610874058164b6b96df2a34e34bc48b5dc7248d1'
  is: 150
  says: this contract holds 150 tokens of the item collection
  for:
  - evidence-2
  - what
- id: supply
  call: '0xe3591407609060f8b58f701d888cddc66261be7c'
  fn: totalSupply()(uint256)
  is: 150
  says: the collection has 150 tokens in all
  for:
  - evidence-2
  - what
- id: nextid
  call: '0x610874058164b6b96df2a34e34bc48b5dc7248d1'
  fn: nextId()(uint256)
  is: 1
  says: the next token to claim is still the first one
  for:
  - evidence-2
  - what
- id: owner1
  call: '0xe3591407609060f8b58f701d888cddc66261be7c'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  is: '0x610874058164b6b96df2a34e34bc48b5dc7248d1'
  says: token 1, the first to claim, is still held here
  for:
  - evidence-2
  - what
- id: gasall
  bytecode: '0x610874058164b6b96df2a34e34bc48b5dc7248d1'
  has: 855afa1580
  says: the recovery's STATICCALL is given all remaining gas (GAS before STATICCALL)
  for:
  - notes
- id: caller-submits
  source: '0x610874058164b6b96df2a34e34bc48b5dc7248d1'
  file: contracts/drops/eth/SignatureClaim721.sol
  lines:
  - 141
  - 161
  has: bool validSignature = validateClaim(
  says: claim checks the signature the caller submits against the caller's own address and expiry
  for:
  - action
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
- who: r-61087405, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-22, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SignatureClaim721 (verified): holds all 150 tokens of its collection (nextId 1); claim releases
    one only on a signature recovered (all gas) to the immutable signer 0x1010...cd07 (no code, nonce 0); no other
    release path, no setter, no rescue. Re-rated MEDIUM to INFORMATIONAL, PQ-17 (a migration notice; impact funds-locked
    if the signer migrates). Refuter agreed; no correction by the reader.'
- who: "reader-22"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SignatureClaim721 (verified): holds all 150 tokens of its collection (nextId 1); claim releases one only on a signature recovered (all gas) to the immutable signer 0x1010...cd07 (no code, nonce 0);..."
  claims: "ee9ce7108cbbf8d68c1235f82d8ca313a00d847f5cff3b62a6c04e54b5e5cf3f"
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim (SignatureClaim721.sol:141-185) sends a token only if ecrecover equals the immutable signer (50, 88, 127); no other exit; 150 tokens held, nextId 1: claimers lose"
  claims: "20a9c77c3c1658d9db622f3d04a60e813a3668b32496b7f673400fab7d3b7a16"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 14 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "df5363cbf7230470ae0668da123208f6490b6e02caa86256a7df84240fe01a14"
- who: "skylenet:T-01a2ad7c-ed9b-7340-bc0e-586b82643f89, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 14 checks and header facts re-ran ok, no other card covers this issue; the signer is immutable and claim is the only function that moves tokens: CRITICAL by R3/R4."
  claims: "df5363cbf7230470ae0668da123208f6490b6e02caa86256a7df84240fe01a14"
related: []
---

## What happens

This contract holds all 150 tokens of its wedding collection and gives one to a caller who submits a claim signed by one key fixed in its code. If that key's account takes real code, every claim fails and the tokens stay here; warming does not help, and only the signer's account could vouch.

## Evidence

- [claim](https://etherscan.io/address/0x610874058164b6b96df2a34e34bc48b5dc7248d1#code) sends the next token only when the recovered address equals the signer set at deployment.
- The [contract](https://etherscan.io/token/0xe3591407609060f8b58f701d888cddc66261be7c?a=0x610874058164b6b96df2a34e34bc48b5dc7248d1) holds all 150 tokens, and its next token id is still 1.
- The [signer](https://etherscan.io/address/0x101079183d98c11d9c451da1549b9e973fffcd07) has no code and has never sent a transaction; an EIP-7702 delegation would keep it working.

## Reviewer notes

### Mechanism

claim (SignatureClaim721.sol, lines 141-185) rejects a caller that already claimed or an expired signature, then validateClaim (lines 105-128) builds an EIP-712 digest of the caller and expiry and requires ecrecover to equal the immutable signer (line 127), set once in the constructor (line 88) and embedded in the runtime code as a PUSH32 constant. On success it sends token nextId of the immutable item to the caller and increments nextId. The other functions are the views, onERC721Received, and Ownable's renounceOwnership and transferOwnership: none sends tokens or changes the signer. At the block the signer 0x1010...cd07 has no code and nonce 0; the contract owns all 150 tokens of IreneElliotWedding (totalSupply 150), and nextId is 1, so no claim has gone through. The claim path stays open as long as the signer's holder signs claims; nothing has used it yet.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: the only STATICCALL in the runtime code is preceded by GAS, so the recovery gets all remaining gas; this is not the same path as a fixed-gas-recovery issue, and no such issue applies here.
- Ruled out: an ERC-1271 or code-size branch for a signer with real code: validateClaim compares the raw ecrecover result only (line 127).
- Ruled out: a way to replace the signer or release tokens otherwise: signer is immutable (line 50) and the runtime selectors are name, claim, onERC721Received, signer, DOMAIN_SEPARATOR, nextId, CLAIM_TYPEHASH, renounceOwnership, owner, claimed, item and transferOwnership; only claim moves tokens.
- Ruled out: an unset key that would let any signature pass: the signer is a nonzero address, and an invalid signature recovers zero or a random address.
- Ruled out: a project slug: the source names only its authors, not a team, so no project is stated.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: #3445: kept with unfixed: third-party: claimers submit the signature of a key fixed in code, and only the signer's own account could vouch.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others' funds lock, and nothing frees them.
