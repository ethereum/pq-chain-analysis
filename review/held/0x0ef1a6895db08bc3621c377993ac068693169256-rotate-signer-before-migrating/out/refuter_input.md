# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
IAMSLOTH mint signer must be replaced before its account takes real code

Contract: IAMSLOTHMintController 0x0ef1a6895db08bc3621c377993ac068693169256
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x62cfdb6dd41189bdbc93fe0ecc2dfb136b844e46#code)

Why this severity: Breaks only if the signer's account takes real code; the owner can set a new signer first.

What happens: This controller sells IAMSLOTH NFTs to listed buyers only with a pass signed by one stored key, checked with ECDSA. Its sales ended in 2023 and all 2,769 are minted; the owner can reopen them. If the signer's account takes real code, list sales fail until the owner sets a new key.

What the team can do: Set a new signer with setDesignatedSigner before moving the current signer's account to real code.

Evidence:
- The [verified source](https://etherscan.io/address/0x62cfdb6dd41189bdbc93fe0ecc2dfb136b844e46#code) recovers each pass with ECDSA and requires the stored signer.
- The [owner](https://etherscan.io/address/0x68669fbc8c551a639a5d64ba571808589cf52094), an account without code, can replace the signer with setDesignatedSigner.

# Sentences of What happens

- what-1: This controller sells IAMSLOTH NFTs to listed buyers only with a pass signed by one stored key, checked with ECDSA.  (checks: recover, compare, signer, signer-code)
- what-2: Its sales ended in 2023 and all 2,769 are minted; the owner can reopen them.  (checks: wl-window, pb-window, max, supply, soldout, setmax, setwl, owner, can-mint)
- what-3: If the signer's account takes real code, list sales fail until the owner sets a new key.  (checks: recover, compare, setter)

# Other parts and their checks

- evidence-1: checks recover, compare
- evidence-2: checks setter, owner, owner-eoa
- justification: checks recover, compare, setter, owner, owner-eoa, owner-nonce
- action: checks setter, owner, owner-eoa, owner-nonce
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] recover: a pass is recovered with ECDSA only
    {"source": "0x62cfdb6dd41189bdbc93fe0ecc2dfb136b844e46", "file": "contracts/utils/WhiteListSigner.sol", "line": 58, "has": "return ECDSAUpgradeable.recover(digest, _whitelist.signature);"}
    found: contracts/utils/WhiteListSigner.sol lines 58-58: return ECDSAUpgradeable.recover(digest, _whitelist.signature);
- [ok] compare: the list mint requires the recovered address to be the stored signer
    {"source": "0x62cfdb6dd41189bdbc93fe0ecc2dfb136b844e46", "file": "contracts/IAMSLOTHMintController.sol", "line": 208, "has": "require(getSigner(_whitelist) == designatedSigner, \"!Signer\");"}
    found: contracts/IAMSLOTHMintController.sol lines 208-208: require(getSigner(_whitelist) == designatedSigner, "!Signer");
- [ok] setter: the owner replaces the stored signer
    {"source": "0x62cfdb6dd41189bdbc93fe0ecc2dfb136b844e46", "file": "contracts/IAMSLOTHMintController.sol", "lines": [304, 307], "has": "function setDesignatedSigner(address _signer) external onlyOwner {"}
    found: contracts/IAMSLOTHMintController.sol lines 304-307: function setDesignatedSigner(address _signer) external onlyOwner { require(_signer != address(0), "Invalid Address Provi
- [ok] signer: the stored signer at the block
    {"call": "0x0ef1a6895db08bc3621c377993ac068693169256", "fn": "designatedSigner()(address)", "is": "0xa4cc419db3f709b2e2f3f9eb06b6cec14dedddc6"}
    found: 0xa4cc419db3f709b2e2f3f9eb06b6cec14dedddc6
- [ok] signer-code: the signer's account has no code yet
    {"code": "0xa4cc419db3f709b2e2f3f9eb06b6cec14dedddc6", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner: the owner that can call the setters
    {"call": "0x0ef1a6895db08bc3621c377993ac068693169256", "fn": "owner()(address)", "is": "0x68669fbc8c551a639a5d64ba571808589cf52094"}
    found: 0x68669fbc8c551a639a5d64ba571808589cf52094
- [ok] owner-eoa: the owner is an account without code
    {"code": "0x68669fbc8c551a639a5d64ba571808589cf52094", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner-nonce: the owner has sent 39 transactions
    {"nonce": "0x68669fbc8c551a639a5d64ba571808589cf52094", "is": 39}
    found: 39
- [ok] wl-window: the list sale window ended on 2023-04-25
    {"call": "0x0ef1a6895db08bc3621c377993ac068693169256", "fn": "WL()(uint256,uint256,uint256,uint256,uint256)", "is": [1682431200, 1682436600, 2, 3369, 39000000000000000]}
    found: 1682431200, 1682436600, 2, 3369, 39000000000000000
- [ok] pb-window: the public sale window ended in August 2023
    {"call": "0x0ef1a6895db08bc3621c377993ac068693169256", "fn": "PB()(uint256,uint256,uint256,uint256,uint256)", "is": [1682436600, 1691076600, 500, 3453, 20000000000000000]}
    found: 1682436600, 1691076600, 500, 3453, 20000000000000000
- [ok] max: the controller's supply cap
    {"call": "0x0ef1a6895db08bc3621c377993ac068693169256", "fn": "maxSupply()(uint256)", "is": 2769}
    found: 2769
- [ok] supply: the NFT has minted the whole cap
    {"call": "0x9af0e7a3cc886f297fc62ce93ff4d855138e4377", "fn": "totalSupply()(uint256)", "is": 2769}
    found: 2769
- [ok] soldout: a list mint reverts as sold out before any signature is checked
    {"call": "0x0ef1a6895db08bc3621c377993ac068693169256", "data": "0xe62bdc32000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000", "reverts_with": "Sold out"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Sold out', 'data': '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000000000000)
- [ok] setmax: the owner can raise the supply cap
    {"source": "0x62cfdb6dd41189bdbc93fe0ecc2dfb136b844e46", "file": "contracts/IAMSLOTHMintController.sol", "lines": [313, 316], "has": "function setMaxSupply(uint256 _supply) external onlyOwner {"}
    found: contracts/IAMSLOTHMintController.sol lines 313-316: function setMaxSupply(uint256 _supply) external onlyOwner { require(IAmSloth.totalSupply() <= _supply, "Total Supply Exc
- [ok] setwl: the owner can set a new list sale window
    {"source": "0x62cfdb6dd41189bdbc93fe0ecc2dfb136b844e46", "file": "contracts/IAMSLOTHMintController.sol", "lines": [388, 404], "has": "function setWLConditions("}
    found: contracts/IAMSLOTHMintController.sol lines 388-404: function setWLConditions( uint256 _startTime, uint256 _endTime, uint256 _multiplier, uint256 _maxAvailable, uint256 _pri
- [ok] can-mint: the NFT still accepts a mint from this controller
    {"call": "0x9af0e7a3cc886f297fc62ce93ff4d855138e4377", "data": "0x40c10f1900000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001", "from": "0x0ef1a6895db08bc3621c377993ac068693169256", "is": "0x"}
    found: 0x
- [ok] not-controller: the NFT refuses mints from other addresses
    {"call": "0x9af0e7a3cc886f297fc62ce93ff4d855138e4377", "data": "0x40c10f1900000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001", "from": "0x0000000000000000000000000000000000000002", "reverts_with": "Not a Controller"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Not a Controller', 'data': '0x08c379a000000000000000000000000000000000000000000000000000000000000000200000)
