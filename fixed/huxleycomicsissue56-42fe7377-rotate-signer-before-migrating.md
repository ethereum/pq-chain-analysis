---
id: huxleycomicsissue56-42fe7377-rotate-signer-before-migrating
format: 2
title: Huxley Issue 5+6 priority mint stops if its signer account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account moves to real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x42fe737749683595e4315b443eadcc9346a994d9'
  name: HuxleyComicsIssue56
  code: verified
  code_url: https://etherscan.io/address/0x42fe737749683595e4315b443eadcc9346a994d9#code
  copies: 1
  upgradeable: 'no'
  admin: '0x143e11e0ac7ece2c2c113b0b0f017e07aa3c30fe'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 25
impact: liveness
action: Replace the signer with setSigner before its account moves to real code, unless that new code answers ERC-1271.
evidence_level: source
checks:
- id: gate
  source: '0x42fe737749683595e4315b443eadcc9346a994d9'
  file: contracts/HuxleyComicsIssue5-6.sol
  lines:
  - 82
  - 88
  has: isWhitelisted(
  says: priorityMint requires isWhitelisted to accept the signature
  for:
  - what
- id: flagreq
  source: '0x42fe737749683595e4315b443eadcc9346a994d9'
  file: contracts/HuxleyComicsIssue5-6.sol
  line: 77
  has: 'require(canPriorityMint, "HT56: cant mint");'
  says: priorityMint runs only while canPriorityMint is set
  for:
  - what
- id: sig
  source: '0x42fe737749683595e4315b443eadcc9346a994d9'
  file: contracts/HuxleyComicsIssue5-6.sol
  line: 197
  has: return signer.isValidSignatureNow(hash, _signature);
  says: the signature is checked against the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: version
  source: '0x42fe737749683595e4315b443eadcc9346a994d9'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  line: 2
  has: last updated v4.7.1
  says: the SignatureChecker is OpenZeppelin 4.7.1
  for:
  - evidence-1
  - what
- id: ecdsafirst
  source: '0x42fe737749683595e4315b443eadcc9346a994d9'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  lines:
  - 30
  - 31
  has: ECDSA.tryRecover(hash, signature);
  says: ECDSA recovery is tried first and accepted when it matches the signer
  for:
  - evidence-1
  - justification
  - what
- id: fallback
  source: '0x42fe737749683595e4315b443eadcc9346a994d9'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  lines:
  - 35
  - 40
  has: IERC1271.isValidSignature.selector
  says: only when ECDSA does not match is the signer asked through ERC-1271
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setsigner
  source: '0x42fe737749683595e4315b443eadcc9346a994d9'
  file: contracts/HuxleyComicsIssue5-6.sol
  lines:
  - 227
  - 229
  has: function setSigner(address _signer) external onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-2
  - justification
- id: setflag
  source: '0x42fe737749683595e4315b443eadcc9346a994d9'
  file: contracts/HuxleyComicsIssue5-6.sol
  lines:
  - 299
  - 301
  has: function setCanPriorityMint(bool _value) external onlyOwner {
  says: the owner can open or close the priority mint
  for:
  - what
- id: cap
  source: '0x42fe737749683595e4315b443eadcc9346a994d9'
  file: contracts/HuxleyComicsIssue5-6.sol
  line: 53
  has: uint256 constant MAX_SUPPLY = 20220;
  says: the supply cap is a constant 20,220
  for:
  - evidence-2
  - what
- id: signer
  call: '0x42fe737749683595e4315b443eadcc9346a994d9'
  fn: signer()(address)
  is: '0x45c270aa1ab991a879eda48d59c19aebc63f4da0'
  says: the stored signer at the block
  for:
  - what
- id: signercode
  code: '0x45c270aa1ab991a879eda48d59c19aebc63f4da0'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
- id: owner
  call: '0x42fe737749683595e4315b443eadcc9346a994d9'
  fn: owner()(address)
  is: '0x143e11e0ac7ece2c2c113b0b0f017e07aa3c30fe'
  says: the owner that can replace the signer and reopen the mint is set
  for:
  - action
  - evidence-2
  - justification
  - what
- id: flag
  call: '0x42fe737749683595e4315b443eadcc9346a994d9'
  fn: canPriorityMint()(bool)
  is: false
  says: the priority mint is off at the block
  for:
  - evidence-2
  - what
- id: supply
  call: '0x42fe737749683595e4315b443eadcc9346a994d9'
  fn: totalSupply()(uint256)
  is: 2996
  says: 2,996 tokens exist, below the 20,220 cap
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-42fe7377, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-2: 2,996 tokens exist, not 2,996 minted: 8,974 were minted and 5,978 burned (_burnCounter
    = 5,978); it should say 2,996 of 20,220 tokens exist, the cap counting existing tokens (the card was edited
    after this answer)'
- who: reader-75, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: HuxleyComicsIssue56 (verified NFT): the priority mint checks the buyer''s signature against the
    stored signer with OpenZeppelin SignatureChecker 4.7.1, ECDSA first with an ERC-1271 fallback; the owner (a
    live account without code, 540 transactions) replaces it with setSigner. A signer whose account takes real code
    that does not answer ERC-1271 stops priority mints: PQ-17, INFORMATIONAL (was LOW), liveness. Dormant at the
    block: canPriorityMint is false and the owner can turn it on; the cap counts existing tokens (2,996 of 20,220).
    Refuter objection resolved by me: evidence-2 said 2,996 ''minted'', but 5,978 were burned, so 2,996 is what
    exists; reworded to ''in existence''. Refuter''s answer kept as refute-before-edit.json.'
- who: "reader-75"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: priorityMint (HuxleyComicsIssue5-6.sol:72-95) needs signer.isValidSignatureNow (OZ 4.7.1, ECDSA then ERC-1271); setSigner rotates; canPriorityMint false but owner-settable, 2,996<20,220: dormant"
  claims: "c18432bb2e38c92f98ab28a269ea67a8a9adbc79c0d5fd9378d24c899db29492"
- who: "skylenet:T-01a263f0-012f-7646-b6a4-3f878c728e2b, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignatureNow is OpenZeppelin 4.7.1: ECDSA first, ERC-1271 fallback (SignatureChecker.sol:30-40); setSigner rotates; canPriorityMint is false but owner-settable: dormant, as stated"
  claims: "c18432bb2e38c92f98ab28a269ea67a8a9adbc79c0d5fd9378d24c899db29492"
related: []
---

## What happens

Its priority mint needs a signature from one stored signer key, checked by ECDSA, then ERC-1271. If the signer's account takes real code that does not answer ERC-1271, priority mints fail; an EIP-7702 delegation still works. The priority mint is off at this block; the owner can turn it on again.

## Evidence

- The [verified source](https://etherscan.io/address/0x42fe737749683595e4315b443eadcc9346a994d9#code) checks the buyer's signature against the stored signer with OpenZeppelin 4.7.1: ECDSA first, ERC-1271 as fallback.
- `setSigner` lets the [owner](https://etherscan.io/address/0x143e11e0ac7ece2c2c113b0b0f017e07aa3c30fe) replace the signer; the priority mint is off, with 2,996 of 20,220 tokens in existence.

## Reviewer notes

### Mechanism

priorityMint (HuxleyComicsIssue5-6.sol 72-95) requires canPriorityMint (line 77), then isWhitelisted (lines 82-88), which hashes the allowed quantity and msg.sender with the eth-signed-message prefix and returns signer.isValidSignatureNow(hash, signature) (line 197). SignatureChecker is OpenZeppelin 4.7.1: it calls ECDSA.tryRecover and accepts a match with the stored signer (lines 30-31), and only otherwise staticcalls the signer's ERC-1271 isValidSignature (lines 35-40). Under EIP-8151 a signer account with real code recovers nothing, so the mint passes only if that code answers ERC-1271 for the hash. setSigner (line 227, onlyOwner) replaces the key; setCanPriorityMint (line 299, onlyOwner) opens or closes the mint. Mints are capped at MAX_SUPPLY 20,220 (constant, line 53, check line 125).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: path closed for good: canPriorityMint is false at the block, but the owner (0x143e...30fe, nonzero) can set it with setCanPriorityMint, and totalSupply is 2,996, below the 20,220 cap; the path is dormant, not closed.
- Ruled out: key unset or already a contract: signer() is 0x45c270aa...4da0, the address recovered in all 973 recoveries of Nov 2022, and it has no code at the block.
- Ruled out: an ERC-1271-first path (OpenZeppelin 5.1+): this is 4.7.1, which tries ECDSA first; a signer whose new code does not answer ERC-1271 loses the path.
- Ruled out: a direct path for the same act: publicMint is a separate sale with its own flag and price, and privateMint is owner-only; neither lets a priority buyer mint at the priority price without a signature.
- Ruled out: an effect with nobody migrating: the recovery goes through Solidity's ecrecover with no fixed gas, and the family has no replays.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
