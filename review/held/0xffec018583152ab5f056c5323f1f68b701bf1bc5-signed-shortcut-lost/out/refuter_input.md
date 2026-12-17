# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
MAHAX governor voters whose accounts take real code lose the signed ballot

Contract: MAHAXGovernor 0xffec018583152ab5f056c5323f1f68b701bf1bc5 · project mahadao
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0xffec018583152ab5f056c5323f1f68b701bf1bc5#code)

Why this severity: A voter loses only the signed ballot, and only by moving its account to real code; the direct call still works.

What happens: The governor counts a signed ballot for whoever signs it. A voter whose account takes real code loses the signed ballot; an EIP-7702 delegation keeps working, and the direct call still works. The registry names another governor, and a proposal passed on this one cannot be queued on its timelock.

What the team can do: Tell voters that castVoteBySig stops once their account takes real code; a direct castVote call keeps working.

Evidence:
- [castVoteBySig](https://etherscan.io/address/0xffec018583152ab5f056c5323f1f68b701bf1bc5#code) recovers the voter with ECDSA over the ballot hash, and casts the vote for that recovered address.
- [castVote](https://etherscan.io/address/0xffec018583152ab5f056c5323f1f68b701bf1bc5#code) takes the voter from the caller, so the direct call needs no signature.

# Sentences of What happens

- what-1: The governor counts a signed ballot for whoever signs it.  (checks: bysig-selector, bysig-recover, bysig-casts-recovered, ecrecover-raw)
- what-2: A voter whose account takes real code loses the signed ballot; an EIP-7702 delegation keeps working, and the direct call still works.  (checks: ecrecover-raw, ecrecover-zero, bysig-recover, no-erc1271, direct-vote, direct-selector)
- what-3: The registry names another governor, and a proposal passed on this one cannot be queued on its timelock.  (checks: registry-names-other, no-proposer-role, queue-reverts)

# Other parts and their checks

- evidence-1: checks bysig-recover, bysig-casts-recovered, ecrecover-raw
- evidence-2: checks direct-selector, direct-vote
- justification: checks bysig-recover, bysig-ext, direct-vote, ecrecover-raw
- action: checks bysig-selector, direct-selector
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"project": "mahadao"}

# The author's checks, as run

- [ok] bysig-selector: the deployed code has the signed ballot
    {"selector": "0xffec018583152ab5f056c5323f1f68b701bf1bc5", "fn": "castVoteBySig(uint256,uint8,uint8,bytes32,bytes32)"}
    found: 0x3bccf4fd present
- [ok] bysig-ext-selector: the deployed code has the extended signed ballot
    {"selector": "0xffec018583152ab5f056c5323f1f68b701bf1bc5", "fn": "castVoteWithReasonAndParamsBySig(uint256,uint8,string,bytes,uint8,bytes32,bytes32)"}
    found: 0x03420181 present
- [ok] direct-selector: the deployed code has the direct vote
    {"selector": "0xffec018583152ab5f056c5323f1f68b701bf1bc5", "fn": "castVote(uint256,uint8)"}
    found: 0x56781388 present
- [ok] direct-params-selector: the deployed code has the direct vote with reason and params
    {"selector": "0xffec018583152ab5f056c5323f1f68b701bf1bc5", "fn": "castVoteWithReasonAndParams(uint256,uint8,string,bytes)"}
    found: 0x5f398a14 present
- [ok] no-erc1271: the deployed code has no ERC-1271 isValidSignature
    {"selector": "0xffec018583152ab5f056c5323f1f68b701bf1bc5", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [ok] bysig-recover: the signed ballot recovers the voter with ECDSA over the ballot hash
    {"source": "0xffec018583152ab5f056c5323f1f68b701bf1bc5", "file": "@openzeppelin/contracts/governance/Governor.sol", "lines": [453, 458], "has": "address voter = ECDSA.recover("}
    found: @openzeppelin/contracts/governance/Governor.sol lines 453-458: address voter = ECDSA.recover( _hashTypedDataV4(keccak256(abi.encode(BALLOT_TYPEHASH, proposalId, support))), v, r, s );
- [ok] bysig-casts-recovered: the vote is cast for the recovered address: whoever signs is the voter
    {"source": "0xffec018583152ab5f056c5323f1f68b701bf1bc5", "file": "@openzeppelin/contracts/governance/Governor.sol", "line": 459, "has": "return _castVote(proposalId, voter, support, \"\");"}
    found: @openzeppelin/contracts/governance/Governor.sol lines 459-459: return _castVote(proposalId, voter, support, "");
- [ok] bysig-ext: the extended signed ballot recovers the voter the same way and casts for it
    {"source": "0xffec018583152ab5f056c5323f1f68b701bf1bc5", "file": "@openzeppelin/contracts/governance/Governor.sol", "lines": [474, 491], "has": "address voter = ECDSA.recover("}
    found: @openzeppelin/contracts/governance/Governor.sol lines 474-491: address voter = ECDSA.recover( _hashTypedDataV4( keccak256( abi.encode( EXTENDED_BALLOT_TYPEHASH, proposalId, support, k
- [ok] ecrecover-raw: the recovery is the ecrecover precompile called with (v, r, s)
    {"source": "0xffec018583152ab5f056c5323f1f68b701bf1bc5", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "line": 169, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 169-169: address signer = ecrecover(hash, v, r, s);
- [ok] ecrecover-zero: a recovery that returns nothing is treated as an invalid signature and reverts
    {"source": "0xffec018583152ab5f056c5323f1f68b701bf1bc5", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "lines": [170, 171], "has": "if (signer == address(0))"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 170-171: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
- [ok] direct-vote: the direct vote takes the voter from the caller, with no signature
    {"source": "0xffec018583152ab5f056c5323f1f68b701bf1bc5", "file": "@openzeppelin/contracts/governance/Governor.sol", "lines": [413, 417], "has": "address voter = _msgSender();"}
    found: @openzeppelin/contracts/governance/Governor.sol lines 413-417: function castVote(uint256 proposalId, uint8 support) public virtual override returns (uint256) { address voter = _msgSen
- [ok] direct-params: the direct vote with reason and params takes the voter from the caller too
    {"source": "0xffec018583152ab5f056c5323f1f68b701bf1bc5", "file": "@openzeppelin/contracts/governance/Governor.sol", "lines": [433, 441], "has": "address voter = _msgSender();"}
    found: @openzeppelin/contracts/governance/Governor.sol lines 433-441: function castVoteWithReasonAndParams( uint256 proposalId, uint8 support, string calldata reason, bytes memory params ) p
- [ok] registry-names-other: the registry the governor reads names another address as its governor
    {"call": "0x2684861ba9dada685a11c4e9e5aed8630f08afe0", "fn": "governor()(address)", "is": "0xe7D23C2B3E9148c46ceC796F018842ab72D5867F"}
    found: 0xe7d23c2b3e9148c46cec796f018842ab72d5867f
- [ok] no-proposer-role: the governor holds no proposer role on its timelock
    {"call": "0xd9333e02a4d85611d0f0498b858b2ae3c29de6fb", "fn": "hasRole(bytes32,address)(bool)", "args": ["0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1", "0xffec018583152ab5f056c5323f1f68b701bf1bc5"], "is": false}
    found: False
- [ok] queue-reverts: a queue call from the governor to its timelock reverts: a passed proposal cannot be scheduled
    {"call": "0xd9333e02a4d85611d0f0498b858b2ae3c29de6fb", "fn": "scheduleBatch(address[],uint256[],bytes[],bytes32,bytes32,uint256)", "args": [["0x608917F8392634428Ec71C6766F3eC3f5cc8f421"], [0], ["0x"], "0x0000000000000000000000000000000000000000000000000000000000000000", "0x0000000000000000000000000000000000000000000000000000000000000001", 1036800], "from": "0xffec018583152ab5f056c5323f1f68b701bf1bc5", "reverts_with": "AccessControl: account 0xffec018583152ab5f056c5323f1f68b701bf1bc5 is missing role 0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: AccessControl: account 0xffec018583152ab5f056c5323f1f68b701bf1bc5 is missing role 0xb09aa5aeb3702cfd50b6b6)
- [ok] proposer-at-deploy: at its deployment the timelock granted its proposer role to 0x67c569f960c1cc0b9a7979a851f5a67018c5a3b0, not to the governor
    {"logs": "0xd9333e02a4d85611d0f0498b858b2ae3c29de6fb", "topic": "0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d", "topics": ["0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1", "0x00000000000000000000000067c569f960c1cc0b9a7979a851f5a67018c5a3b0"], "from": 15373067, "to": 15373067, "count": 1}
    found: 1 logs in blocks 15,373,067 to 15,373,067, the last in block 15,373,067
- [ok] proposer-gone: the deployment-time proposer holds the role no longer
    {"call": "0xd9333e02a4d85611d0f0498b858b2ae3c29de6fb", "fn": "hasRole(bytes32,address)(bool)", "args": ["0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1", "0x67c569f960c1cc0b9a7979a851f5a67018c5a3b0"], "is": false}
    found: False
- [ok] weight-staker: the registry names this staking token as the source of voting weight
    {"call": "0x2684861ba9dada685a11c4e9e5aed8630f08afe0", "fn": "staker()(address)", "is": "0x608917F8392634428Ec71C6766F3eC3f5cc8f421"}
    found: 0x608917f8392634428ec71c6766f3ec3f5cc8f421
- [ok] weight-votes: the vote weight is the staking token's past votes at the vote's snapshot
    {"source": "0xffec018583152ab5f056c5323f1f68b701bf1bc5", "file": "contracts/MAHAXGovernor.sol", "line": 54, "has": "IVotes(registry.staker()).getPastVotes(account, blockNumber)"}
    found: contracts/MAHAXGovernor.sol lines 54-54: return IVotes(registry.staker()).getPastVotes(account, blockNumber);
- [ok] domain: the ballots sign over this governor's EIP-712 domain
    {"call": "0xffec018583152ab5f056c5323f1f68b701bf1bc5", "fn": "name()(string)", "is": "MAHAXGovernor"}
    found: MAHAXGovernor
- [ok] domain-version: the EIP-712 domain version is 1
    {"call": "0xffec018583152ab5f056c5323f1f68b701bf1bc5", "fn": "version()(string)", "is": "1"}
    found: 1
- [ok] typehash: the on-chain ballot type hash
    {"call": "0xffec018583152ab5f056c5323f1f68b701bf1bc5", "fn": "BALLOT_TYPEHASH()(bytes32)", "is": "0x150214d74d59b7d1e90c73fc22ef3d991dd0a76b046543d4d80ab92d2a50328f"}
    found: 0x150214d74d59b7d1e90c73fc22ef3d991dd0a76b046543d4d80ab92d2a50328f
- [ok] project: the verified source names mahadao.com as the security contact
    {"source": "0xffec018583152ab5f056c5323f1f68b701bf1bc5", "file": "contracts/MAHAXGovernor.sol", "line": 12, "has": "security@mahadao.com"}
    found: contracts/MAHAXGovernor.sol lines 12-12: /// @custom:security-contact security@mahadao.com
