---
id: rtfktmiscellaneous-a2846817-rotate-signer-before-migrating
format: 2
title: Tag claims stop if the claim signer moves its account to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa2846817e33fcd4e761579cbb53722254f38a438'
  name: RTFKTMiscellaneous
  code: verified
  code_url: https://etherscan.io/address/0xa2846817e33fcd4e761579cbb53722254f38a438#code
  copies: 1
  upgradeable: 'no'
  admin: '0x623fc4f577926c0aadaef11a243754c546c1f98c'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 24
impact: liveness
action: Replace the signer with setSigner before moving the signing key's account to real code.
evidence_level: source
checks:
- id: claimfn
  source: '0xa2846817e33fcd4e761579cbb53722254f38a438'
  file: RTFKTMiscellaneous.sol
  lines:
  - 71
  - 80
  has: function claim(string calldata tagId, uint256 metadataId, bytes calldata signature) public {
  says: claim is public and its body (lines 71-80) has no pause, cap or deadline
  for:
  - evidence-1
  - what
- id: claimonce
  source: '0xa2846817e33fcd4e761579cbb53722254f38a438'
  file: RTFKTMiscellaneous.sol
  line: 72
  has: if (hasClaimed[tagId]) revert AlreadyClaimed();
  says: each tag can be claimed once
  for:
  - evidence-1
  - what
- id: claimsig
  source: '0xa2846817e33fcd4e761579cbb53722254f38a438'
  file: RTFKTMiscellaneous.sol
  line: 73
  has: if (!_isValidSignature(_hash(tagId, metadataId), signature)) revert InvalidSignature();
  says: a claim needs a valid signature over the caller, tag and metadata id
  for:
  - evidence-1
  - what
- id: claimmint
  source: '0xa2846817e33fcd4e761579cbb53722254f38a438'
  file: RTFKTMiscellaneous.sol
  line: 79
  has: _mint(msg.sender, 1);
  says: a claim mints one token to the caller
  for:
  - what
  - whose
- id: recover
  source: '0xa2846817e33fcd4e761579cbb53722254f38a438'
  file: RTFKTMiscellaneous.sol
  line: 113
  has: return digest.toEthSignedMessageHash().recover(signature) == signer;
  says: the signature is recovered with ECDSA and compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: ecdsazero
  source: '0xa2846817e33fcd4e761579cbb53722254f38a438'
  file: '@openzeppelin/contracts@4.4.1/utils/cryptography/ECDSA.sol'
  lines:
  - 173
  - 175
  has: if (signer == address(0)) {
  says: an empty ecrecover result is an invalid signature, and recover reverts
  for:
  - what
- id: setsigner
  source: '0xa2846817e33fcd4e761579cbb53722254f38a438'
  file: RTFKTMiscellaneous.sol
  lines:
  - 49
  - 51
  has: function setSigner(address _signer) public onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xa2846817e33fcd4e761579cbb53722254f38a438'
  fn: signer()(address)
  args: []
  is: '0xad79cb097dd63be80f2204ae9d3970d77be55731'
  says: the signer key the contract trusts at the block
  for:
  - what
- id: signercode
  code: '0xad79cb097dd63be80f2204ae9d3970d77be55731'
  is: empty
  says: the signer account has no code at the block, so it can sign
  for:
  - what
- id: owner
  call: '0xa2846817e33fcd4e761579cbb53722254f38a438'
  fn: owner()(address)
  args: []
  is: '0x623fc4f577926c0aadaef11a243754c546c1f98c'
  says: the owner that can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x623fc4f577926c0aadaef11a243754c546c1f98c'
  is: empty
  says: the owner is an account without code at the block (notes only)
  for:
  - notes
- id: signerminter
  call: '0xa2846817e33fcd4e761579cbb53722254f38a438'
  fn: authorizedMinters(address)(bool)
  args:
  - '0xad79cb097dd63be80f2204ae9d3970d77be55731'
  is: false
  says: the signer address is not itself an authorized minter (notes only)
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a2846817, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-75, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: RTFKT claim contract: claim mints one token per tag when the signature recovers, with ECDSA only,
    to one stored signer that the owner (a live key with no code) can replace with setSigner; PQ-17 INFORMATIONAL.
    Live: claim has no pause, cap or deadline, only a once-per-tag flag, and the signer has no code at block 26438999.
    Corrections after the card check: dropped the evidence bullet citing a claim transaction, because no check showed
    it called claim, and an unbacked activity note. Refuter agreed; card check accepted.'
- who: "reader-75"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim (RTFKTMiscellaneous.sol 71-80) gates its mint only on hasClaimed and ECDSA recover == signer (113); setSigner (49-51) is onlyOwner; node reads match signer, owner, empty code"
  claims: "251c8a5fd48d62353857c390306df884af70b628cf78ff0a3adfc962d87f02f5"
related: []
---

## What happens

Claims mint one token per tag to the caller, with no pause, cap or deadline, when an ECDSA signature recovers to the stored signer key. That key has no code at the block, so claims run. If it takes real code, claims fail until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [claim](https://etherscan.io/address/0xa2846817e33fcd4e761579cbb53722254f38a438#code) mints one token per tag after the signature recovers, with ECDSA, to the stored signer.
- setSigner lets the [owner](https://etherscan.io/address/0x623fc4f577926c0aadaef11a243754c546c1f98c), 0x623f…c98c, replace the signer at any time.

## Reviewer notes

### Mechanism

claim (RTFKTMiscellaneous.sol 71-80) reverts if the tag was claimed (72), then requires _isValidSignature (73): OpenZeppelin 4.4.1 ECDSA.recover of the eth-signed hash of (caller, tag, metadata id) must equal the stored signer (113, 116-121). recover reverts when ecrecover returns zero (ECDSA.sol 173-175). On success it marks the tag claimed and mints one token to the caller (78-79). There is no pause, cap, window or counter on this path. setSigner (49-51, onlyOwner) replaces the signer; at the block the owner is 0x623f…c98c, an account without code, and the signer 0xad79…5731 has no code and is not an authorized minter. Under EIP-8151 a signer account with real code makes every claim revert until the owner sets a new key; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the source has no isValidSignature call; the library is OpenZeppelin 4.4.1 ECDSA, no SignatureChecker.
- Ruled out: a fixed gas amount: Solidity's ecrecover forwards all gas; the scan found no gas constant.
- Ruled out: a signature others relied on: it is checked in the same call that mints; a failed claim leaves the tag unclaimed (line 78), so a new signer can sign it again.
- Ruled out: a direct twin for the claimer: mint and bulkMint (82-102) need an authorized minter (line 30); they are an owner-granted path that does not mark the tag claimed.
- Ruled out: an implementation never used alone: not a proxy target.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
