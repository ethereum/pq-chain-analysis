# The card, as a reader sees it

[LOW] Breaks when EIP-8151 goes live · candidate  (as of 2026-11-18)
The Mine Box: signed mints with tight gas limits fail under EIP-8151

Contract: TheMineBoxV2 0x2b3c1760a126275002cf7ea003fa4d513cc89f0d
Found by: eip-8151-impact · A transaction or signed operation with a tight gas limit runs out of gas once each signature check costs more.
Holds in ETH and priced tokens: $0 (this address)
Activity: 18,674 transactions in 90 days
Upgradeable: yes
Code: verified (https://etherscan.io/address/0xa765f7d5676039301b13146cca9b996864d1d088#code)

Why this severity: A sender's gas limit: ecrecover gets all remaining gas, so a new gas estimate after activation fixes it.

What happens: The Mine Box mints an NFT to its caller when a key holding its minter-signer role signed the request; ecrecover gets all remaining gas. A real mint sent here on 2026-11-18 succeeds as sent and reverts when replayed under EIP-8151, which makes each recovery dearer.

What the team can do: Have senders of signed safeMint calls, and any mint page that sets their gas, re-estimate gas after EIP-8151 activates.

Evidence:
- [safeMint](https://etherscan.io/address/0xa765f7d5676039301b13146cca9b996864d1d088#code) recovers the signer with ecrecover and requires it to hold the minter-signer role.
- [A real signed mint](https://etherscan.io/tx/0xb8a737deff06cd902e5d98085aa7d547d48d2e4596b5bd37d2d3a6cd9fd85192) sent here succeeds as sent and reverts when replayed under EIP-8151.

# Sentences of What happens

- what-1: The Mine Box mints an NFT to its caller when a key holding its minter-signer role signed the request; ecrecover gets all remaining gas.  (checks: name, src-sender, src-recover, src-role, role-held, gas-all)
- what-2: A real mint sent here on 2026-11-18 succeeds as sent and reverts when replayed under EIP-8151, which makes each recovery dearer.  (checks: tx, replay-today, replay-8151)

# Other parts and their checks

- evidence-1: checks src-sig, src-recover, src-role
- evidence-2: checks tx, replay-today, replay-8151
- justification: checks gas-all, replay-today, replay-8151, replay-other
- action: checks src-sig, gas-all, replay-8151
- pattern PQ-18, severity LOW, impact liveness, evidence level executed

# The author's checks, as run

- [ok] name: the proxy's name() is The Mine Box
    {"call": "0x2b3c1760a126275002cf7ea003fa4d513cc89f0d", "fn": "name()(string)", "is": "The Mine Box"}
    found: The Mine Box
- [ok] src-sig: safeMint has a public overload that takes a signature
    {"source": "0xa765f7d5676039301b13146cca9b996864d1d088", "file": "contracts/TheMineBoxV2.sol", "lines": [51, 57], "has": "bytes calldata signature"}
    found: contracts/TheMineBoxV2.sol lines 51-57: function safeMint( address to, uint256 tokenId, string memory uri, uint256 timestamp, bytes calldata signature ) public 
- [ok] src-sender: the signed mint goes only to its caller
    {"source": "0xa765f7d5676039301b13146cca9b996864d1d088", "file": "contracts/TheMineBoxV2.sol", "line": 60, "has": "require(msg.sender == to, \"TheMineBoxV2: invalid sender\");"}
    found: contracts/TheMineBoxV2.sol lines 60-60: require(msg.sender == to, "TheMineBoxV2: invalid sender");
- [ok] src-recover: the signer is recovered with ecrecover
    {"source": "0xa765f7d5676039301b13146cca9b996864d1d088", "file": "contracts/TheMineBoxV2.sol", "line": 148, "has": "return ecrecover(ethSignedMessageHash, v, r, s);"}
    found: contracts/TheMineBoxV2.sol lines 148-148: return ecrecover(ethSignedMessageHash, v, r, s);
- [ok] src-role: the recovered signer must hold MINTER_SIGNER_ROLE
    {"source": "0xa765f7d5676039301b13146cca9b996864d1d088", "file": "contracts/TheMineBoxV2.sol", "line": 75, "has": "_checkRole(MINTER_SIGNER_ROLE, signer);"}
    found: contracts/TheMineBoxV2.sol lines 75-75: _checkRole(MINTER_SIGNER_ROLE, signer);
- [ok] role-held: the key recovered in real mints holds MINTER_SIGNER_ROLE at the block
    {"call": "0x2b3c1760a126275002cf7ea003fa4d513cc89f0d", "fn": "hasRole(bytes32,address)(bool)", "args": ["0xc1a8309526ad9632264c00818c98b089fd5ea7e637b2331e920bd1b710966495", "0x65562bab6128dd563f412e308741563266597b14"], "is": true}
    found: True
- [ok] signer-code: the signer key has no code at the block
    {"code": "0x65562bab6128dd563f412e308741563266597b14", "is": "empty"}
    found: empty, 0 bytes
- [ok] paused: the contract is not paused at the block
    {"call": "0x2b3c1760a126275002cf7ea003fa4d513cc89f0d", "fn": "paused()(bool)", "is": false}
    found: False
- [ok] gas-all: the recovery is a STATICCALL to address 1 given GAS, no fixed amount
    {"bytecode": "0xa765f7d5676039301b13146cca9b996864d1d088", "has": "60019060a0016020604051602081039080840390855afa"}
    found: present in 12,913 bytes
- [ok] tx: the signed mint was sent straight to this proxy and succeeded
    {"tx": "0xb8a737deff06cd902e5d98085aa7d547d48d2e4596b5bd37d2d3a6cd9fd85192", "to": "0x2b3c1760a126275002cf7ea003fa4d513cc89f0d", "ok": true}
    found: block 26,438,626, to 0x2b3c1760a126275002cf7ea003fa4d513cc89f0d, succeeded
- [ok] sender-code: its sender has no code
    {"code": "0xdad51cda467784e6121dba578edd5b2f8b05fa9c", "is": "empty"}
    found: empty, 0 bytes
- [ok] replay-today: the mint replays as sent under today's rules
    {"replay": "0xb8a737deff06cd902e5d98085aa7d547d48d2e4596b5bd37d2d3a6cd9fd85192", "run": "today", "ok": true}
    found: today: succeeded
- [ok] replay-8151: the same mint reverts under EIP-8151 alone
    {"replay": "0xb8a737deff06cd902e5d98085aa7d547d48d2e4596b5bd37d2d3a6cd9fd85192", "run": "eip8151", "ok": false}
    found: eip8151: failed
- [ok] replay-other: another signed mint sent here passes under EIP-8151
    {"replay": "0x976452bab3a1685d71e1864930d95dcf1658b83eb8f9338cbc5a43f90a193e54", "run": "eip8151", "ok": true}
    found: eip8151: succeeded
- [ok] eth: the proxy holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x2b3c1760a126275002cf7ea003fa4d513cc89f0d"], "is": 0}
    found: 0
