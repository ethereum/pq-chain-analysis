# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
WOOL Pouch claims stop if the claim signer's account takes real code

Contract: CaveGamePouchClaim 0x13b4e6316af63773b24482301bb7f2305d82a847 · project wolf-game
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0xa0dd2000f3adfa6e13d93aa91d7ede0bfced5966#code)

Why this severity: Nothing breaks unless the signer's account takes real code; the owner can replace the signer first.

What happens: Each wallet claims one WOOL Pouch NFT with a claim signed by one stored signer key, the team's signing server. Claims are open. If the signer's account takes real code, every claim fails until the owner sets a new signer; an EIP-7702 delegation keeps working.

What the team can do: Replace the signer with setSigner before the signing server's account moves to real code.

Evidence:
- [claim](https://etherscan.io/address/0xa0dd2000f3adfa6e13d93aa91d7ede0bfced5966#code) requires the recovered signer to equal the stored signer; setSigner lets the owner replace it.
- The [signer](https://etherscan.io/address/0x78720dde0b4b5c6fa2b1d95c2bd31267ca14d3a7) has no code; the [owner](https://etherscan.io/address/0x25025e203f892f50c357bc0703eaf258879a8def) has sent 708 transactions.

# Sentences of What happens

- what-1: Each wallet claims one WOOL Pouch NFT with a claim signed by one stored signer key, the team's signing server.  (checks: recover, once, server, signer, mint, controller)
- what-2: Claims are open. If the signer's account takes real code, every claim fails until the owner sets a new signer; an EIP-7702 delegation keeps working.  (checks: paused, recover, setter, owner)

# Other parts and their checks

- evidence-1: checks recover, setter
- evidence-2: checks signer, signercode, owner, ownernonce
- justification: checks recover, setter, owner
- action: checks setter, owner, server
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"project": "wolf-game"}

# The author's checks, as run

- [ok] recover: claim recovers the signer with ECDSA and requires it to equal the stored signer
    {"source": "0xa0dd2000f3adfa6e13d93aa91d7ede0bfced5966", "file": "contracts/aux/CaveGamePouchClaim.sol", "lines": [53, 56], "has": "messageHash.toEthSignedMessageHash().recover(signature) == signer,"}
    found: /contracts/aux/CaveGamePouchClaim.sol lines 53-56: require( messageHash.toEthSignedMessageHash().recover(signature) == signer, "THAT SIGNATURE IS A FAKE" );
- [ok] once: each wallet claims once
    {"source": "0xa0dd2000f3adfa6e13d93aa91d7ede0bfced5966", "file": "contracts/aux/CaveGamePouchClaim.sol", "line": 50, "has": "require(!claimed[_msgSender()], \"CANNOT CLAIM POUCH TWICE\");"}
    found: /contracts/aux/CaveGamePouchClaim.sol lines 50-50: require(!claimed[_msgSender()], "CANNOT CLAIM POUCH TWICE");
- [ok] server: the signer is the team's signing server
    {"source": "0xa0dd2000f3adfa6e13d93aa91d7ede0bfced5966", "file": "contracts/aux/CaveGamePouchClaim.sol", "line": 29, "has": "the address of the server signing the messages"}
    found: /contracts/aux/CaveGamePouchClaim.sol lines 29-29: * @param _signer the address of the server signing the messages
- [ok] setter: the owner replaces the signer
    {"source": "0xa0dd2000f3adfa6e13d93aa91d7ede0bfced5966", "file": "contracts/aux/CaveGamePouchClaim.sol", "lines": [77, 79], "has": "function setSigner(address _signer) external onlyOwner {"}
    found: /contracts/aux/CaveGamePouchClaim.sol lines 77-79: function setSigner(address _signer) external onlyOwner { signer = _signer; }
- [ok] signer: the stored signer at the block
    {"call": "0x13b4e6316af63773b24482301bb7f2305d82a847", "fn": "signer()(address)", "is": "0x78720Dde0b4B5c6fa2b1d95C2bD31267ca14D3a7"}
    found: 0x78720dde0b4b5c6fa2b1d95c2bd31267ca14d3a7
- [ok] signercode: the signer's account has no code
    {"code": "0x78720dde0b4b5c6fa2b1d95c2bd31267ca14d3a7", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner: the owner that can call setSigner
    {"call": "0x13b4e6316af63773b24482301bb7f2305d82a847", "fn": "owner()(address)", "is": "0x25025E203f892F50c357BC0703eAF258879a8DEF"}
    found: 0x25025e203f892f50c357bc0703eaf258879a8def
- [ok] ownernonce: the owner is a live account that has sent transactions
    {"nonce": "0x25025e203f892f50c357bc0703eaf258879a8def", "min": 708}
    found: 708
- [ok] paused: claims are not paused
    {"call": "0x13b4e6316af63773b24482301bb7f2305d82a847", "fn": "paused()(bool)", "is": false}
    found: False
- [ok] controller: WoolPouch lets this proxy mint
    {"call": "0xb76fbbb30e31f2c3bdaa2466cfb1cfe39b220d06", "fn": "controllers(address)(bool)", "args": ["0x13b4e6316af63773b24482301bb7f2305d82a847"], "is": true}
    found: True
- [ok] mint: a pouch mint from this proxy succeeds at the block
    {"call": "0xb76fbbb30e31f2c3bdaa2466cfb1cfe39b220d06", "data": "0xbec27fbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000005b4", "from": "0x13b4e6316af63773b24482301bb7f2305d82a847", "is": "0x"}
    found: 0x
- [ok] team: the verified source names Wolf Game
    {"source": "0xa0dd2000f3adfa6e13d93aa91d7ede0bfced5966", "file": "contracts/token/WoolPouch.sol", "line": 312, "has": "on the Wolf Game site"}
    found: /contracts/token/WoolPouch.sol lines 312-312: '","description": "Sellers: before listing, claim any unlocked WOOL in your Pouch on the Wolf Game site.<br /><br />Buye
