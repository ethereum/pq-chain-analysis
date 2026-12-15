# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Tsubasa NFT sale refuses private mints if its validator moves to real code

Contract: TsubasaNFTSales 0xec64b4d6d2dda9aec8e3b56a95841ce87078fb63
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xec64b4d6d2dda9aec8e3b56a95841ce87078fb63#code)

Why this severity: Breaks only if the validator moves to real code; the owner can replace the validator first.

What happens: This sale mints Tsubasa NFTs in a private round only for buyers who hold an ECDSA signature from one stored validator key. If that key's account takes real code, private mints fail; an EIP-7702 delegation keeps working. Both sales ended in March 2023; the owner can open them again.

What the team can do: Replace the validator with setValidator before moving the validator's account to real code.

Evidence:
- The [verified source](https://etherscan.io/address/0xec64b4d6d2dda9aec8e3b56a95841ce87078fb63#code) compares the recovered signer with the stored validator; setValidator lets the owner replace it.
- The [owner](https://etherscan.io/address/0x034ce369305bea51a39e8ebf455d0bd81110c78f) is an account without code that has sent 264 transactions and can set new sale times.

# Sentences of What happens

- what-1: This sale mints Tsubasa NFTs in a private round only for buyers who hold an ECDSA signature from one stored validator key.  (checks: mod, ecdsa, validator, minter)
- what-2: If that key's account takes real code, private mints fail; an EIP-7702 delegation keeps working.  (checks: ecdsa)
- what-3: Both sales ended in March 2023; the owner can open them again.  (checks: privend, pubend, settime, owner, ownernonce)

# Other parts and their checks

- evidence-1: checks ecdsa, setvalidator
- evidence-2: checks owner, ownercode, ownernonce, settime
- justification: checks ecdsa, setvalidator, owner, ownernonce
- action: checks setvalidator, owner
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"label": null}

# The author's checks, as run

- [ok] ecdsa: the signer recovered with ECDSA must equal the stored validator
    {"source": "0xec64b4d6d2dda9aec8e3b56a95841ce87078fb63", "file": "src/sales/TsubasaNFTSales.sol", "lines": [222, 231], "has": "validator =="}
    found: src/sales/TsubasaNFTSales.sol lines 222-231: return validator == ECDSA.recover( ECDSA.toEthSignedMessageHash( keccak256( abi.encode(address(this), msg.sender, _mintA
- [ok] mod: privateMint requires the validator's signature
    {"source": "0xec64b4d6d2dda9aec8e3b56a95841ce87078fb63", "file": "src/sales/TsubasaNFTSales.sol", "line": 127, "has": "verified(_mintAmount, _signature)"}
    found: src/sales/TsubasaNFTSales.sol lines 127-127: verified(_mintAmount, _signature)
- [ok] setvalidator: the owner can replace the validator
    {"source": "0xec64b4d6d2dda9aec8e3b56a95841ce87078fb63", "file": "src/sales/TsubasaNFTSales.sol", "lines": [197, 199], "has": "function setValidator(address _validator) external onlyOwner"}
    found: src/sales/TsubasaNFTSales.sol lines 197-199: function setValidator(address _validator) external onlyOwner { validator = _validator; }
- [ok] settime: setPrivateSaleTime (onlyOwner) sets new private sale times
    {"source": "0xec64b4d6d2dda9aec8e3b56a95841ce87078fb63", "file": "src/sales/TsubasaNFTSales.sol", "lines": [156, 161], "has": "privateSaleStartAt = _startAt;"}
    found: src/sales/TsubasaNFTSales.sol lines 156-161: function setPrivateSaleTime( uint256 _startAt, uint256 _endAt ) external onlyOwner { privateSaleStartAt = _startAt; priv
- [ok] validator: the stored validator key is set
    {"storage": "0xec64b4d6d2dda9aec8e3b56a95841ce87078fb63", "slot": "0xa", "is": "0x0000000000000000000000002e3c464d581374643e945c7a4c2915f975aea347"}
    found: 0x0000000000000000000000002e3c464d581374643e945c7a4c2915f975aea347
- [ok] privend: the private sale ended on 2023-03-02
    {"call": "0xec64b4d6d2dda9aec8e3b56a95841ce87078fb63", "fn": "privateSaleEndAt()(uint256)", "is": 1677758400}
    found: 1677758400
- [ok] pubend: the public sale ended on 2023-03-15
    {"call": "0xec64b4d6d2dda9aec8e3b56a95841ce87078fb63", "fn": "publicSaleEndAt()(uint256)", "is": 1678849200}
    found: 1678849200
- [ok] owner: the owner that can call setValidator and setPrivateSaleTime
    {"call": "0xec64b4d6d2dda9aec8e3b56a95841ce87078fb63", "fn": "owner()(address)", "is": "0x034ce369305bea51a39e8ebf455d0bd81110c78f"}
    found: 0x034ce369305bea51a39e8ebf455d0bd81110c78f
- [ok] ownercode: the owner has no code
    {"code": "0x034ce369305bea51a39e8ebf455d0bd81110c78f", "is": "empty"}
    found: empty, 0 bytes
- [ok] ownernonce: the owner has sent 264 transactions
    {"nonce": "0x034ce369305bea51a39e8ebf455d0bd81110c78f", "is": 264}
    found: 264
- [ok] minter: the sale still holds the NFT's MINTER_ROLE
    {"call": "0xd28530884947ac0d2f9ea77cfb90fe826286253f", "fn": "hasRole(bytes32,address)(bool)", "args": ["0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6", "0xec64b4d6d2dda9aec8e3b56a95841ce87078fb63"], "is": true}
    found: True
