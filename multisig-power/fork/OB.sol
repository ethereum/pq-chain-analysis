// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;
interface IBr{function executeCall(address,uint256,bytes calldata) external returns(bool,bytes memory);}
// a false outbox: says the message came from any account the caller names, and has the bridge deliver it
contract OB{ address public l2ToL1Sender; function l2ToL1Block() external pure returns(uint256){return 1;} function l2ToL1EthBlock() external pure returns(uint256){return 1;} function l2ToL1Timestamp() external pure returns(uint256){return 1;} function l2ToL1OutputId() external pure returns(bytes32){return bytes32(uint256(1));}
 function say(address br,address from,address to,uint256 v,bytes calldata d) external { l2ToL1Sender=from; (bool ok,bytes memory r)=IBr(br).executeCall(to,v,d); if(!ok) assembly{ revert(add(r,32),mload(r)) } l2ToL1Sender=address(0); } }
