# The author proposes: not-affected

The signed purchase is closed for good. buyWithSignedAddress ends in investInternal, which requires the PreFunding or Funding state; the sale is finalized at the block (getState() is 6, Finalized), getState returns Finalized whenever finalized is true, and the only write to finalized sets it to true. Even if the owner set a signer again with setRequireSignedAddress, every signed purchase would revert. The signer is also unset at the block (signerAddress is zero, requiredSignedAddress is false). The address is not a proxy and has no copies listed.

# The author's checks, as run

- [ok] state: the sale is in state 6, Finalized
    {"call": "0xee3e4e2467c0c5aa7b7d944881d51ccb36fefcca", "fn": "getState()(uint8)", "is": "6"}
    found: 6
- [ok] finalized: the sale has been finalized
    {"call": "0xee3e4e2467c0c5aa7b7d944881d51ccb36fefcca", "fn": "finalized()(bool)", "is": "true"}
    found: True
- [ok] getstate: getState returns Finalized whenever finalized is true
    {"source": "0xee3e4e2467c0c5aa7b7d944881d51ccb36fefcca", "file": "AlgoryCrowdsale.sol", "line": 784, "has": "if(finalized) return State.Finalized;"}
    found: AlgoryCrowdsale.sol lines 784-784: if(finalized) return State.Finalized;
- [ok] setonce: finalize is the only function that writes finalized, and it sets it to true
    {"source": "0xee3e4e2467c0c5aa7b7d944881d51ccb36fefcca", "file": "AlgoryCrowdsale.sol", "lines": [721, 725], "has": "finalized = true;"}
    found: AlgoryCrowdsale.sol lines 721-725: function finalize() inState(State.Success) onlyOwner whenNotPaused external { require(!finalized); finalizeAgent.finaliz
- [ok] invest: every purchase requires the PreFunding or Funding state
    {"source": "0xee3e4e2467c0c5aa7b7d944881d51ccb36fefcca", "file": "AlgoryCrowdsale.sol", "lines": [808, 810], "has": "require(state == State.PreFunding || state == State.Funding);"}
    found: AlgoryCrowdsale.sol lines 808-810: function investInternal(address receiver, uint128 customerId) whenNotPaused internal{ State state = getState(); require(
- [ok] recover: buyWithSignedAddress recovers the signer with ecrecover and then calls investInternal
    {"source": "0xee3e4e2467c0c5aa7b7d944881d51ccb36fefcca", "file": "AlgoryCrowdsale.sol", "lines": [492, 499], "has": "investInternal(msg.sender, customerId);"}
    found: AlgoryCrowdsale.sol lines 492-499: function buyWithSignedAddress(uint128 customerId, uint8 v, bytes32 r, bytes32 s) external payable { require(requiredSign
- [ok] required: signed purchases are switched off at the block
    {"call": "0xee3e4e2467c0c5aa7b7d944881d51ccb36fefcca", "fn": "requiredSignedAddress()(bool)", "is": "false"}
    found: False
- [ok] signer: no signer key is set at the block
    {"call": "0xee3e4e2467c0c5aa7b7d944881d51ccb36fefcca", "fn": "signerAddress()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
