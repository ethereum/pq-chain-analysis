# The author proposes: not-affected

RiteOfTheGuardian's signed mints lose nothing a buyer needs. Its allowlist signature (one stored key, plain ECDSA) gates elderRitual, initiateRitual and acolyteRitual. At block 26438999 the active phase is 3 and 537 tokens are minted, so the elder (cap 381) and initiate (cap 441) phases are sold out for good: phases are written only in the constructor and the token index never goes down. The one signed phase still open, acolyte, can be minted by anyone through the public ritualPhase(quantity, 2), which has no signature, charges the same phase cost (0.02 ETH) and mints under the same cap, since canMint admits any phase up to the active one. A signing key that moves to real code therefore stops no mint that is still possible, so the contract is not affected.

# The author's checks, as run

- [ok] sig: the allowlist signature is recovered with ECDSA
    {"source": "0xe27b0fa434a98effcf3b7cbd045f04c1eb897153", "file": "contracts/EIP712Allowlisting.sol", "line": 36, "has": "isValid(digest.recover(sig),recip);"}
    found: contracts/EIP712Allowlisting.sol lines 36-36: isValid(digest.recover(sig),recip);
- [ok] match: the recovered address must equal the stored signing key
    {"source": "0xe27b0fa434a98effcf3b7cbd045f04c1eb897153", "file": "contracts/EIP712Allowlisting.sol", "line": 24, "has": "require(recovery == sigKey, invalid);"}
    found: contracts/EIP712Allowlisting.sol lines 24-24: require(recovery == sigKey, invalid);
