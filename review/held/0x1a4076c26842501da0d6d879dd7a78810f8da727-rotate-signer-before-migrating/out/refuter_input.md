# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Time Out Origin's fixed coupon signer must not take real code

Contract: Timeout 0x1a4076c26842501da0d6d879dd7a78810f8da727
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x1a4076c26842501da0d6d879dd7a78810f8da727#code)

Why this severity: Works until the fixed signer takes real code; signed mints and claims then fail and nothing can replace it.

What happens: Time Out Origin checks mint and claim coupons against one ECDSA signer fixed at deployment. Its sale has not started and no token exists; the owner can open the signed phases. If the signer's account takes real code, coupons fail. An EIP-7702 delegation keeps working.

What the team can do: Keep the signer's account free of real code, or deploy a new contract with a replaceable signer before opening sales.

Evidence:
- [The coupon check](https://etherscan.io/address/0x1a4076c26842501da0d6d879dd7a78810f8da727#code) recovers the signer with ecrecover and compares it with a signer written at deployment.
- The signer, [0x99a7…6d89](https://etherscan.io/address/0x99a7130dc775db71e5252de59f0f156df1b96d89), is also the owner and is an account without code.

# Sentences of What happens

- what-1: Time Out Origin checks mint and claim coupons against one ECDSA signer fixed at deployment.  (checks: recover, compare, claim-compare, written, signer-slot)
- what-2: Its sale has not started and no token exists; the owner can open the signed phases.  (checks: phase, phase-enum, supply, set-phase, owner, owner-code, owner-nonce)
- what-3: If the signer's account takes real code, coupons fail. An EIP-7702 delegation keeps working.  (checks: recover, no-1271, no-1271-legacy)

# Other parts and their checks

- evidence-1: checks recover, compare, written
- evidence-2: checks signer-slot, owner, owner-code
- justification: checks recover, compare, written, no-1271, no-1271-legacy
- action: checks written, signer-slot, owner-code
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] recover: the coupon signer is recovered with the ecrecover precompile
    {"source": "0x1a4076c26842501da0d6d879dd7a78810f8da727", "file": "contracts/lib/FunctionLib.sol", "line": 114, "has": "address signer = ecrecover(digest, coupon.v, coupon.r, coupon.s);"}
    found: contracts/lib/FunctionLib.sol lines 114-114: address signer = ecrecover(digest, coupon.v, coupon.r, coupon.s);
- [ok] compare: a mint coupon whose recovered address differs from the signer reverts
    {"source": "0x1a4076c26842501da0d6d879dd7a78810f8da727", "file": "contracts/lib/FunctionLib.sol", "lines": [25, 26], "has": "if (_isVerifiedCoupon(digest, coupon) != signer)"}
    found: contracts/lib/FunctionLib.sol lines 25-26: if (_isVerifiedCoupon(digest, coupon) != signer) revert ITimeout.InvalidCoupon();
- [ok] claim-compare: claims are checked against the same stored signer
    {"source": "0x1a4076c26842501da0d6d879dd7a78810f8da727", "file": "contracts/Timeout.sol", "line": 704, "has": "FunctionLib.verifyCouponForClaim(WhiteListSigner, coupon, couponClaim);"}
    found: contracts/Timeout.sol lines 704-704: FunctionLib.verifyCouponForClaim(WhiteListSigner, coupon, couponClaim);
- [ok] written: the signer is written at deployment
    {"source": "0x1a4076c26842501da0d6d879dd7a78810f8da727", "file": "contracts/Timeout.sol", "line": 67, "has": "address private WhiteListSigner = 0x99A7130dc775dB71E5252dE59F0f156DF1B96d89;"}
    found: contracts/Timeout.sol lines 67-67: address private WhiteListSigner = 0x99A7130dc775dB71E5252dE59F0f156DF1B96d89;
- [ok] signer-slot: the stored signer at the block is 0x99a7...6d89
    {"storage": "0x1a4076c26842501da0d6d879dd7a78810f8da727", "slot": "0x10", "is": "0x00000000000000000000000099a7130dc775db71e5252de59f0f156df1b96d89"}
    found: 0x00000000000000000000000099a7130dc775db71e5252de59f0f156df1b96d89
- [ok] no-1271: the code holds no ERC-1271 isValidSignature selector
    {"bytecode": "0x1a4076c26842501da0d6d879dd7a78810f8da727", "has": "1626ba7e", "absent": true}
    found: absent in 21,417 bytes
- [ok] no-1271-legacy: the code holds no legacy isValidSignature selector
    {"bytecode": "0x1a4076c26842501da0d6d879dd7a78810f8da727", "has": "20c13b0b", "absent": true}
    found: absent in 21,417 bytes
- [ok] phase: the sale is in its first phase, before any signed phase
    {"call": "0x1a4076c26842501da0d6d879dd7a78810f8da727", "fn": "phase()(uint8)", "is": "0"}
    found: 0
- [ok] phase-enum: phase 0 is Phase01; the signed mints need Phase02 and Phase03
    {"source": "0x1a4076c26842501da0d6d879dd7a78810f8da727", "file": "contracts/lib/DataLibrarry.sol", "lines": [31, 37], "has": "Phase01,"}
    found: contracts/lib/DataLibrarry.sol lines 31-37: enum SalePhase { Phase01, Phase02, Phase03, Phase04, Phase05 }
- [ok] supply: no token exists
    {"call": "0x1a4076c26842501da0d6d879dd7a78810f8da727", "fn": "totalSupply()(uint256)", "is": "0"}
    found: 0
- [ok] set-phase: the owner sets the sale phase
    {"source": "0x1a4076c26842501da0d6d879dd7a78810f8da727", "file": "contracts/Timeout.sol", "lines": [180, 185], "has": "phase = _phase;"}
    found: contracts/Timeout.sol lines 180-185: function setPhase(DataLibrarry.SalePhase _phase) external onlyOwner { phase = _phase; emit updatePhase(_phase);
- [ok] owner: the owner is the same address as the signer
    {"call": "0x1a4076c26842501da0d6d879dd7a78810f8da727", "fn": "owner()(address)", "is": "0x99a7130dc775db71e5252de59f0f156df1b96d89"}
    found: 0x99a7130dc775db71e5252de59f0f156df1b96d89
- [ok] owner-code: the signer and owner is an account without code
    {"code": "0x99a7130dc775db71e5252de59f0f156df1b96d89", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner-nonce: the owner has sent 218 transactions: a live key
    {"nonce": "0x99a7130dc775db71e5252de59f0f156df1b96d89", "is": 218}
    found: 218
