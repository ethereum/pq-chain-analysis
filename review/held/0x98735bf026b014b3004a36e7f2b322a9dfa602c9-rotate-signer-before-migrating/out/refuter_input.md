# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
GemsClaims claims fail once its signer's account takes real code

Contract: GemsClaims 0x98735bf026b014b3004a36e7f2b322a9dfa602c9
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x98735bf026b014b3004a36e7f2b322a9dfa602c9#code)

Why this severity: Claims stop until the owner replaces the signer; the owner can rotate it before the signer's account takes real code.

What happens: GemsClaims pays GEMS claims from the gems wallet to callers whose claim the stored signer signed with ECDSA. If the signer's account takes real code, recovery returns nothing and claims revert until the owner replaces the signer with changeSigner; an EIP-7702 delegation keeps working.

What the team can do: Call changeSigner to replace the signer before its account takes real code; an EIP-7702 delegation keeps working.

Evidence:
- [GemsClaims](https://etherscan.io/address/0x98735bf026b014b3004a36e7f2b322a9dfa602c9#code) recovers each claim signature with ECDSA and requires it to equal the stored signer.
- [changeSigner](https://etherscan.io/address/0x98735bf026b014b3004a36e7f2b322a9dfa602c9#code) lets the owner replace the signer; the owner is a live Safe and the signer account holds no code.
- [The gems wallet](https://etherscan.io/address/0xF260948d66e6be1E685335E2ff7490EC79145eAb) holds GEMS and has approved this contract to pay claims.

# Sentences of What happens

- what-1: GemsClaims pays GEMS claims from the gems wallet to callers whose claim the stored signer signed with ECDSA.  (checks: claim-sign, claim-pay, verify-sign, ecdsa, signer-set, gems-wallet, gems-balance, gems-allowance)
- what-2: If the signer's account takes real code, recovery returns nothing and claims revert until the owner replaces the signer with changeSigner; an EIP-7702 delegation keeps working.  (checks: verify-sign, ecdsa, signer-set, signer-empty, set-signer, owner, owner-code, owner-safe, owner-nonce)

# Other parts and their checks

- evidence-1: checks claim-sign, verify-sign, ecdsa, signer-set
- evidence-2: checks set-signer, only-owner, setter-reverts, owner, owner-code, owner-safe, owner-nonce, signer-empty
- evidence-3: checks gems-wallet, gems-balance, gems-allowance, claim-pay
- justification: checks claim-sign, verify-sign, ecdsa, set-signer, owner, owner-code, owner-safe, owner-nonce
- action: checks set-signer, only-owner, owner, owner-code, owner-safe, owner-nonce
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] claim-sign: claimGems verifies the claim signature before paying
    {"source": "0x98735bf026b014b3004a36e7f2b322a9dfa602c9", "file": "contracts/GemsClaim/GemsClaims.sol", "line": 160, "has": "_verifySign(amountToClaim, ids, quantity, v, r, s);"}
    found: contracts/GemsClaim/GemsClaims.sol lines 160-160: _verifySign(amountToClaim, ids, quantity, v, r, s);
- [ok] verify-sign: the claim hash is recovered with ECDSA and must equal the stored signer wallet
    {"source": "0x98735bf026b014b3004a36e7f2b322a9dfa602c9", "file": "contracts/GemsClaim/GemsClaims.sol", "lines": [257, 261], "has": "bytes32 encodedMessageHash = keccak256(abi.encodePacked(msg.sender, gemsTokenAmount, ids, quantity)); if (signerWallet != ECDSA.recover(MessageHashUtils.toEthSignedMessageHash(encodedMessageHash), v, r, s)) { revert InvalidSignature(); }"}
    found: contracts/GemsClaim/GemsClaims.sol lines 257-261: bytes32 encodedMessageHash = keccak256(abi.encodePacked(msg.sender, gemsTokenAmount, ids, quantity)); if (signerWallet !
- [ok] ecdsa: the recovery calls the ecrecover precompile and treats an empty recovery as invalid
    {"source": "0x98735bf026b014b3004a36e7f2b322a9dfa602c9", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "lines": [142, 145], "has": "address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature, bytes32(0)); }"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 142-145: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature
- [ok] claim-pay: claimGems pays the caller's GEMS claim from the gems wallet
    {"source": "0x98735bf026b014b3004a36e7f2b322a9dfa602c9", "file": "contracts/GemsClaim/GemsClaims.sol", "line": 178, "has": "GEMS.safeTransferFrom(gemsWallet, msg.sender, amountToClaim);"}
    found: contracts/GemsClaim/GemsClaims.sol lines 178-178: GEMS.safeTransferFrom(gemsWallet, msg.sender, amountToClaim);
- [ok] set-signer: changeSigner is restricted to the owner and replaces the stored signer wallet
    {"source": "0x98735bf026b014b3004a36e7f2b322a9dfa602c9", "file": "contracts/GemsClaim/GemsClaims.sol", "lines": [203, 213], "has": "function changeSigner(address newSigner) external checkAddressZero(newSigner) onlyOwner { address oldSigner = signerWallet; if (oldSigner == newSigner) { revert IdenticalValue(); } emit SignerUpdated({ oldSigner: oldSigner, newSigner: newSigner }); signerWallet = newSigner; }"}
    found: contracts/GemsClaim/GemsClaims.sol lines 203-213: function changeSigner(address newSigner) external checkAddressZero(newSigner) onlyOwner { address oldSigner = signerWall
- [ok] only-owner: onlyOwner rejects any caller other than owner()
    {"source": "0x98735bf026b014b3004a36e7f2b322a9dfa602c9", "file": "@openzeppelin/contracts/access/Ownable.sol", "lines": [63, 67], "has": "function _checkOwner() internal view virtual { if (owner() != _msgSender()) { revert OwnableUnauthorizedAccount(_msgSender()); } }"}
    found: @openzeppelin/contracts/access/Ownable.sol lines 63-67: function _checkOwner() internal view virtual { if (owner() != _msgSender()) { revert OwnableUnauthorizedAccount(_msgSend
- [ok] setter-reverts: a caller other than the owner cannot replace the signer
    {"call": "0x98735bf026b014b3004a36e7f2b322a9dfa602c9", "fn": "changeSigner(address)", "args": ["0x0000000000000000000000000000000000000002"], "from": "0x0000000000000000000000000000000000000001", "reverts_with": "0x118cdaa70000000000000000000000000000000000000000000000000000000000000001"}
    found: reverted (eth_call: {'data': '0x118cdaa70000000000000000000000000000000000000000000000000000000000000001', 'code': 3, 'message': 'execution reverted'})
- [ok] owner: owner() is the Safe that can call changeSigner
    {"call": "0x98735bf026b014b3004a36e7f2b322a9dfa602c9", "fn": "owner()(address)", "is": "0x574197bdf0f7c3b68732a2c07a9b653f0bf21bae"}
    found: 0x574197bdf0f7c3b68732a2c07a9b653f0bf21bae
- [ok] owner-code: the owner is a contract, a Safe proxy
    {"code": "0x574197bdf0f7c3b68732a2c07a9b653f0bf21bae", "is": "contract", "bytes": 171}
    found: contract, 171 bytes
- [ok] owner-safe: the owner Safe requires 2 of its owners to execute a transaction
    {"call": "0x574197bdf0f7c3b68732a2c07a9b653f0bf21bae", "fn": "getThreshold()(uint256)", "is": 2}
    found: 2
- [ok] owner-owners: the owner Safe has 7 owners at this block
    {"call": "0x574197bdf0f7c3b68732a2c07a9b653f0bf21bae", "fn": "getOwners()(address[])", "is": ["0x5262237152d21afe443a50CE636d276140Ea3a42", "0x3418FAc29e53876a6018f278977b4Cd95B6dF092", "0xC608e7BE099103C7c807fCAC7561817661ed6511", "0xB298b6793AE1959BbF6F3bCf5c7d1ED061E98718", "0x92b47dcEeD44ee13B2A9A824b04103cb9fA2063d", "0x05F1d4d998c3905b7A70B6c36D161Bfc3d2183ea", "0x9cFe78bba6D25EC1ca62650ee99dafd91696AF08"]}
    found: ('0x5262237152d21afe443a50ce636d276140ea3a42', '0x3418fac29e53876a6018f278977b4cd95b6df092', '0xc608e7be099103c7c807fcac7561817661ed6511', '0xb298b6793ae1959bbf6f3bcf5c7d1ed061e98718', '0x92b47dceed44
- [ok] owner-nonce: the owner Safe has executed 11 transactions, so it is live
    {"call": "0x574197bdf0f7c3b68732a2c07a9b653f0bf21bae", "fn": "nonce()(uint256)", "is": 11}
    found: 11
- [ok] signer-set: the stored signer wallet is set at this block
    {"call": "0x98735bf026b014b3004a36e7f2b322a9dfa602c9", "fn": "signerWallet()(address)", "is": "0xfd90FD4D1199fBb6f9F0fFf72E63EAD9F7de67eD"}
    found: 0xfd90fd4d1199fbb6f9f0fff72e63ead9f7de67ed
- [ok] signer-empty: the signer account holds no code at this block
    {"code": "0xfd90fd4d1199fbb6f9f0fff72e63ead9f7de67ed", "is": "empty"}
    found: empty, 0 bytes
- [ok] root: the claim merkle root is set
    {"call": "0x98735bf026b014b3004a36e7f2b322a9dfa602c9", "fn": "root()(bytes32)", "is": "0x689157beee173a26bcd5ae1005d01b28c3581532c08acf37ca06dde4ddc5fa60"}
    found: 0x689157beee173a26bcd5ae1005d01b28c3581532c08acf37ca06dde4ddc5fa60
- [ok] gems-wallet: the gems wallet that pays claims is set
    {"call": "0x98735bf026b014b3004a36e7f2b322a9dfa602c9", "fn": "gemsWallet()(address)", "is": "0xF260948d66e6be1E685335E2ff7490EC79145eAb"}
    found: 0xf260948d66e6be1e685335e2ff7490ec79145eab
- [ok] gems-balance: the gems wallet holds GEMS tokens at this block
    {"call": "0x3010ccb5419f1ef26d40a7cd3f0d707a0fa127dc", "fn": "balanceOf(address)(uint256)", "args": ["0xF260948d66e6be1E685335E2ff7490EC79145eAb"], "is": 2347734498312992297774000}
    found: 2347734498312992297774000
- [ok] gems-allowance: the gems wallet has approved this contract to transfer its GEMS
    {"call": "0x3010ccb5419f1ef26d40a7cd3f0d707a0fa127dc", "fn": "allowance(address,address)(uint256)", "args": ["0xF260948d66e6be1E685335E2ff7490EC79145eAb", "0x98735bf026b014b3004a36e7f2b322a9dfa602c9"], "is": 2347734498312992297774000}
    found: 2347734498312992297774000
- [ok] code-here: this address runs the deployed contract code itself
    {"code": "0x98735bf026b014b3004a36e7f2b322a9dfa602c9", "is": "contract", "bytes": 5515}
    found: contract, 5,515 bytes
- [ok] no-1271: the ERC-1271 isValidSignature selector is absent from the runtime code
    {"bytecode": "0x98735bf026b014b3004a36e7f2b322a9dfa602c9", "has": "1626ba7e", "absent": true}
    found: absent in 5,515 bytes
- [ok] no-1271-legacy: the legacy isValidSignature selector is absent from the runtime code
    {"bytecode": "0x98735bf026b014b3004a36e7f2b322a9dfa602c9", "has": "20c13b0b", "absent": true}
    found: absent in 5,515 bytes
