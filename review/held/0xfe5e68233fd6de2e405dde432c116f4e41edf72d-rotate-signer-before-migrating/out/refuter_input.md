# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Dark Labs Crossmint minting stops if the signer account takes real code

Contract: DarkLabs 0xfe5e68233fd6de2e405dde432c116f4e41edf72d · project darklabs
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 13 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xfe5e68233fd6de2e405dde432c116f4e41edf72d#code)

Why this severity: Nothing breaks until the key holder moves that account to real code, and a delegate can replace the key first.

What happens: This NFT contract mints allowlisted buyers through a Crossmint call that carries a signature from one stored key. The whitelist sale is closed at this block; delegates can reopen it. If the key holder's account takes real code, the signature stops recovering until a delegate installs a new key.

What the team can do: Have a delegate replace the stored signing key with setSigner before the signer's account takes real code.

Evidence:
- The [verified source](https://etherscan.io/address/0xfe5e68233fd6de2e405dde432c116f4e41edf72d#code) recovers each signature and accepts it only when it matches the stored key.
- A [Crossmint mint in January 2023](https://etherscan.io/tx/0x7120953f8e9841f909e09e9fce91b1d8290ecac978d1358fd740b24d697e2495) succeeded with a signature recovering to the key still stored there.

# Sentences of What happens

- what-1: This NFT contract mints allowlisted buyers through a Crossmint call that carries a signature from one stored key.  (checks: crossmint, ecdsa, stored, storedkey)
- what-2: The whitelist sale is closed at this block; delegates can reopen it.  (checks: state, salecheck, reopen, supply, delegates, delegate-gate)
- what-3: If the key holder's account takes real code, the signature stops recovering until a delegate installs a new key.  (checks: ecdsa, no1271, rotate, delegate-gate, delegates)

# Other parts and their checks

- evidence-1: checks ecdsa, stored
- evidence-2: checks tx, storedkey
- justification: checks ecdsa, rotate, delegate-gate
- action: checks rotate, delegate-gate, delegates
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"project": "darklabs"}

# The author's checks, as run

- [ok] ecdsa: each signature is recovered with ECDSA
    {"source": "0xfe5e68233fd6de2e405dde432c116f4e41edf72d", "file": "contracts/Common/Signed.sol", "line": 25, "has": "return hash.toEthSignedMessageHash().recover( signature );"}
    found: /contracts/Common/Signed.sol lines 25-25: return hash.toEthSignedMessageHash().recover( signature );
- [ok] stored: the recovered address is accepted only when it equals the stored key
    {"source": "0xfe5e68233fd6de2e405dde432c116f4e41edf72d", "file": "contracts/Common/Signed.sol", "lines": [28, 30], "has": "return extracted == _signer;"}
    found: /contracts/Common/Signed.sol lines 28-30: function _isAuthorizedSigner(address extracted) internal view virtual returns(bool){ return extracted == _signer; }
- [ok] crossmint: the Crossmint mint is the function that verifies the signature over the recipient
    {"source": "0xfe5e68233fd6de2e405dde432c116f4e41edf72d", "file": "contracts/DarkLabs/DarkLabs.sol", "lines": [109, 115], "has": "if(!_verifySignature(abi.encodePacked(recipient), signature))"}
    found: /contracts/DarkLabs/DarkLabs.sol lines 109-115: function crossMint( uint16 quantity, address recipient, bytes memory signature ) external payable onlyCrossmint { if(!_v
- [ok] rotate: a delegate can replace the stored key with setSigner
    {"source": "0xfe5e68233fd6de2e405dde432c116f4e41edf72d", "file": "contracts/DarkLabs/DarkLabs.sol", "lines": [166, 167], "has": "function setSigner(address signer) external onlyDelegates{"}
    found: /contracts/DarkLabs/DarkLabs.sol lines 166-167: function setSigner(address signer) external onlyDelegates{ _setSigner(signer);
- [ok] delegate-gate: setSigner and setConfig are open to delegates only
    {"source": "0xfe5e68233fd6de2e405dde432c116f4e41edf72d", "file": "contracts/Common/Delegated.sol", "lines": [10, 12], "has": "require(_delegates[msg.sender], \"Invalid delegate\" );"}
    found: /contracts/Common/Delegated.sol lines 10-12: modifier onlyDelegates { require(_delegates[msg.sender], "Invalid delegate" ); _;
- [ok] setdelegate: the owner sets and removes delegates
    {"source": "0xfe5e68233fd6de2e405dde432c116f4e41edf72d", "file": "contracts/Common/Delegated.sol", "lines": [25, 26], "has": "function setDelegate(address addr, bool isDelegate_) public onlyOwner {"}
    found: /contracts/Common/Delegated.sol lines 25-26: function setDelegate(address addr, bool isDelegate_) public onlyOwner { _delegates[addr] = isDelegate_;
- [ok] delegates: the owner is a delegate, so the key and the sale state can be replaced
    {"call": "0xfe5e68233fd6de2e405dde432c116f4e41edf72d", "fn": "isDelegate(address)(bool)", "args": ["0xFaa0c53401FDaae464d8bab1B6Aa4d8e1f5E23C0"], "from": "0xFaa0c53401FDaae464d8bab1B6Aa4d8e1f5E23C0", "is": true}
    found: True
- [ok] owner: the owner that sets delegates
    {"call": "0xfe5e68233fd6de2e405dde432c116f4e41edf72d", "fn": "owner()(address)", "is": "0xFaa0c53401FDaae464d8bab1B6Aa4d8e1f5E23C0"}
    found: 0xfaa0c53401fdaae464d8bab1b6aa4d8e1f5e23c0
- [ok] state: the whitelist sale is state NONE (closed) at the block, with max supply 875
    {"call": "0xfe5e68233fd6de2e405dde432c116f4e41edf72d", "fn": "config()(uint64,uint16,uint8)", "is": [1000000000000000000, 875, 0]}
    found: 1000000000000000000, 875, 0
- [ok] salecheck: both mint paths revert while the sale state is not WHITELIST
    {"source": "0xfe5e68233fd6de2e405dde432c116f4e41edf72d", "file": "contracts/DarkLabs/DarkLabs.sol", "lines": [179, 182], "has": "if(cfg.saleState != SaleState.WHITELIST)"}
    found: /contracts/DarkLabs/DarkLabs.sol lines 179-182: function _mintPacks(uint16 quantity, address recipient) internal{ MintConfig memory cfg = config; if(cfg.saleState != Sa
- [ok] reopen: setConfig accepts the WHITELIST state and writes the new config
    {"source": "0xfe5e68233fd6de2e405dde432c116f4e41edf72d", "file": "contracts/DarkLabs/DarkLabs.sol", "lines": [154, 159], "has": "if(uint8(newConfig.saleState) > 1) revert InvalidSaleState();"}
    found: /contracts/DarkLabs/DarkLabs.sol lines 154-159: function setConfig(MintConfig calldata newConfig) external onlyDelegates{ if(newConfig.maxSupply < totalSupply()) revert
- [ok] supply: 333 tokens are minted, under the 875 cap, so the sale can be reopened
    {"call": "0xfe5e68233fd6de2e405dde432c116f4e41edf72d", "fn": "totalSupply()(uint256)", "is": 333}
    found: 333
- [ok] storedkey: the trusted signing key held in storage
    {"storage": "0xfe5e68233fd6de2e405dde432c116f4e41edf72d", "slot": 11, "is": "0x243eed63b365f896b21ba837ad3fbdb2c2ef518f"}
    found: 0x000000000000000000000000243eed63b365f896b21ba837ad3fbdb2c2ef518f
- [ok] signer: the key holder's account is an EOA today; the notice is for when it takes real code
    {"code": "0x243eed63b365f896b21ba837ad3fbdb2c2ef518f", "is": "empty"}
    found: empty, 0 bytes
- [ok] no1271: no ERC-1271 fallback for a signer with code
    {"selector": "0xfe5e68233fd6de2e405dde432c116f4e41edf72d", "fn": "isValidSignature(bytes32,bytes)(bytes4)", "absent": true}
    found: 0x1626ba7e absent
- [ok] tx: the January 2023 signed mint to this contract succeeded
    {"tx": "0x7120953f8e9841f909e09e9fce91b1d8290ecac978d1358fd740b24d697e2495", "to": "0xfe5e68233fd6de2e405dde432c116f4e41edf72d", "ok": true}
    found: block 16,369,462, to 0xfe5e68233fd6de2e405dde432c116f4e41edf72d, succeeded
- [ok] namecall: the collection's name on chain
    {"call": "0xfe5e68233fd6de2e405dde432c116f4e41edf72d", "fn": "name()(string)", "is": "Dark Labs"}
    found: Dark Labs
