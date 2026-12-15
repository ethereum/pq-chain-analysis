# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Odd Orc whitelist mint refuses passes if its signer moves to real code

Contract: OddOrcsMint 0xd45c8075102828bd00cae96547defc851bf04f0c
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x2a096e1e324f52844a4bdca9008011b15fa1f9ed#code)

Why this severity: Breaks only if the signer key's account moves to real code; the owner can replace the key first.

What happens: This NFT sale mints to whitelisted buyers only with a pass that one stored key signs, checked with ECDSA. If that key's account takes real code, every pass fails; an EIP-7702 delegation keeps working. The sale ended in January 2023 and its supply cap is reached, but the owner can reopen it.

What the team can do: Replace the whitelist signer with setDesignatedSigner before that key's account moves to real code.

Evidence:
- [whitelistSaleMint](https://etherscan.io/address/0x2a096e1e324f52844a4bdca9008011b15fa1f9ed#code) requires the ECDSA signer of the pass to equal the stored designatedSigner.
- The [owner](https://etherscan.io/address/0x9d4f454d2333c17c2abf1dca2797a36eb72e21ac) can replace that key with setDesignatedSigner and reset the sale's window and cap.

# Sentences of What happens

- what-1: This NFT sale mints to whitelisted buyers only with a pass that one stored key signs, checked with ECDSA.  (checks: recover, compare, signer)
- what-2: If that key's account takes real code, every pass fails; an EIP-7702 delegation keeps working.  (checks: recover, compare, signer-code)
- what-3: The sale ended in January 2023 and its supply cap is reached, but the owner can reopen it.  (checks: window, wl-state, supply, maxsupply, reopen, raisecap, owner, owner-live)

# Other parts and their checks

- evidence-1: checks recover, compare, signer
- evidence-2: checks setter, owner, owner-live, reopen, raisecap
- justification: checks recover, compare, setter, owner, owner-live
- action: checks setter, owner, owner-live
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] recover: the pass is recovered with ECDSA only
    {"source": "0x2a096e1e324f52844a4bdca9008011b15fa1f9ed", "file": "contracts/utils/OddOrcsWhitelist.sol", "line": 54, "has": "return ECDSAUpgradeable.recover(digest, _whitelist.signature);"}
    found: contracts/utils/OddOrcsWhitelist.sol lines 54-54: return ECDSAUpgradeable.recover(digest, _whitelist.signature);
- [ok] compare: whitelistSaleMint requires the recovered address to be the stored designatedSigner
    {"source": "0x2a096e1e324f52844a4bdca9008011b15fa1f9ed", "file": "contracts/OddOrcsMint.sol", "line": 150, "has": "require(getSigner(_whitelist) == designatedSigner, \"!Signer\");"}
    found: contracts/OddOrcsMint.sol lines 150-150: require(getSigner(_whitelist) == designatedSigner, "!Signer");
- [ok] setter: the owner can replace the signer key
    {"source": "0x2a096e1e324f52844a4bdca9008011b15fa1f9ed", "file": "contracts/OddOrcsMint.sol", "lines": [209, 212], "has": "function setDesignatedSigner(address _signer) external onlyOwner"}
    found: contracts/OddOrcsMint.sol lines 209-212: function setDesignatedSigner(address _signer) external onlyOwner { require(_signer != address(0), "Invalid Address Provi
- [ok] reopen: the owner can set a new window, limit, remaining count and price for the whitelist sale
    {"source": "0x2a096e1e324f52844a4bdca9008011b15fa1f9ed", "file": "contracts/OddOrcsMint.sol", "lines": [239, 245], "has": "function setWhitelistSaleConditions(list calldata _whitelistSale) external onlyOwner"}
    found: contracts/OddOrcsMint.sol lines 239-245: function setWhitelistSaleConditions(list calldata _whitelistSale) external onlyOwner { whitelistSale.startTime = _whitel
- [ok] raisecap: the owner can raise the supply cap above the current supply
    {"source": "0x2a096e1e324f52844a4bdca9008011b15fa1f9ed", "file": "contracts/OddOrcsMint.sol", "lines": [214, 217], "has": "function setMaxSupply(uint256 _supply) external onlyOwner"}
    found: contracts/OddOrcsMint.sol lines 214-217: function setMaxSupply(uint256 _supply) external onlyOwner { require(totalSupply() < _supply, "Total Supply Exceeding"); 
- [ok] window: the whitelist mint runs only inside its stored window
    {"source": "0x2a096e1e324f52844a4bdca9008011b15fa1f9ed", "file": "contracts/OddOrcsMint.sol", "lines": [153, 156], "has": "block.timestamp > whitelistSale.startTime && block.timestamp <= whitelistSale.endTime"}
    found: contracts/OddOrcsMint.sol lines 153-156: require( block.timestamp > whitelistSale.startTime && block.timestamp <= whitelistSale.endTime, "WhitelistSale: Not acti
- [ok] wl-state: the whitelist window ended at 1674136800, 2023-01-19
    {"call": "0xd45c8075102828bd00cae96547defc851bf04f0c", "fn": "whitelistSale()(uint256,uint256,uint256,uint256,uint256)", "is": [1674050400, 1674136800, 2, 1561, 5000000000000000]}
    found: 1674050400, 1674136800, 2, 1561, 5000000000000000
- [ok] supply: 2,222 tokens are minted
    {"call": "0xd45c8075102828bd00cae96547defc851bf04f0c", "fn": "totalSupply()(uint256)", "is": 2222}
    found: 2222
- [ok] maxsupply: the supply cap is 2,222, reached
    {"call": "0xd45c8075102828bd00cae96547defc851bf04f0c", "fn": "maxSupply()(uint256)", "is": 2222}
    found: 2222
- [ok] signer: the stored signer key at the block
    {"call": "0xd45c8075102828bd00cae96547defc851bf04f0c", "fn": "designatedSigner()(address)", "is": "0xbbb435c83f73ccced4777e1bb1a365ae1035debb"}
    found: 0xbbb435c83f73ccced4777e1bb1a365ae1035debb
- [ok] signer-code: the signer account has no code yet
    {"code": "0xbbb435c83f73ccced4777e1bb1a365ae1035debb", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner: the owner who can call the setters
    {"call": "0xd45c8075102828bd00cae96547defc851bf04f0c", "fn": "owner()(address)", "is": "0x9d4f454d2333c17c2abf1dca2797a36eb72e21ac"}
    found: 0x9d4f454d2333c17c2abf1dca2797a36eb72e21ac
- [ok] owner-live: the owner has sent transactions, so it is a live key
    {"nonce": "0x9d4f454d2333c17c2abf1dca2797a36eb72e21ac", "min": 56}
    found: 56
