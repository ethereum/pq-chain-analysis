# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Akairo's relayed calls stop for holders whose accounts take real code

Contract: Akairo 0x0267bffd91eb1935dd75d6c359bc5f8b0f9c121c
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: 13 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x0267bffd91eb1935dd75d6c359bc5f8b0f9c121c#code)

Why this severity: The relay checks the signature with ecrecover; an account that takes real code stops verifying. Direct calls remain.

What happens: Akairo is a sold-out NFT collection; its sale flag is still on. A holder may sign for a relayer: executeMetaTransaction recovers the signature and requires it to match the named user. A holder whose account takes real code stops verifying; direct transfers and approvals take no signature.

What the team can do: Call the token's functions directly; the relayed path already forwards no ETH and stops verifying for accounts with real code.

Evidence:
- [executeMetaTransaction](https://etherscan.io/address/0x0267bffd91eb1935dd75d6c359bc5f8b0f9c121c#code) recovers the signature with ecrecover and requires it to equal the user named in the call.
- [A relayed mint](https://etherscan.io/address/0x0267bffd91eb1935dd75d6c359bc5f8b0f9c121c#code) forwards no ETH: with a valid signature it reverts at the price check; direct transfers need none.

# Sentences of What happens

- what-1: Akairo is a sold-out NFT collection; its sale flag is still on.  (checks: sold-out, sale-on, cap)
- what-2: A holder may sign for a relayer: executeMetaTransaction recovers the signature and requires it to match the named user.  (checks: relay-verify)
- what-3: A holder whose account takes real code stops verifying; direct transfers and approvals take no signature.  (checks: relay-verify, transfer-direct, approve-direct)

# Other parts and their checks

- evidence-1: checks relay-verify
- evidence-2: checks relay-call, relay-valid-sig, relay-mint, transfer-direct
- justification: checks relay-verify, transfer-direct, approve-direct
- action: checks relay-verify, relay-call, relay-mint
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] relay-verify: verify() compares the address ecrecover returns with the user named in the call
    {"source": "0x0267bffd91eb1935dd75d6c359bc5f8b0f9c121c", "file": "NativeMetaTransaction.sol", "lines": [92, 99], "has": "signer == ecrecover("}
    found: /contracts/common/meta-transactions/NativeMetaTransaction.sol lines 92-99: return signer == ecrecover( toTypedMessageHash(hashMetaTransaction(metaTx)), sigV, sigR, sigS );
- [ok] relay-call: the relayed call goes to the contract itself with no ETH attached
    {"source": "0x0267bffd91eb1935dd75d6c359bc5f8b0f9c121c", "file": "NativeMetaTransaction.sol", "lines": [56, 58], "has": "address(this).call("}
    found: /contracts/common/meta-transactions/NativeMetaTransaction.sol lines 56-58: (bool success, bytes memory returnData) = address(this).call( abi.encodePacked(functionSignature, userAddress) );
- [ok] mint-price: the mint requires the ETH sent with the call to cover the price
    {"source": "0x0267bffd91eb1935dd75d6c359bc5f8b0f9c121c", "file": "Akairo.sol", "lines": [69, 71], "has": "incorrect value sent"}
    found: /contracts/Akairo.sol lines 69-71: require(int256(msg.value) >= (int256(amount) - free) * int256(mintPriceInWei()), "incorrect value sent"); } else { requi
- [ok] relay-valid-sig: a relayed mint with a valid signature passes the signature check and fails at the inner call
    {"call": "0x0267bffd91eb1935dd75d6c359bc5f8b0f9c121c", "data": "0x0c53c51c00000000000000000000000054219a621bca1baa2157591e2e0bbc89c8898b2700000000000000000000000000000000000000000000000000000000000000a0ddde29660f5ae225f5c0e640cb87b87bcc92a5f6d9075e9eaec8456da2f3c13e797cf0d68468dd893210790c3bce3b33388b6ec20fb8506920b61f50f18d29ef000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000024a0712d68000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000", "reverts_with": "Function call not successful"}
    found: reverted (eth_call: {'message': 'execution reverted: Function call not successful', 'data': '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000)
- [ok] relay-mint: the calldata the relay hands over, a mint of one with no ETH, fails the price check
    {"call": "0x0267bffd91eb1935dd75d6c359bc5f8b0f9c121c", "data": "0xa0712d68000000000000000000000000000000000000000000000000000000000000000154219a621bca1baa2157591e2e0bbc89c8898b27", "from": "0x54219a621bca1baa2157591e2e0bbc89c8898b27", "reverts_with": "incorrect value sent"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: incorrect value sent', 'data': '0x08c379a00000000000000000000000000000000000000000000000000000000000000020)
- [ok] sale-on: the sale flag is on at the block
    {"call": "0x0267bffd91eb1935dd75d6c359bc5f8b0f9c121c", "fn": "isSaleActive()(bool)", "is": true}
    found: True
- [ok] sold-out: all 111 tokens of the 111 cap are minted at the block
    {"call": "0x0267bffd91eb1935dd75d6c359bc5f8b0f9c121c", "fn": "totalSupply()(uint256)", "is": 111}
    found: 111
- [ok] cap: the supply cap is 111, a constant in the code
    {"source": "0x0267bffd91eb1935dd75d6c359bc5f8b0f9c121c", "file": "ERC721Tradeable.sol", "line": 35, "has": "uint256 internal constant MAX_SUPPLY = 111;"}
    found: /contracts/ERC721Tradeable.sol lines 35-35: uint256 internal constant MAX_SUPPLY = 111;
- [ok] transfer-direct: transferFrom guards on ownership or approval, with no signature
    {"source": "0x0267bffd91eb1935dd75d6c359bc5f8b0f9c121c", "file": "ERC721.sol", "line": 156, "has": "require(_isApprovedOrOwner(_msgSender(), tokenId)"}
    found: @openzeppelin/contracts/token/ERC721/ERC721.sol lines 156-156: require(_isApprovedOrOwner(_msgSender(), tokenId), "ERC721: caller is not token owner nor approved");
- [ok] approve-direct: setApprovalForAll acts for the calling account, with no signature
    {"source": "0x0267bffd91eb1935dd75d6c359bc5f8b0f9c121c", "file": "ERC721.sol", "lines": [136, 138], "has": "_setApprovalForAll(_msgSender(), operator, approved);"}
    found: @openzeppelin/contracts/token/ERC721/ERC721.sol lines 136-138: function setApprovalForAll(address operator, bool approved) public virtual override { _setApprovalForAll(_msgSender(), o
