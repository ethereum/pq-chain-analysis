# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Holders whose accounts take real code lose the signed relay path

Contract: Grail 0x83ec6efb1bc4f479cb4161eb8217ac6ea7759135 · project grailers
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: 13 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x83ec6efb1bc4f479cb4161eb8217ac6ea7759135#code)

Why this severity: The relay trusts ecrecover alone; the same acts stay open by direct call, so real code costs a holder only the relay.

What happens: A holder signs, a relayer submits it, and the contract checks the signature and runs the function as the holder. A holder whose account takes real code loses this relayed path; a direct call from the holder still works, and an EIP-7702 delegation still recovers. All 269 tokens are minted.

What the team can do: Tell holders that an account that takes real code can no longer relay signed calls; it keeps transfers and approvals by direct call.

Evidence:
- [executeMetaTransaction in the verified source](https://etherscan.io/address/0x83ec6efb1bc4f479cb4161eb8217ac6ea7759135#code) requires ecrecover's result to equal the user named in the call, then runs that call on the contract itself.
- A direct call needs no signature: the [token code](https://etherscan.io/address/0x83ec6efb1bc4f479cb4161eb8217ac6ea7759135#code) allows a transfer to the caller that owns or is approved for the token.

# Sentences of What happens

- what-1: A holder signs, a relayer submits it, and the contract checks the signature and runs the function as the holder.  (checks: relay, recover, runas, caller)
- what-2: A holder whose account takes real code loses this relayed path; a direct call from the holder still works, and an EIP-7702 delegation still recovers.  (checks: recover, caller, direct)
- what-3: All 269 tokens are minted.  (checks: supply, cap)

# Other parts and their checks

- evidence-1: checks relay, recover, runas
- evidence-2: checks direct, caller
- justification: checks relay, recover, caller, direct
- action: checks recover, caller, direct
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"project": "grailers"}

# The author's checks, as run

- [ok] relay: the relayed call runs only when the user's signature verifies
    {"source": "0x83ec6efb1bc4f479cb4161eb8217ac6ea7759135", "file": "contracts/common/meta-transactions/NativeMetaTransaction.sol", "lines": [46, 49], "has": "verify(userAddress, metaTx, sigR, sigS, sigV)"}
    found: contracts/common/meta-transactions/NativeMetaTransaction.sol lines 46-49: require( verify(userAddress, metaTx, sigR, sigS, sigV), "Signer and signature do not match" );
- [ok] recover: the relay compares ecrecover's result with the user named in the call; no ERC-1271 branch exists on this path
    {"source": "0x83ec6efb1bc4f479cb4161eb8217ac6ea7759135", "file": "contracts/common/meta-transactions/NativeMetaTransaction.sol", "lines": [96, 104], "has": "signer == ecrecover( toTypedMessageHash(hashMetaTransaction(metaTx)), sigV, sigR, sigS );"}
    found: contracts/common/meta-transactions/NativeMetaTransaction.sol lines 96-104: require(signer != address(0), "NativeMetaTransaction: INVALID_SIGNER"); return signer == ecrecover( toTypedMessageHash(h
- [ok] runas: after the signature verifies, the relay runs the named function on this contract with the user's address appended
    {"source": "0x83ec6efb1bc4f479cb4161eb8217ac6ea7759135", "file": "contracts/common/meta-transactions/NativeMetaTransaction.sol", "lines": [61, 64], "has": "(bool success, bytes memory returnData) = address(this).call( abi.encodePacked(functionSignature, userAddress) );"}
    found: contracts/common/meta-transactions/NativeMetaTransaction.sol lines 61-64: (bool success, bytes memory returnData) = address(this).call( abi.encodePacked(functionSignature, userAddress) ); requir
- [ok] caller: the appended address is read only inside the relay; any direct call is read as its own msg.sender
    {"source": "0x83ec6efb1bc4f479cb4161eb8217ac6ea7759135", "file": "contracts/common/meta-transactions/ContentMixin.sol", "lines": [11, 23], "has": "sender = payable(msg.sender);"}
    found: contracts/common/meta-transactions/ContentMixin.sol lines 11-23: if (msg.sender == address(this)) { bytes memory array = msg.data; uint256 index = msg.data.length; assembly { // Load th
- [ok] direct: a transfer is allowed to the caller that owns or is approved for the token, with no signature, so a holder's own account can always call it
    {"source": "0x83ec6efb1bc4f479cb4161eb8217ac6ea7759135", "file": "@openzeppelin/contracts/token/ERC721/ERC721.sol", "line": 158, "has": "require(_isApprovedOrOwner(_msgSender(), tokenId), \"ERC721: transfer caller is not owner nor approved\");"}
    found: @openzeppelin/contracts/token/ERC721/ERC721.sol lines 158-158: require(_isApprovedOrOwner(_msgSender(), tokenId), "ERC721: transfer caller is not owner nor approved");
- [ok] erc1271: the deployed code holds no ERC-1271 signature check, so a holder with code is never asked for a signature that way
    {"selector": "0x83ec6efb1bc4f479cb4161eb8217ac6ea7759135", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [ok] code: the address runs the verified contract itself, no proxy and no delegation
    {"code": "0x83ec6efb1bc4f479cb4161eb8217ac6ea7759135", "is": "contract", "bytes": 23345}
    found: contract, 23,345 bytes
- [ok] supply: 269 tokens exist at the block
    {"call": "0x83ec6efb1bc4f479cb4161eb8217ac6ea7759135", "fn": "totalSupply()(uint256)", "is": 269}
    found: 269
- [ok] cap: the cap is 269, so the full supply is minted
    {"call": "0x83ec6efb1bc4f479cb4161eb8217ac6ea7759135", "fn": "maxSupply()(uint256)", "is": 269}
    found: 269
- [ok] flag: the sale flag is still on at the block even though the supply is minted out
    {"call": "0x83ec6efb1bc4f479cb4161eb8217ac6ea7759135", "fn": "salePublicIsActive()(bool)", "is": true}
    found: True
- [ok] team: the contract's own metadata points at grailers.com
    {"source": "0x83ec6efb1bc4f479cb4161eb8217ac6ea7759135", "file": "contracts/Grail.sol", "line": 47, "has": "baseTokenURI = \"https://grailers.com/api/grail/1/meta/\";"}
    found: contracts/Grail.sol lines 47-47: baseTokenURI = "https://grailers.com/api/grail/1/meta/";