- [ok] acolyte: the acolyte mint requires the allowlist signature
    {"source": "0xe27b0fa434a98effcf3b7cbd045f04c1eb897153", "file": "contracts/RiteOfTheGuardian.sol", "lines": [127, 128], "has": "requiresAllowSig(sigil,msg.sender)"}
    found: contracts/RiteOfTheGuardian.sol lines 127-128: function acolyteRitual(uint256 quantity, bytes calldata sigil) external payable requiresAllowSig(sigil,msg.sender) {
- [ok] setter: the owner can replace the signing key
    {"source": "0xe27b0fa434a98effcf3b7cbd045f04c1eb897153", "file": "contracts/EIP712Listable.sol", "lines": [37, 38], "has": "function setSigningAddress(address _sigKey) public onlyOwner {"}
    found: contracts/EIP712Listable.sol lines 37-38: function setSigningAddress(address _sigKey) public onlyOwner { sigKey = _sigKey;
- [ok] signer: the stored signing key at the block
    {"call": "0xe27b0fa434a98effcf3b7cbd045f04c1eb897153", "fn": "getSigningAddress()(address)", "is": "0x4f48d073704e884f47595294536a0d6b4ea383d7"}
    found: 0x4f48d073704e884f47595294536a0d6b4ea383d7
- [ok] signer-eoa: the signing key's account has no code at the block
    {"code": "0x4f48d073704e884f47595294536a0d6b4ea383d7", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner: the owner who can call setSigningAddress
    {"call": "0xe27b0fa434a98effcf3b7cbd045f04c1eb897153", "fn": "owner()(address)", "is": "0x1c98e6519c578d64ca46505a9b0c440abaf429d4"}
    found: 0x1c98e6519c578d64ca46505a9b0c440abaf429d4
- [ok] owner-eoa: the owner is a live account that has sent transactions
    {"nonce": "0x1c98e6519c578d64ca46505a9b0c440abaf429d4", "min": 114}
    found: 114
- [ok] live: isLive is true: minting is open
    {"storage": "0xe27b0fa434a98effcf3b7cbd045f04c1eb897153", "slot": "0x20", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] phase: the active phase is 3, so phases 0 to 3 can mint
    {"storage": "0xe27b0fa434a98effcf3b7cbd045f04c1eb897153", "slot": "0x22", "is": "0x0000000000000000000000000000000000000000000000000000000000000003"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000003
- [ok] minted: the next token id is 538
    {"storage": "0xe27b0fa434a98effcf3b7cbd045f04c1eb897153", "slot": "0x0d", "is": "0x000000000000000000000000000000000000000000000000000000000000021a"}
    found: 0x000000000000000000000000000000000000000000000000000000000000021a
- [ok] start: token ids start at 1, so 537 have been minted
    {"source": "0xe27b0fa434a98effcf3b7cbd045f04c1eb897153", "file": "contracts/SetPackable.sol", "lines": [386, 387], "has": "return 1;"}
    found: contracts/SetPackable.sol lines 386-387: function _startTokenId(PackableData storage) internal pure returns (uint256) { return 1;
- [ok] cap0: the elder phase is capped at 381 tokens
    {"storage": "0xe27b0fa434a98effcf3b7cbd045f04c1eb897153", "slot": "0x3a6357012c1a3ae0a17d304c9920310382d968ebcc4b1771f41c6b304205b570", "is": "0x0000000000000000000000000000017d00000000000000200000000000000000"}
    found: 0x0000000000000000000000000000017d00000000000000200000000000000000
- [ok] cap1: the initiate phase is capped at 441 tokens
    {"storage": "0xe27b0fa434a98effcf3b7cbd045f04c1eb897153", "slot": "0x3a6357012c1a3ae0a17d304c9920310382d968ebcc4b1771f41c6b304205b571", "is": "0x00000000000009c400000000000001b900000000000000020000000000000001"}
    found: 0x00000000000009c400000000000001b900000000000000020000000000000001
- [ok] capcheck: a phase refuses mints past its cap
    {"source": "0xe27b0fa434a98effcf3b7cbd045f04c1eb897153", "file": "contracts/RitualBindings.sol", "line": 150, "has": "if (requestedSupply > requestedPhase.highestSupply) {"}
    found: contracts/RitualBindings.sol lines 150-150: if (requestedSupply > requestedPhase.highestSupply) {
- [ok] ritual-phase: ritualPhase is public, takes any phase, and has no signature modifier
    {"source": "0xe27b0fa434a98effcf3b7cbd045f04c1eb897153", "file": "contracts/RiteOfTheGuardian.sol", "line": 140, "has": "function ritualPhase(uint256 quantity, uint256 phase) external payable {"}
    found: contracts/RiteOfTheGuardian.sol lines 140-140: function ritualPhase(uint256 quantity, uint256 phase) external payable {
- [ok] ritual-phase-mint: ritualPhase charges the chosen phase's cost and mints in that phase
    {"source": "0xe27b0fa434a98effcf3b7cbd045f04c1eb897153", "file": "contracts/RiteOfTheGuardian.sol", "lines": [142, 146], "has": "phasedMint(phase, quantity, false);"}
    found: contracts/RiteOfTheGuardian.sol lines 142-146: Phase memory phased = findPhase(phase); giveCharunHisCoin(phased.cost, quantity); phasedMint(phase, quantity, false);
- [ok] phase-gate: canMint lets any phase up to the active one mint
    {"source": "0xe27b0fa434a98effcf3b7cbd045f04c1eb897153", "file": "contracts/RitualBindings.sol", "line": 145, "has": "if (phase > activePhase) {"}
    found: contracts/RitualBindings.sol lines 145-145: if (phase > activePhase) {
- [ok] acolyte-phase: the acolyte phase costs 0.02 ETH, is capped at 891 tokens, 3 per wallet
    {"storage": "0xe27b0fa434a98effcf3b7cbd045f04c1eb897153", "slot": "0x3a6357012c1a3ae0a17d304c9920310382d968ebcc4b1771f41c6b304205b572", "is": "0x00470de4df820000000000000000037b00000000000000030000000000000002"}
    found: 0x00470de4df820000000000000000037b00000000000000030000000000000002
