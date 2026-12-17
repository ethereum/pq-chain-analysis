# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Discipline NFT mint signer needs an upgrade to change if it takes real code

Contract: KitV1 0x7a57a03f679e4c82276f58f7ef137e664ce17af6
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x129a1663b8a538e8627e9e2a40321c1fa739ac6f#code)

Why this severity: Signed mints stop if the signing key takes real code, until an upgrade; all 20 tokens are minted now.

What happens: This NFT collection mints a token to a buyer only with an ECDSA signature from its stored signing key. All 20 tokens are minted, so no mint can happen now; an upgrade can reopen it. If the key's account takes real code, signed mints stop until an upgrade replaces the key.

What the team can do: Replace the mint signer, or check its account has no real code, in any upgrade that reopens minting.

Evidence:
- [safeMint](https://etherscan.io/address/0x129a1663b8a538e8627e9e2a40321c1fa739ac6f#code) needs a signature that recovers to the stored signer, which only initialize sets, and it has run.
- [maxSupply](https://etherscan.io/address/0x7a57a03f679e4c82276f58f7ef137e664ce17af6#readProxyContract) is 20 and token 19, the 20th, is minted.

# Sentences of What happens

- what-1: This NFT collection mints a token to a buyer only with an ECDSA signature from its stored signing key.  (checks: ecdsa, mintsig)
- what-2: All 20 tokens are minted, so no mint can happen now; an upgrade can reopen it.  (checks: supplycheck, maxsupply, counter, last, nextnone, upgrade, adminslot, adminowner, ownernonce)
- what-3: If the key's account takes real code, signed mints stop until an upgrade replaces the key.  (checks: ecdsa, setsigner, initialized, upgrade, adminslot)

# Other parts and their checks

- evidence-1: checks ecdsa, mintsig, setsigner, initialized
- evidence-2: checks maxsupply, counter, last
- justification: checks ecdsa, mintsig, setsigner, initialized, maxsupply, counter
- action: checks setsigner, upgrade, adminslot, adminowner, ownernonce
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] ecdsa: the signature is recovered with ECDSA and compared with the given account
    {"source": "0x129a1663b8a538e8627e9e2a40321c1fa739ac6f", "file": "contracts/KitV1.sol", "line": 125, "has": "return hash.toEthSignedMessageHash().recover(signature) == account;"}
    found: contracts/KitV1.sol lines 125-125: return hash.toEthSignedMessageHash().recover(signature) == account;
- [ok] mintsig: safeMint requires a signature that recovers to the stored signer
    {"source": "0x129a1663b8a538e8627e9e2a40321c1fa739ac6f", "file": "contracts/KitV1.sol", "line": 144, "has": "require(_verifySigner(hash, signature, _signer), \"Invalid signature\");"}
    found: contracts/KitV1.sol lines 144-144: require(_verifySigner(hash, signature, _signer), "Invalid signature");
- [ok] setsigner: initialize, guarded by initializer, is where the signer is set
    {"source": "0x129a1663b8a538e8627e9e2a40321c1fa739ac6f", "file": "contracts/KitV1.sol", "lines": [80, 92], "has": "_signer = config.signer;"}
    found: contracts/KitV1.sol lines 80-92: function initialize(Config memory config) public initializer { __ERC721_init_unchained(config.name, config.symbol); __ER
- [ok] initialized: the proxy is initialized, so initialize cannot run again
    {"storage": "0x7a57a03f679e4c82276f58f7ef137e664ce17af6", "slot": "0x0", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] signer: the stored signer is 0xdaa71aaa...
    {"storage": "0x7a57a03f679e4c82276f58f7ef137e664ce17af6", "slot": "0x166", "is": "0x000000000000000000000000daa71aaae256d39b961b2df6e11903c6f7359799"}
    found: 0x000000000000000000000000daa71aaae256d39b961b2df6e11903c6f7359799
- [ok] signercode: the signer's account has no code at the block
    {"code": "0xdaa71aaae256d39b961b2df6e11903c6f7359799", "is": "empty"}
    found: empty, 0 bytes
- [ok] signernonce: the signer has sent no transaction
    {"nonce": "0xdaa71aaae256d39b961b2df6e11903c6f7359799", "is": 0}
    found: 0
- [ok] supplycheck: safeMint requires the next token id to be below maxSupply
    {"source": "0x129a1663b8a538e8627e9e2a40321c1fa739ac6f", "file": "contracts/KitV1.sol", "line": 161, "has": "require(tokenId < maxSupply, \"Exceed the max supply\");"}
    found: contracts/KitV1.sol lines 161-161: require(tokenId < maxSupply, "Exceed the max supply");
- [ok] maxsupply: the supply cap is 20
    {"call": "0x7a57a03f679e4c82276f58f7ef137e664ce17af6", "fn": "maxSupply()(uint256)", "is": "20"}
    found: 20
- [ok] counter: the token counter is 20, the cap
    {"storage": "0x7a57a03f679e4c82276f58f7ef137e664ce17af6", "slot": "0x168", "is": "0x0000000000000000000000000000000000000000000000000000000000000014"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000014
- [ok] last: token 19, the 20th, is minted
    {"call": "0x7a57a03f679e4c82276f58f7ef137e664ce17af6", "fn": "ownerOf(uint256)(address)", "args": ["19"], "is": "0xf3d0E50d24cD6f3F1C02Cabf6508E66d07E270a0"}
    found: 0xf3d0e50d24cd6f3f1c02cabf6508e66d07e270a0
- [ok] nextnone: no token 20 exists
    {"call": "0x7a57a03f679e4c82276f58f7ef137e664ce17af6", "fn": "ownerOf(uint256)(address)", "args": ["20"], "reverts_with": "ERC721: invalid token ID"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: ERC721: invalid token ID', 'data': '0x08c379a0000000000000000000000000000000000000000000000000000000000000)
- [ok] adminslot: the proxy's admin is the ProxyAdmin 0x1f695ade...
    {"storage": "0x7a57a03f679e4c82276f58f7ef137e664ce17af6", "slot": "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103", "is": "0x0000000000000000000000001f695ade5e13b8d7bdc41f5340c090cbfcd4eb47"}
    found: 0x0000000000000000000000001f695ade5e13b8d7bdc41f5340c090cbfcd4eb47
- [ok] upgrade: the proxy's admin contract has an upgrade function
    {"selector": "0x1f695ade5e13b8d7bdc41f5340c090cbfcd4eb47", "fn": "upgrade(address,address)"}
    found: 0x99a88ec4 present
- [ok] adminowner: the proxy admin's owner is 0x6bf283d7...
    {"call": "0x1f695ade5e13b8d7bdc41f5340c090cbfcd4eb47", "fn": "owner()(address)", "is": "0x6bf283D7Bfc75959f93c2A8e5233936146DCb201"}
    found: 0x6bf283d7bfc75959f93c2a8e5233936146dcb201
- [ok] ownernonce: the admin's owner has sent 33 transactions, a live key
    {"nonce": "0x6bf283d7bfc75959f93c2a8e5233936146dcb201", "is": 33}
    found: 33
- [ok] paused: the collection is not paused
    {"call": "0x7a57a03f679e4c82276f58f7ef137e664ce17af6", "fn": "paused()(bool)", "is": "false"}
    found: False
- [ok] eth: the proxy holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x7a57a03f679e4c82276f58f7ef137e664ce17af6"], "is": "0"}
    found: 0
