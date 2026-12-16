# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Pendle's Sophon farming token holders whose accounts take real code lose permit

Contract: PendleSophonFarmingSY 0xbe9a9b386fdba0de5fd76fa2495b0940102ea1e4 · project pendle
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xbe9a9b386fdba0de5fd76fa2495b0940102ea1e4#code)

Why this severity: A holder loses only the signed way, and only by moving its account to real code; the direct approve still works.

What happens: The SY-sfPEPE token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. No shares are outstanding at the block and transfers are not paused.

What the team can do: Tell users of the share token that permit stops once their account takes real code; a direct approve call keeps working.

Evidence:
- [permit](https://etherscan.io/address/0xbe9a9b386fdba0de5fd76fa2495b0940102ea1e4#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xbe9a9b386fdba0de5fd76fa2495b0940102ea1e4#code) sets the caller's own allowance without a signature.

# Sentences of What happens

- what-1: The SY-sfPEPE token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call.  (checks: symbol, permit-body, recover, match, approve-body)
- what-2: A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.  (checks: recover, match)
- what-3: No shares are outstanding at the block and transfers are not paused.  (checks: supply, paused)

# Other parts and their checks

- evidence-1: checks permit-body, recover, match, no-1271, no-1271-legacy
- evidence-2: checks approve-body
- justification: checks recover, match, approve-body
- action: checks recover, match, approve-body
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"project": "pendle"}

# The author's checks, as run

- [ok] contract-name: the contract at this address is PendleSophonFarmingSY, a Pendle standardized-yield share token
    {"source": "0xbe9a9b386fdba0de5fd76fa2495b0940102ea1e4", "file": "contracts/pendle/contracts/core/StandardizedYield/implementations/Sophon/PendleSophonFarmingSY.sol", "line": 8, "has": "contract PendleSophonFarmingSY is SYBaseWithRewards"}
    found: contracts/pendle/contracts/core/StandardizedYield/implementations/Sophon/PendleSophonFarmingSY.sol lines 8-8: contract PendleSophonFarmingSY is SYBaseWithRewards {
- [ok] team: the verified source names the team: Pendle's ERC20 implementation
    {"source": "0xbe9a9b386fdba0de5fd76fa2495b0940102ea1e4", "file": "contracts/pendle/contracts/core/erc20/PendleERC20.sol", "line": 11, "has": "Pendle's ERC20 implementation"}
    found: contracts/pendle/contracts/core/erc20/PendleERC20.sol lines 11-11: * @dev Pendle's ERC20 implementation, modified from @openzeppelin implementation
- [ok] symbol: the token's symbol is SY-sfPEPE
    {"call": "0xbe9a9b386fdba0de5fd76fa2495b0940102ea1e4", "fn": "symbol()(string)", "is": "SY-sfPEPE"}
    found: SY-sfPEPE
- [ok] permit-body: permit is defined here
    {"source": "0xbe9a9b386fdba0de5fd76fa2495b0940102ea1e4", "file": "contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol", "line": 34, "has": "function permit("}
    found: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol lines 34-34: function permit(
- [ok] recover: permit recovers the signer with ECDSA
    {"source": "0xbe9a9b386fdba0de5fd76fa2495b0940102ea1e4", "file": "contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol", "line": 49, "has": "address signer = ECDSA.recover(hash, v, r, s);"}
    found: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol lines 49-49: address signer = ECDSA.recover(hash, v, r, s);
- [ok] match: the recovered address must be the holder
    {"source": "0xbe9a9b386fdba0de5fd76fa2495b0940102ea1e4", "file": "contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol", "line": 50, "has": "require(signer == owner, \"ERC20Permit: invalid signature\");"}
    found: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol lines 50-50: require(signer == owner, "ERC20Permit: invalid signature");
- [ok] approve-body: approve sets the caller's own allowance without a signature
    {"source": "0xbe9a9b386fdba0de5fd76fa2495b0940102ea1e4", "file": "contracts/pendle/contracts/core/erc20/PendleERC20.sol", "lines": [129, 131], "has": "address owner = _msgSender();"}
    found: contracts/pendle/contracts/core/erc20/PendleERC20.sol lines 129-131: function approve(address spender, uint256 amount) external virtual override returns (bool) { address owner = _msgSender(
- [ok] no-1271: the code holds no ERC-1271 isValidSignature selector
    {"bytecode": "0xbe9a9b386fdba0de5fd76fa2495b0940102ea1e4", "has": "1626ba7e", "absent": true}
    found: absent in 16,830 bytes
- [ok] no-1271-legacy: the code holds no legacy isValidSignature selector
    {"bytecode": "0xbe9a9b386fdba0de5fd76fa2495b0940102ea1e4", "has": "20c13b0b", "absent": true}
    found: absent in 16,830 bytes
- [ok] supply: no shares are outstanding at the block
    {"call": "0xbe9a9b386fdba0de5fd76fa2495b0940102ea1e4", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] paused: token transfers are not paused at the block
    {"call": "0xbe9a9b386fdba0de5fd76fa2495b0940102ea1e4", "fn": "paused()(bool)", "is": false}
    found: False
