---
id: erc1155normal-50259932-sender-gas-limits
format: 2
title: Mushroom Village phase setup sent with tight gas limits fails under EIP-8151
status: candidate
severity: LOW
justification: The owner's wallet sets the gas limit; a real call with 2,857 gas to spare reverts under EIP-8151.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x502599329c17d23e4b357d3d95ff586b445d23c4'
  project: adot
  name: ERC1155Normal
  code: verified
  code_url: https://etherscan.io/address/0x1acf1538e886768aae9b9c246256275ee4b6f298#code
  proxy_of: '0x1acf1538e886768aae9b9c246256275ee4b6f298'
  copies: 1
  upgradeable: 'yes'
  admin: '0xce68a565c0f46c99ba5596cf369ddea741b677a5'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have the owner's wallet estimate setPhaseCondition gas under EIP-8151 rules, not send a limit estimated
  before activation.
evidence_level: executed
checks:
- id: tx
  tx: '0x0ef442233f09cfe1a1fcd25c715b50dbf25603f91bf3d3a38b146903a266bc06'
  to: '0x502599329c17d23e4b357d3d95ff586b445d23c4'
  ok: true
  says: the owner's setPhaseCondition, limit 245,960, gas used 239,817, succeeded
  for:
  - action
  - evidence-1
  - justification
  - what
- id: r-today
  replay: '0x0ef442233f09cfe1a1fcd25c715b50dbf25603f91bf3d3a38b146903a266bc06'
  run: today
  ok: true
  says: the call succeeds replayed as sent, 239,817 gas
  for:
  - evidence-1
  - justification
  - what
- id: r-8151
  replay: '0x0ef442233f09cfe1a1fcd25c715b50dbf25603f91bf3d3a38b146903a266bc06'
  run: eip8151
  ok: false
  says: under EIP-8151 the same call reverts at its limit of 245,960
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0x502599329c17d23e4b357d3d95ff586b445d23c4'
  fn: owner()(address)
  is: '0x9165196bbcbbc8ded883cabbb95eafd7fe75fdc6'
  says: the sender of the call owns the collection
  for:
  - action
  - evidence-1
  - justification
- id: owner-code
  code: '0x9165196bbcbbc8ded883cabbb95eafd7fe75fdc6'
  is: empty
  says: 'the owner has no code: its wallet sets its own gas limit'
  for:
  - action
  - justification
- id: impl
  storage: '0x502599329c17d23e4b357d3d95ff586b445d23c4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000001acf1538e886768aae9b9c246256275ee4b6f298'
  says: the proxy runs ERC1155Normal 0x1acf1538
  for:
  - evidence-2
