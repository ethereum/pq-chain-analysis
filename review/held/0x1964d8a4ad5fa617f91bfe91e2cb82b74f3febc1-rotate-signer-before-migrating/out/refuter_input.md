# The author proposes: not-affected

submitResult accepts a resolver signature and then calls applyResult on the immutable ladder. At the block the ladder is 0xbdfb9d28270207c017631cd6d937d58af718f1b4, an ERC-20 token (uPEGDuel, DUEL) with no applyResult function and no fallback: the call reverts, so every submitResult reverts whatever the signature. The ladder is an immutable set at deployment and no function changes it, so nothing can open the signed path again. setResolver (owner 0xfd2f…183e, an EOA) changes only the signer, not the ladder. The resolver at the block is that same token contract (real code).

# The author's checks, as run

- [ok] ladder-immutable: the ladder is an immutable, fixed at deployment
    {"source": "0x1964d8a4ad5fa617f91bfe91e2cb82b74f3febc1", "file": "DuelArena.sol", "line": 41, "has": "SeasonLadder public immutable ladder;"}
    found: DuelArena.sol lines 41-41: SeasonLadder public immutable ladder;
- [ok] recover-then-ladder: after the resolver signature matches, submitResult calls applyResult on the ladder
    {"source": "0x1964d8a4ad5fa617f91bfe91e2cb82b74f3febc1", "file": "DuelArena.sol", "lines": [92, 95], "has": "ladder.applyResult(d.seasonId, d.winner, d.loser, d.ratingDelta);"}
    found: DuelArena.sol lines 92-95: if (ECDSA.recover(_hashTypedDataV4(structHash), signature) != resolver) revert BadResolver(); usedNonce[d.nonce] = true;
- [ok] setresolver: the owner can replace only the resolver; no function sets the ladder
    {"source": "0x1964d8a4ad5fa617f91bfe91e2cb82b74f3febc1", "file": "DuelArena.sol", "lines": [68, 71], "has": "function setResolver(address resolver_) external onlyOwner {"}
    found: DuelArena.sol lines 68-71: function setResolver(address resolver_) external onlyOwner { resolver = resolver_; emit ResolverUpdated(resolver_); }
- [ok] ladder-at: the ladder is the token contract 0xbdfb…f1b4
    {"call": "0x1964d8a4ad5fa617f91bfe91e2cb82b74f3febc1", "fn": "ladder()(address)", "args": [], "is": "0xbdFb9D28270207c017631cD6d937D58aF718f1b4"}
    found: 0xbdfb9d28270207c017631cd6d937d58af718f1b4
- [ok] resolver-at: the resolver is set to the same token contract
    {"call": "0x1964d8a4ad5fa617f91bfe91e2cb82b74f3febc1", "fn": "resolver()(address)", "args": [], "is": "0xbdFb9D28270207c017631cD6d937D58aF718f1b4"}
    found: 0xbdfb9d28270207c017631cd6d937d58af718f1b4
- [ok] ladder-code: the ladder and resolver address holds real code (1,365 bytes)
    {"code": "0xbdfb9d28270207c017631cd6d937d58af718f1b4", "is": "contract", "bytes": 1365}
    found: contract, 1,365 bytes
- [ok] ladder-token-name: the ladder address is an ERC-20 token named DUEL
    {"call": "0xbdfb9d28270207c017631cd6d937d58af718f1b4", "fn": "symbol()(string)", "args": [], "is": "DUEL"}
    found: DUEL
- [ok] ladder-call: the token's name is uPEGDuel
    {"call": "0xbdfb9d28270207c017631cd6d937d58af718f1b4", "fn": "name()(string)", "args": [], "is": "uPEGDuel"}
    found: uPEGDuel
- [ok] no-applyresult: the token's code has no applyResult function
    {"selector": "0xbdfb9d28270207c017631cd6d937d58af718f1b4", "fn": "applyResult(uint256,address,address,uint256)", "absent": true}
    found: 0x0823ef6b absent
- [ok] applyresult-reverts: applyResult sent by DuelArena to the ladder reverts, so every submitResult reverts
    {"call": "0xbdfb9d28270207c017631cd6d937d58af718f1b4", "fn": "applyResult(uint256,address,address,uint256)()", "args": [1, "0x0000000000000000000000000000000000000001", "0x0000000000000000000000000000000000000002", 1], "from": "0x1964d8a4ad5fa617f91bfe91e2cb82b74f3febc1", "reverts": true}
    found: reverted (eth_call: {'data': '0x', 'code': 3, 'message': 'execution reverted'})
- [ok] owner-eoa: the owner is an account without code
    {"code": "0xfd2ff170ebbb47e266382de3b6e2ac02bb6a183e", "is": "empty"}
    found: empty, 0 bytes
