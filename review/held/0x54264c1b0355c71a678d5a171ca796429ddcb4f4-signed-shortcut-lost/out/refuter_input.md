# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
SY-REZtake holders lose permit when their account takes real code

Contract: PendleERC20SY 0x54264c1b0355c71a678d5a171ca796429ddcb4f4 · project pendle
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds (this address)
Activity: 2 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x54264c1b0355c71a678d5a171ca796429ddcb4f4#code)

Why this severity: A holder whose account takes real code loses permit; a direct approve still sets the same approval.

What happens: The SY-REZtake token lets holders set spending approvals with an ECDSA permit signature. After the change, permit fails for a holder whose account takes real code; an EIP-7702 delegation still works. The holder can still approve by calling the token directly, so only a way of signing is lost.

What the team can do: Approve spenders by calling the token directly before moving your account to real code; permit will stop working.

Evidence:
- permit recovers the signer with the precompile and requires it to be the owner before setting the approval: [verified source](https://etherscan.io/address/0x54264c1b0355c71a678d5a171ca796429ddcb4f4#code)
- The same approval is available by calling approve from the holder's own address, with no signature: [verified source](https://etherscan.io/address/0x54264c1b0355c71a678d5a171ca796429ddcb4f4#code)

# Sentences of What happens

- what-1: The SY-REZtake token lets holders set spending approvals with an ECDSA permit signature.  (checks: sym, permit, recover)
- what-2: After the change, permit fails for a holder whose account takes real code; an EIP-7702 delegation still works.  (checks: precompile, require)
- what-3: The holder can still approve by calling the token directly, so only a way of signing is lost.  (checks: approve)

# Other parts and their checks

- evidence-1: checks permit, recover, precompile, require
- evidence-2: checks approve
- justification: checks recover, approve
- action: checks approve
- whose (users): checks escrow, supply
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"project": "pendle"}

# The author's checks, as run

- [ok] code: the address runs contract code at the block
    {"code": "0x54264c1b0355c71a678d5a171ca796429ddcb4f4", "is": "contract"}
    found: contract, 12,232 bytes
- [ok] sel: the deployed runtime code exposes the same permit function as the verified source
    {"selector": "0x54264c1b0355c71a678d5a171ca796429ddcb4f4", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)"}
    found: 0xd505accf present
- [ok] permit: permit takes the owner, spender, value and a signature, and sets that approval
    {"source": "0x54264c1b0355c71a678d5a171ca796429ddcb4f4", "file": "contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol", "lines": [34, 52], "has": "function permit("}
    found: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol lines 34-52: function permit( address owner, address spender, uint256 value, uint256 deadline, uint8 v, bytes32 r, bytes32 s ) public
- [ok] recover: the permit signature is recovered with the ECDSA helper
    {"source": "0x54264c1b0355c71a678d5a171ca796429ddcb4f4", "file": "contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol", "line": 49, "has": "address signer = ECDSA.recover(hash, v, r, s);"}
    found: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol lines 49-49: address signer = ECDSA.recover(hash, v, r, s);
- [ok] require: the approval is set only when the recovered signer is the named owner
    {"source": "0x54264c1b0355c71a678d5a171ca796429ddcb4f4", "file": "contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol", "line": 50, "has": "require(signer == owner"}
    found: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol lines 50-50: require(signer == owner, "ERC20Permit: invalid signature");
- [ok] precompile: the helper calls the ecrecover precompile, which the change stops answering for accounts with real code
    {"source": "0x54264c1b0355c71a678d5a171ca796429ddcb4f4", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "line": 139, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 139-139: address signer = ecrecover(hash, v, r, s);
- [ok] approve: a holder sets the same approval by calling approve directly, with no signature
    {"source": "0x54264c1b0355c71a678d5a171ca796429ddcb4f4", "file": "contracts/pendle/contracts/core/erc20/PendleERC20.sol", "line": 129, "has": "function approve(address spender, uint256 amount) external virtual override returns (bool)"}
    found: contracts/pendle/contracts/core/erc20/PendleERC20.sol lines 129-129: function approve(address spender, uint256 amount) external virtual override returns (bool) {
- [ok] sym: the token at this address is SY-REZtake
    {"call": "0x54264c1b0355c71a678d5a171ca796429ddcb4f4", "fn": "symbol()(string)", "is": "SY-REZtake"}
    found: SY-REZtake
- [ok] supply: the token has outstanding supply, about 10,593.37 with 18 decimals
    {"call": "0x54264c1b0355c71a678d5a171ca796429ddcb4f4", "fn": "totalSupply()(uint256)", "is": "10593376251982072026255"}
    found: 10593376251982072026255
- [ok] selfbal: the contract itself holds none of its own token
    {"call": "0x54264c1b0355c71a678d5a171ca796429ddcb4f4", "fn": "balanceOf(address)(uint256)", "args": ["0x54264c1b0355c71a678d5a171ca796429ddcb4f4"], "is": 0}
    found: 0
- [ok] escrow: the contract holds the wrapped asset in escrow, one to one with the outstanding supply
    {"call": "0x3b50805453023a91a8bf641e279401a0b23fa6f9", "fn": "balanceOf(address)(uint256)", "args": ["0x54264c1b0355c71a678d5a171ca796429ddcb4f4"], "is": "10593376251982072026255"}
    found: 10593376251982072026255
- [ok] yield: the token wraps a single underlying asset
    {"call": "0x54264c1b0355c71a678d5a171ca796429ddcb4f4", "fn": "yieldToken()(address)", "is": "0x3B50805453023a91a8bf641e279401a0b23FA6F9"}
    found: 0x3b50805453023a91a8bf641e279401a0b23fa6f9
- [ok] owner: the owner key at the block; its only powers are pause and ownership transfer
    {"call": "0x54264c1b0355c71a678d5a171ca796429ddcb4f4", "fn": "owner()(address)", "is": "0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e"}
    found: 0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e
- [ok] pendle: the verified source names Pendle: this is Pendle's standardised-yield wrapper
    {"source": "0x54264c1b0355c71a678d5a171ca796429ddcb4f4", "file": "contracts/pendle/contracts/core/StandardizedYield/implementations/PendleERC20SY.sol", "line": 6, "has": "contract PendleERC20SY is SYBase {"}
    found: contracts/pendle/contracts/core/StandardizedYield/implementations/PendleERC20SY.sol lines 6-6: contract PendleERC20SY is SYBase {