- id: spc
  source: '0x1acf1538e886768aae9b9c246256275ee4b6f298'
  file: contracts/collection/implementations/ERC1155Normal.sol
  line: 345
  has: function setPhaseCondition(uint256 _tokenId, bytes memory _configs, bytes memory _signature) external onlyOwner
    {
  says: setPhaseCondition is owner-only and takes a signature
  for:
  - action
  - evidence-2
  - what
- id: modify-sig
  source: '0x1acf1538e886768aae9b9c246256275ee4b6f298'
  file: contracts/collection/implementations/ERC1155Normal.sol
  lines:
  - 386
  - 388
  has: _signatureVerification(hashedMessage, _signature);
  says: the phase config must carry a valid signature
  for:
  - evidence-2
  - what
- id: sigver
  source: '0x1acf1538e886768aae9b9c246256275ee4b6f298'
  file: contracts/collection/implementations/ERC1155Normal.sol
  lines:
  - 409
  - 411
  has: require(signer == IAdotRegistry(registry).getVerifier(), "Invalid signature");
  says: the recovered signer must be the registry's verifier
  for:
  - evidence-2
  - what
- id: ecrecover
  source: '0x1acf1538e886768aae9b9c246256275ee4b6f298'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is Solidity's ecrecover with no fixed gas amount
  for:
  - justification
  - what
- id: registry
  call: '0x502599329c17d23e4b357d3d95ff586b445d23c4'
  fn: registry()(address)
  is: '0xc1271154d0939bc18fa783186f7b6604c630a610'
  says: the collection's registry is 0xc1271154
  for:
  - admin
  - what
- id: verifier
  call: '0xc1271154d0939bc18fa783186f7b6604c630a610'
  fn: getVerifier()(address)
  is: '0xca0960220b6d433a56d6bd0fef9447f6a92321aa'
  says: the registry's verifier is 0xca096022
  for:
  - what
- id: verifier-code
  code: '0xca0960220b6d433a56d6bd0fef9447f6a92321aa'
  is: empty
  says: the verifier key has no code
  for:
  - what
- id: auth-upgrade
  source: '0x1acf1538e886768aae9b9c246256275ee4b6f298'
  file: contracts/collection/implementations/ERC1155Normal.sol
  lines:
  - 120
  - 122
  has: require(msg.sender == IAdotRegistry(registry).getMultisig(), "Unauthorized");
  says: only the registry's multisig may upgrade the proxy
  for:
  - admin
- id: multisig
  call: '0xc1271154d0939bc18fa783186f7b6604c630a610'
  fn: getMultisig()(address)
  is: '0xce68a565c0f46c99ba5596cf369ddea741b677a5'
  says: the registry's multisig is 0xce68a565
  for:
  - admin
- id: last-tx
  tx: '0x6b2cf9523162948b26fb6c4b680771b7ec94e94cac4025d5a0b4346785717696'
  to: '0x502599329c17d23e4b357d3d95ff586b445d23c4'
  ok: true
  says: the last setPhaseCondition found, at block 26,418,513 (2026-11-15), limit 245,947, succeeded
  for:
  - evidence-3
- id: nonce-at
  nonce: '0x9165196bbcbbc8ded883cabbb95eafd7fe75fdc6'
  is: 36
  says: 'the owner''s nonce is still 36 at the block: it sent nothing after the last setPhaseCondition found, up
    to the block'
  for:
  - evidence-3
- id: spc-logs-1
  logs: '0x502599329c17d23e4b357d3d95ff586b445d23c4'
  topic: '0xe1c54903bbdcc5339060a1570bd57f9ef742d30ae9e415cfaee915f4829c38f5'
  from: 26414150
  to: 26416149
  count: 13
  says: 13 PhaseConditionCreated logs in blocks 26,414,150 to 26,416,149
  for:
  - evidence-3
- id: spc-logs-2
  logs: '0x502599329c17d23e4b357d3d95ff586b445d23c4'
  topic: '0xe1c54903bbdcc5339060a1570bd57f9ef742d30ae9e415cfaee915f4829c38f5'
  from: 26416150
  to: 26418149
  count: 0
  says: none in blocks 26,416,150 to 26,418,149
  for:
  - evidence-3
- id: spc-logs-3
  logs: '0x502599329c17d23e4b357d3d95ff586b445d23c4'
  topic: '0xe1c54903bbdcc5339060a1570bd57f9ef742d30ae9e415cfaee915f4829c38f5'
  from: 26418150
  to: 26420149
  count: 7
  says: 7 more in blocks 26,418,150 to 26,420,149
  for:
  - evidence-3
- id: nonce-deploy
  nonce: '0x9165196bbcbbc8ded883cabbb95eafd7fe75fdc6'
  at: 26405431
  is: 16
  says: the owner's nonce is 16 after it deployed the collection
  for:
  - evidence-3
- id: nonce-first
  nonce: '0x9165196bbcbbc8ded883cabbb95eafd7fe75fdc6'
  at: 26414149
  is: 16
  says: the owner sent nothing more before block 26,414,150
  for:
  - evidence-3
- id: nonce-before
  nonce: '0x9165196bbcbbc8ded883cabbb95eafd7fe75fdc6'
  at: 26414194
  is: 20
  says: the owner's nonce before the tight call is 20
  for:
  - evidence-1
- id: nonce-last
  nonce: '0x9165196bbcbbc8ded883cabbb95eafd7fe75fdc6'
  at: 26418513
  is: 36
  says: after the last setPhaseCondition found, the owner's nonce is 36
  for:
  - evidence-3
- id: team
  source: '0x1acf1538e886768aae9b9c246256275ee4b6f298'
  file: implementations/ERC1155Normal.sol
  line: 107
  has: '__EIP712_init("Adot", "1");'
  says: the contract signs under the EIP-712 domain name Adot
  for:
  - notes
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-50259932, the row's refuter
  date: 2026-12-04
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: ''instead of reusing today''s limit'' is false for this owner: its 20 setPhaseCondition
    limits vary (245,935 to 245,972) and each equals that call''s gas used + 6,142 or 6,143, so the wallet estimates
    every call. Fix: ''Have the owner''s wallet, which sets the gas limit of setPhaseCondition, estimate it under
    EIP-8151 rules and not send a call whose limit was estimated before activation.'' (the card was edited after
    this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-04
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Row added in this review (ERC1155Normal Mushroom Village; the failing transaction''s contract): the
    owner''s setPhaseCondition recovers the registry verifier (cold, +3,100) with no fixed gas; 20 calls had limits
    about 2,857 above the least that passes (author''s and refuter''s bisects); the replay fails under EIP-8151;
    admin is the registry key 0xce68a565. LOW PQ-18, liveness, candidate (no more-gas run). Refuter''s action wording
    fix applied by the reader; resubmitted ACCEPTED.'
- who: "parithosh:01a257b2-5f1e, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-read passes; the card's claims are backed, and the new team check reads the verified source line that names the team."
  claims: "78799c9db88cb96e00617992108c06917438e04ef4462e052e2248a231bc0970"
- who: "casparschwa:T-01a25d1e-2567-76fe-9250-6f5f49b6f7cb, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: adot: ERC1155Normal.sol:107 reads \"__EIP712_init(\"Adot\", \"1\");\"; 23 checks and the header facts hold on the node, 2 replays or refs not re-run here"
  claims: "ec32249b99e8e067367511082512338eacaf83b82e7960f49b3a1afa9e4924c3"
related: []
---

## What happens

The owner sets this collection's sale phases with setPhaseCondition, which needs the platform verifier's ECDSA signature; the code fixes no gas amount for the recovery. A real call sent with a limit 2,857 above the least that passes reverts under EIP-8151.

## Evidence

- [A real setPhaseCondition](https://etherscan.io/tx/0x0ef442233f09cfe1a1fcd25c715b50dbf25603f91bf3d3a38b146903a266bc06) by the owner succeeds replayed today and reverts replayed under EIP-8151 at its limit of 245,960.
- [setPhaseCondition](https://etherscan.io/address/0x1acf1538e886768aae9b9c246256275ee4b6f298#code) is owner-only and requires the recovered signer to be the registry's verifier.
- The owner sent 20 such calls here from 2026-11-14; the last found is [0x6b2cf952](https://etherscan.io/tx/0x6b2cf9523162948b26fb6c4b680771b7ec94e94cac4025d5a0b4346785717696) on 2026-11-15.

## Reviewer notes

### Mechanism

setPhaseCondition (ERC1155Normal line 345, onlyOwner) calls _modifyPhaseCondition, whose _signatureVerification (lines 409-413) recovers an eth_sign hash with ECDSAUpgradeable (Solidity ecrecover, no fixed gas amount) and requires the registry's verifier 0xca096022. Tx 0x0ef44223 (block 26,414,195) from the owner had a limit of 245,960 and used 239,817; an eth_call bisect at block 26,414,194 from that sender, same calldata, value 0, passes at 243,103 at least: 2,857 above the least that passes, below the 3,100 more a cold recovery costs. The replay passes today and reverts under EIP-8151 (242,630 gas used). The 20 calls found here had limits 245,935 to 245,972; bisects of the first (0x4dc67db5), 0x2f97e0e5 and the last (0x6b2cf952) give 2,857, 2,857 and 2,856. Owner nonces: 16 from deployment to block 26,414,149, 36 from block 26,418,513 to the block, so its 20 transactions between are these calls.

### Checks

- Team: line 107 of ERC1155Normal.sol in the verified source reads "__EIP712_init("Adot", "1");".
- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: ECDSAUpgradeable's ecrecover gives the precompile all but 1/64 of the gas left.
- Ruled out: the verifier key: 0xca096022 has no code and nonce 0; the signer-delegated run fails at the same gas as the eip8151 run.
- Ruled out: other signed functions (lazyMint, updateLazyMint, updatePhaseCondition, whitelist claims): no LazyMintERC1155, PhaseConditionUpdated or TransferSingle log here from deployment (block 26,405,431) to block 26,538,999.
- Ruled out: whose: the proxy holds nothing priced and no token was minted.
- Ruled out: the owner as upgrade admin: _authorizeUpgrade requires the registry's multisig 0xce68a565.
- Ruled out: the copy 0x3249dfc80841c136ce5dc9c1b0d511f628b72b27 (removed in this review): this tight transaction was sent here.
- Ruled out: collections the owner deployed after the block (0xdd37b5841a576ae0cbf5f7480d57810f09a748b7, 0x293bb2e70c706d00b54a5e236f9327874dd465b3, blocks 26,448,014 and 26,448,040) did not exist at the study's block.

### Questions

- Replay 0x0ef442233f09cfe1a1fcd25c715b50dbf25603f91bf3d3a38b146903a266bc06 with run eip8151_more_gas: the dossier has only today, eip8151, eip8151_signer_code and eip8151_signer_delegated, so that a higher limit fixes it rests on the code giving the recovery no fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-04: reviewed again and rewritten from checks that were re-run.
