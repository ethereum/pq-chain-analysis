# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
PendleInfiniFi-siUSD holders whose accounts take real code lose permit

Contract: PendleInfinifiSIUSD 0x13dd8034601ae91d1abcef4632083474fb043bb6 · project pendle
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x054fd342bb5578792ce83305fbd2ca4869352cb4#code)

Why this severity: A holder loses only the signed way, and only by moving its account to real code; approve still works.

What happens: The PendleInfiniFi-siUSD share token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. At the block 4,522.4 of its shares are held and it is not paused.

What the team can do: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.

Evidence:
- [permit](https://etherscan.io/address/0x054fd342bb5578792ce83305fbd2ca4869352cb4#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x054fd342bb5578792ce83305fbd2ca4869352cb4#code) sets the caller's own allowance without a signature.

# Sentences of What happens

- what-1: The PendleInfiniFi-siUSD share token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call.  (checks: symbol, recover, approve-body)
- what-2: A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.  (checks: recover, require, no-1271)
- what-3: At the block 4,522.4 of its shares are held and it is not paused.  (checks: supply, unpaused)

# Other parts and their checks

- evidence-1: checks recover, require, no-1271, no-1271-legacy
- evidence-2: checks approve-body
- justification: checks recover, approve-body, no-1271
- action: checks recover, require, approve-body, no-1271
- whose (users): checks supply
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"project": "pendle"}

# The author's checks, as run

- [ok] recover: permit recovers the signer with ECDSA
    {"source": "0x054fd342bb5578792ce83305fbd2ca4869352cb4", "file": "contracts/core/erc20/PendleERC20PermitUpg.sol", "line": 51, "has": "address signer = ECDSA.recover(hash, v, r, s);"}
    found: contracts/core/erc20/PendleERC20PermitUpg.sol lines 51-51: address signer = ECDSA.recover(hash, v, r, s);
- [ok] require: the recovered address must equal the holder; nothing asks the holder's account
    {"source": "0x054fd342bb5578792ce83305fbd2ca4869352cb4", "file": "contracts/core/erc20/PendleERC20PermitUpg.sol", "line": 52, "has": "require(signer == owner, \"ERC20Permit: invalid signature\");"}
    found: contracts/core/erc20/PendleERC20PermitUpg.sol lines 52-52: require(signer == owner, "ERC20Permit: invalid signature");
- [ok] approve-body: approve sets the caller's own allowance without a signature
    {"source": "0x054fd342bb5578792ce83305fbd2ca4869352cb4", "file": "contracts/core/erc20/PendleERC20Upg.sol", "lines": [144, 146], "has": "_approve(owner, spender, amount);"}
    found: contracts/core/erc20/PendleERC20Upg.sol lines 144-146: function approve(address spender, uint256 amount) external virtual override returns (bool) { address owner = _msgSender(
- [ok] no-1271: the implementation code holds no final ERC-1271 isValidSignature selector
    {"bytecode": "0x054fd342bb5578792ce83305fbd2ca4869352cb4", "has": "1626ba7e", "absent": true}
    found: absent in 15,961 bytes
- [ok] no-1271-legacy: the implementation code holds no legacy isValidSignature selector
    {"bytecode": "0x054fd342bb5578792ce83305fbd2ca4869352cb4", "has": "20c13b0b", "absent": true}
    found: absent in 15,961 bytes
- [ok] proxy-slot: the proxy at this address points at that implementation as its code
    {"storage": "0x13dd8034601ae91d1abcef4632083474fb043bb6", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x000000000000000000000000054fd342bb5578792ce83305fbd2ca4869352cb4"}
    found: 0x000000000000000000000000054fd342bb5578792ce83305fbd2ca4869352cb4
- [ok] supply: the token at this proxy has holders' supply
    {"call": "0x13dd8034601ae91d1abcef4632083474fb043bb6", "fn": "totalSupply()(uint256)", "is": "4522408792485616595683"}
    found: 4522408792485616595683
- [ok] unpaused: the token is not paused at the block
    {"call": "0x13dd8034601ae91d1abcef4632083474fb043bb6", "fn": "paused()(bool)", "is": "false"}
    found: False
- [ok] symbol: the token's symbol is PendleInfiniFi-siUSD
    {"call": "0x13dd8034601ae91d1abcef4632083474fb043bb6", "fn": "symbol()(string)", "is": "PendleInfiniFi-siUSD"}
    found: PendleInfiniFi-siUSD
- [ok] owner-pause: owner() returns the address the source names PENDLE_PAUSE_CONTROLLER
    {"call": "0x13dd8034601ae91d1abcef4632083474fb043bb6", "fn": "owner()(address)", "is": "0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e"}
    found: 0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e
- [ok] pause-const: the verified source names that address as the pause controller
    {"source": "0x054fd342bb5578792ce83305fbd2ca4869352cb4", "file": "contracts/core/StandardizedYield/implementations/InfiniFi/PendleInfiniFisiUSD.sol", "line": 40, "has": "address public constant PENDLE_PAUSE_CONTROLLER = 0x2aD631F72fB16d91c4953A7f4260A97C2fE2f31e;"}
    found: contracts/core/StandardizedYield/implementations/InfiniFi/PendleInfiniFisiUSD.sol lines 40-40: address public constant PENDLE_PAUSE_CONTROLLER = 0x2aD631F72fB16d91c4953A7f4260A97C2fE2f31e;
- [ok] pause-gate: the pause applies to transfers only; permit and approve are not gated by it
    {"source": "0x054fd342bb5578792ce83305fbd2ca4869352cb4", "file": "contracts/core/StandardizedYield/SYBaseUpg.sol", "line": 178, "has": "function _beforeTokenTransfer(address, address, uint256) internal virtual override whenNotPaused {}"}
    found: contracts/core/StandardizedYield/SYBaseUpg.sol lines 178-178: function _beforeTokenTransfer(address, address, uint256) internal virtual override whenNotPaused {}
- [ok] siusd-held: the deposits held here, as the siUSD receipts the deposit path takes
    {"call": "0xdbdc1ef57537e34680b898e1febd3d68c7389bcb", "fn": "balanceOf(address)(uint256)", "args": ["0x13dd8034601ae91d1abcef4632083474fb043bb6"], "is": "4522408792485616595683"}
    found: 4522408792485616595683
- [ok] team: the verified source names the contract as Pendle's SY for InfiniFi's siUSD
    {"source": "0x054fd342bb5578792ce83305fbd2ca4869352cb4", "file": "contracts/core/StandardizedYield/implementations/InfiniFi/PendleInfiniFisiUSD.sol", "line": 33, "has": "contract PendleInfinifiSIUSD is PendleERC4626UpgSYV2"}
    found: contracts/core/StandardizedYield/implementations/InfiniFi/PendleInfiniFisiUSD.sol lines 33-33: contract PendleInfinifiSIUSD is PendleERC4626UpgSYV2 {
