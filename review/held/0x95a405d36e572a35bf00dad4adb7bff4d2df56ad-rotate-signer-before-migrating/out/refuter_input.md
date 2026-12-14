# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Alba mint signers must rotate their keys before their accounts take real code

Contract: AlbaDelegate 0x95a405d36e572a35bf00dad4adb7bff4d2df56ad
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x46b6eb7b883f02fb45079df9ee2a4f1ec16340e7#code)

Why this severity: Nothing breaks until a signer moves that account to real code; the manager can replace the key before that.

What happens: Alba collections delegate mint approval to this contract. An approval counts only when its signature recovers by ECDSA to a stored signer key; the set holds one key. When a signer's account takes real code, its approvals fail until the manager replaces the key; an EIP-7702 delegation keeps working.

What the team can do: Replace the mint signer key with changeMintSigners before that signer's account takes real code.

Evidence:
- [verifyMint](https://etherscan.io/address/0x46b6eb7b883f02fb45079df9ee2a4f1ec16340e7#code) checks each mint approval against the stored signer set, recovering the signature by ECDSA.
- [changeMintSigners](https://etherscan.io/address/0x46b6eb7b883f02fb45079df9ee2a4f1ec16340e7#code) replaces the stored set and is open only to the manager role.
- [The proxy](https://etherscan.io/address/0x95a405d36e572a35bf00dad4adb7bff4d2df56ad) stores the live signer set in its own storage: one mint signer key, replaceable by the one manager key.

# Sentences of What happens

- what-1: Alba collections delegate mint approval to this contract.  (checks: delegate, verifymint, verifyreserve)
- what-2: An approval counts only when its signature recovers by ECDSA to a stored signer key; the set holds one key.  (checks: verifymint, recovery, signerlen, signeraddr)
- what-3: When a signer's account takes real code, its approvals fail until the manager replaces the key; an EIP-7702 delegation keeps working.  (checks: precompile, recovery, changesigners, setreplace, mgrcount, mgrmember, signercode)

# Other parts and their checks

- evidence-1: checks verifymint, recovery
- evidence-2: checks changesigners, setreplace
- evidence-3: checks implslot, signerlen, signeraddr, mgrcount, mgrmember
- justification: checks changesigners, setreplace, mgrcount, mgrmember
- action: checks changesigners, setreplace, mgrcount, mgrmember
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] implslot: the transparent proxy's implementation slot names the verified AlbaDelegate whose code this card cites
    {"storage": "0x95a405d36e572a35bf00dad4adb7bff4d2df56ad", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x00000000000000000000000046b6eb7b883f02fb45079df9ee2a4f1ec16340e7"}
    found: 0x00000000000000000000000046b6eb7b883f02fb45079df9ee2a4f1ec16340e7
- [ok] signerlen: the stored mint-signer array in the proxy's own storage holds one entry
    {"storage": "0x95a405d36e572a35bf00dad4adb7bff4d2df56ad", "slot": "0x0000000000000000000000000000000000000000000000000000000000000003", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] signeraddr: the one stored mint signer behind the proxy
    {"storage": "0x95a405d36e572a35bf00dad4adb7bff4d2df56ad", "slot": "0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85b", "is": "0x0000000000000000000000001111d837c42338293bd456ee096506d155a60621"}
    found: 0x0000000000000000000000001111d837c42338293bd456ee096506d155a60621
- [ok] mgrcount: the manager role, the only role that can replace the signer set, has one member
    {"call": "0x95a405d36e572a35bf00dad4adb7bff4d2df56ad", "fn": "getRoleMemberCount(bytes32)(uint256)", "args": ["0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08", 0], "is": 1}
    found: 1
- [ok] mgrmember: the member of the manager role, the key that can replace the signer set
    {"call": "0x95a405d36e572a35bf00dad4adb7bff4d2df56ad", "fn": "getRoleMember(bytes32,uint256)(address)", "args": ["0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08", 0], "is": "0x86efa9310e6f91bf2e97d7bdf29b0378eb173dff"}
    found: 0x86efa9310e6f91bf2e97d7bdf29b0378eb173dff
- [ok] adminmember: the same key holds the default admin role, which can grant the manager role to others
    {"call": "0x95a405d36e572a35bf00dad4adb7bff4d2df56ad", "fn": "getRoleMember(bytes32,uint256)(address)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000000", 0], "is": "0x86efa9310e6f91bf2e97d7bdf29b0378eb173dff"}
    found: 0x86efa9310e6f91bf2e97d7bdf29b0378eb173dff
- [ok] signercode: the stored mint signer's account holds no code today
    {"code": "0x1111d837c42338293bd456ee096506d155a60621", "is": "empty"}
    found: empty, 0 bytes
- [ok] mgrcode: the manager key's account holds no code today
    {"code": "0x86efa9310e6f91bf2e97d7bdf29b0378eb173dff", "is": "empty"}
    found: empty, 0 bytes
- [ok] signernonce: the stored mint signer has never sent a transaction; it is presumed live
    {"nonce": "0x1111d837c42338293bd456ee096506d155a60621", "is": 0}
    found: 0
- [ok] mgrnonce: the manager key has sent 175 transactions, an active account
    {"nonce": "0x86efa9310e6f91bf2e97d7bdf29b0378eb173dff", "is": 175}
    found: 175
- [ok] changesigners: changeMintSigners, the only writer of the signer set, is open only to the manager role
    {"source": "0x46b6eb7b883f02fb45079df9ee2a4f1ec16340e7", "file": "src/AlbaDelegate.sol", "lines": [159, 161], "has": "onlyRole(MANAGER_ROLE)"}
    found: src/AlbaDelegate.sol lines 159-161: function changeMintSigners(address[] calldata delSigners, address[] calldata addSigners) external onlyRole(MANAGER_ROLE)
- [ok] setreplace: changeMintSigners removes the listed signers from the stored set and adds the new ones
    {"source": "0x46b6eb7b883f02fb45079df9ee2a4f1ec16340e7", "file": "src/AlbaDelegate.sol", "lines": [163, 168], "has": "mintSigners.remove(delSigners[idx]);"}
    found: src/AlbaDelegate.sol lines 163-168: for (uint256 idx; idx < delSigners.length; ++idx) { mintSigners.remove(delSigners[idx]); } for (uint256 idx; idx < addSi
- [ok] verifymint: verifyMint checks a signed mint approval against the stored signer set
    {"source": "0x46b6eb7b883f02fb45079df9ee2a4f1ec16340e7", "file": "src/AlbaDelegate.sol", "lines": [122, 130], "has": "mintSigners.requireValidSignature(message, signature);"}
    found: src/AlbaDelegate.sol lines 122-130: function verifyMint(bytes16 collectionId, address user, uint16 num, uint32 nonce, bytes calldata signature) external vie
- [ok] verifyreserve: verifyMintReserve checks a reserved-mint approval against the same stored set
    {"source": "0x46b6eb7b883f02fb45079df9ee2a4f1ec16340e7", "file": "src/AlbaDelegate.sol", "lines": [131, 139], "has": "mintSigners.requireValidSignature(message, signature);"}
    found: src/AlbaDelegate.sol lines 131-139: /** * @notice Verifies a message signed by a mint signer for reserved mints. * @dev We pass message becasue we use that 
- [ok] recovery: the shared checker recovers each signature with ECDSA and requires the recovered address to be in the stored set; no ERC-1271 path
    {"source": "0x46b6eb7b883f02fb45079df9ee2a4f1ec16340e7", "file": "lib/ethier/contracts/crypto/SignatureChecker.sol", "line": 78, "has": "return signers.contains(ECDSA.recover(message, signature));"}
    found: lib/ethier/contracts/crypto/SignatureChecker.sol lines 78-78: return signers.contains(ECDSA.recover(message, signature));
- [ok] precompile: the recovery underneath is the ecrecover precompile call, which the change stops serving when the recovered account holds real code
    {"source": "0x46b6eb7b883f02fb45079df9ee2a4f1ec16340e7", "file": "lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol", "line": 152, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol lines 152-152: address signer = ecrecover(hash, v, r, s);
- [ok] delegate: the code's own note: deployed collection contracts delegate some of their functionality to this contract
    {"source": "0x46b6eb7b883f02fb45079df9ee2a4f1ec16340e7", "file": "src/AlbaDelegate.sol", "lines": [18, 19], "has": "Deployed collection contracts 'delegate' some of their functionality to this contract."}
    found: src/AlbaDelegate.sol lines 18-19: * For example, it allows for the management of mint signers and can construct the baseURI. * Deployed collection contrac
- [ok] grantrole: the contract's admin role grants and revokes roles, so the same key can also hand out the manager role
    {"source": "0x46b6eb7b883f02fb45079df9ee2a4f1ec16340e7", "file": "lib/openzeppelin-contracts/contracts/access/AccessControl.sol", "lines": [144, 144], "has": "function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {"}
    found: lib/openzeppelin-contracts/contracts/access/AccessControl.sol lines 144-144: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
