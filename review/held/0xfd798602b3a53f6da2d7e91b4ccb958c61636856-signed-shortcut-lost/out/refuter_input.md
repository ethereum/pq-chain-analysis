# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
WenMint LaunchPass holders whose accounts take real code lose relayed calls

Contract: WenMint_LaunchPass 0xfd798602b3a53f6da2d7e91b4ccb958c61636856
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xfd798602b3a53f6da2d7e91b4ccb958c61636856#code)

Why this severity: A holder loses only the relayed call, and only by moving its account to real code; direct calls still work.

What happens: WenMint_LaunchPass is an NFT collection with 98 of 100 passes minted and a closed sale. A holder or the owner can act through a relayed ECDSA-signed call or by calling the contract directly. A signer whose account takes real code loses the relayed call; an EIP-7702 delegation keeps working.

What the team can do: Tell holders and the owner that relayed calls stop once their account takes real code; direct calls keep working.

Evidence:
- [executeMetaTransaction](https://etherscan.io/address/0xfd798602b3a53f6da2d7e91b4ccb958c61636856#code) recovers the signer with ecrecover and requires it to equal the user the call names; it never asks the signer's account.
- [transferFrom](https://etherscan.io/address/0xfd798602b3a53f6da2d7e91b4ccb958c61636856#code) checks only the caller, so a holder's direct call needs no signature; 98 of the 100 passes exist and the sale is closed.

# Sentences of What happens

- what-1: WenMint_LaunchPass is an NFT collection with 98 of 100 passes minted and a closed sale.  (checks: supply, maxsupply, sale-closed)
- what-2: A holder or the owner can act through a relayed ECDSA-signed call or by calling the contract directly.  (checks: relay-fn, entry-verify, recover, domain, owner-acct, who-relay, who-direct, transfer-fn)
- what-3: A signer whose account takes real code loses the relayed call; an EIP-7702 delegation keeps working.  (checks: recover, eip8151, no-1271, who-direct)

# Other parts and their checks

- evidence-1: checks entry-verify, recover, no-1271, no-1271-legacy
- evidence-2: checks transfer-fn, who-direct, supply, maxsupply, sale-closed
- justification: checks recover, no-1271, who-direct, transfer-fn
- action: checks recover, no-1271, who-direct, transfer-fn, owner-acct
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] relay-fn: the code has the relayed-call entry
    {"selector": "0xfd798602b3a53f6da2d7e91b4ccb958c61636856", "fn": "executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)"}
    found: 0x0c53c51c present
- [ok] entry-verify: every relayed call first requires the signature check for the user it names
    {"source": "0xfd798602b3a53f6da2d7e91b4ccb958c61636856", "file": "contracts/common/meta-transactions/NativeMetaTransaction.sol", "lines": [46, 49], "has": "verify(userAddress, metaTx, sigR, sigS, sigV)"}
    found: /contracts/common/meta-transactions/NativeMetaTransaction.sol lines 46-49: require( verify(userAddress, metaTx, sigR, sigS, sigV), "Signer and signature do not match" );
- [ok] recover: the relay recovers the signer with ECDSA and requires it to equal the user the call names
    {"source": "0xfd798602b3a53f6da2d7e91b4ccb958c61636856", "file": "contracts/common/meta-transactions/NativeMetaTransaction.sol", "lines": [97, 104], "has": "signer == ecrecover("}
    found: /contracts/common/meta-transactions/NativeMetaTransaction.sol lines 97-104: return signer == ecrecover( toTypedMessageHash(hashMetaTransaction(metaTx)), sigV, sigR, sigS );
- [ok] relay-exec: on a match the relay calls itself with the named function and the user's address appended
    {"source": "0xfd798602b3a53f6da2d7e91b4ccb958c61636856", "file": "contracts/common/meta-transactions/NativeMetaTransaction.sol", "lines": [60, 63], "has": "abi.encodePacked(functionSignature, userAddress)"}
    found: /contracts/common/meta-transactions/NativeMetaTransaction.sol lines 60-63: // Append userAddress and relayer address at the end to extract it from calling context (bool success, bytes memory retu
- [ok] who-relay: the token's functions read the caller through the overridden sender resolution
    {"source": "0xfd798602b3a53f6da2d7e91b4ccb958c61636856", "file": "contracts/ERC721Tradable.sol", "lines": [93, 100], "has": "return ContextMixin.msgSender();"}
    found: /contracts/ERC721Tradable.sol lines 93-100: function _msgSender() internal override view returns (address sender) { return ContextMixin.msgSender(); }
- [ok] who-direct: a direct call acts as the calling account itself; the appended address is read only on a self-call
    {"source": "0xfd798602b3a53f6da2d7e91b4ccb958c61636856", "file": "contracts/common/meta-transactions/ContentMixin.sol", "lines": [11, 23], "has": "sender = payable(msg.sender);"}
    found: /contracts/common/meta-transactions/ContentMixin.sol lines 11-23: if (msg.sender == address(this)) { bytes memory array = msg.data; uint256 index = msg.data.length; assembly { // Load th
- [ok] transfer-fn: the token's transfer checks the caller; a direct call needs no signature
    {"source": "0xfd798602b3a53f6da2d7e91b4ccb958c61636856", "file": "openzeppelin-solidity/contracts/token/ERC721/ERC721.sol", "lines": [151, 153], "has": "_isApprovedOrOwner(_msgSender(), tokenId)"}
    found: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol lines 151-153: function transferFrom(address from, address to, uint256 tokenId) public virtual override { //solhint-disable-next-line m
- [ok] approval-fn: the token's approval for all acts on the caller directly
    {"source": "0xfd798602b3a53f6da2d7e91b4ccb958c61636856", "file": "openzeppelin-solidity/contracts/token/ERC721/ERC721.sol", "lines": [134, 138], "has": "_operatorApprovals[_msgSender()][operator] = approved"}
    found: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol lines 134-138: function setApprovalForAll(address operator, bool approved) public virtual override { require(operator != _msgSender(), 
- [ok] no-1271: the code holds no ERC-1271 isValidSignature selector
    {"bytecode": "0xfd798602b3a53f6da2d7e91b4ccb958c61636856", "has": "1626ba7e", "absent": true}
    found: absent in 10,502 bytes
- [ok] no-1271-legacy: the code holds no legacy isValidSignature selector
    {"bytecode": "0xfd798602b3a53f6da2d7e91b4ccb958c61636856", "has": "20c13b0b", "absent": true}
    found: absent in 10,502 bytes
- [ok] supply: 98 passes of the collection exist at the block: the address is in use
    {"call": "0xfd798602b3a53f6da2d7e91b4ccb958c61636856", "fn": "totalSupply()(uint256)", "is": 98}
    found: 98
- [ok] maxsupply: the collection's cap is 100 passes
    {"call": "0xfd798602b3a53f6da2d7e91b4ccb958c61636856", "fn": "maxSupply()(uint256)", "is": 100}
    found: 100
- [ok] sale-closed: the sale is closed at the block
    {"call": "0xfd798602b3a53f6da2d7e91b4ccb958c61636856", "fn": "saleIsActive()(bool)", "is": false}
    found: False
- [ok] domain: the EIP-712 domain separator is set for this contract, binding relayed signatures to it
    {"call": "0xfd798602b3a53f6da2d7e91b4ccb958c61636856", "fn": "getDomainSeperator()(bytes32)", "is": "0xfe4a27c5c3a5df1947df51b5fe458f43d3ef3ed80df9ed390754f3002c3c5a82"}
    found: 0xfe4a27c5c3a5df1947df51b5fe458f43d3ef3ed80df9ed390754f3002c3c5a82
- [ok] owner-acct: the contract's owner functions belong to this account
    {"call": "0xfd798602b3a53f6da2d7e91b4ccb958c61636856", "fn": "owner()(address)", "is": "0xffe5cbcddf2bd1b4dc3c00455d4cdccf20f77587"}
    found: 0xffe5cbcddf2bd1b4dc3c00455d4cdccf20f77587
- [ok] owner-live: the owner account has sent transactions: its key is in use
    {"nonce": "0xffe5cbcddf2bd1b4dc3c00455d4cdccf20f77587", "min": 1}
    found: 2437
- [ok] relay-nonce: the owner's relayed-call nonce is 0 at the block: the owner has not used the relay
    {"call": "0xfd798602b3a53f6da2d7e91b4ccb958c61636856", "fn": "getNonce(address)(uint256)", "args": ["0xffe5cbcddf2bd1b4dc3c00455d4cdccf20f77587"], "is": 0}
    found: 0
- [skip] eip8151: the change keeps an EIP-7702 delegation indicator recoverable and refuses only real code
    {"ref": "https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md"}
    found: a written record, not re-run
