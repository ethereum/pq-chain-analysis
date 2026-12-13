---
id: contract-29b763df-sender-gas-limits
format: 2
title: Optimum TurboCards signature mints need a higher gas limit under EIP-8151
status: candidate
severity: LOW
justification: A signature mint sent with a tight gas limit can fail under EIP-8151; a higher limit covers it, so
  LOW.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x29b763df6548920151a60116e502591c33f0241e'
  name: "TokenERC721"
  code: verified
  code_url: https://etherscan.io/address/0x29b763df6548920151a60116e502591c33f0241e#code
  copies: 1
  admin: '0x99f87af396cfb887e1e7b67a0a584922ccc9e2a5'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Re-estimate the gas limit of signature mints under EIP-8151 rules before sending them.
evidence_level: source
checks:
- id: clone
  bytecode: '0x29b763df6548920151a60116e502591c33f0241e'
  has: 3d3d3d3d363d3d37363d73c38c7729029c6989a6780ec0b7c61d0a770df3485af43d3d93803e602a57fd5bf3
  says: the address is a clone that delegate-calls 0xc38c7729 with all remaining gas (GAS DELEGATECALL)
  for:
  - action
  - justification
  - what
- id: mint-src
  source: '0xc38c7729029c6989a6780ec0b7c61d0a770df348'
  file: contracts/prebuilts/token/TokenERC721.sol
  lines:
  - 215
  - 222
  has: address signer = verifyRequest(_req, _signature);
  says: mintWithSignature verifies the signed request, then mints to the request's recipient
  for:
  - action
  - evidence-1
  - what
- id: verify-src
  source: '0xc38c7729029c6989a6780ec0b7c61d0a770df348'
  file: contracts/prebuilts/token/TokenERC721.sol
  lines:
  - 186
  - 188
  has: return (!minted[_req.uid] && hasRole(MINTER_ROLE, signer), signer);
  says: a request passes only when the recovered signer holds MINTER_ROLE
  for:
  - evidence-1
  - what
- id: recover-src
  source: '0xc38c7729029c6989a6780ec0b7c61d0a770df348'
  file: contracts/prebuilts/token/TokenERC721.sol
  lines:
  - 335
  - 337
  has: return _hashTypedDataV4(keccak256(_encodeRequest(_req))).recover(_signature);
  says: the request's signer is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: ecrecover-src
  source: '0xc38c7729029c6989a6780ec0b7c61d0a770df348'
  file: lib/openzeppelin-contracts-upgradeable/contracts/utils/cryptography/ECDSAUpgradeable.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover builtin, which forwards all available gas to the precompile
  for:
  - action
  - justification
  - what
- id: minter-2
  call: '0x29b763df6548920151a60116e502591c33f0241e'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: 2
  says: MINTER_ROLE has two members at the block
  for:
  - what
- id: tx-1
  tx: '0xda6d7994e87776342e49cff5e126be449fc1275a32d22cc05c42c810ca7a851d'
  to: '0x29b763df6548920151a60116e502591c33f0241e'
  ok: true
  says: a signed mint sent to this address succeeded
  for:
  - evidence-2
- id: tx-2
  tx: '0x78fec8ade8466b84125d93aea401338d56e60f0799806240e1ce8b59d5b73b71'
  to: '0x29b763df6548920151a60116e502591c33f0241e'
  ok: true
  says: the latest signed mint, sent to this address, succeeded
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-29b763df, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the token goes to the recipient named in the signed request (_req.to), not to whoever
    sends it; say ''mints a token to the recipient named in a request signed by a minter-role holder''; evidence:
    no replay shows a real mint failing under EIP-8151 as sent (PQ-18''s detection); the cited transaction only
    shows a mint succeeding today (the card was edited after this answer)'
