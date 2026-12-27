# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Mutation sale controller refuses buyers if its signer moves to real code

Contract: MutationController 0x649cbbfe821fd765dd62a2e6ede10bfc37c57a16
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x649cbbfe821fd765dd62a2e6ede10bfc37c57a16#code)

Why this severity: Breaks only if the signer moves to real code; the owner can replace the key first. Sales here now revert.

What happens: Buyers mint a Mutation here only with a signature from one stored signer key, recovered with ECDSA. The token now takes mints from another controller, so sales here revert unless its admin points back here. A signer moved to real code is refused; an EIP-7702 delegation still works.

What the team can do: Replace the signer with updateAuthorizedSigner before moving the signer's account to real code.

Evidence:
- [verifySignature](https://etherscan.io/address/0x649cbbfe821fd765dd62a2e6ede10bfc37c57a16#code) requires the recovered address to equal authorizedSigner, which the owner replaces with updateAuthorizedSigner.
- The [Mutation token](https://etherscan.io/address/0x77661cf15fbc9635a12bd038ecec705274eae2f9#readContract) names another address as its controller and refuses mints from this one.

# Sentences of What happens

- what-1: Buyers mint a Mutation here only with a signature from one stored signer key, recovered with ECDSA.  (checks: buy-verify, holder-verify, recover, compare, ecrecover, signer)
- what-2: The token now takes mints from another controller, so sales here revert unless its admin points back here.  (checks: token-controller, mint-refused, reopen, token-admin-live)
- what-3: A signer moved to real code is refused; an EIP-7702 delegation still works.  (checks: compare, signer-eoa)

# Other parts and their checks

- evidence-1: checks recover, compare, rotate, owner
- evidence-2: checks token-controller, mint-refused
- justification: checks compare, rotate, owner, owner-eoa, mint-refused
- action: checks rotate, owner, owner-eoa
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] buy-verify: buy checks the signature before minting
    {"source": "0x649cbbfe821fd765dd62a2e6ede10bfc37c57a16", "file": "contracts/MutationController.sol", "line": 196, "has": "verifySignature(_mutantName, _mutation, _signature);"}
    found: contracts/MutationController.sol lines 196-196 (the run's source cache): verifySignature(_mutantName, _mutation, _signature);
- [ok] holder-verify: buyAsHolder checks the signature before minting
    {"source": "0x649cbbfe821fd765dd62a2e6ede10bfc37c57a16", "file": "contracts/MutationController.sol", "line": 231, "has": "verifySignature(_mutantName, _mutation, _signature);"}
    found: contracts/MutationController.sol lines 231-231 (the run's source cache): verifySignature(_mutantName, _mutation, _signature);
- [ok] recover: the signer is recovered with ECDSA
    {"source": "0x649cbbfe821fd765dd62a2e6ede10bfc37c57a16", "file": "contracts/MutationController.sol", "line": 263, "has": "address recoveredSigner = ECDSA.recover(ethSignedMessageHash, _signature);"}
    found: contracts/MutationController.sol lines 263-263 (the run's source cache): address recoveredSigner = ECDSA.recover(ethSignedMessageHash, _signature);
- [ok] compare: the recovered address must equal the stored authorizedSigner, with no other branch
    {"source": "0x649cbbfe821fd765dd62a2e6ede10bfc37c57a16", "file": "contracts/MutationController.sol", "lines": [264, 267], "has": "recoveredSigner == authorizedSigner"}
    found: contracts/MutationController.sol lines 264-267 (the run's source cache): require( recoveredSigner == authorizedSigner, 'MutationController: Invalid signature' );
- [ok] ecrecover: ECDSA.recover calls the ecrecover precompile
    {"source": "0x649cbbfe821fd765dd62a2e6ede10bfc37c57a16", "file": "openzeppelin-solidity/contracts/cryptography/ECDSA.sol", "line": 67, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: openzeppelin-solidity/contracts/cryptography/ECDSA.sol lines 67-67 (the run's source cache): address signer = ecrecover(hash, v, r, s);
- [ok] rotate: the owner replaces the signer key
    {"source": "0x649cbbfe821fd765dd62a2e6ede10bfc37c57a16", "file": "contracts/MutationController.sol", "lines": [104, 106], "has": "function updateAuthorizedSigner(address _authorizedSigner) public onlyOwner {"}
    found: contracts/MutationController.sol lines 104-106 (the run's source cache): function updateAuthorizedSigner(address _authorizedSigner) public onlyOwner { authorizedSigner = _authorizedSigner; }
- [ok] owner: the owner is set
    {"call": "0x649cbbfe821fd765dd62a2e6ede10bfc37c57a16", "fn": "owner()(address)", "is": "0x9011eb570d1be09ea4d10f38c119dcdf29725c41"}
    found: 0x9011eb570d1be09ea4d10f38c119dcdf29725c41
- [ok] owner-eoa: the owner is a key that has sent transactions
    {"nonce": "0x9011eb570d1be09ea4d10f38c119dcdf29725c41", "min": 1626}
    found: 1626
- [ok] signer: the stored signer key at the block
    {"call": "0x649cbbfe821fd765dd62a2e6ede10bfc37c57a16", "fn": "authorizedSigner()(address)", "is": "0x023c51db075f4703ee306ddb65852904ba9568c1"}
    found: 0x023c51db075f4703ee306ddb65852904ba9568c1
- [ok] signer-eoa: the signer's account has no code at the block, so its signatures recover today
    {"code": "0x023c51db075f4703ee306ddb65852904ba9568c1", "is": "empty"}
    found: empty, 0 bytes
- [ok] token-controller: the token's controller is another address
    {"call": "0x77661cf15fbc9635a12bd038ecec705274eae2f9", "fn": "controller()(address)", "is": "0xe1cefd316b6a297f15324427ab647bb309c25767"}
    found: 0xe1cefd316b6a297f15324427ab647bb309c25767
- [ok] mint-refused: the token refuses a mint sent by this controller
    {"call": "0x77661cf15fbc9635a12bd038ecec705274eae2f9", "fn": "mint(address,uint256)()", "args": ["0x0000000000000000000000000000000000000001", 999999999], "from": "0x649cbbfe821fd765dd62a2e6ede10bfc37c57a16", "reverts_with": "MutationToken: You are not an admin or controller"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: MutationToken: You are not an admin or controller', 'data': '0x08c379a000000000000000000000000000000000000)
- [ok] reopen: the token's admin can set this address back as controller
    {"call": "0x77661cf15fbc9635a12bd038ecec705274eae2f9", "data": "0x06cb5b66000000000000000000000000649cbbfe821fd765dd62a2e6ede10bfc37c57a16", "from": "0x71e2fb3f1636c8d1996004febedc85e878b1dc44", "is": "0x"}
    found: 0x
- [ok] token-admin-live: the token's admin is a key that has sent transactions
    {"nonce": "0x71e2fb3f1636c8d1996004febedc85e878b1dc44", "min": 87}
    found: 87
