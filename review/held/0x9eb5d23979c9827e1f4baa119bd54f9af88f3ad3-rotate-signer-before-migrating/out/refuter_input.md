# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Marketplace payments stop if its voucher signer moves to real code

Contract: Marketplace 0x9eb5d23979c9827e1f4baa119bd54f9af88f3ad3
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x1c919d9155417669d7a55aa7eedfb8529df48e50#code)

Why this severity: Breaks only if the voucher signer moves its account to real code; the owner can set a new signer first.

What happens: This marketplace takes payments and secondary name sales only with a voucher that one stored signer key signs with ECDSA. If that signer's account moves to real code, every voucher is refused until the owner sets a new signer; an EIP-7702 delegation keeps working.

What the team can do: Set a new voucher signer with setSigner before moving the current signer's account to real code.

Evidence:
- [_verifySignature](https://etherscan.io/address/0x1c919d9155417669d7a55aa7eedfb8529df48e50#code) recovers the voucher signer with ECDSA and reverts unless it equals the stored signer.
- [setSigner](https://etherscan.io/address/0x1c919d9155417669d7a55aa7eedfb8529df48e50#code) lets the owner, an account without code, replace the signer.

# Sentences of What happens

- what-1: This marketplace takes payments and secondary name sales only with a voucher that one stored signer key signs with ECDSA.  (checks: pay, sale, verify, signer)
- what-2: If that signer's account moves to real code, every voucher is refused until the owner sets a new signer; an EIP-7702 delegation keeps working.  (checks: verify, setsigner)

# Other parts and their checks

- evidence-1: checks verify
- evidence-2: checks setsigner, owner, owner-eoa
- justification: checks verify, setsigner, owner, owner-eoa
- action: checks setsigner, owner, owner-eoa
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] verify: the voucher signer is recovered with ECDSA and must equal the stored _signer, else the call reverts
    {"source": "0x1c919d9155417669d7a55aa7eedfb8529df48e50", "file": "contracts/Marketplace.sol", "lines": [253, 260], "has": "address signatureSigner = digest.recover(signature);"}
    found: contracts/Marketplace.sol lines 253-260: function _verifySignature(bytes32 voucherHash, bytes calldata signature) internal view { bytes32 digest = _hashTypedData
- [ok] pay: pay checks the voucher signature
    {"source": "0x1c919d9155417669d7a55aa7eedfb8529df48e50", "file": "contracts/Marketplace.sol", "lines": [131, 136], "has": "_verifySignature(_hash(voucher), signature);"}
    found: contracts/Marketplace.sol lines 131-136: function pay(PaymentVoucher calldata voucher, bytes calldata signature) external payable { _verifyNotExpiredVoucher(vouc
- [ok] sale: secondarySale checks the voucher signature
    {"source": "0x1c919d9155417669d7a55aa7eedfb8529df48e50", "file": "contracts/Marketplace.sol", "lines": [170, 178], "has": "_verifySignature(_hash(voucher), signature);"}
    found: contracts/Marketplace.sol lines 170-178: function secondarySale( SecondarySaleVoucher calldata voucher, bytes calldata signature ) external payable { _verifyNotE
- [ok] setsigner: the owner can replace the stored signer
    {"source": "0x1c919d9155417669d7a55aa7eedfb8529df48e50", "file": "contracts/Marketplace.sol", "lines": [230, 232], "has": "function setSigner(address signer) external onlyOwner {"}
    found: contracts/Marketplace.sol lines 230-232: function setSigner(address signer) external onlyOwner { _setSigner(signer); }
- [ok] signer: a signer key is set at the block
    {"call": "0x9eb5d23979c9827e1f4baa119bd54f9af88f3ad3", "fn": "getSigner()(address)", "is": "0xe8ec7f4fec023dab50fe2ddd95610ca3d7df158d"}
    found: 0xe8ec7f4fec023dab50fe2ddd95610ca3d7df158d
- [ok] signer-eoa: the signer account has no code today
    {"code": "0xe8ec7f4fec023dab50fe2ddd95610ca3d7df158d", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner: the owner at the block
    {"call": "0x9eb5d23979c9827e1f4baa119bd54f9af88f3ad3", "fn": "owner()(address)", "is": "0xa2cfbb335c44af246c07bfbd888577299749b6f0"}
    found: 0xa2cfbb335c44af246c07bfbd888577299749b6f0
- [ok] owner-eoa: the owner account has sent transactions, so it is a live key
    {"nonce": "0xa2cfbb335c44af246c07bfbd888577299749b6f0", "min": 1}
    found: 8
