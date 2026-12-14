# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Public mints stop if its only signer's account takes real code

Contract: DfansPass 0x0534b77b1de94dba1737ed6097e529ce9f44bb9b
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x44ae27fbab10fe76ab0347be524feb522ad50f91#code)

Why this severity: Nothing breaks unless the signer moves its account to real code; the owner can add a new signer first.

What happens: Ten passes are published and none minted; the public mint takes a voucher signed by a key in the signer set, which holds one key, the owner's account. If that account takes real code, its vouchers are refused and public mints revert; an EIP-7702 delegation keeps working.

What the team can do: Add a new signer with addSigner before the owner's account, the only signer, moves to real code.

Evidence:
- The [verified source](https://etherscan.io/address/0x44ae27fbab10fe76ab0347be524feb522ad50f91#code) recovers each mint voucher with ECDSA and accepts it only from a key in the signer set.
- [addSigner](https://etherscan.io/address/0x44ae27fbab10fe76ab0347be524feb522ad50f91#code) adds a key and only the owner can call it; the owner is 0x8aa8f881fcd634f58f194bccc4697801f9b5eb23, an account with no code.
- [The pass](https://etherscan.io/address/0x0534b77b1de94dba1737ed6097e529ce9f44bb9b) has published ten tokens and minted none, is not paused, and holds no ETH.

# Sentences of What happens

- what-1: Ten passes are published and none minted; the public mint takes a voucher signed by a key in the signer set, which holds one key, the owner's account.  (checks: mint-sig, mint-sig-random, voucher, signers-len, signers-index, published, mint-0, mint-1, mint-2, mint-3, mint-4, mint-5, mint-6, mint-7, mint-8, mint-9, owner)
- what-2: If that account takes real code, its vouchers are refused and public mints revert; an EIP-7702 delegation keeps working.  (checks: voucher, ecdsa-op, ecdsa-zero, add-signer, owner-eoa, no-1271)

# Other parts and their checks

- evidence-1: checks voucher, ecdsa-op
- evidence-2: checks add-signer, owner, owner-eoa
- evidence-3: checks published, mint-0, mint-1, mint-2, mint-3, mint-4, mint-5, mint-6, mint-7, mint-8, mint-9, paused, eth-balance
- justification: checks voucher, add-signer, owner
- action: checks add-signer, owner, owner-eoa
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] clone-code: this address runs a 45-byte minimal proxy, not the pass code itself
    {"code": "0x0534b77b1de94dba1737ed6097e529ce9f44bb9b", "is": "contract", "bytes": 45}
    found: contract, 45 bytes
- [ok] clone-impl: the proxy's runtime code holds the DfansPass address it delegates to
    {"bytecode": "0x0534b77b1de94dba1737ed6097e529ce9f44bb9b", "has": "44ae27fbab10fe76ab0347be524feb522ad50f91"}
    found: present in 45 bytes
- [ok] mint-sig: publicMint checks a voucher while the fixed price is 0
    {"source": "0x44ae27fbab10fe76ab0347be524feb522ad50f91", "file": "contracts/DfansPass.sol", "lines": [140, 147], "has": "if (fixedPrice == 0){ SignatureChecker.requireValidSignature( signers, signaturePayload(to, nonce, price, _collectionId, 1), sig, usedMessages );"}
    found: /contracts/DfansPass.sol lines 140-147: if (fixedPrice == 0){ SignatureChecker.requireValidSignature( signers, signaturePayload(to, nonce, price, _collectionId,
- [ok] mint-sig-random: publicRandomMint checks the same voucher
    {"source": "0x44ae27fbab10fe76ab0347be524feb522ad50f91", "file": "contracts/DfansPass.sol", "lines": [198, 205], "has": "if (fixedPrice == 0){ SignatureChecker.requireValidSignature( signers, signaturePayload(to, nonce, price, _collectionId, n), sig, usedMessages );"}
    found: /contracts/DfansPass.sol lines 198-205: if (fixedPrice == 0){ SignatureChecker.requireValidSignature( signers, signaturePayload(to, nonce, price, _collectionId,
- [ok] voucher: a voucher counts only when ECDSA recovers a key in the signer set
    {"source": "0x44ae27fbab10fe76ab0347be524feb522ad50f91", "file": "contracts/utils/SignatureChecker.sol", "line": 78, "has": "return signers.contains(ECDSA.recover(message, signature));"}
    found: /contracts/utils/SignatureChecker.sol lines 78-78: return signers.contains(ECDSA.recover(message, signature));
- [ok] ecdsa-op: the check uses the ecrecover opcode, with no fixed gas and no ERC-1271
    {"source": "0x44ae27fbab10fe76ab0347be524feb522ad50f91", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "line": 152, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 152-152: address signer = ecrecover(hash, v, r, s);
- [ok] ecdsa-zero: a recovery that returns no address makes the call revert
    {"source": "0x44ae27fbab10fe76ab0347be524feb522ad50f91", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "lines": [152, 155], "has": "if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature); }"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 152-155: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature
- [ok] no-1271: the runtime code holds no ERC-1271 selector
    {"selector": "0x44ae27fbab10fe76ab0347be524feb522ad50f91", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] owner-added: every owner is added to the signer set
    {"source": "0x44ae27fbab10fe76ab0347be524feb522ad50f91", "file": "contracts/DfansPass.sol", "lines": [276, 279], "has": "signers.add(newOwner);"}
    found: /contracts/DfansPass.sol lines 276-279: function _transferOwnership(address newOwner) internal override { super._transferOwnership(newOwner); signers.add(newOwn
- [ok] add-signer: addSigner adds a key and only the owner can call it
    {"source": "0x44ae27fbab10fe76ab0347be524feb522ad50f91", "file": "contracts/DfansPass.sol", "lines": [283, 285], "has": "function addSigner(address signer) external onlyOwner { signers.add(signer); }"}
    found: /contracts/DfansPass.sol lines 283-285: function addSigner(address signer) external onlyOwner { signers.add(signer); }
- [ok] owner: the owner that can add signers is 0x8aa8f881
    {"call": "0x0534b77b1de94dba1737ed6097e529ce9f44bb9b", "fn": "owner()(address)", "is": "0x8aa8f881fcd634f58f194bccc4697801f9b5eb23"}
    found: 0x8aa8f881fcd634f58f194bccc4697801f9b5eb23
- [ok] owner-eoa: the owner's account has no code at the block
    {"code": "0x8aa8f881fcd634f58f194bccc4697801f9b5eb23", "is": "empty"}
    found: empty, 0 bytes
- [ok] signers-len: the signer set holds one address
    {"storage": "0x0534b77b1de94dba1737ed6097e529ce9f44bb9b", "slot": "0x000000000000000000000000000000000000000000000000000000000000000f", "is": 1}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] signers-index: the set's index maps the owner to position 1, so it is that one address
    {"storage": "0x0534b77b1de94dba1737ed6097e529ce9f44bb9b", "slot": "0xc77e9513e2c76b1d4ca49c7fca695d60a93c4384065d7ad2f8d74464c7881daf", "is": 1}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] fixed-price: the fixed price is 0, so the voucher is required
    {"call": "0x0534b77b1de94dba1737ed6097e529ce9f44bb9b", "fn": "fixedPrice()(uint256)", "is": 0}
    found: 0
- [ok] paused: the contract is not paused
    {"call": "0x0534b77b1de94dba1737ed6097e529ce9f44bb9b", "fn": "paused()(bool)", "is": false}
    found: False
- [ok] published: ten passes are published
    {"call": "0x0534b77b1de94dba1737ed6097e529ce9f44bb9b", "fn": "totalPublished()(uint256)", "is": 10}
    found: 10
- [ok] mint-0: pass 0 has not been minted
    {"call": "0x0534b77b1de94dba1737ed6097e529ce9f44bb9b", "fn": "ownerOf(uint256)(address)", "args": ["0"], "reverts_with": "ERC721: invalid token ID"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: ERC721: invalid token ID', 'data': '0x08c379a0000000000000000000000000000000000000000000000000000000000000)
- [ok] mint-1: pass 1 has not been minted
    {"call": "0x0534b77b1de94dba1737ed6097e529ce9f44bb9b", "fn": "ownerOf(uint256)(address)", "args": ["1"], "reverts_with": "ERC721: invalid token ID"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: ERC721: invalid token ID', 'data': '0x08c379a0000000000000000000000000000000000000000000000000000000000000)
- [ok] mint-2: pass 2 has not been minted
    {"call": "0x0534b77b1de94dba1737ed6097e529ce9f44bb9b", "fn": "ownerOf(uint256)(address)", "args": ["2"], "reverts_with": "ERC721: invalid token ID"}
    found: reverted (eth_call: {'data': '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001845)
- [ok] mint-3: pass 3 has not been minted
    {"call": "0x0534b77b1de94dba1737ed6097e529ce9f44bb9b", "fn": "ownerOf(uint256)(address)", "args": ["3"], "reverts_with": "ERC721: invalid token ID"}
    found: reverted (eth_call: {'message': 'execution reverted: ERC721: invalid token ID', 'data': '0x08c379a000000000000000000000000000000000000000000000000000000000000000200000000)
- [ok] mint-4: pass 4 has not been minted
    {"call": "0x0534b77b1de94dba1737ed6097e529ce9f44bb9b", "fn": "ownerOf(uint256)(address)", "args": ["4"], "reverts_with": "ERC721: invalid token ID"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: ERC721: invalid token ID', 'data': '0x08c379a0000000000000000000000000000000000000000000000000000000000000)
- [ok] mint-5: pass 5 has not been minted
    {"call": "0x0534b77b1de94dba1737ed6097e529ce9f44bb9b", "fn": "ownerOf(uint256)(address)", "args": ["5"], "reverts_with": "ERC721: invalid token ID"}
    found: reverted (eth_call: {'data': '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001845)
- [ok] mint-6: pass 6 has not been minted
    {"call": "0x0534b77b1de94dba1737ed6097e529ce9f44bb9b", "fn": "ownerOf(uint256)(address)", "args": ["6"], "reverts_with": "ERC721: invalid token ID"}
    found: reverted (eth_call: {'message': 'execution reverted: ERC721: invalid token ID', 'data': '0x08c379a000000000000000000000000000000000000000000000000000000000000000200000000)
- [ok] mint-7: pass 7 has not been minted
    {"call": "0x0534b77b1de94dba1737ed6097e529ce9f44bb9b", "fn": "ownerOf(uint256)(address)", "args": ["7"], "reverts_with": "ERC721: invalid token ID"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: ERC721: invalid token ID', 'data': '0x08c379a0000000000000000000000000000000000000000000000000000000000000)
- [ok] mint-8: pass 8 has not been minted
    {"call": "0x0534b77b1de94dba1737ed6097e529ce9f44bb9b", "fn": "ownerOf(uint256)(address)", "args": ["8"], "reverts_with": "ERC721: invalid token ID"}
    found: reverted (eth_call: {'data': '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001845)
- [ok] mint-9: pass 9 has not been minted
    {"call": "0x0534b77b1de94dba1737ed6097e529ce9f44bb9b", "fn": "ownerOf(uint256)(address)", "args": ["9"], "reverts_with": "ERC721: invalid token ID"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: ERC721: invalid token ID', 'data': '0x08c379a0000000000000000000000000000000000000000000000000000000000000)
- [ok] voucher-required: a mint with a key outside the set reverts at the voucher check
    {"call": "0x0534b77b1de94dba1737ed6097e529ce9f44bb9b", "fn": "publicMint(address,uint256,uint256,string,bytes)()", "args": ["0x0000000000000000000000000000000000000001", "0", "0", "x", "0xd609e6e7c720db71c044bdbd7d1ad85f37fa91dcc413518a22cfd01fc6a25814305fb603a83166612b88ca556a33e447e6bb851df962e7f2c59411f0e5e0b2d11b"], "from": "0x2c7536e3605d9c16a7a3d7b1898e529396a65c23", "reverts_with": "SignatureChecker: Invalid signature"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: SignatureChecker: Invalid signature', 'data': '0x08c379a00000000000000000000000000000000000000000000000000)
- [ok] voucher-mints: with a test key in the set, its voucher mints pass 0
    {"call": "0x0534b77b1de94dba1737ed6097e529ce9f44bb9b", "fn": "publicMint(address,uint256,uint256,string,bytes)()", "args": ["0x0000000000000000000000000000000000000001", "0", "0", "x", "0xd609e6e7c720db71c044bdbd7d1ad85f37fa91dcc413518a22cfd01fc6a25814305fb603a83166612b88ca556a33e447e6bb851df962e7f2c59411f0e5e0b2d11b"], "from": "0x2c7536e3605d9c16a7a3d7b1898e529396a65c23", "is": "0x", "override": {"0x0534b77b1de94dba1737ed6097e529ce9f44bb9b": {"stateDiff": {"0x2cd7ab622c5ae236a5cbd920ceb85aabba14b6137bb96f3c19ca57f14bd9408c": "0x0000000000000000000000000000000000000000000000000000000000000001"}}}}
    found: 
- [ok] eth-balance: the contract holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x0534b77b1de94dba1737ed6097e529ce9f44bb9b"], "is": 0}
    found: 0
- [ok] safe-mint: the owner can mint without a voucher
    {"source": "0x44ae27fbab10fe76ab0347be524feb522ad50f91", "file": "contracts/DfansPass.sol", "lines": [100, 104], "has": "function safeMint(address to, uint256 tokenId) public onlyOwner {"}
    found: /contracts/DfansPass.sol lines 100-104: function safeMint(address to, uint256 tokenId) public onlyOwner { // public mint must after the token being published re
- [ok] safe-batch-mint: the owner can batch-mint without a voucher
    {"source": "0x44ae27fbab10fe76ab0347be524feb522ad50f91", "file": "contracts/DfansPass.sol", "lines": [106, 115], "has": "function safeBatchMint(address to, uint256[] calldata tokenIds) public onlyOwner {"}
    found: /contracts/DfansPass.sol lines 106-115: function safeBatchMint(address to, uint256[] calldata tokenIds) public onlyOwner { // simple loop for safe mint for (uin
- [ok] set-fixed-price: the owner can set a fixed price that skips the voucher
    {"source": "0x44ae27fbab10fe76ab0347be524feb522ad50f91", "file": "contracts/DfansPass.sol", "lines": [267, 269], "has": "function setFixedPrice(uint256 newPrice) external onlyOwner {"}
    found: /contracts/DfansPass.sol lines 267-269: function setFixedPrice(uint256 newPrice) external onlyOwner { fixedPrice = newPrice; }
- [ok] safe-publish: the owner can publish more passes while the contract is unpaused
    {"source": "0x44ae27fbab10fe76ab0347be524feb522ad50f91", "file": "contracts/DfansPass.sol", "lines": [248, 253], "has": "function safePublish(uint256 quantity, uint256 price) public whenNotPaused onlyOwner {"}
    found: /contracts/DfansPass.sol lines 248-253: function safePublish(uint256 quantity, uint256 price) public whenNotPaused onlyOwner { require(quantity > 0, "quantity m
- [ok] impl-owner: the implementation is a contract of its own with a different owner
    {"call": "0x44ae27fbab10fe76ab0347be524feb522ad50f91", "fn": "owner()(address)", "is": "0x2d6a93269be4e2b499630efa65044f0e751938dd"}
    found: 0x2d6a93269be4e2b499630efa65044f0e751938dd
- [ok] dormant: ten passes were already published at block 18,000,000
    {"call": "0x0534b77b1de94dba1737ed6097e529ce9f44bb9b", "fn": "totalPublished()(uint256)", "is": 10, "at": 18000000}
    found: 10
