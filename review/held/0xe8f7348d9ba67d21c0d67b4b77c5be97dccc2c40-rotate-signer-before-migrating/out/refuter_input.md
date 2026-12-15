# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Ticket payments stop if the verifier account takes real code

Contract: TicketPayment 0xe8f7348d9ba67d21c0d67b4b77c5be97dccc2c40
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xe8f7348d9ba67d21c0d67b4b77c5be97dccc2c40#code)

Why this severity: Breaks only if the verifier account moves to real code; no function can replace its key, so a new deployment is the fix.

What happens: This contract takes a ticket payment only with an ECDSA signature from one verifier key, set when it was deployed. No function replaces that key, so if the verifier account takes real code, every payment reverts until a new contract is deployed. An EIP-7702 delegation keeps working.

What the team can do: Deploy a new contract with another verifier key before the current verifier account takes real code.

Evidence:
- [payment](https://etherscan.io/address/0xe8f7348d9ba67d21c0d67b4b77c5be97dccc2c40#code) requires the recovered signer to equal the verifier address.
- The [verifier address](https://etherscan.io/address/0x74a3f8bfeca8b2410f77a34a1a634e934b0b716c) is written only in the constructor; the owner can change the treasury and tokens, not the verifier.

# Sentences of What happens

- what-1: This contract takes a ticket payment only with an ECDSA signature from one verifier key, set when it was deployed.  (checks: compare, ecrec, ctor, verifier)
- what-2: No function replaces that key, so if the verifier account takes real code, every payment reverts until a new contract is deployed.  (checks: ctor, vcode, nosetter)
- what-3: An EIP-7702 delegation keeps working.  (checks: ecrec)

# Other parts and their checks

- evidence-1: checks compare, ecrec
- evidence-2: checks ctor, verifier, settreasury, nosetter
- justification: checks compare, ctor, verifier, vcode
- action: checks ctor, verifier
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] compare: payment requires the recovered signer to be the stored verifier
    {"source": "0xe8f7348d9ba67d21c0d67b4b77c5be97dccc2c40", "file": "One-Off_backend.sol", "line": 53, "has": "recoverSigner(message, _signature) == verifierAddress"}
    found: One-Off_backend.sol lines 53-53: recoverSigner(message, _signature) == verifierAddress,
- [ok] ecrec: the signature is recovered with the ecrecover precompile only
    {"source": "0xe8f7348d9ba67d21c0d67b4b77c5be97dccc2c40", "file": "One-Off_backend.sol", "line": 126, "has": "return ecrecover(message, v, r, s);"}
    found: One-Off_backend.sol lines 126-126: return ecrecover(message, v, r, s);
- [ok] ctor: the verifier is set in the constructor
    {"source": "0xe8f7348d9ba67d21c0d67b4b77c5be97dccc2c40", "file": "One-Off_backend.sol", "lines": [30, 34], "has": "verifierAddress = _verifierAddress;"}
    found: One-Off_backend.sol lines 30-34: constructor(address initialOwner, address _verifierAddress) Ownable(initialOwner) { verifierAddress = _verifierAddress; 
- [ok] settreasury: the owner functions set the treasury and payment tokens
    {"source": "0xe8f7348d9ba67d21c0d67b4b77c5be97dccc2c40", "file": "One-Off_backend.sol", "lines": [95, 107], "has": "function setPaymentMethod(address _paymentToken) external onlyOwner"}
    found: One-Off_backend.sol lines 95-107: function setTreasury(address _treasuryAddress) external onlyOwner { require(_treasuryAddress != address(0), "Invalid add
- [ok] nosetter: the deployed code has no setVerifierAddress function
    {"selector": "0xe8f7348d9ba67d21c0d67b4b77c5be97dccc2c40", "fn": "setVerifierAddress(address)", "absent": true}
    found: 0x17e95526 absent
- [ok] verifier: the stored verifier is 0x74a3...716c
    {"storage": "0xe8f7348d9ba67d21c0d67b4b77c5be97dccc2c40", "slot": "0x3", "is": "0x00000000000000000000000074a3f8bfeca8b2410f77a34a1a634e934b0b716c"}
    found: 0x00000000000000000000000074a3f8bfeca8b2410f77a34a1a634e934b0b716c
- [ok] vcode: the verifier account has no code at the block
    {"code": "0x74a3f8bfeca8b2410f77a34a1a634e934b0b716c", "is": "empty"}
    found: empty, 0 bytes
- [ok] vnonce: the verifier has never sent a transaction; it signs off chain
    {"nonce": "0x74a3f8bfeca8b2410f77a34a1a634e934b0b716c", "is": 0}
    found: 0
- [ok] eth: the contract holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xe8f7348d9ba67d21c0d67b4b77c5be97dccc2c40"], "is": "0"}
    found: 0
