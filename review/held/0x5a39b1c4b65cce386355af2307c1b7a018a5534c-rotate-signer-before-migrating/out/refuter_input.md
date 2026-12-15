# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Libes entrants lose signed cancels if the owner key moves to real code

Contract: LibesEntryV2 0x5a39b1c4b65cce386355af2307c1b7a018a5534c
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x188247d40ca842b213731cdec9dad7f39e4d60e9#code)

Why this severity: Breaks only if the owner account takes real code; the owner can hand ownership to another key first.

What happens: An entrant cancels a tournament entry with an approval signed by the owner key, checked with ECDSA. If the owner account takes real code, those approvals fail; the owner or an operator can still unlock tokens directly. All six entries are in ended tournaments.

What the team can do: Transfer ownership to a key that stays an ordinary account before the owner account moves to real code.

Evidence:
- The [verified source](https://etherscan.io/address/0x188247d40ca842b213731cdec9dad7f39e4d60e9#code) recovers the cancel approval with ECDSA and requires it to come from the owner.
- The [owner](https://etherscan.io/address/0xf7a89bedad38780ad784bd1e0dbdf520382992f9) is an ordinary account today and can pass ownership on with transferOwnership.

# Sentences of What happens

- what-1: An entrant cancels a tournament entry with an approval signed by the owner key, checked with ECDSA.  (checks: recover, cancel)
- what-2: If the owner account takes real code, those approvals fail; the owner or an operator can still unlock tokens directly.  (checks: recover, admincancel)
- what-3: All six entries are in ended tournaments.  (checks: count, e1, e2, e3, e4, e5, e6, t1, t2, t23, finished)

# Other parts and their checks

- evidence-1: checks recover, cancel
- evidence-2: checks owner, ownerkey, ownernonce, transfer
- justification: checks recover, transfer, ownerkey
- action: checks transfer, owner
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] recover: the cancel approval is recovered with ECDSA and must come from the owner
    {"source": "0x188247d40ca842b213731cdec9dad7f39e4d60e9", "file": "contracts/LibesEntryV2.sol", "line": 73, "has": "require(messageHash.recover(signature) == owner(), 'INVALID SIGNATURE');"}
    found: contracts/LibesEntryV2.sol lines 73-73: require(messageHash.recover(signature) == owner(), 'INVALID SIGNATURE');
- [ok] cancel: cancel runs the owner signature check
    {"source": "0x188247d40ca842b213731cdec9dad7f39e4d60e9", "file": "contracts/LibesEntryV2.sol", "line": 171, "has": "verifySignature(nonce, _entryId, signature)"}
    found: contracts/LibesEntryV2.sol lines 171-171: ) external verifySignature(nonce, _entryId, signature) {
- [ok] finished: cancel works only while the entry's tournament has not ended
    {"source": "0x188247d40ca842b213731cdec9dad7f39e4d60e9", "file": "contracts/LibesEntryV2.sol", "line": 176, "has": "require(tournaments[entryer[_entryId]._TournamentId].status != true, 'THE TOURNAMENT IS FINISHED YET');"}
    found: contracts/LibesEntryV2.sol lines 176-176: require(tournaments[entryer[_entryId]._TournamentId].status != true, 'THE TOURNAMENT IS FINISHED YET');
- [ok] admincancel: adminCancel unlocks tokens for the owner or an operator without a signature
    {"source": "0x188247d40ca842b213731cdec9dad7f39e4d60e9", "file": "contracts/LibesEntryV2.sol", "lines": [188, 193], "has": ") external operatorOrOwner {"}
    found: contracts/LibesEntryV2.sol lines 188-193: function adminCancel( uint256[] memory _listToken ) external operatorOrOwner { // Unlock nft for user NFTEntry(nftEntryA
- [ok] transfer: the owner can hand ownership to another address
    {"source": "0x188247d40ca842b213731cdec9dad7f39e4d60e9", "file": "contracts/interfaces/OwnerUpgradeable.sol", "line": 74, "has": "function transferOwnership(address newOwner) public virtual onlyOwner {"}
    found: contracts/interfaces/OwnerUpgradeable.sol lines 74-74: function transferOwnership(address newOwner) public virtual onlyOwner {
- [ok] owner: the owner whose signature cancel requires
    {"call": "0x5a39b1c4b65cce386355af2307c1b7a018a5534c", "fn": "owner()(address)", "is": "0xf7a89bedad38780ad784bd1e0dbdf520382992f9"}
    found: 0xf7a89bedad38780ad784bd1e0dbdf520382992f9
- [ok] ownerkey: the owner account has no code at the block
    {"code": "0xf7a89bedad38780ad784bd1e0dbdf520382992f9", "is": "empty"}
    found: empty, 0 bytes
- [ok] ownernonce: the owner key has sent 65 transactions, so it is in use
    {"nonce": "0xf7a89bedad38780ad784bd1e0dbdf520382992f9", "is": 65}
    found: 65
- [ok] count: the entry counter is 6
    {"storage": "0x5a39b1c4b65cce386355af2307c1b7a018a5534c", "slot": "0x99", "is": "0x0000000000000000000000000000000000000000000000000000000000000006"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000006
- [ok] e1: entry 1 is in tournament 1
    {"storage": "0x5a39b1c4b65cce386355af2307c1b7a018a5534c", "slot": "0x35fc5993f6158720375840ee7e788ea393d23dd7e7b4b98143d0d76537902793", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] e2: entry 2 is in tournament 1
    {"storage": "0x5a39b1c4b65cce386355af2307c1b7a018a5534c", "slot": "0xf70b925c60c2c7a12b3e2dab5723c6b621d715d3507a65116f8504431cc85cbc", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] e3: entry 3 is in tournament 1
    {"storage": "0x5a39b1c4b65cce386355af2307c1b7a018a5534c", "slot": "0x35b0e823df4d028f7362b5da283a5f57e4fdcf4369bd4aaad11e9b807cbe1f2e", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] e4: entry 4 is in tournament 1
    {"storage": "0x5a39b1c4b65cce386355af2307c1b7a018a5534c", "slot": "0x9b8d6eadfc74d0aa9996ec4ecdcec7fe01d4678792d71222d1216e82b88e632a", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] e5: entry 5 is in tournament 2
    {"storage": "0x5a39b1c4b65cce386355af2307c1b7a018a5534c", "slot": "0x355a8a063177bc22943e680816ce3bf6c83ad1b09eb6af9b3caa8c43edf35df4", "is": "0x0000000000000000000000000000000000000000000000000000000000000002"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000002
- [ok] e6: entry 6 is in tournament 23
    {"storage": "0x5a39b1c4b65cce386355af2307c1b7a018a5534c", "slot": "0x74b41ae062033ceb7e497450438acd33889f37be923bba2d68596f75cc3e5fdc", "is": "0x0000000000000000000000000000000000000000000000000000000000000017"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000017
- [ok] t1: tournament 1 has ended
    {"call": "0x5a39b1c4b65cce386355af2307c1b7a018a5534c", "fn": "tournaments(uint256)(uint256,string,bool)", "args": [1], "is": [1, "Libes  League season4 \u3010DAY1\u3011", true]}
    found: 1, Libes  League season4 【DAY1】, True
- [ok] t2: tournament 2 has ended
    {"call": "0x5a39b1c4b65cce386355af2307c1b7a018a5534c", "fn": "tournaments(uint256)(uint256,string,bool)", "args": [2], "is": [2, "Libes  League season4 \u3010DAY2\u3011", true]}
    found: 2, Libes  League season4 【DAY2】, True
- [ok] t23: tournament 23 has ended
    {"call": "0x5a39b1c4b65cce386355af2307c1b7a018a5534c", "fn": "tournaments(uint256)(uint256,string,bool)", "args": [23], "is": [23, "test03221", true]}
    found: 23, test03221, True
- [ok] t30: tournament 30 is still open
    {"call": "0x5a39b1c4b65cce386355af2307c1b7a018a5534c", "fn": "tournaments(uint256)(uint256,string,bool)", "args": [30], "is": [30, "Libes League season12\u3010DAY4\u3011", false]}
    found: 30, Libes League season12【DAY4】, False
- [ok] forwarder: only a trusted forwarder can add an entry
    {"source": "0x188247d40ca842b213731cdec9dad7f39e4d60e9", "file": "contracts/LibesEntryV2.sol", "line": 115, "has": "require(isTrustedForwarder(msg.sender) == true, \"YOU ARE NOT THE ENTRYER\");"}
    found: contracts/LibesEntryV2.sol lines 115-115: require(isTrustedForwarder(msg.sender) == true, "YOU ARE NOT THE ENTRYER");
- [ok] nft: the NFT contract lets this proxy lock and unlock its tokens
    {"call": "0x69bcb93d13d1063335269e8602b009485abd3e87", "fn": "entryAddress()(address)", "is": "0x5a39b1c4b65cce386355af2307c1b7a018a5534c"}
    found: 0x5a39b1c4b65cce386355af2307c1b7a018a5534c
