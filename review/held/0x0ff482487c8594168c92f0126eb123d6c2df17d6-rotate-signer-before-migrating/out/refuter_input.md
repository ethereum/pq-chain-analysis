# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Trait oracle stops taking updates if its signer's account takes real code

Contract: ArtblocksOracle 0x0ff482487c8594168c92f0126eb123d6c2df17d6
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x0ff482487c8594168c92f0126eb123d6c2df17d6#code)

Why this severity: Breaks only if the signer's account takes real code; the owner can replace the signer first.

What happens: This oracle records NFT traits and accepts new traits and updates only with an ECDSA signature from one stored oracle signer. If that signer's account takes real code, its signatures stop counting and no update is accepted; an EIP-7702 delegation keeps working.

What the team can do: Replace the oracle signer with setOracleSigner before that key's account takes real code.

Evidence:
- [_requireOracleSignature](https://etherscan.io/address/0x0ff482487c8594168c92f0126eb123d6c2df17d6#code) recovers the signer with ECDSA and requires it to equal the stored oracleSigner.
- [setOracleSigner](https://etherscan.io/address/0x0ff482487c8594168c92f0126eb123d6c2df17d6#code) lets the owner, an account with no code, replace the signer.

# Sentences of What happens

- what-1: This oracle records NFT traits and accepts new traits and updates only with an ECDSA signature from one stored oracle signer.  (checks: require, ecdsa, update)
- what-2: If that signer's account takes real code, its signatures stop counting and no update is accepted; an EIP-7702 delegation keeps working.  (checks: require, ecdsa)

# Other parts and their checks

- evidence-1: checks require, ecdsa
- evidence-2: checks setter, owner, ownercode
- justification: checks require, setter, owner
- action: checks setter, owner
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] require: the recovered signer must equal the stored oracleSigner
    {"source": "0x0ff482487c8594168c92f0126eb123d6c2df17d6", "file": "contracts/ArtblocksOracle.sol", "line": 164, "has": "require(_signer == oracleSigner, ERR_UNAUTHORIZED);"}
    found: contracts/ArtblocksOracle.sol lines 164-164: require(_signer == oracleSigner, ERR_UNAUTHORIZED);
- [ok] ecdsa: the signer is recovered with ECDSA, with no ERC-1271 branch
    {"source": "0x0ff482487c8594168c92f0126eb123d6c2df17d6", "file": "contracts/SignatureChecker.sol", "line": 38, "has": "return ECDSA.recover(_hash, _signature);"}
    found: contracts/SignatureChecker.sol lines 38-38: return ECDSA.recover(_hash, _signature);
- [ok] update: updateTrait requires the oracle signature before recording memberships
    {"source": "0x0ff482487c8594168c92f0126eb123d6c2df17d6", "file": "contracts/ArtblocksOracle.sol", "line": 264, "has": "_requireOracleSignature(_structHash, _signature, _signatureKind);"}
    found: contracts/ArtblocksOracle.sol lines 264-264: _requireOracleSignature(_structHash, _signature, _signatureKind);
- [ok] setter: the owner can replace the oracle signer
    {"source": "0x0ff482487c8594168c92f0126eb123d6c2df17d6", "file": "contracts/ArtblocksOracle.sol", "lines": [148, 151], "has": "function setOracleSigner(address _oracleSigner) external onlyOwner {"}
    found: contracts/ArtblocksOracle.sol lines 148-151: function setOracleSigner(address _oracleSigner) external onlyOwner { oracleSigner = _oracleSigner; emit OracleSignerChan
- [ok] owner: the owner is set at the block
    {"call": "0x0ff482487c8594168c92f0126eb123d6c2df17d6", "fn": "owner()(address)", "is": "0xd6d87eeb421eeeb50bff52f6ab35350c48b876ed"}
    found: 0xd6d87eeb421eeeb50bff52f6ab35350c48b876ed
- [ok] ownercode: the owner is an account with no code
    {"code": "0xd6d87eeb421eeeb50bff52f6ab35350c48b876ed", "is": "empty"}
    found: empty, 0 bytes
- [ok] ownernonce: the owner has sent transactions
    {"nonce": "0xd6d87eeb421eeeb50bff52f6ab35350c48b876ed", "is": 84}
    found: 84
- [ok] signer: the oracle signer is set at the block
    {"call": "0x0ff482487c8594168c92f0126eb123d6c2df17d6", "fn": "oracleSigner()(address)", "is": "0x936a504dd1189b7a7f4f81534105a84d22dea06c"}
    found: 0x936a504dd1189b7a7f4f81534105a84d22dea06c
- [ok] signercode: the oracle signer has no code yet
    {"code": "0x936a504dd1189b7a7f4f81534105a84d22dea06c", "is": "empty"}
    found: empty, 0 bytes
