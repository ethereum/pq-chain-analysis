# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
stkLYRA permit and signed delegation stop for accounts that take real code

Contract: LyraSafetyModule 0xcb9f85730f57732fc899fb158164b9ed60c77d49 · project lyra
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x213062749d906f7a15156399f8dee230c28ea39a#code)

Why this severity: Only a holder that moves its account to real code loses them, and approve and delegate stay open to it.

What happens: Staked Lyra lets a holder approve a spender or delegate voting power with an ECDSA signature that anyone can submit. A holder whose account takes real code loses this signed path; an EIP-7702 delegation keeps it. Direct approve and delegate calls keep working.

What the team can do: Tell stkLYRA holders whose accounts will take real code to call approve and delegate directly; permit and signed delegation stop.

Evidence:
- [permit](https://etherscan.io/address/0x213062749d906f7a15156399f8dee230c28ea39a#code) approves only if the ECDSA-recovered address equals the owner; approve does the same for the caller.
- [delegateBySig](https://etherscan.io/address/0x213062749d906f7a15156399f8dee230c28ea39a#code) delegates only for the ECDSA-recovered signatory; delegate does it for the caller.
- [Staked Lyra](https://etherscan.io/address/0xcb9f85730f57732fc899fb158164b9ed60c77d49#code) runs this code and holds about 256.4M LYRA staked by its holders.

# Sentences of What happens

- what-1: Staked Lyra lets a holder approve a spender or delegate voting power with an ECDSA signature that anyone can submit.  (checks: impl, name, domain, permit, approve, delegate-sig, delegate)
- what-2: A holder whose account takes real code loses this signed path; an EIP-7702 delegation keeps it.  (checks: permit, delegate-sig, delegate-type-sig, no1271)
- what-3: Direct approve and delegate calls keep working.  (checks: approve, delegate, delegate-type)

# Other parts and their checks

- evidence-1: checks permit, approve
- evidence-2: checks delegate-sig, delegate-type-sig, delegate
- evidence-3: checks name, staked, lyra, held, supply
- justification: checks permit, delegate-sig, approve, delegate
- action: checks permit, delegate-sig, approve, delegate
- whose (users): checks stake, held, supply
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"project": "lyra"}

# The author's checks, as run

- [ok] impl: the proxy runs the LyraSafetyModule code at 0x21306274
    {"storage": "0xcb9f85730f57732fc899fb158164b9ed60c77d49", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x000000000000000000000000213062749d906f7a15156399f8dee230c28ea39a"}
    found: 0x000000000000000000000000213062749d906f7a15156399f8dee230c28ea39a
- [ok] name: the token's name is Staked Lyra
    {"call": "0xcb9f85730f57732fc899fb158164b9ed60c77d49", "fn": "name()(string)", "is": "Staked Lyra"}
    found: Staked Lyra
- [ok] symbol: the token's symbol is stkLYRA
    {"call": "0xcb9f85730f57732fc899fb158164b9ed60c77d49", "fn": "symbol()(string)", "is": "stkLYRA"}
    found: stkLYRA
- [ok] domain: the EIP-712 domain of permit is set, so the signed path is live at the block
    {"call": "0xcb9f85730f57732fc899fb158164b9ed60c77d49", "fn": "DOMAIN_SEPARATOR()(bytes32)", "is": "0x341932776686d230f8e31fdc540cd17acce44fd5ef0fe79c37ff0aea1add360b"}
    found: 0x341932776686d230f8e31fdc540cd17acce44fd5ef0fe79c37ff0aea1add360b
- [ok] staked: the staked token is the LYRA token at 0x01ba67aa
    {"call": "0xcb9f85730f57732fc899fb158164b9ed60c77d49", "fn": "STAKED_TOKEN()(address)", "is": "0x01ba67aac7f75f647d94220cc98fb30fcc5105bf"}
    found: 0x01ba67aac7f75f647d94220cc98fb30fcc5105bf
- [ok] lyra: the staked token's symbol is LYRA
    {"call": "0x01ba67aac7f75f647d94220cc98fb30fcc5105bf", "fn": "symbol()(string)", "is": "LYRA"}
    found: LYRA
- [ok] held: the proxy holds 256,402,873.046 LYRA (18 decimals)
    {"call": "0x01ba67aac7f75f647d94220cc98fb30fcc5105bf", "fn": "balanceOf(address)(uint256)", "args": ["0xcb9f85730f57732fc899fb158164b9ed60c77d49"], "is": "256402873046351527453548266"}
    found: 256402873046351527453548266
- [ok] supply: 256,402,873.046 stkLYRA are in supply, the same amount as the LYRA held
    {"call": "0xcb9f85730f57732fc899fb158164b9ed60c77d49", "fn": "totalSupply()(uint256)", "is": "256402873046351527453548266"}
    found: 256402873046351527453548266
- [ok] permit: permit requires the ECDSA-recovered address to be the owner
    {"source": "0x213062749d906f7a15156399f8dee230c28ea39a", "file": "contracts/stakedToken/virtual-aave/VirtualAAVEStakedToken.sol", "line": 349, "has": "require(owner == ecrecover(digest, v, r, s), \"INVALID_SIGNATURE\");"}
    found: contracts/stakedToken/virtual-aave/VirtualAAVEStakedToken.sol lines 349-349: require(owner == ecrecover(digest, v, r, s), "INVALID_SIGNATURE");
- [ok] approve: approve sets the caller's allowance without a signature
    {"source": "0x213062749d906f7a15156399f8dee230c28ea39a", "file": "@aave/aave-token/contracts/open-zeppelin/ERC20.sol", "lines": [136, 138], "has": "_approve(_msgSender(), spender, amount);"}
    found: @aave/aave-token/contracts/open-zeppelin/ERC20.sol lines 136-138: function approve(address spender, uint256 amount) public virtual override returns (bool) { _approve(_msgSender(), spende
- [ok] delegate-sig: delegateBySig delegates for the ECDSA-recovered signatory, which must be non-zero
    {"source": "0x213062749d906f7a15156399f8dee230c28ea39a", "file": "contracts/stakedToken/virtual-aave/VirtualAAVEStakedToken.sol", "lines": [456, 461], "has": "_delegateByType(signatory, delegatee, DelegationType.VOTING_POWER);"}
    found: contracts/stakedToken/virtual-aave/VirtualAAVEStakedToken.sol lines 456-461: address signatory = ecrecover(digest, v, r, s); require(signatory != address(0), "INVALID_SIGNATURE"); require(nonce == 
- [ok] delegate-type-sig: delegateByTypeBySig delegates for the ECDSA-recovered signatory, which must be non-zero
    {"source": "0x213062749d906f7a15156399f8dee230c28ea39a", "file": "contracts/stakedToken/virtual-aave/VirtualAAVEStakedToken.sol", "lines": [437, 441], "has": "_delegateByType(signatory, delegatee, delegationType);"}
    found: contracts/stakedToken/virtual-aave/VirtualAAVEStakedToken.sol lines 437-441: address signatory = ecrecover(digest, v, r, s); require(signatory != address(0), "INVALID_SIGNATURE"); require(nonce == 
- [ok] delegate: delegate delegates both powers for the caller without a signature
    {"source": "0x213062749d906f7a15156399f8dee230c28ea39a", "file": "contracts/stakedToken/virtual-aave/VirtualGovernancePowerDelegationERC20.sol", "lines": [39, 42], "has": "_delegateByType(msg.sender, delegatee, DelegationType.VOTING_POWER);"}
    found: contracts/stakedToken/virtual-aave/VirtualGovernancePowerDelegationERC20.sol lines 39-42: function delegate(address delegatee) external override { _delegateByType(msg.sender, delegatee, DelegationType.VOTING_PO
- [ok] delegate-type: delegateByType delegates one power for the caller without a signature
    {"source": "0x213062749d906f7a15156399f8dee230c28ea39a", "file": "contracts/stakedToken/virtual-aave/VirtualGovernancePowerDelegationERC20.sol", "lines": [31, 33], "has": "_delegateByType(msg.sender, delegatee, delegationType);"}
    found: contracts/stakedToken/virtual-aave/VirtualGovernancePowerDelegationERC20.sol lines 31-33: function delegateByType(address delegatee, DelegationType delegationType) external override { _delegateByType(msg.sender
- [ok] stake: staking pulls the staker's LYRA into this contract and the staker gets stkLYRA
    {"source": "0x213062749d906f7a15156399f8dee230c28ea39a", "file": "contracts/stakedToken/virtual-aave/VirtualAAVEStakedToken.sol", "line": 132, "has": "IERC20(STAKED_TOKEN).safeTransferFrom(msg.sender, address(this), amount);"}
    found: contracts/stakedToken/virtual-aave/VirtualAAVEStakedToken.sol lines 132-132: IERC20(STAKED_TOKEN).safeTransferFrom(msg.sender, address(this), amount);
- [ok] no1271: the implementation has no ERC-1271 isValidSignature function
    {"selector": "0x213062749d906f7a15156399f8dee230c28ea39a", "fn": "isValidSignature(bytes32,bytes)(bytes4)", "absent": true}
    found: 0x1626ba7e absent
- [ok] admin-code: the proxy's admin is a contract
    {"code": "0xa02a1f97d9b4e9cb2c15a00d79dc9923102efd3a", "is": "contract"}
    found: contract, 2,171 bytes
- [ok] team: the verified source names Lyra as its author
    {"source": "0x213062749d906f7a15156399f8dee230c28ea39a", "file": "contracts/stakedToken/LyraSafetyModule.sol", "line": 13, "has": "@author Lyra"}
    found: contracts/stakedToken/LyraSafetyModule.sol lines 13-13: * @author Lyra
