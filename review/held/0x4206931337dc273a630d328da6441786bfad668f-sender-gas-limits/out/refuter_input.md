# The card, as a reader sees it

[LOW] Breaks when EIP-8151 goes live · candidate  (as of 2026-11-18)
DOGE bridge mints sent with tight gas limits run out of gas under EIP-8151

Contract: Dogecoin 0x4206931337dc273a630d328da6441786bfad668f
Found by: eip-8151-impact · A transaction or signed operation with a tight gas limit runs out of gas once each signature check costs more.
Holds in ETH and priced tokens: $26, users' funds
Activity: 16,535 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x4206931337dc273a630d328da6441786bfad668f#code)

Why this severity: Mints sent with a tight limit fail under EIP-8151; the instruction stays open and a resend with more gas fixes it.

What happens: This token mints bridged DOGE when anyone sends an instruction signed by a minter, recovered with ecrecover. Under EIP-8151 each recovery costs more, and a real mint sent with a tight gas limit runs out of gas replayed under it.

What the team can do: Tell joinParty senders to re-estimate gas limits under EIP-8151: a real mint sent with 845 gas to spare runs out of gas.

Evidence:
- [joinParty](https://etherscan.io/address/0x4206931337dc273a630d328da6441786bfad668f#code) recovers the signer with ecrecover and mints only if it is a minter.
- [A real mint](https://etherscan.io/tx/0x505347f43996314b2fea98080f1897edf08bd58565406c41d8bbe17aefdbb7cd) sent directly here succeeds today and runs out of gas replayed under EIP-8151.

# Sentences of What happens

- what-1: This token mints bridged DOGE when anyone sends an instruction signed by a minter, recovered with ecrecover.  (checks: jp-open, jp-recover, jp-minter, jp-mint, minter)
- what-2: Under EIP-8151 each recovery costs more, and a real mint sent with a tight gas limit runs out of gas replayed under it.  (checks: eip, tx, r-today, r-8151)

# Other parts and their checks

- evidence-1: checks jp-recover, jp-minter, jp-mint
- evidence-2: checks tx, mint-log, r-today, r-8151
- justification: checks jp-recover, jp-once, r-today, r-8151, eip
- action: checks tx, sender, r-today, r-8151
- whose (users): checks jp-mint, mint-log
- pattern PQ-18, severity LOW, impact liveness, evidence level executed

# The author's checks, as run

- [ok] jp-open: joinParty is public: anyone can send a signed instruction
    {"source": "0x4206931337dc273a630d328da6441786bfad668f", "file": "Dogecoin.sol", "line": 23, "has": "function joinParty(address _to, uint256 _amount, uint256 _instructionId, uint8 _v, bytes32 _r, bytes32 _s) public override"}
    found: Dogecoin.sol lines 23-23: function joinParty(address _to, uint256 _amount, uint256 _instructionId, uint8 _v, bytes32 _r, bytes32 _s) public overri
- [ok] jp-recover: the signer is recovered with a plain ecrecover, no gas amount set in code
    {"source": "0x4206931337dc273a630d328da6441786bfad668f", "file": "Dogecoin.sol", "line": 27, "has": "address signer = ecrecover(hash, _v, _r, _s);"}
    found: Dogecoin.sol lines 27-27: address signer = ecrecover(hash, _v, _r, _s);
- [ok] jp-minter: the recovered signer must be a minter
    {"source": "0x4206931337dc273a630d328da6441786bfad668f", "file": "Dogecoin.sol", "line": 28, "has": "require(minters[signer], \"Not signed by a minter\");"}
    found: Dogecoin.sol lines 28-28: require(minters[signer], "Not signed by a minter");
- [ok] jp-mint: joinParty mints to the recipient named in the instruction
    {"source": "0x4206931337dc273a630d328da6441786bfad668f", "file": "Dogecoin.sol", "line": 30, "has": "mintCore(_to, _amount);"}
    found: Dogecoin.sol lines 30-30: mintCore(_to, _amount);
- [ok] jp-once: an instruction is marked fulfilled only after the mint, so a failed send can be resent
    {"source": "0x4206931337dc273a630d328da6441786bfad668f", "file": "Dogecoin.sol", "lines": [25, 32], "has": "instructionFulfilled[_instructionId] = true;"}
    found: Dogecoin.sol lines 25-32: require (!instructionFulfilled[_instructionId], "Instruction already fulfilled"); bytes32 hash = getSigningHash(keccak25
- [ok] minter: the recovered signer of recent mints is a minter at the block
    {"call": "0x4206931337dc273a630d328da6441786bfad668f", "fn": "minters(address)(bool)", "args": ["0x420693133795e8a8022691a047585afbeff4127d"], "is": true}
    found: True
- [ok] tx: a real joinParty sent directly to this address succeeds today (limit 67,007, used 66,162)
    {"tx": "0x505347f43996314b2fea98080f1897edf08bd58565406c41d8bbe17aefdbb7cd", "to": "0x4206931337dc273a630d328da6441786bfad668f", "ok": true}
    found: block 26,416,153, to 0x4206931337dc273a630d328da6441786bfad668f, succeeded
- [ok] mint-log: in that block this token minted DOGE to 0x29ff...dfee, the instruction's recipient, not the sender
    {"logs": "0x4206931337dc273a630d328da6441786bfad668f", "topic": "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef", "topics": ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x00000000000000000000000029ffcd598123eba08839e10cb9ad23dc28f2dfee"], "from": 26416153, "to": 26416153, "count": 1}
    found: 1 logs in blocks 26,416,153 to 26,416,153, the last in block 26,416,153
- [ok] sender: the mint's sender is an account without code, which sets its own gas limit
    {"code": "0x1e450f876eb84cca8984eede6c651293fd4e7aa9", "is": "empty"}
    found: empty, 0 bytes
- [ok] r-today: replayed today the mint reproduces its receipt (66,162 gas)
    {"replay": "0x505347f43996314b2fea98080f1897edf08bd58565406c41d8bbe17aefdbb7cd", "run": "today", "ok": true}
    found: today: succeeded
- [ok] r-8151: under EIP-8151 it runs out of gas at its 67,007 limit
    {"replay": "0x505347f43996314b2fea98080f1897edf08bd58565406c41d8bbe17aefdbb7cd", "run": "eip8151", "ok": false}
    found: eip8151: failed
- [skip] eip: EIP-8151 raises the price of a recovery
    {"ref": "https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md"}
    found: a written record, not re-run
