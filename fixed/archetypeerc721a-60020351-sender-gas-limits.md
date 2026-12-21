---
id: archetypeerc721a-60020351-sender-gas-limits
format: 2
title: 'bitfaerie network: affiliate mints with tight gas limits break under EIP-8151'
status: candidate
severity: LOW
justification: 'A sender''s gas limit: the recovery gets all but 1/64 of the remaining gas, so a new estimate after
  activation fixes it.'
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x600203514801198bb5cb1cd0d79437edc67851c3'
  name: ArchetypeErc721a
  code: verified
  code_url: https://etherscan.io/address/0xa4e86e9d918fb8bd642c1a1ea688b7aa557082b1#code
  proxy_of: '0xa4e86e9d918fb8bd642c1a1ea688b7aa557082b1'
  copies: 1
  upgradeable: 'no'
  admin: '0xed6dc878b3d083c1213a4dbb5c570f4b1ba98f13'
value:
  usd: 47
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Have senders of affiliate mint, mintTo and batchMintTo calls, and any mint page setting their gas, re-estimate
  after EIP-8151 activates.
evidence_level: executed
checks:
- id: clone
  bytecode: '0x600203514801198bb5cb1cd0d79437edc67851c3'
  has: 363d3d373d3d3d363d73a4e86e9d918fb8bd642c1a1ea688b7aa557082b15af43d82803e903d91602b57fd5bf3
  says: this address is an EIP-1167 clone of 0xa4e86e9d...82b1 with no upgrade mechanism
  for:
  - upgradeable
  - what
- id: name
  call: '0x600203514801198bb5cb1cd0d79437edc67851c3'
  fn: name()(string)
  is: bitfaerie network
  says: this clone's name() is bitfaerie network
  for:
  - what
- id: lib-link
  bytecode: '0xa4e86e9d918fb8bd642c1a1ea688b7aa557082b1'
  has: 3a769efc5d009eefc00817c5d101a51d6888b42d
  says: the implementation is linked to the library 0x3a769efc...b42d
  for:
  - what
