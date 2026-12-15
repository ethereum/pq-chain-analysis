# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
GamerToken sale stops if its whitelist signer moves to real code

Contract: GamerTokenSale 0x18555052a491d3590bb77a06a6e95124d6ad8837
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x18555052a491d3590bb77a06a6e95124d6ad8837#code)

Why this severity: Breaks only if the whitelist key's account takes real code; the owner can replace that key first.

What happens: This GTX sale takes a contribution only with an ECDSA signature from its stored whitelist key. It never ended: nobody has contributed, it holds 849 million GTX, and contributing still reaches that check. If the key's account takes real code, contributions stop; an EIP-7702 delegation keeps working.

What the team can do: Replace the whitelist admin with changeAdmin before that key's account moves to real code.

Evidence:
- [checkWhitelisted](https://etherscan.io/address/0x18555052a491d3590bb77a06a6e95124d6ad8837#code) compares the ECDSA-recovered signer with the stored whitelistAdmin.
- The [owner](https://etherscan.io/address/0x8ee3624e366518aca5b86520e3cf38b8aa121f98) can replace the whitelist admin with changeAdmin.

# Sentences of What happens

- what-1: This GTX sale takes a contribution only with an ECDSA signature from its stored whitelist key.  (checks: ecdsa, gate, admin)
- what-2: It never ended: nobody has contributed, it holds 849 million GTX, and contributing still reaches that check.  (checks: units, gtx, endtime, open)
- what-3: If the key's account takes real code, contributions stop; an EIP-7702 delegation keeps working.  (checks: ecdsa, gate)

# Other parts and their checks

- evidence-1: checks ecdsa, admin
- evidence-2: checks rotate, owner, owner-eoa
- justification: checks ecdsa, rotate, owner, owner-eoa
- action: checks rotate, owner, owner-eoa
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] ecdsa: the signature must recover, with ECDSA, to the stored whitelistAdmin
    {"source": "0x18555052a491d3590bb77a06a6e95124d6ad8837", "file": "GamerTokenSale.sol", "line": 617, "has": "return !invalidHash[_rawHash] && whitelistAdmin == hash.recover(_sig);"}
    found: GamerTokenSale.sol lines 617-617: return !invalidHash[_rawHash] && whitelistAdmin == hash.recover(_sig);
- [ok] gate: contribute runs the whitelist signature check
    {"source": "0x18555052a491d3590bb77a06a6e95124d6ad8837", "file": "GamerTokenSale.sol", "line": 1242, "has": "isWhitelisted(keccak256("}
    found: GamerTokenSale.sol lines 1242-1242: isWhitelisted(keccak256(
- [ok] admin: the stored whitelist admin key
    {"call": "0x18555052a491d3590bb77a06a6e95124d6ad8837", "fn": "whitelistAdmin()(address)", "is": "0x38a61BDEbAa1f312d6a7765165EF2c05d4957152"}
    found: 0x38a61bdebaa1f312d6a7765165ef2c05d4957152
- [ok] rotate: changeAdmin, onlyOwner, replaces the whitelist admin with any nonzero address
    {"source": "0x18555052a491d3590bb77a06a6e95124d6ad8837", "file": "GamerTokenSale.sol", "lines": [583, 590], "has": "whitelistAdmin = _admin;"}
    found: GamerTokenSale.sol lines 583-590: function changeAdmin(address _admin) external onlyOwner validAdmin(_admin) { emit AdminUpdated(_admin); whitelistAdmin =
- [ok] owner: the owner that can call changeAdmin
    {"call": "0x18555052a491d3590bb77a06a6e95124d6ad8837", "fn": "owner()(address)", "is": "0x8eE3624E366518ACA5B86520E3CF38b8aa121F98"}
    found: 0x8ee3624e366518aca5b86520e3cf38b8aa121f98
- [ok] owner-eoa: the owner is an account that has sent 25 transactions
    {"nonce": "0x8ee3624e366518aca5b86520e3cf38b8aa121f98", "is": 25}
    found: 25
- [ok] units: nothing has been contributed
    {"call": "0x18555052a491d3590bb77a06a6e95124d6ad8837", "fn": "totalContributedUnits()(uint256)", "is": "0"}
    found: 0
- [ok] gtx: the sale holds 849,000,000 GTX
    {"call": "0xce4f1eb5aef60c595bbd36d66f92e3761d2870a4", "fn": "balanceOf(address)(uint256)", "args": ["0x18555052a491d3590bb77a06a6e95124d6ad8837"], "is": "849000000000000000000000000"}
    found: 849000000000000000000000000
- [ok] endtime: no end time is set for the sale
    {"call": "0x18555052a491d3590bb77a06a6e95124d6ad8837", "fn": "getStateStartTime(bytes32)(uint256)", "args": ["0x73616c65456e6465640000000000000000000000000000000000000000000000"], "is": "0"}
    found: 0
- [ok] open: a contribute call passes the state check and stops at the whitelist signature check
    {"call": "0x18555052a491d3590bb77a06a6e95124d6ad8837", "from": "0x000000000000000000000000000000000000dEaD", "data": "0x58bafdbc000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000002540be3ff00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b00000000000000000000000000000000000000000000000000000000000000", "reverts_with": "The provided hash is not whitelisted"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: The provided hash is not whitelisted', 'data': '0x08c379a0000000000000000000000000000000000000000000000000)