- who: reader-61, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Optimum TurboCards, a thirdweb TokenERC721 clone (195 minted): signed mints recover the minter-role
    signer with ecrecover given all gas, so EIP-8151''s dearer recovery fails a mint only at a tight sender gas
    limit. LOW PQ-18, candidate. The refuter objected that what-1 named the wrong recipient and that no replay in
    this row''s dossier shows a mint failing; the reader corrected what-1 to the recipient named in the signed request,
    and since the study''s failing replays of 0xda6d7994 and 0x78fec8ad sit under sibling row 0xb587566b''s dossier,
    added that as an open question rather than a check. The minter keys'' migration notice is a separate added row.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Clone delegates to TokenERC721 with all gas; mintWithSignature recovers via ecrecover (lines 215-234, 335-337); node: name, 2 EOA minters, mints 0x2c4510f8 with ~10k gas margin"
  claims: "16b1ffa64c9d6316685dd3492b070940f6ec5620271af8a708a7db694101e3a9"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the clone forwards all gas to the verified implementation whose signed-mint recovery is read in source; both minters are code-less and both cited mints succeeded"
  claims: "36563d36231f2af4438b059dfd176fb4e9724e2b45801e12e4ae2d817b41408a"
related: []
---

## What happens

This NFT collection mints a token to the recipient named in a request signed by a minter-role holder, recovered with ECDSA. EIP-8151 makes each recovery cost more gas. The recovery gets all the gas the call has, so a higher gas limit covers the extra cost.

## Evidence

- [mintWithSignature](https://etherscan.io/address/0xc38c7729029c6989a6780ec0b7c61d0a770df348#code) recovers the request's signer with ECDSA and requires it to hold MINTER_ROLE.
- [A signed mint](https://etherscan.io/tx/0xda6d7994e87776342e49cff5e126be449fc1275a32d22cc05c42c810ca7a851d) to this collection succeeds today.

## Reviewer notes

### Mechanism

The address is a 44-byte minimal-proxy clone whose code fixes the implementation 0xc38c7729 (thirdweb TokenERC721) and delegate-calls it with all remaining gas (GAS DELEGATECALL); it is initialized as Optimum TurboCards, 195 tokens minted. mintWithSignature (lines 215-234) calls verifyRequest (358-371), which calls verify (186-189): recoverAddress (335-337) recovers the EIP-712 signer through OpenZeppelin ECDSA, whose tryRecover calls the ecrecover builtin (ECDSAUpgradeable line 139), a STATICCALL that forwards all gas; the signer must hold MINTER_ROLE. MINTER_ROLE has two members, the owner 0x99f87af3 and 0xa845193f, both without code. No gas amount is fixed in the code, so EIP-8151's dearer recovery only fails a mint whose sender left too little gas. The two latest signed mints (0xda6d7994, limit 312,830, used 302,843; 0x78fec8ad, limit 312,843, used 302,855) left about 10,000 gas. A revert in the implementation with about 1/64 of the gas kept by the clone would match the study's replays, which end in Revert at 308,424 and 308,437 gas used; this is not confirmed by a run with more gas.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the clone forwards GAS to its delegatecall and the recovery is the ecrecover builtin, which forwards all gas.
- Ruled out: an ERC-1271 path for a minter with real code: verify only recovers with ECDSA (lines 186-189, 335-337). A minter that moves its account to real code stops signed mints: that is a separate migration notice on this contract, not folded in here.
- Ruled out: this card belonging to another copy: both mints that the study replayed call this address (0xda6d7994 and 0x78fec8ad), not 0xb587566b, which has its own card.

### Questions

- Do the signed mints 0xda6d7994e87776342e49cff5e126be449fc1275a32d22cc05c42c810ca7a851d and 0x78fec8ade8466b84125d93aea401338d56e60f0799806240e1ce8b59d5b73b71 fail under EIP-8151 on their senders' gas limits and pass with more gas? The study's replays of both (today ok; eip8151 Revert at 308,424 and 308,437 gas used) sit under row sender-gas-limits|0xb587566b6c52f3eac667cfbad92b3f637fe3b083, not in this row's dossier, and have no eip8151_more_gas run. Please add them to this row's dossier with an eip8151_more_gas run, so the card can cite them and state how much more gas a mint uses.
- Who sets the gas limit of these mints (the buyers' wallets from an estimate, or the team's mint page)? The action is addressed to whoever sends them.
- The study's replays of 0xda6d7994 and 0x78fec8ad, which fail under EIP-8151 at their senders' gas limits, are recorded under sibling row 0xb587566b's dossier, not this row's; a replay check here, and a more-gas run, would confirm the card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
