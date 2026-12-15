# The author proposes: not-affected

This proxy is the Yoh Token, in use at the block (an owner and a supply are set), and it runs the YohToken implementation 0x4cd13c34ad0c5802b25c8e4a0d51d2953eb65d52. That code recovers no signature: its source has no ecrecover, ECDSA or permit, and it stores an oracleVerification address that only its owner setter writes and no function reads. Its one STATICCALL asks the boost contract's balanceOf, and its two CALLs are NFT transferFrom calls guarded by a code-size check. So no stored key is trusted through a signature here, and there is no key to rotate before migrating.

# The author's checks, as run

- [ok] impl: the proxy runs the YohToken implementation 0x4cd13c34 at the block
    {"storage": "0x88a07de49b1e97fdfeacf76b42463453d48c17cd", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0000000000000000000000004cd13c34ad0c5802b25c8e4a0d51d2953eb65d52"}
    found: 0x0000000000000000000000004cd13c34ad0c5802b25c8e4a0d51d2953eb65d52
- [ok] owner: the proxy was initialized and has an owner
    {"call": "0x88a07de49b1e97fdfeacf76b42463453d48c17cd", "fn": "owner()(address)", "is": "0x6bb534a9994043bfe458dbe33248dcd36ae2e5e2"}
    found: 0x6bb534a9994043bfe458dbe33248dcd36ae2e5e2
- [ok] supply: the token has a supply, so the proxy is in use
    {"call": "0x88a07de49b1e97fdfeacf76b42463453d48c17cd", "fn": "totalSupply()(uint256)", "is": 66307813762909708339388658}
    found: 66307813762909708339388658
- [ok] oracle-decl: an oracleVerification address is stored
    {"source": "0x4cd13c34ad0c5802b25c8e4a0d51d2953eb65d52", "file": "project:/contracts/YohToken.sol", "line": 27, "has": "address public oracleVerification;"}
    found: project:/contracts/YohToken.sol lines 27-27: address public oracleVerification;
- [ok] oracle-set: the owner setter writes oracleVerification
    {"source": "0x4cd13c34ad0c5802b25c8e4a0d51d2953eb65d52", "file": "project:/contracts/YohToken.sol", "lines": [56, 58], "has": "oracleVerification = _oracleVerification;"}
    found: project:/contracts/YohToken.sol lines 56-58: function setOracleVerification(address _oracleVerification) public onlyOwner { oracleVerification = _oracleVerification;
- [ok] contract-head: the token inherits only burnable ERC20 and Ownable, with no permit extension
    {"source": "0x4cd13c34ad0c5802b25c8e4a0d51d2953eb65d52", "file": "project:/contracts/YohToken.sol", "line": 9, "has": "contract YohToken is ERC20BurnableUpgradeable, OwnableUpgradeable {"}
    found: project:/contracts/YohToken.sol lines 9-9: contract YohToken is ERC20BurnableUpgradeable, OwnableUpgradeable {
- [ok] staticcall: the code's STATICCALL sends the boost contract's balanceOf(address,uint256) selector
    {"bytecode": "0x4cd13c34ad0c5802b25c8e4a0d51d2953eb65d52", "has": "62fdd58e90604401602060405180830381865afa"}
    found: present in 8,333 bytes
- [ok] unstake-call: unstakeAll returns NFTs without any signature
    {"source": "0x4cd13c34ad0c5802b25c8e4a0d51d2953eb65d52", "file": "project:/contracts/YohToken.sol", "line": 67, "has": "IERC721EnumerableUpgradeable(yokaiAddress).transferFrom(address(this), msg.sender, tokenIds[i]);"}
    found: project:/contracts/YohToken.sol lines 67-67: IERC721EnumerableUpgradeable(yokaiAddress).transferFrom(address(this), msg.sender, tokenIds[i]);
- [ok] unstake-acc-call: the owner's unstakeAllWithAccounts returns NFTs without any signature
    {"source": "0x4cd13c34ad0c5802b25c8e4a0d51d2953eb65d52", "file": "project:/contracts/YohToken.sol", "line": 83, "has": "IERC721EnumerableUpgradeable(yokaiAddress).transferFrom(address(this), user, tokenIds[k]);"}
    found: project:/contracts/YohToken.sol lines 83-83: IERC721EnumerableUpgradeable(yokaiAddress).transferFrom(address(this), user, tokenIds[k]);
- [ok] no-permit: the code has no permit function
    {"selector": "0x4cd13c34ad0c5802b25c8e4a0d51d2953eb65d52", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()", "absent": true}
    found: 0xd505accf absent
- [ok] no-1271: the code has no signature-checking interface
    {"selector": "0x4cd13c34ad0c5802b25c8e4a0d51d2953eb65d52", "fn": "isValidSignature(bytes32,bytes)(bytes4)", "absent": true}
    found: 0x1626ba7e absent
