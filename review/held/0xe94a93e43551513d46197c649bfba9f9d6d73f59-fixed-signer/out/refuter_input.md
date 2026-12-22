# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Token sale's fixed KYC keys stop buyer claims if one takes real code

Contract: RC_KYC 0xe94a93e43551513d46197c649bfba9f9d6d73f59
Found by: ecrecover-caller-census · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0xe94a93e43551513d46197c649bfba9f9d6d73f59#code)

Why this severity: Buyer claims need one of two KYC keys fixed at deployment; if a key takes real code, its claims revert.

Not fixed by the amended EIP-8151: third-party

What happens: Tokens need a KYC signature from one of two keys fixed at deployment. The sale ended in 2018, but its owner can reopen it. A key that takes real code stops the claims it signs, reopened or not. Buyers submit those signatures and lose; the contract never calls the key, so they cannot make it vouch.

What the team can do: Keep both KYC signer accounts free of real code: the sale's signers are fixed at deployment.

Evidence:
- The [verified source](https://etherscan.io/address/0xe94a93e43551513d46197c649bfba9f9d6d73f59#code) recovers each KYC signature with ecrecover and accepts only two keys set in the constructor.
- The sale's [owner](https://etherscan.io/address/0x644a7ba576a1132765625133d311419b72570053) can call setTime to move the end time, which reopens the ended sale.

# Sentences of What happens

- what-1: Tokens need a KYC signature from one of two keys fixed at deployment.  (checks: ecdsa, keys-a, keys-b, constructor, release)
- what-2: The sale ended in 2018, but its owner can reopen it. A key that takes real code stops the claims it signs, reopened or not.  (checks: ended, endtime, set-time, onlyowner, owner, owner-code, ecdsa, claim-path, release)
- what-3: Buyers submit those signatures and lose; the contract never calls the key, so they cannot make it vouch.  (checks: buy-sender, ecdsa)

# Other parts and their checks

- evidence-1: checks ecdsa, keys-a, keys-b, constructor
- evidence-2: checks owner, owner-code, set-time, onlyowner, ended, endtime
- justification: checks ecdsa, keys-a, keys-b, constructor
- action: checks kyc-a-code, kyc-b-code, constructor, keys-a, keys-b
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] kyc-a: the first KYC key is trusted by the sale
    {"call": "0xe94a93e43551513d46197c649bfba9f9d6d73f59", "fn": "isKycSigner(address)(bool)", "args": ["0x9787295cdab28b6640bc7e7db52b447b56b1b1f0"], "is": true}
    found: True
- [ok] kyc-b: the second KYC key is trusted by the sale
    {"call": "0xe94a93e43551513d46197c649bfba9f9d6d73f59", "fn": "isKycSigner(address)(bool)", "args": ["0x3b3f379e49cd95937121567ee696db6657861fb0"], "is": true}
    found: True
- [ok] kyc-a-code: the first KYC key is a plain account with no code at the block
    {"code": "0x9787295cdab28b6640bc7e7db52b447b56b1b1f0", "is": "empty"}
    found: empty, 0 bytes
- [ok] kyc-b-code: the second KYC key is a plain account with no code at the block
    {"code": "0x3b3f379e49cd95937121567ee696db6657861fb0", "is": "empty"}
    found: empty, 0 bytes
- [ok] kyc-a-nonce: the first KYC key has sent no transaction, so it is presumed live
    {"nonce": "0x9787295cdab28b6640bc7e7db52b447b56b1b1f0", "is": 0}
    found: 0
- [ok] kyc-b-nonce: the second KYC key has sent no transaction, so it is presumed live
    {"nonce": "0x3b3f379e49cd95937121567ee696db6657861fb0", "is": 0}
    found: 0
