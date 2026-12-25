---
id: rescuecontract-02cb2029-signed-shortcut-lost
format: 2
title: Rescued token transfers stop for owners whose account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed rescue stops for a token owner whose account takes real code; direct transfers still
  work.
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x02cb202963a4d807f1ee583ab8ed2f3cd02f2996'
  name: RescueContract
  code: verified
  code_url: https://etherscan.io/address/0x02cb202963a4d807f1ee583ab8ed2f3cd02f2996#code
  copies: 1
  upgradeable: 'no'
  admin: '0xefadbda377fd7eb17b868826db4dcd4e345fb4d7'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Tell token owners to transfer tokens directly, or have the rescue executed, before their account takes real
  code.
evidence_level: source
checks:
- id: fn
  source: '0x02cb202963a4d807f1ee583ab8ed2f3cd02f2996'
  file: src/rescueContract.sol
  lines:
  - 47
  - 53
  has: external onlyOwner {
  says: executeOperation can be sent only by the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rec
  source: '0x02cb202963a4d807f1ee583ab8ed2f3cd02f2996'
  file: src/rescueContract.sol
  lines:
  - 71
  - 72
  has: if (ECDSA.recover(digest, signature) != from)
  says: the recovered signer must equal from
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x02cb202963a4d807f1ee583ab8ed2f3cd02f2996'
  file: lib/openzeppelin-contracts-496/contracts/utils/cryptography/ECDSA.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls ecrecover directly
  for:
  - evidence-1
  - evidence-2
  - what
- id: cmp
  source: '0x02cb202963a4d807f1ee583ab8ed2f3cd02f2996'
  file: src/rescueContract.sol
  line: 71
  has: if (ECDSA.recover(digest, signature) != from)
  says: the signer is the from address named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pull
  source: '0x02cb202963a4d807f1ee583ab8ed2f3cd02f2996'
  file: src/rescueContract.sol
  line: 82
  has: token.safeTransferFrom(from, to, bal);
  says: executeOperation moves the from address's tokens by safeTransferFrom
  for:
  - evidence-3
  - what
- id: nonce
  source: '0x02cb202963a4d807f1ee583ab8ed2f3cd02f2996'
  file: src/rescueContract.sol
  lines:
  - 54
  - 55
  has: if (nonce != fullfilledRescues[from] + 1)
  says: the next nonce must follow the last rescue
  for:
  - notes
- id: token-type
  source: '0x02cb202963a4d807f1ee583ab8ed2f3cd02f2996'
  file: src/rescueContract.sol
  line: 79
  has: IERC20 token = IERC20(tokens[i]);
  says: the rescued tokens are ERC-20 tokens the owner holds, which the owner can transfer directly
  for:
  - action
  - evidence-3
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-02cb2029, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: this is a relayed transfer of the token owner''s own tokens from its own wallet, not
    an entry or registration gate; the owner keeps them and can call the token''s transfer directly, so the card
    is PQ-19 signed-shortcut-lost (issue signed-shortcut-lost), not PQ-21 entry-by-own-signature-only (same shape
    as the TokenTransferRelay cards).; what-3, title and action: say the token owner keeps its tokens in its own
    wallet and can still transfer them directly with the token''s transfer; only the  (the card was edited after
    this answer)'
- who: reader-181, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved from entry-by-own-signature-only (PQ-21) to signed-shortcut-lost (PQ-19) INFORMATIONAL: RescueContract
    lets the contract owner run executeOperation (onlyOwner) with a rescue order signed by the token owner; it recovers
    the signer with ECDSA and requires it to equal from, then transfers the from address''s whole ERC-20 balance
    to to with safeTransferFrom (rescueContract.sol 47-53, 71-72, 79, 82). The token owner keeps the tokens in its
    wallet and can transfer them directly with the token''s transfer, so the signed rescue is a signed shortcut
    lost beside a direct call: PQ-19, not PQ-21. Impact liveness, unfixed no-vouch (only the contract owner sends
    executeOperation, so the token owner cannot vouch). Refuter objected to the pattern and to what-3/title/action;
    reader agreed and rewrote them, mechanism, ruled_out, and added the token-type check; refuter''s answer kept
    as refute-before-edit.json.'
- who: "reader-181"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeOperation is onlyOwner and requires ECDSA.recover to equal from; the token owner's ERC-20 tokens can still be transferred directly, so PQ-19 holds; checks pass."
  claims: "d79786561cf5198ffc5808e787ce424743e06c9d0113818bbb2efa3e035b34eb"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The owner sends the call and is paid nothing, so the signer's wallet has no turn to vouch: no-vouch stays."
  claims: "4cdaf0e951785d32c14aa71501b21dbc37e3b60f5b0ea2c0ca18ed7eb88d14c3"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: fn shows executeOperation is onlyOwner and nothing pays the owner for running it: no-vouch holds"
  claims: "4cdaf0e951785d32c14aa71501b21dbc37e3b60f5b0ea2c0ca18ed7eb88d14c3"
related: []
---

## What happens

A token owner signs a rescue order that the contract owner runs through executeOperation. executeOperation is onlyOwner, recovers the signer with ECDSA and requires it to equal from. A token owner with real code cannot vouch, so the rescue stops; it can still transfer its tokens directly.

## Evidence

- [executeOperation](https://etherscan.io/address/0x02cb202963a4d807f1ee583ab8ed2f3cd02f2996#code) is onlyOwner and reverts unless ECDSA.recover equals the from address.
- [ECDSA.recover](https://etherscan.io/address/0x02cb202963a4d807f1ee583ab8ed2f3cd02f2996#code) calls ecrecover directly.
- [executeOperation](https://etherscan.io/address/0x02cb202963a4d807f1ee583ab8ed2f3cd02f2996#code) sweeps the from address's ERC-20 tokens with safeTransferFrom; the owner can call the token's transfer directly.

## Reviewer notes

### Mechanism

executeOperation carries onlyOwner, so only the contract owner sends it. It requires nonce == fullfilledRescues[from] + 1, builds the EIP-712 struct hash over from, tokens, to and nonce, and reverts unless ECDSA.recover(digest, signature) == from. ECDSA.recover calls ecrecover. It then sets fullfilledRescues[from] = nonce and, for each ERC-20 token, transfers the from address's whole balance to `to` with safeTransferFrom. Only the owner can send executeOperation, which moves the tokens to the address the holder signed and pays the owner nothing, so the signer's wallet has no turn to vouch: `unfixed: no-vouch`.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path: ECDSA.recover calls ecrecover directly; no contract-signature branch.
- Ruled out: A direct call on this contract: executeOperation is onlyOwner; the direct path is the token's own transfer, which stays open to the token owner.
- Ruled out: Tokens stay in the from address's wallet until the call and move by safeTransferFrom only when it passes.
- Ruled out: State at the block: the next nonce fullfilledRescues[from] + 1 is accepted.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5007: re-judged by the owner's sender ruling of 2026-12-23: the owner sends the call and is paid nothing, so it stays no-vouch.