- id: affiliate
  source: '0xa4e86e9d918fb8bd642c1a1ea688b7aa557082b1'
  file: contracts/ERC721a/ArchetypeLogicErc721a.sol
  line: 220
  has: if (args.affiliate != address(0)) {
  says: the signature is checked only when an affiliate is named
  for:
  - action
  - what
- id: validate
  source: '0xa4e86e9d918fb8bd642c1a1ea688b7aa557082b1'
  file: contracts/ERC721a/ArchetypeLogicErc721a.sol
  line: 226
  has: validateAffiliate(args.affiliate, signature, config.affiliateSigner);
  says: a mint naming an affiliate checks the affiliate signer's signature
  for:
  - action
  - evidence-1
  - what
- id: src-recover
  source: '0xa4e86e9d918fb8bd642c1a1ea688b7aa557082b1'
  file: contracts/ERC721a/ArchetypeLogicErc721a.sol
  line: 544
  has: address signer = ECDSA.recover(signedMessagehash, signature);
  says: the signer is recovered with ECDSA.recover
  for:
  - evidence-1
  - what
- id: lib-gas
  bytecode: '0x3a769efc5d009eefc00817c5d101a51d6888b42d'
  has: 6020600160806000855afa5191503d611e8957638baa579f
  says: the library's recovery is a STATICCALL to address 1 given GAS
  for:
  - evidence-1
  - justification
  - what
- id: tx-0fbc
  tx: '0x0fbc80f479af7343431ba41cecce0ddb8b363fc9b68f2e00ae84e7171628d60c'
  to: '0x600203514801198bb5cb1cd0d79437edc67851c3'
  ok: true
  says: the tight affiliate mint was sent straight here and succeeded
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sender-code
  code: '0x470c34b47271c18ff99526ff54b5769d15e01020'
  is: empty
  says: its sender has no code
  for:
  - what
- id: replay-today
  replay: '0x0fbc80f479af7343431ba41cecce0ddb8b363fc9b68f2e00ae84e7171628d60c'
  run: today
  ok: true
  says: the mint replays as sent under today's rules
  for:
  - evidence-2
  - what
- id: replay-8151
  replay: '0x0fbc80f479af7343431ba41cecce0ddb8b363fc9b68f2e00ae84e7171628d60c'
  run: eip8151
  ok: false
  says: the same mint reverts under EIP-8151 alone
  for:
  - evidence-2
  - what
- id: m-owner-bal
  call: '0x600203514801198bb5cb1cd0d79437edc67851c3'
  fn: ownerBalance()(uint128)
  is: 26130000000000000
  says: the owner's withdrawable ETH balance is 0.02613 ETH
  for:
  - whose
- id: m-eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x600203514801198bb5cb1cd0d79437edc67851c3'
  is: 26130000000000000
  says: 'the clone holds exactly that: all its ETH is the owner''s balance'
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-60020351, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the card shows ''whose funds not established'', yet ownerBalance() (26,130,000,000,000,000
    wei) equals the clone''s whole ETH balance at block 26,438,999 and no priced token is held; set value.whose
    to operator and back it with a call check ownerBalance()(uint128) is 26130000000000000 plus Multicall3 getEthBalance(0x6002...51c3)
    is 26130000000000000 (for: whose). (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Row added in this review: Archetype clone bitfaerie network: affiliate mints recover the fixed affiliate
    signer (cold, +3,100) with no fixed gas; mint 0x0fbc80f4 (2026-11-16, sender without code, 0.003 ETH) had a
    limit 291 above the least that passes (author''s and refuter''s bisects) and reverts in the EIP-8151 replay.
    Sale open. 0.02613 ETH is the owner''s balance (operator). LOW PQ-18, liveness, candidate (no more-gas run).
    Refuter objected only to whose; the reader set it with the refuter''s checks and resubmitted ACCEPTED.'
related: []
---

## What happens

bitfaerie network checks the affiliate signer's signature on mints that name an affiliate, with no fixed gas amount given to ecrecover. A real one sent here on 2026-11-16 had a limit 291 above the least that passes, below the 3,100 the dearer recovery adds, and reverts under EIP-8151.

## Evidence

- [validateAffiliate](https://etherscan.io/address/0xa4e86e9d918fb8bd642c1a1ea688b7aa557082b1#code) recovers the affiliate signer with ECDSA.recover, which gives the precompile all but 1/64 of the remaining gas.
- [A real affiliate mint](https://etherscan.io/tx/0x0fbc80f479af7343431ba41cecce0ddb8b363fc9b68f2e00ae84e7171628d60c) sent here succeeds as sent and reverts when replayed under EIP-8151.

## Reviewer notes

### Mechanism

0x600203514801198bb5cb1cd0d79437edc67851c3 (bitfaerie network) is an EIP-1167 clone of ArchetypeErc721a 0xa4e86e9d918fb8bd642c1a1ea688b7aa557082b1, linked to the library 0x3a769efc5d009eefc00817c5d101a51d6888b42d, which runs by DELEGATECALL in the clone's context. mint, mintTo and batchMintTo call validateMint; when an affiliate is named (ArchetypeLogicErc721a.sol line 220) it calls validateAffiliate (line 226), which recovers the signer with solady ECDSA.recover (line 544): a STATICCALL to address 1 given GAS, reverting InvalidSignature on an empty answer. Mint 0x0fbc80f4 (block 26,426,621, 2026-11-16, selector 0x4a21a2df, public invite key 0, value 0.003 ETH) from 0x470c34b47271c18ff99526ff54b5769d15e01020 (no code; nonce 17 after the block) names affiliate 0x43e47385f6b3f8bdbe02c210bf5c74b6c34ff441 and logs a Referral event here; limit 127,352, gasUsed 125,191. Not re-runnable here: eth_call at block 26,426,620 from that sender with the same calldata and value passes with a limit of 127,061 and reverts with 127,060, so the limit sent was 291 above the least that passes; the recovered signer is not touched elsewhere in the call, so the dearer recovery adds the cold 3,100. The replay's eip8151 run reverts; it has no eip8151_more_gas run, so that more gas fixes it rests on the code forwarding all but 1/64 of the gas. At the block the public mint (key 0, 0.005 ETH, no end) is open with 321 of 888 minted.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: solady ECDSA.recover passes gas() to the precompile.
- Ruled out: a bundled step that checks the same signer: the mint calls only this clone's code and its linked library; its receipt logs only this address's Transfer and Referral events.
- Ruled out: a failure from code at the signer: the replay's eip8151_signer_delegated run reverts with the same gas used as the eip8151 run, so the gas limit, not the delegation, decides it.
- Ruled out: a conflict with filed cards: archetypeerc721a-9743fa6f-sender-gas-limits names this transaction as sent to this clone and leaves it to this row.
- Ruled out: the fixed affiliate signer's migration notice (as archetypeerc721a-9743fa6f-fixed-signer on girlonline): a separate issue, not folded here.

### Questions

- Replay 0x0fbc80f479af7343431ba41cecce0ddb8b363fc9b68f2e00ae84e7171628d60c with run eip8151_more_gas: the dossier has none, so that more gas fixes it and how much more this transaction uses are not measured.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
