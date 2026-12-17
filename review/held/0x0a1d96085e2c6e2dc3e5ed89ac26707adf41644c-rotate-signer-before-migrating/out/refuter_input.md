# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Nvest launches stop if the platform signer's account takes real code

Contract: NvestFactory 0x0a1d96085e2c6e2dc3e5ed89ac26707adf41644c
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0, users' funds
Activity: 12 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x0a1d96085e2c6e2dc3e5ed89ac26707adf41644c#code)

Why this severity: Launches need the signer key's ECDSA signature; the owner can replace it, so the holder must rotate before migrating.

What happens: Creators pay a launch fee here; each launch needs the creator's and the platform signer's signatures. Its signature is recovered with ecrecover against a stored key the owner can replace. If that account takes real code, launches stop until the key is replaced; an EIP-7702 delegation keeps working.

What the team can do: Rotate the signer key with setSigner before that account takes real code; an EIP-7702 delegation can keep the current key.

Evidence:
- The [launch code](https://etherscan.io/address/0x0a1d96085e2c6e2dc3e5ed89ac26707adf41644c#code) recovers the platform signer's signature with ecrecover and requires the stored signer's key.
- [setSigner replaces the stored signer](https://etherscan.io/address/0x0a1d96085e2c6e2dc3e5ed89ac26707adf41644c#code); the same account is owner, relayer and signer today and holds no code.
- A [real launch](https://etherscan.io/tx/0x1281242bc7a233393750501a5f3442cfe5393553cc41dead0fd6a7ed6a9f885d) succeeded through this factory, and launches are not paused.

# Sentences of What happens

- what-1: Creators pay a launch fee here; each launch needs the creator's and the platform signer's signatures.  (checks: deposit, creator-sig, ecdsa, real-launch)
- what-2: Its signature is recovered with ecrecover against a stored key the owner can replace.  (checks: ecdsa, rotate, signer-now)
- what-3: If that account takes real code, launches stop until the key is replaced; an EIP-7702 delegation keeps working.  (checks: ecdsa, rotate)

# Other parts and their checks

- evidence-1: checks ecdsa
- evidence-2: checks rotate, owner-now, relayer-now, signer-now, key-code
- evidence-3: checks real-launch, not-paused
- justification: checks ecdsa, rotate
- action: checks rotate, owner-now
- whose (users): checks escrow-refund
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] ecdsa: the launch requires the quote signature to recover to the stored signer
    {"source": "0x0a1d96085e2c6e2dc3e5ed89ac26707adf41644c", "file": "src/NvestFactory.sol", "line": 512, "has": "if (ECDSA.recover(quoteDigest(lh, startTick), signerSig) != signer) revert BadSignature();"}
    found: src/NvestFactory.sol lines 512-512: if (ECDSA.recover(quoteDigest(lh, startTick), signerSig) != signer) revert BadSignature();
- [ok] creator-sig: the creator's signature is checked by asking the creator's own account
    {"source": "0x0a1d96085e2c6e2dc3e5ed89ac26707adf41644c", "file": "src/NvestFactory.sol", "line": 511, "has": "SignatureChecker.isValidSignatureNow(creator, creatorDigest(lh), creatorSig)"}
    found: src/NvestFactory.sol lines 511-511: if (!SignatureChecker.isValidSignatureNow(creator, creatorDigest(lh), creatorSig)) revert BadSignature();
- [ok] erc1271: an account with code is asked through ERC-1271, so a creator account with real code keeps working
    {"source": "0x0a1d96085e2c6e2dc3e5ed89ac26707adf41644c", "file": "lib/openzeppelin-contracts/contracts/utils/cryptography/SignatureChecker.sol", "lines": [22, 28], "has": "isValidERC1271SignatureNow(signer, hash, signature)"}
    found: lib/openzeppelin-contracts/contracts/utils/cryptography/SignatureChecker.sol lines 22-28: function isValidSignatureNow(address signer, bytes32 hash, bytes memory signature) internal view returns (bool) { if (si
- [ok] builtin: the recovery is the ecrecover builtin, which forwards all gas
    {"source": "0x0a1d96085e2c6e2dc3e5ed89ac26707adf41644c", "file": "lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol", "lines": [140, 145], "has": "address signer = ecrecover(hash, v, r, s);"}
    found: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol lines 140-145: // If the signature is valid (and not malleable), return the signer address address signer = ecrecover(hash, v, r, s); i
- [ok] rotate: the owner replaces the stored signer key
    {"source": "0x0a1d96085e2c6e2dc3e5ed89ac26707adf41644c", "file": "src/NvestFactory.sol", "line": 277, "has": "function setSigner(address s) external onlyOwner"}
    found: src/NvestFactory.sol lines 277-277: function setSigner(address s) external onlyOwner {
- [ok] relayer-only: only the stored relayer account can submit a launch
    {"source": "0x0a1d96085e2c6e2dc3e5ed89ac26707adf41644c", "file": "src/NvestFactory.sol", "lines": [456, 460], "has": "onlyRelayer"}
    found: src/NvestFactory.sol lines 456-460: function launch(LaunchParams calldata p, bytes calldata creatorSig, int24 startTick, bytes calldata signerSig) external 
- [ok] deposit: a creator pays the native launch fee in when depositing for a launch
    {"source": "0x0a1d96085e2c6e2dc3e5ed89ac26707adf41644c", "file": "src/NvestFactory.sol", "lines": [396, 399], "has": "if (msg.value != launchFee) revert DepositWrong();"}
    found: src/NvestFactory.sol lines 396-399: function deposit(bytes32 lh, uint64 deadline, bytes32 pairId, uint256 devBuy) external payable nonReentrant { if (paused
- [ok] escrow-refund: only the creator reclaims an escrow, and the deposit returns to the creator after the signed deadline
    {"source": "0x0a1d96085e2c6e2dc3e5ed89ac26707adf41644c", "file": "src/NvestFactory.sol", "lines": [442, 450], "has": "if (msg.sender != e.creator) revert NotCreator();"}
    found: src/NvestFactory.sol lines 442-450: function reclaim(bytes32 lh) external nonReentrant { Escrow storage e = escrows[lh]; if (e.state != State.Processing) re
- [ok] signer-now: the stored signer key that the quote signature must recover to
    {"call": "0x0a1d96085e2c6e2dc3e5ed89ac26707adf41644c", "fn": "signer()(address)", "is": "0x4fa474d40a74ee8ef61cad31720f7093e7ed7046"}
    found: 0x4fa474d40a74ee8ef61cad31720f7093e7ed7046
- [ok] owner-now: the owner that can call setSigner is a live key
    {"call": "0x0a1d96085e2c6e2dc3e5ed89ac26707adf41644c", "fn": "owner()(address)", "is": "0x4fa474d40a74ee8ef61cad31720f7093e7ed7046"}
    found: 0x4fa474d40a74ee8ef61cad31720f7093e7ed7046
- [ok] relayer-now: the relayer that submits launches is the same account today
    {"call": "0x0a1d96085e2c6e2dc3e5ed89ac26707adf41644c", "fn": "relayer()(address)", "is": "0x4fa474d40a74ee8ef61cad31720f7093e7ed7046"}
    found: 0x4fa474d40a74ee8ef61cad31720f7093e7ed7046
- [ok] not-paused: launches are not paused at the block
    {"call": "0x0a1d96085e2c6e2dc3e5ed89ac26707adf41644c", "fn": "paused()(bool)", "is": false}
    found: False
- [ok] launched: three tokens have launched through this factory
    {"call": "0x0a1d96085e2c6e2dc3e5ed89ac26707adf41644c", "fn": "allTokensLength()(uint256)", "is": 3}
    found: 3
- [ok] key-code: the signer key's account holds no code at the block
    {"code": "0x4fa474d40a74ee8ef61cad31720f7093e7ed7046", "is": "empty"}
    found: empty, 0 bytes
- [ok] key-live: the signer key's account is an active sender
    {"nonce": "0x4fa474d40a74ee8ef61cad31720f7093e7ed7046", "is": 40}
    found: 40
- [ok] real-launch: a real launch succeeded through this factory
    {"tx": "0x1281242bc7a233393750501a5f3442cfe5393553cc41dead0fd6a7ed6a9f885d", "to": "0x0a1d96085e2c6e2dc3e5ed89ac26707adf41644c", "ok": true}
    found: block 26,252,131, to 0x0a1d96085e2c6e2dc3e5ed89ac26707adf41644c, succeeded
