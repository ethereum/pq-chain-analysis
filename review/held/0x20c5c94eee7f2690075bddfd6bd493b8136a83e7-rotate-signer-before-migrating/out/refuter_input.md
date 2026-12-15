# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Feralfile vault signer must be replaced before its account takes real code

Contract: FeralfileVault 0x20c5c94eee7f2690075bddfd6bd493b8136a83e7
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x20c5c94eee7f2690075bddfd6bd493b8136a83e7#code)

Why this severity: Signed sale payments stop counting if the signer's account takes real code; the owner can replace the key first.

What happens: The vault pays a sale's price to its caller when the stored signer signs the sale with ECDSA; it holds no ETH at this block. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. The owner can replace the signer with setSigner.

What the team can do: Have the owner call setSigner with a new key before the current signer's account takes real code.

Evidence:
- [isValidSignature](https://etherscan.io/address/0x20c5c94eee7f2690075bddfd6bd493b8136a83e7#code) recovers the signer with ECDSA and compares it with the stored signer.
- [payForSale](https://etherscan.io/address/0x20c5c94eee7f2690075bddfd6bd493b8136a83e7#code) requires that valid signature before it pays.

# Sentences of What happens

- what-1: The vault pays a sale's price to its caller when the stored signer signs the sale with ECDSA; it holds no ETH at this block.  (checks: ecdsa, compare, pay, eth)
- what-2: A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working.  (checks: ecdsa, compare, signer-eoa)
- what-3: The owner can replace the signer with setSigner.  (checks: setsigner, owner, owner-eoa)

# Other parts and their checks

- evidence-1: checks ecdsa, compare
- evidence-2: checks pay
- justification: checks ecdsa, compare, setsigner, owner
- action: checks setsigner, owner, signer
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] ecdsa: the signature is recovered with ECDSA only, no ERC-1271 call
    {"source": "0x20c5c94eee7f2690075bddfd6bd493b8136a83e7", "file": "contracts/ECDSASigner.sol", "line": 27, "has": "address reqSigner = ECDSA.recover("}
    found: /contracts/ECDSASigner.sol lines 27-27: address reqSigner = ECDSA.recover(
- [ok] compare: the recovered address is compared with the stored signer
    {"source": "0x20c5c94eee7f2690075bddfd6bd493b8136a83e7", "file": "contracts/ECDSASigner.sol", "line": 33, "has": "return reqSigner == _signer;"}
    found: /contracts/ECDSASigner.sol lines 33-33: return reqSigner == _signer;
- [ok] pay: payForSale requires the signature to be valid before it pays the caller
    {"source": "0x20c5c94eee7f2690075bddfd6bd493b8136a83e7", "file": "contracts/FeralfileVault.sol", "lines": [40, 45], "has": "isValidSignature(message, r_, s_, v_)"}
    found: /contracts/FeralfileVault.sol lines 40-45: require( isValidSignature(message, r_, s_, v_), "FeralfileVault: invalid signature" ); _paidSale[message] = true; payabl
- [ok] setsigner: the owner replaces the signer with setSigner
    {"source": "0x20c5c94eee7f2690075bddfd6bd493b8136a83e7", "file": "contracts/ECDSASigner.sol", "line": 38, "has": "function setSigner(address signer_) external onlyOwner"}
    found: /contracts/ECDSASigner.sol lines 38-38: function setSigner(address signer_) external onlyOwner {
- [ok] deployed: the deployed code has the setSigner function of the verified source
    {"selector": "0x20c5c94eee7f2690075bddfd6bd493b8136a83e7", "fn": "setSigner(address)"}
    found: 0x6c19e783 present
- [ok] signer: the stored signer
    {"call": "0x20c5c94eee7f2690075bddfd6bd493b8136a83e7", "fn": "signer()(address)", "is": "0x3d813cc03b1908c72d83d63cc51bc5651a41e095"}
    found: 0x3d813cc03b1908c72d83d63cc51bc5651a41e095
- [ok] signer-eoa: the signer's account has no code now
    {"code": "0x3d813cc03b1908c72d83d63cc51bc5651a41e095", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner: the owner, a nonzero address that can call setSigner
    {"call": "0x20c5c94eee7f2690075bddfd6bd493b8136a83e7", "fn": "owner()(address)", "is": "0x69e3140199dfdca149c0a2f51b88df1cd50ef7e1"}
    found: 0x69e3140199dfdca149c0a2f51b88df1cd50ef7e1
- [ok] owner-eoa: the owner is an account that has sent transactions
    {"nonce": "0x69e3140199dfdca149c0a2f51b88df1cd50ef7e1", "min": 1}
    found: 85
- [ok] eth: the vault holds no ETH at the block
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x20c5c94eee7f2690075bddfd6bd493b8136a83e7"], "is": 0}
    found: 0
