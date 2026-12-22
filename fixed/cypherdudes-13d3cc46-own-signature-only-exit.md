---
id: cypherdudes-13d3cc46-own-signature-only-exit
format: 2
title: CypherDudes holders with real code can no longer set their token's word
status: confirmed
severity: INFORMATIONAL
justification: Works until a holder's account takes real code; that holder's signature then stops setting its token's
  word.
category: migration-notice
pattern: PQ-16
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x13d3cc46a839ab3ba3b527c5c9d98fda724432f6'
  name: CypherDudes
  code: verified
  code_url: https://etherscan.io/address/0x13d3cc46a839ab3ba3b527c5c9d98fda724432f6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x54ded7088b5e303ddd63e15c95f502b4c0c61627'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 88
impact: liveness
action: Set your token's secret word, or move the token to an account without real code, before your account takes
  real code.
evidence_level: source
checks:
- id: recover
  source: '0x13d3cc46a839ab3ba3b527c5c9d98fda724432f6'
  file: contracts/CypherDudes.sol
  line: 164
  has: address caller = _ecrecover(word, v, sig.r, s);
  says: signedClaimWord recovers the signer of the word
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x13d3cc46a839ab3ba3b527c5c9d98fda724432f6'
  file: contracts/CypherDudes.sol
  line: 166
  has: if (caller == ownerOf(tokenId)){
  says: the recovered address must be the token's holder
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: write
  source: '0x13d3cc46a839ab3ba3b527c5c9d98fda724432f6'
  file: contracts/CypherDudes.sol
  line: 167
  has: tokenData[tokenId].secretWord = word;
  says: on a match the word is written to the token
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x13d3cc46a839ab3ba3b527c5c9d98fda724432f6'
  file: contracts/CypherDudes.sol
  line: 292
  has: return ecrecover(digest, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - what
- id: no1271
  selector: '0x13d3cc46a839ab3ba3b527c5c9d98fda724432f6'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 function
  for:
  - what
- id: transfer
  selector: '0x13d3cc46a839ab3ba3b527c5c9d98fda724432f6'
  fn: transferFrom(address,address,uint256)
  says: holders can move a token with the ERC-721 transfer
  for:
  - action
  - what
- id: claimtx
  tx: '0x8c6b302c37d35298e953267cc6354ee4a4d83f3fa6e86b9c0d081803c89d72eb'
  to: '0x13d3cc46a839ab3ba3b527c5c9d98fda724432f6'
  ok: true
  says: a real signedClaimWord call succeeded
  for:
  - evidence-2
- id: sold-out
  call: '0x13d3cc46a839ab3ba3b527c5c9d98fda724432f6'
  fn: totalSupply()(uint256)
  args: []
  is: '2048'
  says: all 2048 tokens are minted, so no new token gets an empty word by minting
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-13d3cc46, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-68, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: CypherDudes (verified): signedClaimWord sets a token''s secret word only when the ECDSA-recovered
    signer equals ownerOf(tokenId) (lines 159-171), no ERC-1271; secretWord is written only there and at mint (closed,
    2,048 of 2,048 minted). Live (no pause or window). A holder whose account takes real code loses it but can move
    the token with transferFrom. Moved from rotate-signer-before-migrating (PQ-17) to own-signature-only-exit (PQ-16),
    INFORMATIONAL, confirmed. Refuter agrees.'
- who: "reader-68"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signedClaimWord (CypherDudes.sol:159-171) sets secretWord only if ecrecover equals ownerOf(tokenId); no other write but mint's empty word (122), and totalSupply=maxSupply=2048"
  claims: "7bf220b8bd60173a5cf32c9ecdf5fa66ab168e268b3231af5faa5fff6b82d1e2"
- who: "skylenet:T-01a2652c-6324-72ea-b9e4-7e890d062a49, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok at block 26438999: signedClaimWord writes the word only when ecrecover equals ownerOf(tokenId), and mint writes only an empty word (all 2,048 minted)"
  claims: "7bf220b8bd60173a5cf32c9ecdf5fa66ab168e268b3231af5faa5fff6b82d1e2"
related: []
---

## What happens

CypherDudes lets a token's holder set the token's secret word only with an ECDSA signature that recovers to the holder. A holder whose account takes real code cannot set it unless it moves the token first; an EIP-7702 delegation keeps working.

## Evidence

- [signedClaimWord](https://etherscan.io/address/0x13d3cc46a839ab3ba3b527c5c9d98fda724432f6#code) recovers the signer of the word and writes it only if that signer holds the token.
- [A real call](https://etherscan.io/tx/0x8c6b302c37d35298e953267cc6354ee4a4d83f3fa6e86b9c0d081803c89d72eb) sets a token's word this way.

## Reviewer notes

### Mechanism

signedClaimWord (CypherDudes.sol, lines 159-171) splits an EIP-2098 compact signature, recovers the signer of the EIP-191 prefixed word with the ecrecover precompile (_ecrecover, line 292), and writes tokenData[tokenId].secretWord only when the recovered address equals ownerOf(tokenId) (lines 166-167); otherwise it reverts. The function has no pause, time window, caller check or other guard, so the path is live at the block. The only other write of secretWord is the empty string set at mint (line 122), and minting is over (totalSupply equals maxSupply, 2048). A holder whose account takes real code recovers nothing under EIP-8151, so it can no longer set its token's word; it can still move the token with the ERC-721 transfer functions to an account without real code, which can then sign.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the old row's stored key: the recovered address is never compared with the contract owner or any stored signer; it is compared with ownerOf(tokenId), the token's holder (line 166), so this is the holder's own signature, not a key to rotate.
- Ruled out: an ERC-1271 or code-size path for holders with code: signedClaimWord has none (lines 159-171) and the runtime code has no isValidSignature selector.
- Ruled out: a direct path: no other function writes a chosen secretWord; the owner functions (lines 104-156) do not touch it, and mint writes only the empty string (line 122).
- Ruled out: a rated issue: the recovery forwards all gas through Solidity's ecrecover, and nobody else holds or relies on the signature after the call that uses it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