- [ok] ecdsa: the KYC signature is recovered with ecrecover, with no call to the key's account
    {"source": "0xe94a93e43551513d46197c649bfba9f9d6d73f59", "file": "RC_KYC.sol", "line": 123, "has": "address signer = ecrecover(hash, _v, _r, _s);"}
    found: RC_KYC.sol lines 123-123 (the run's source cache): address signer = ecrecover(hash, _v, _r, _s);
- [ok] ecdsa-own: buyTokensFor recovers the buyer's own signature with ecrecover
    {"source": "0xe94a93e43551513d46197c649bfba9f9d6d73f59", "file": "RC_KYC.sol", "line": 110, "has": "address signer = ecrecover(hash, _bv, _br, _bs);"}
    found: RC_KYC.sol lines 110-110 (the run's source cache): address signer = ecrecover(hash, _bv, _br, _bs);
- [ok] keys-a: the first KYC key is set in the constructor
    {"source": "0xe94a93e43551513d46197c649bfba9f9d6d73f59", "file": "RC_KYC.sol", "line": 100, "has": "isKycSigner[0x9787295cdAb28b6640bc7e7db52b447B56b1b1f0] = true;"}
    found: RC_KYC.sol lines 100-100 (the run's source cache): isKycSigner[0x9787295cdAb28b6640bc7e7db52b447B56b1b1f0] = true; //ATOMAX KYC 1 SIGNER
- [ok] keys-b: the second KYC key is set in the constructor
    {"source": "0xe94a93e43551513d46197c649bfba9f9d6d73f59", "file": "RC_KYC.sol", "line": 101, "has": "isKycSigner[0x3b3f379e49cD95937121567EE696dB6657861FB0] = true;"}
    found: RC_KYC.sol lines 101-101 (the run's source cache): isKycSigner[0x3b3f379e49cD95937121567EE696dB6657861FB0] = true; //ATOMAX KYC 2 SIGNER
- [ok] constructor: the two keys are written in the constructor, which runs once at deployment
    {"source": "0xe94a93e43551513d46197c649bfba9f9d6d73f59", "file": "RC_KYC.sol", "lines": [99, 102], "has": "constructor() internal {"}
    found: RC_KYC.sol lines 99-102 (the run's source cache): constructor() internal { isKycSigner[0x9787295cdAb28b6640bc7e7db52b447B56b1b1f0] = true; //ATOMAX KYC 1 SIGNER isKycSign
- [ok] release: the tokens are released only after the KYC check in buyImplementation
    {"source": "0xe94a93e43551513d46197c649bfba9f9d6d73f59", "file": "RC_KYC.sol", "line": 132, "has": "return releaseTokensTo(_buyerAddress);"}
    found: RC_KYC.sol lines 132-132 (the run's source cache): return releaseTokensTo(_buyerAddress);
- [ok] buy-sender: buyTokens takes the KYC signature from the caller, who submits it
    {"source": "0xe94a93e43551513d46197c649bfba9f9d6d73f59", "file": "RC_KYC.sol", "line": 117, "has": "return buyImplementation(msg.sender, buyerId, maxAmount, v, r, s);"}
    found: RC_KYC.sol lines 117-117 (the run's source cache): return buyImplementation(msg.sender, buyerId, maxAmount, v, r, s);
- [ok] ended: the sale is ended at the block
    {"call": "0xe94a93e43551513d46197c649bfba9f9d6d73f59", "fn": "ended()(bool)", "is": true}
    found: True
- [ok] endtime: the sale's end time is 1,541,026,800, 31 October 2018
    {"call": "0xe94a93e43551513d46197c649bfba9f9d6d73f59", "fn": "endTime()(uint256)", "is": "1541026800"}
    found: 1541026800
- [ok] set-time: setTime sets a new end time when given one, for the sale's owner
    {"source": "0xe94a93e43551513d46197c649bfba9f9d6d73f59", "file": "RC_KYC.sol", "lines": [181, 183], "has": "function setTime(uint256 _newStart, uint256 _newEnd) public onlyTokenSaleOwner {"}
    found: RC_KYC.sol lines 181-183 (the run's source cache): function setTime(uint256 _newStart, uint256 _newEnd) public onlyTokenSaleOwner { if ( _newStart != 0 ) startTime = _newS
- [ok] onlyowner: only the token sale contract's owner can call setTime
    {"source": "0xe94a93e43551513d46197c649bfba9f9d6d73f59", "file": "RC_KYC.sol", "line": 177, "has": "require(msg.sender == tokenSaleContract.owner() );"}
    found: RC_KYC.sol lines 177-177 (the run's source cache): require(msg.sender == tokenSaleContract.owner() );
- [ok] owner: the sale contract's owner is 0x644A7ba5
    {"call": "0x8b850e007736b24f7a81ad776d3e7e0a5c6df4d7", "fn": "owner()(address)", "is": "0x644a7ba576a1132765625133d311419b72570053"}
    found: 0x644a7ba576a1132765625133d311419b72570053
- [ok] owner-code: the owner is a plain account, not a contract
    {"code": "0x644a7ba576a1132765625133d311419b72570053", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner-nonce: the owner account has sent transactions, so it is live
    {"nonce": "0x644a7ba576a1132765625133d311419b72570053", "min": 1}
    found: 65
- [ok] tokensale-slot: the sale's token sale contract is 0x8b850e00
    {"storage": "0xe94a93e43551513d46197c649bfba9f9d6d73f59", "slot": "0x2", "is": "0x0000000000000000000000008b850e007736b24f7a81ad776d3e7e0a5c6df4d7"}
    found: 0x0000000000000000000000008b850e007736b24f7a81ad776d3e7e0a5c6df4d7
- [ok] tokensale-addrc: the token sale contract has the addRC function of the source
    {"selector": "0x8b850e007736b24f7a81ad776d3e7e0a5c6df4d7", "fn": "addRC(address)"}
    found: 0x7c5d7980 present
- [ok] tokensale-rc: the token sale contract authorises this sale to send tokens
    {"call": "0x8b850e007736b24f7a81ad776d3e7e0a5c6df4d7", "fn": "rc(address)(bool)", "args": ["0xe94a93e43551513d46197c649bfba9f9d6d73f59"], "is": true}
    found: True
- [ok] no-1271a: the sale has no ERC-1271 function of that form
    {"selector": "0xe94a93e43551513d46197c649bfba9f9d6d73f59", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no-1271b: the sale has no ERC-1271 function of that form either
    {"selector": "0xe94a93e43551513d46197c649bfba9f9d6d73f59", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [ok] eth-balance: the sale holds no ether at the block
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xe94a93e43551513d46197c649bfba9f9d6d73f59"], "is": "0"}
    found: 0
- [ok] claim-path: buyImplementation runs the KYC check and reads no start or end time
    {"source": "0xe94a93e43551513d46197c649bfba9f9d6d73f59", "file": "RC_KYC.sol", "lines": [120, 134], "has": "require( isKycSigner[signer], \"isKycSigner[signer]\");"}
    found: RC_KYC.sol lines 120-134 (the run's source cache): function buyImplementation(address _buyerAddress, bytes32 _buyerId, uint256 _maxAmount, uint8 _v, bytes32 _r, bytes32 _s
