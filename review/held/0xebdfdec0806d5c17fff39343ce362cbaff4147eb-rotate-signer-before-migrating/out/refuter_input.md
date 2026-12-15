# The author proposes: not-affected

Nothing here breaks under EIP-8151. The authorizer's signature is checked by OpenZeppelin SignatureChecker, which, when ECDSA does not match, asks the authorizer through ERC-1271 with the full signature, so an authorizer whose account takes real code that answers ERC-1271 still signs. Besides, every signed path is closed for good at the block: deposit needs the immutable deposit window, which ended at 1727298000 (block time 1794969479), and claim and refund revert for any caller with no deposit, while totalDepositedAmount is 0 and only deposit raises it.

# The author's checks, as run

- [ok] sc-order: when the recovered address does not match the signer, the signer is asked through ERC-1271
    {"source": "0xebdfdec0806d5c17fff39343ce362cbaff4147eb", "file": "@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol", "lines": [22, 26], "has": "isValidERC1271SignatureNow(signer, hash, signature)"}
    found: @openzeppelin/contracts/utils/cryptography/SignatureChecker.sol lines 22-26: function isValidSignatureNow(address signer, bytes32 hash, bytes memory signature) internal view returns (bool) { (addre
- [ok] sc-full: ERC-1271 receives the hash and the full signature
    {"source": "0xebdfdec0806d5c17fff39343ce362cbaff4147eb", "file": "@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol", "lines": [41, 42], "has": "abi.encodeCall(IERC1271.isValidSignature, (hash, signature))"}
    found: @openzeppelin/contracts/utils/cryptography/SignatureChecker.sol lines 41-42: (bool success, bytes memory result) = signer.staticcall( abi.encodeCall(IERC1271.isValidSignature, (hash, signature))
- [ok] dep-window: deposit reverts after the deposit end date
    {"source": "0xebdfdec0806d5c17fff39343ce362cbaff4147eb", "file": "contracts/Sale.sol", "lines": [355, 358], "has": "block.timestamp > depositEndDate"}
    found: contracts/Sale.sol lines 355-358: if ( block.timestamp < depositStartDate || block.timestamp > depositEndDate ) revert DepositClosed();
- [ok] dep-end-immutable: the deposit end date is fixed at deployment
    {"source": "0xebdfdec0806d5c17fff39343ce362cbaff4147eb", "file": "contracts/Sale.sol", "line": 180, "has": "uint32 public immutable depositEndDate;"}
    found: contracts/Sale.sol lines 180-180: uint32 public immutable depositEndDate;
- [ok] dep-end: the deposit window ended in September 2024
    {"call": "0xebdfdec0806d5c17fff39343ce362cbaff4147eb", "fn": "depositEndDate()(uint32)", "is": "1727298000"}
    found: 1727298000
- [ok] now: the block's time is after the deposit end date
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getCurrentBlockTimestamp()(uint256)", "is": "1794969479"}
    found: 1794969479
- [ok] total-dep: nobody holds a deposit in this sale
    {"call": "0xebdfdec0806d5c17fff39343ce362cbaff4147eb", "fn": "totalDepositedAmount()(uint256)", "is": "0"}
    found: 0
- [ok] dep-only: deposit is the only function that raises a deposit, together with the total
    {"source": "0xebdfdec0806d5c17fff39343ce362cbaff4147eb", "file": "contracts/Sale.sol", "lines": [413, 426], "has": "deposits[msg.sender] = _balance;"}
    found: contracts/Sale.sol lines 413-426: totalDepositedAmount = totalDepositedAmount + _transferredAmount; // check if the hard cap is reached if (hardCap > 0 &&
- [ok] claim-nodep: claim reverts for a caller with no deposit
    {"source": "0xebdfdec0806d5c17fff39343ce362cbaff4147eb", "file": "contracts/Sale.sol", "lines": [476, 488], "has": "if (_depositedAmount == 0) revert NothingToTransfer();"}
    found: contracts/Sale.sol lines 476-488: uint256 _depositedAmount = deposits[msg.sender]; // get claimed amount uint256 _claimedAmount = claims[msg.sender]; // g
- [ok] refund-nodep: refund reverts for a caller with no deposit
    {"source": "0xebdfdec0806d5c17fff39343ce362cbaff4147eb", "file": "contracts/Sale.sol", "lines": [601, 604], "has": "if (_depositedAmount == 0) revert NothingToTransfer();"}
    found: contracts/Sale.sol lines 601-604: uint256 _depositedAmount = deposits[msg.sender]; // check deposit is not 0 if (_depositedAmount == 0) revert NothingToTr
