# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Atonomi crowdsale stops KYC-signed buys if its signer account takes real code

Contract: KYCCrowdsale 0x941b7f6d2f77bf472f491d96d9fdd14c294b892a
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: not established
Code: verified (https://etherscan.io/address/0x941b7f6d2f77bf472f491d96d9fdd14c294b892a#code)

Why this severity: The KYC signer key stops matching once its account takes real code; the owner can replace the key first.

What happens: Non-whitelisted buyers need an ECDSA-signed KYC payload matching signerAddress. The sale ended in 2018 and met its goal, so purchases revert; the owner can extend the end time and reopen it. If the signer's account takes real code, EIP-8151 breaks its signatures until the owner replaces the key.

What the team can do: Replace the KYC signer key with setSignerAddress before that signer's account takes real code.

Evidence:
- The [verified source](https://etherscan.io/address/0x941b7f6d2f77bf472f491d96d9fdd14c294b892a#code) recovers the KYC payload signature with ECDSA and requires it to equal signerAddress; whitelisted callers skip this check.
- `setSignerAddress` replaces signerAddress and is owner-only; the [owner](https://etherscan.io/address/0x7bb187351421c3affda57c7a5132e304f73167c8) is a 3-of-5 multisig.
- [setEndsAt](https://etherscan.io/address/0x941b7f6d2f77bf472f491d96d9fdd14c294b892a#code) is owner-only; the sale ended in 2018 and met its goal, so purchases revert now, but the owner can set a future end time and the state becomes Funding.

# Sentences of What happens

- what-1: Non-whitelisted buyers need an ECDSA-signed KYC payload matching signerAddress.  (checks: whitelist, ecdsa, signer)
- what-2: The sale ended in 2018 and met its goal, so purchases revert; the owner can extend the end time and reopen it.  (checks: ends-at, goal, state, buy-state, reopen, owner, owner-owners, owner-required, reopen-call, reopen-state)
- what-3: If the signer's account takes real code, EIP-8151 breaks its signatures until the owner replaces the key.  (checks: ecdsa, signer, signer-eoa, setter, owner, rotate-call)

# Other parts and their checks

- evidence-1: checks ecdsa, whitelist, signer
- evidence-2: checks setter, owner, owner-code, owner-owners, owner-required, owner-submit, rotate-call
- evidence-3: checks reopen, ends-at, goal, state, buy-state, owner, reopen-call, reopen-state
- justification: checks ecdsa, signer, signer-eoa, setter, owner, rotate-call
- action: checks setter, owner, rotate-call, ecdsa
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] ecdsa: the KYC payload signature is recovered with ECDSA and must equal the stored signer key
    {"source": "0x941b7f6d2f77bf472f491d96d9fdd14c294b892a", "file": "KYCCrowdsale.sol", "line": 967, "has": "require(ecrecover(hash, v, r, s) == signerAddress);"}
    found: KYCCrowdsale.sol lines 967-967: require(ecrecover(hash, v, r, s) == signerAddress);
- [ok] whitelist: callers on the early whitelist take a branch that skips the signature check
    {"source": "0x941b7f6d2f77bf472f491d96d9fdd14c294b892a", "file": "KYCCrowdsale.sol", "lines": [953, 958], "has": "if(earlyParticipantWhitelist[msg.sender]) {"}
    found: KYCCrowdsale.sol lines 953-958: if(earlyParticipantWhitelist[msg.sender]) { // Deployment provided early participant list is for deployment and diagnost
- [ok] signer: the signer key stored at the block is 0x8f0b56f2bee0c22d2568ef949cbc6bc1594c6278
    {"call": "0x941b7f6d2f77bf472f491d96d9fdd14c294b892a", "fn": "signerAddress()(address)", "is": "0x8f0b56f2bee0c22d2568ef949cbc6bc1594c6278"}
    found: 0x8f0b56f2bee0c22d2568ef949cbc6bc1594c6278
- [ok] signer-eoa: the signer address holds no code at the block
    {"code": "0x8f0b56f2bee0c22d2568ef949cbc6bc1594c6278", "is": "empty"}
    found: empty, 0 bytes
- [ok] setter: setSignerAddress replaces the signer key and only the owner can call it
    {"source": "0x941b7f6d2f77bf472f491d96d9fdd14c294b892a", "file": "KYCCrowdsale.sol", "lines": [992, 995], "has": "function setSignerAddress(address _signerAddress) onlyOwner"}
    found: KYCCrowdsale.sol lines 992-995: function setSignerAddress(address _signerAddress) onlyOwner { signerAddress = _signerAddress; SignerChanged(signerAddres
- [ok] owner: the owner that can call setSignerAddress and setEndsAt is 0x7bb187351421c3affda57c7a5132e304f73167c8
    {"call": "0x941b7f6d2f77bf472f491d96d9fdd14c294b892a", "fn": "owner()(address)", "is": "0x7bb187351421c3affda57c7a5132e304f73167c8"}
    found: 0x7bb187351421c3affda57c7a5132e304f73167c8
- [ok] owner-code: the owner is a contract, not an externally owned account
    {"code": "0x7bb187351421c3affda57c7a5132e304f73167c8", "is": "contract", "bytes": 5172}
    found: contract, 5,172 bytes
- [ok] owner-owners: the owner multisig has five owners
    {"call": "0x7bb187351421c3affda57c7a5132e304f73167c8", "fn": "getOwners()(address[])", "is": ["0x9cc9c3de8e710781983a65b90b7efeaad2d3d7d8", "0x61c16e0ad46a7c961ee725ae976bbe04c69bec3f", "0xb8bbfc31775c9e98b3df103cab33e380acf89625", "0x975c2e096a4d6c88e29cc2822d0033c6d30d7b88", "0x9ed612e11eff84370ff734f3042698c3e776a755"]}
    found: ('0x9cc9c3de8e710781983a65b90b7efeaad2d3d7d8', '0x61c16e0ad46a7c961ee725ae976bbe04c69bec3f', '0xb8bbfc31775c9e98b3df103cab33e380acf89625', '0x975c2e096a4d6c88e29cc2822d0033c6d30d7b88', '0x9ed612e11eff
- [ok] owner-required: the owner multisig needs three confirmations to execute a call
    {"call": "0x7bb187351421c3affda57c7a5132e304f73167c8", "fn": "required()(uint256)", "is": 3}
    found: 3
- [ok] owner-submit: the owner contract has submitTransaction, so it can call other contracts
    {"selector": "0x7bb187351421c3affda57c7a5132e304f73167c8", "fn": "submitTransaction(address,uint256,bytes)"}
    found: 0xc6427474 present
- [ok] rotate-call: a call from the owner to setSignerAddress succeeds at the block
    {"call": "0x941b7f6d2f77bf472f491d96d9fdd14c294b892a", "data": "0x046dc1660000000000000000000000000000000000000000000000000000000000000001", "from": "0x7bb187351421c3affda57c7a5132e304f73167c8", "is": "0x"}
    found: 0x
- [ok] ends-at: the sale's end time is 1530378000, 30 June 2018
    {"call": "0x941b7f6d2f77bf472f491d96d9fdd14c294b892a", "fn": "endsAt()(uint256)", "is": 1530378000}
    found: 1530378000
- [ok] state: getState() returns 4 (Success) at the block
    {"call": "0x941b7f6d2f77bf472f491d96d9fdd14c294b892a", "fn": "getState()(uint8)", "is": 4}
    found: 4
- [ok] goal: the funding goal is reached at the block
    {"call": "0x941b7f6d2f77bf472f491d96d9fdd14c294b892a", "fn": "isMinimumGoalReached()(bool)", "is": true}
    found: True
- [ok] buy-state: buyTokens throws unless the state is PreFunding or Funding
    {"source": "0x941b7f6d2f77bf472f491d96d9fdd14c294b892a", "file": "KYCCrowdsale.sol", "lines": [414, 425], "has": "} else { // Unwanted state throw; }"}
    found: KYCCrowdsale.sol lines 414-425: if(getState() == State.PreFunding) { // Are we whitelisted for early deposit if(!earlyParticipantWhitelist[receiver]) { 
- [ok] reopen: setEndsAt lets the owner set a future end time
    {"source": "0x941b7f6d2f77bf472f491d96d9fdd14c294b892a", "file": "KYCCrowdsale.sol", "lines": [541, 553], "has": "function setEndsAt(uint time) onlyOwner"}
    found: KYCCrowdsale.sol lines 541-553: function setEndsAt(uint time) onlyOwner { if(now > time) { throw; // Don't change past } if(startsAt > time) { throw; //
- [ok] reopen-call: a call from the owner to setEndsAt(2000000000) succeeds at the block
    {"call": "0x941b7f6d2f77bf472f491d96d9fdd14c294b892a", "data": "0x6e50eb3f0000000000000000000000000000000000000000000000000000000077359400", "from": "0x7bb187351421c3affda57c7a5132e304f73167c8", "is": "0x"}
    found: 0x
- [ok] reopen-state: with endsAt overridden to a future time, getState() returns 3 (Funding)
    {"call": "0x941b7f6d2f77bf472f491d96d9fdd14c294b892a", "fn": "getState()(uint8)", "is": 3, "override": {"0x941b7f6d2f77bf472f491d96d9fdd14c294b892a": {"stateDiff": {"0x0000000000000000000000000000000000000000000000000000000000000008": "0x0000000000000000000000000000000000000000000000000000000077359400"}}}}
    found: 3
- [ok] tokens-left: unsold tokens left: the owner's allowance to the crowdsale is 57805376451019493009 base units
    {"call": "0x941b7f6d2f77bf472f491d96d9fdd14c294b892a", "fn": "getTokensLeft()(uint256)", "is": 57805376451019493009}
    found: 57805376451019493009
- [ok] full: the sale is not full, so extending the end time makes the state Funding
    {"call": "0x941b7f6d2f77bf472f491d96d9fdd14c294b892a", "fn": "isCrowdsaleFull()(bool)", "is": false}
    found: False
- [ok] finalized: the sale has not been finalized
    {"call": "0x941b7f6d2f77bf472f491d96d9fdd14c294b892a", "fn": "finalized()(bool)", "is": false}
    found: False
- [ok] token-addr: the token sold is 0x97aeb5066e1a590e868b511457beb6fe99d329f5
    {"call": "0x941b7f6d2f77bf472f491d96d9fdd14c294b892a", "fn": "token()(address)", "is": "0x97aeb5066e1a590e868b511457beb6fe99d329f5"}
    found: 0x97aeb5066e1a590e868b511457beb6fe99d329f5
- [ok] token-name: the token's name is Atonomi
    {"call": "0x97aeb5066e1a590e868b511457beb6fe99d329f5", "fn": "name()(string)", "is": "Atonomi"}
    found: Atonomi
- [ok] gas: the call forwards GAS minus 0x646e, not a fixed gas amount
    {"bytecode": "0x941b7f6d2f77bf472f491d96d9fdd14c294b892a", "has": "61646e5a03f1"}
    found: present in 8,646 bytes
