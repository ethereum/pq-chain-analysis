# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Hero sellers lose sales if their account takes real code

Contract: VersaillesHeroesCtrl 0x09f637097c211fe86988ce2b35a0dff9ce9847f5
Found by: ecrecover-caller-census · Joining or registering needs the account's own signature; an account with real code can no longer join.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x09f637097c211fe86988ce2b35a0dff9ce9847f5#code)

Why this severity: The buyer sends buyHero, so a seller whose account takes real code cannot vouch; the NFT stays in its wallet.

Not fixed by the amended EIP-8151: no-vouch

What happens: Sellers sign listings that a buyer fills through buyHero. buy recovers the seller with ECDSA, requires the recovered address to equal the seller and differ from the buyer. The buyer sends, so a seller whose account takes real code cannot vouch and the sale fails; the NFT stays in its wallet.

What the team can do: Tell sellers to finish their sales before their account takes real code; the buyer sends buyHero.

Evidence:
- [buyHero](https://etherscan.io/address/0x09f637097c211fe86988ce2b35a0dff9ce9847f5#code) calls buy, which checks the seller's signature through checkSigner and rejects a seller who is the caller.
- [checkSigner](https://etherscan.io/address/0x09f637097c211fe86988ce2b35a0dff9ce9847f5#code) recovers the signer with ECDSA and requires it to equal the named seller.
- [buy](https://etherscan.io/address/0x09f637097c211fe86988ce2b35a0dff9ce9847f5#code) transfers the NFT from the seller to the buyer; the contract is not paused at the block.

# Sentences of What happens

- what-1: Sellers sign listings that a buyer fills through buyHero.  (checks: buyhero, buy, cmp)
- what-2: buy recovers the seller with ECDSA, requires the recovered address to equal the seller and differ from the buyer.  (checks: buy, rec, cmp, neq)
- what-3: The buyer sends, so a seller whose account takes real code cannot vouch and the sale fails; the NFT stays in its wallet.  (checks: neq, nft)

# Other parts and their checks

- evidence-1: checks buyhero, buy, cmp, neq
- evidence-2: checks check, cmp
- evidence-3: checks nft, paused
- justification: checks neq, cmp
- action: checks neq, cmp
- pattern PQ-21, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] buyhero: buyHero is the external sale entry point
    {"source": "0x09f637097c211fe86988ce2b35a0dff9ce9847f5", "file": "VersaillesHeroesCtrl.sol", "lines": [288, 294], "has": "function buyHero(uint256 _tokenId, address _paymentToken, uint256 _price, uint256 _fee,address _seller,"}
    found: VersaillesHeroesCtrl.sol lines 288-294 (the run's source cache): function buyHero(uint256 _tokenId, address _paymentToken, uint256 _price, uint256 _fee,address _seller, uint256 _listing
- [ok] buy: buy checks the seller's signature with checkSigner
    {"source": "0x09f637097c211fe86988ce2b35a0dff9ce9847f5", "file": "VersaillesHeroesCtrl.sol", "line": 256, "has": "checkSigner(hash, _rsv, _seller);"}
    found: VersaillesHeroesCtrl.sol lines 256-256 (the run's source cache): checkSigner(hash, _rsv, _seller);
- [ok] check: checkSigner recovers the signer with ECDSA
    {"source": "0x09f637097c211fe86988ce2b35a0dff9ce9847f5", "file": "VersaillesHeroesCtrl.sol", "lines": [102, 106], "has": "address signerTemp = _hash.toEthSignedMessageHash().recover(_rsv);"}
    found: VersaillesHeroesCtrl.sol lines 102-106 (the run's source cache): function checkSigner(bytes32 _hash, bytes memory _rsv, address _signer) internal { require(!hashHistory[_hash], "hash ex
- [ok] rec: ECDSA.recover calls ecrecover directly
    {"source": "0x09f637097c211fe86988ce2b35a0dff9ce9847f5", "file": "ECDSA.sol", "line": 171, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: ECDSA.sol lines 171-171 (the run's source cache): address signer = ecrecover(hash, v, r, s);
- [ok] cmp: the recovered signer must equal the named seller
    {"source": "0x09f637097c211fe86988ce2b35a0dff9ce9847f5", "file": "VersaillesHeroesCtrl.sol", "line": 106, "has": "require(signerTemp == _signer, \"signer not match\");"}
    found: VersaillesHeroesCtrl.sol lines 106-106 (the run's source cache): require(signerTemp == _signer, "signer not match");
- [ok] neq: the seller must differ from the buyer who calls
    {"source": "0x09f637097c211fe86988ce2b35a0dff9ce9847f5", "file": "VersaillesHeroesCtrl.sol", "line": 253, "has": "require(_seller != msg.sender, \"buy self\" );"}
    found: VersaillesHeroesCtrl.sol lines 253-253 (the run's source cache): require(_seller != msg.sender, "buy self" );
- [ok] nft: buy transfers the NFT from the seller to the buyer
    {"source": "0x09f637097c211fe86988ce2b35a0dff9ce9847f5", "file": "VersaillesHeroesCtrl.sol", "line": 271, "has": "NFT(_nftToken).transferFrom(_seller, msg.sender, _tokenId);"}
    found: VersaillesHeroesCtrl.sol lines 271-271 (the run's source cache): NFT(_nftToken).transferFrom(_seller, msg.sender, _tokenId);
- [ok] paused: the contract is not paused at the block
    {"call": "0x09f637097c211fe86988ce2b35a0dff9ce9847f5", "fn": "paused()(bool)", "args": [], "is": false}
    found: False
