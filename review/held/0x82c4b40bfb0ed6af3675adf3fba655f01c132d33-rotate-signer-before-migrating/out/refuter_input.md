# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Hinkal access token owner loses signed approvals if it moves to real code

Contract: AccessToken 0x82c4b40bfb0ed6af3675adf3fba655f01c132d33 · project hinkal
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x82c4b40bfb0ed6af3675adf3fba655f01c132d33#code)

Why this severity: Breaks only if the owner moves its account to real code; the owner still adds tokens by a direct call.

What happens: Hinkal's AccessToken lets a user add an access token with a signature that ECDSA must recover to the owner. If the owner's account takes real code, those signatures stop counting; the owner can still add tokens directly. The owner today holds an EIP-7702 delegation, which keeps working.

What the team can do: Before the owner account takes real code, add access tokens with approveTokens or hand ownership to a new signing key.

Evidence:
- [addToken](https://etherscan.io/address/0x82c4b40bfb0ed6af3675adf3fba655f01c132d33#code) recovers the signer with ECDSA and requires it to equal owner().
- [approveTokens](https://etherscan.io/address/0x82c4b40bfb0ed6af3675adf3fba655f01c132d33#code) lets the owner add access tokens directly, with no signature.

# Sentences of What happens

- what-1: Hinkal's AccessToken lets a user add an access token with a signature that ECDSA must recover to the owner.  (checks: recover, compare, team, storage-link)
- what-2: If the owner's account takes real code, those signatures stop counting; the owner can still add tokens directly.  (checks: compare, no-1271, approve)
- what-3: The owner today holds an EIP-7702 delegation, which keeps working.  (checks: owner, owner-code, owner-nonce)

# Other parts and their checks

- evidence-1: checks recover, compare
- evidence-2: checks approve
- justification: checks recover, compare, approve
- action: checks approve, transfer, owner
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"project": "hinkal"}

# The author's checks, as run

- [ok] recover: the signature is recovered with ECDSA over (v, r, s)
    {"source": "0x82c4b40bfb0ed6af3675adf3fba655f01c132d33", "file": "contracts/Signer.sol", "lines": [43, 48], "has": "ECDSA.tryRecover("}
    found: contracts/Signer.sol lines 43-48: (address addr, ECDSA.RecoverError err) = ECDSA.tryRecover( ethSignedMessageHash, signatureData.v, signatureData.r, signa
- [ok] compare: addToken requires the recovered address to equal the owner, then inserts the access token
    {"source": "0x82c4b40bfb0ed6af3675adf3fba655f01c132d33", "file": "contracts/AccessToken/AccessToken.sol", "lines": [98, 106], "has": "signer == owner()"}
    found: contracts/AccessToken/AccessToken.sol lines 98-106: address signer = recoverSigner(ethSignedMessageHash, signatureData); require( signer == owner(), "Signature must be sign
- [ok] approve: the owner inserts access tokens directly, with no signature
    {"source": "0x82c4b40bfb0ed6af3675adf3fba655f01c132d33", "file": "contracts/AccessToken/AccessToken.sol", "lines": [183, 192], "has": "function approveTokens("}
    found: contracts/AccessToken/AccessToken.sol lines 183-192: function approveTokens( AccessTokenWithAddress[] calldata accessObjects ) external onlyOwner { for (uint256 i = 0; i < a
- [ok] transfer: the owner can hand ownership to a new account
    {"source": "0x82c4b40bfb0ed6af3675adf3fba655f01c132d33", "file": "@openzeppelin/contracts/access/Ownable2Step.sol", "lines": [35, 38], "has": "function transferOwnership(address newOwner) public virtual override onlyOwner {"}
    found: @openzeppelin/contracts/access/Ownable2Step.sol lines 35-38: function transferOwnership(address newOwner) public virtual override onlyOwner { _pendingOwner = newOwner; emit Ownershi
- [ok] owner: the owner whose signature addToken requires
    {"call": "0x82c4b40bfb0ed6af3675adf3fba655f01c132d33", "fn": "owner()(address)", "is": "0xc2212d2033f3bf0fdb9f11fa13fe6a260aa76d5d"}
    found: 0xc2212d2033f3bf0fdb9f11fa13fe6a260aa76d5d
- [ok] owner-code: the owner account holds an EIP-7702 delegation, not real code
    {"code": "0xc2212d2033f3bf0fdb9f11fa13fe6a260aa76d5d", "is": "delegation"}
    found: delegation, 23 bytes, delegated to 0xab6363ebc7b2b769938eaa22909da533a9f1ee52
- [ok] owner-nonce: the owner account is live and has sent transactions
    {"nonce": "0xc2212d2033f3bf0fdb9f11fa13fe6a260aa76d5d", "min": 739}
    found: 739
- [ok] storage-link: the access token storage names this address as its access token contract
    {"call": "0x92a60b638618e472e1474ff60871a9fb09827bc4", "fn": "accessTokenContract()(address)", "is": "0x82c4b40bfb0ed6af3675adf3fba655f01c132d33"}
    found: 0x82c4b40bfb0ed6af3675adf3fba655f01c132d33
- [ok] no-1271: the code never asks a signer through ERC-1271
    {"selector": "0x82c4b40bfb0ed6af3675adf3fba655f01c132d33", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no-1271-legacy: the code never asks a signer through the legacy ERC-1271 interface
    {"selector": "0x82c4b40bfb0ed6af3675adf3fba655f01c132d33", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [ok] team: the verified source names Hinkal as the owner of this contract's code
    {"source": "0x82c4b40bfb0ed6af3675adf3fba655f01c132d33", "file": "contracts/OwnerHinkal.sol", "line": 6, "has": "contract OwnerHinkal is Ownable2Step {"}
    found: contracts/OwnerHinkal.sol lines 6-6: contract OwnerHinkal is Ownable2Step {
