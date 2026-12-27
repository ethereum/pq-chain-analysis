# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
KEY mint gate's attestation signer must rotate before moving to real code

Contract: KEYMintGate 0x63616ef7e321c2c1ebadf248e405f310c0272f0d
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x63616ef7e321c2c1ebadf248e405f310c0272f0d#code)

Why this severity: Mints stop if the signer's account takes real code; the owner can replace the signer first.

What happens: This gate mints KEY to a caller who pays a fee and brings an attestation signed by one stored ECDSA key. It is dormant: the token takes mints from another gate, which its owner can point back here. If the signer's account takes real code, every mint here fails; an EIP-7702 delegation keeps working.

What the team can do: Replace the attestation signer with setAttestationSigner before moving that signer's account to real code.

Evidence:
- [mintWithAttestation](https://etherscan.io/address/0x63616ef7e321c2c1ebadf248e405f310c0272f0d#code) requires the ecrecover result to equal the stored attestationSigner.
- [setAttestationSigner](https://etherscan.io/address/0x63616ef7e321c2c1ebadf248e405f310c0272f0d#code) lets the owner, a plain key account, install a new signer.

# Sentences of What happens

- what-1: This gate mints KEY to a caller who pays a fee and brings an attestation signed by one stored ECDSA key.  (checks: fee, recover, ecrecover, mint, signer, signercode)
- what-2: It is dormant: the token takes mints from another gate, which its owner can point back here.  (checks: mintgate, notgate, repoint, minted)
- what-3: If the signer's account takes real code, every mint here fails; an EIP-7702 delegation keeps working.  (checks: recover, ecrecover)

# Other parts and their checks

- evidence-1: checks recover, ecrecover
- evidence-2: checks setter, onlyowner, owner, ownercode
- justification: checks recover, ecrecover, setter, onlyowner, owner, ownercode
- action: checks setter, onlyowner, owner, ownercode
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] recover: a mint needs the recovered address to equal the stored attestation signer
    {"source": "0x63616ef7e321c2c1ebadf248e405f310c0272f0d", "file": "project/contracts/KEYMintGate.sol", "line": 129, "has": "require(_recover(_typedDataHash(a), signature) == attestationSigner, \"bad attestation\");"}
    found: project/contracts/KEYMintGate.sol lines 129-129 (the run's source cache): require(_recover(_typedDataHash(a), signature) == attestationSigner, "bad attestation");
- [ok] ecrecover: the signature is recovered with the ecrecover precompile, with no other path
    {"source": "0x63616ef7e321c2c1ebadf248e405f310c0272f0d", "file": "project/contracts/KEYMintGate.sol", "line": 168, "has": "return ecrecover(digest, v, r, s);"}
    found: project/contracts/KEYMintGate.sol lines 168-168 (the run's source cache): return ecrecover(digest, v, r, s);
- [ok] fee: each mint pays a fixed fee
    {"source": "0x63616ef7e321c2c1ebadf248e405f310c0272f0d", "file": "project/contracts/KEYMintGate.sol", "line": 118, "has": "require(msg.value == MINT_PRICE, \"wrong mint price\");"}
    found: project/contracts/KEYMintGate.sol lines 118-118 (the run's source cache): require(msg.value == MINT_PRICE, "wrong mint price");
- [ok] mint: a valid attestation mints KEY to the recipient
    {"source": "0x63616ef7e321c2c1ebadf248e405f310c0272f0d", "file": "project/contracts/KEYMintGate.sol", "line": 137, "has": "token.mintByGate(a.recipient, a.rewardAmount);"}
    found: project/contracts/KEYMintGate.sol lines 137-137 (the run's source cache): token.mintByGate(a.recipient, a.rewardAmount);
- [ok] setter: setAttestationSigner replaces the stored signer
    {"source": "0x63616ef7e321c2c1ebadf248e405f310c0272f0d", "file": "project/contracts/KEYMintGate.sol", "lines": [88, 92], "has": "attestationSigner = signer;"}
    found: project/contracts/KEYMintGate.sol lines 88-92 (the run's source cache): function setAttestationSigner(address signer) external onlyOwner { require(signer != address(0), "bad signer"); attestat
- [ok] onlyowner: only the owner can replace the signer
    {"source": "0x63616ef7e321c2c1ebadf248e405f310c0272f0d", "file": "project/contracts/KEYMintGate.sol", "line": 88, "has": "function setAttestationSigner(address signer) external onlyOwner {"}
    found: project/contracts/KEYMintGate.sol lines 88-88 (the run's source cache): function setAttestationSigner(address signer) external onlyOwner {
- [ok] owner: the owner at the block
    {"call": "0x63616ef7e321c2c1ebadf248e405f310c0272f0d", "fn": "owner()(address)", "is": "0xc488803b1dbc13754e1ca7241e9335e3777c1fec"}
    found: 0xc488803b1dbc13754e1ca7241e9335e3777c1fec
- [ok] ownercode: the owner is a plain key account that can call the setter
    {"code": "0xc488803b1dbc13754e1ca7241e9335e3777c1fec", "is": "empty"}
    found: empty, 0 bytes
- [ok] signer: the stored attestation signer at the block
    {"call": "0x63616ef7e321c2c1ebadf248e405f310c0272f0d", "fn": "attestationSigner()(address)", "is": "0x4eda1e67cd6c20aad3f5fe2d3fc12aa18276eb97"}
    found: 0x4eda1e67cd6c20aad3f5fe2d3fc12aa18276eb97
- [ok] signercode: the signer has no code today, so its signatures still recover
    {"code": "0x4eda1e67cd6c20aad3f5fe2d3fc12aa18276eb97", "is": "empty"}
    found: empty, 0 bytes
- [ok] mintgate: the KEY token takes mints from another gate at the block
    {"call": "0x75e463f6adfb96fbf2588e05ad73f87bc9126eb2", "fn": "mintGate()(address)", "is": "0x856e53bcb3d4e085a266132144fc2ca93f32b28d"}
    found: 0x856e53bcb3d4e085a266132144fc2ca93f32b28d
- [ok] notgate: a mint from this gate reverts at the token today
    {"call": "0x75e463f6adfb96fbf2588e05ad73f87bc9126eb2", "fn": "mintByGate(address,uint256)", "args": ["0x4eda1e67cd6c20aad3f5fe2d3fc12aa18276eb97", "1"], "from": "0x63616ef7e321c2c1ebadf248e405f310c0272f0d", "reverts_with": "not mint gate"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: not mint gate', 'data': '0x08c379a000000000000000000000000000000000000000000000000000000000000000200000000)
- [ok] repoint: the token's owner can set this address as the mint gate again (setMintGate)
    {"call": "0x75e463f6adfb96fbf2588e05ad73f87bc9126eb2", "data": "0xf5a4738b00000000000000000000000063616ef7e321c2c1ebadf248e405f310c0272f0d", "from": "0xc488803b1dbc13754e1ca7241e9335e3777c1fec", "is": "0x"}
    found: 0x
- [ok] minted: nothing has been minted through this gate
    {"call": "0x63616ef7e321c2c1ebadf248e405f310c0272f0d", "fn": "publicMinted()(uint256)", "is": "0"}
    found: 0
