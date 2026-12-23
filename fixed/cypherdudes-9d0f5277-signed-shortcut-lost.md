---
id: cypherdudes-9d0f5277-signed-shortcut-lost
format: 2
title: CypherDudes holders whose accounts take real code lose the signed word claim
status: confirmed
severity: INFORMATIONAL
justification: A holder with real code loses the signed claim but can move the token to a plain key, claim, and
  move it back.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9d0f5277d19075ec1201ff94a483c5bcee718d20'
  name: CypherDudes
  code: verified
  code_url: https://etherscan.io/address/0x9d0f5277d19075ec1201ff94a483c5bcee718d20#code
  copies: 1
  upgradeable: 'no'
  admin: '0x54ded7088b5e303ddd63e15c95f502b4c0c61627'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 113
impact: liveness
action: Ask holders to claim each token's word before moving their account to real code, or to claim from an address
  without it.
evidence_level: source
checks:
- id: claim-recover
  source: '0x9d0f5277d19075ec1201ff94a483c5bcee718d20'
  file: contracts/CypherDudes.sol
  line: 207
  has: address caller = _ecrecover(word, v, sig.r, s);
  says: signedClaimWord recovers the signer of the word with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: claim-holder
  source: '0x9d0f5277d19075ec1201ff94a483c5bcee718d20'
  file: contracts/CypherDudes.sol
  lines:
  - 209
  - 212
  has: if (caller == ownerOf(tokenId)){
  says: the word is stored only when the recovered signer is the token's holder; otherwise the call reverts
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: word-writers
  source: '0x9d0f5277d19075ec1201ff94a483c5bcee718d20'
  file: contracts/CypherDudes.sol
  line: 144
  has: tokenData[_tokenId].secretWord = "";
  says: the only writes of secretWord are the empty word at mint and signedClaimWord (line 210), so a transfer does
    not clear it
  for:
  - what
- id: claim-tx
  tx: '0xf378e861a14d0f4c0136d307cfbdc1ac710af8c178c15a6525979d1d7db6fdd5'
  to: '0x9d0f5277d19075ec1201ff94a483c5bcee718d20'
  ok: true
  says: a successful signedClaimWord call (selector 0xe4604df4) for token 0 with the word SATOSHI
  for:
  - evidence-2
- id: supply
  call: '0x9d0f5277d19075ec1201ff94a483c5bcee718d20'
  fn: totalSupply()(uint256)
  is: '1728'
  says: 1,728 tokens exist at the block, so the path is live
  for:
  - what
- id: no-proxy
  storage: '0x9d0f5277d19075ec1201ff94a483c5bcee718d20'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - notes
- id: no-upgrade
  selector: '0x9d0f5277d19075ec1201ff94a483c5bcee718d20'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - notes
- id: transfer
  source: '0x9d0f5277d19075ec1201ff94a483c5bcee718d20'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 137
  has: function transferFrom(address from, address to, uint256 tokenId) public virtual {
  says: transferFrom moves a token on a direct call
  for:
  - action
  - evidence-3
  - justification
  - what
- id: transfer-auth
  source: '0x9d0f5277d19075ec1201ff94a483c5bcee718d20'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  lines:
  - 190
  - 193
  has: (owner == spender || isApprovedForAll(owner, spender) || _getApproved(tokenId) == spender);
  says: the token's owner calling directly is authorised, with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9d0f5277, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: not PQ-16 — the migrated holder can transferFrom the token (no signature) to a codeless
    address, claim there, and move it back; nothing is locked, so the card should be PQ-19 (the signed path is lost,
    the act stays open), still INFORMATIONAL, and drop ''stay locked'' (the card was edited after this answer)'
- who: reader-66, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to signed-shortcut-lost, PQ-19, INFORMATIONAL, corrected by its author on the refuter''s objection:
    the author first filed PQ-16, but nothing locks. CypherDudes 0x9d0f5277''s signedClaimWord stores a token''s
    secret word only when the ECDSA signer is ownerOf(tokenId), with no ERC-1271 path; a holder whose account takes
    real code can move the token with transferFrom (no signature) to an address without code, claim there and move
    it back, since transfers do not clear the word. The path is live (no pause, window or role guard). The old row''s
    rotate-signer issue was wrong: the contract owner has no part in the signed path.'
- who: "reader-66"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signedClaimWord (CypherDudes.sol:202-214) stores the word only if ecrecover equals ownerOf; no guard, 1728 tokens; tx 0xf378e8 sets token 0 to SATOSHI; transferFrom is open"
  claims: "facf3399aa9cc5095aac941fed8880e60e37ce3dfa3a5ec9e4f6055ad3f84d5e"
related: []
---

## What happens

CypherDudes lets a token's holder set its secret word with an ECDSA signature over the word. A holder whose account takes real code can no longer sign the claim; an EIP-7702 delegation still can. It can still transfer the token to an address without real code, claim there and move it back.

## Evidence

- [signedClaimWord](https://etherscan.io/address/0x9d0f5277d19075ec1201ff94a483c5bcee718d20#code) recovers the signer with ecrecover and requires it to be the token's holder.
- [A holder claimed token 0's word](https://etherscan.io/tx/0xf378e861a14d0f4c0136d307cfbdc1ac710af8c178c15a6525979d1d7db6fdd5) through this path.
- [transferFrom](https://etherscan.io/address/0x9d0f5277d19075ec1201ff94a483c5bcee718d20#code) moves a token on the holder's own call, with no signature.

## Reviewer notes

### Mechanism

signedClaimWord (CypherDudes.sol, lines 202-214) splits an EIP-2098 compact signature, recovers the signer of the EIP-191 prefixed word with the ecrecover precompile (_ecrecover, lines 321-334), and stores the word in tokenData[tokenId].secretWord only when the recovered address equals ownerOf(tokenId); otherwise it reverts. The only other write of secretWord is the empty string at mint (line 144). The path has no pause, window or role guard: it needs only an existing token, and 1,728 tokens exist at the block. The contract owner has no part in this path: the earlier note that it trusts the owner is wrong. The other way to the same act: the holder calls transferFrom (ERC721.sol line 137; _isAuthorized lines 190-193 accept the owner as caller, no signature) to move the token to an address without real code, claims from there, and moves it back. Transfers do not clear the word: only mint (line 144) and signedClaimWord (line 210) write secretWord. Nothing is locked.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the earlier claim that the trusted key is the contract owner: signedClaimWord compares the recovered address with ownerOf(tokenId), the token's holder (line 209), so there is no stored key to rotate.
- Ruled out: an ERC-1271 or code-size path for holders with code: the source has none (no isValidSignature).
- Ruled out: a fixed gas amount: the source calls ecrecover directly, which forwards all gas.
- Ruled out: an upgrade path: the EIP-1967 implementation slot is empty and the code has no upgradeTo.
- Ruled out: a replay: the study's record holds none for this code.
- Ruled out: a lock of the holder's right (own signature only): the transfer route above reaches the same act without the holder's signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
