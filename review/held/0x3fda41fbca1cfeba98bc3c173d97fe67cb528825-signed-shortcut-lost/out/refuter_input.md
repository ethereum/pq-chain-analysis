# The author proposes: not-affected

This address is a spare copy of the kpk token's code, not the token in use. Its one-time initialization never ran here: the name is empty, the supply is zero, no owner is set, the initialization flag is maxed, and calling initialize reverts, so no tokens, votes or permits can ever exist at this address; it has never sent a transaction and holds no ether. The kpk token in use is a proxy at 0xbf3f63d8ac133b16d7d50c015036b33219dd8d23, whose implementation slot holds 0x5af203018e9043f2aaa5622c3f5014b0aa82904c, a 15,351-byte sibling of this code whose verified source is the KpkToken permit-and-votes contract, with 1,000,000,000 KPK minted and transfers paused; that is where this row's claim would apply, and the reader should file the row there. The study's scan of this address found no proxy and no dependents pointing here.

Questions:
- The study's data counts 4 addresses in this code family; this review verified the spare (this address) and the live pair, proxy 0xbf3f63d8ac133b16d7d50c015036b33219dd8d23 and implementation 0x5af203018e9043f2aaa5622c3f5014b0aa82904c. The reader should list the family's addresses from the study's tables and add a row for each copy in use, the proxy first.
- Who holds the live token's owner key 0x58e6c7ab55aa9012eacca16d1ed4c15795669e1c is not established here (an account with 126 bytes of forwarder code, holding under 0.1 ether); the live copy's row needs it to choose between a rotate-the-key and a signed-shortcut finding.

# The author's checks, as run

- [ok] code-spare: this address holds 15,351 bytes of contract code (the token code the study flagged)
    {"code": "0x3fda41fbca1cfeba98bc3c173d97fe67cb528825", "is": "contract", "bytes": 15351}
    found: contract, 15,351 bytes
- [ok] name-spare: the token's name is empty here, so the one-time initializer never ran at this address
    {"call": "0x3fda41fbca1cfeba98bc3c173d97fe67cb528825", "fn": "name()(string)", "is": ""}
    found: 
- [ok] supply-spare: no token exists at this address: totalSupply is zero
    {"call": "0x3fda41fbca1cfeba98bc3c173d97fe67cb528825", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] owner-spare: no owner is set at this address
    {"call": "0x3fda41fbca1cfeba98bc3c173d97fe67cb528825", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] init-flag-spare: the initialization flag sits at its maximum, the state the constructor's disable-initializers call leaves
    {"storage": "0x3fda41fbca1cfeba98bc3c173d97fe67cb528825", "slot": "0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00", "is": "0x000000000000000000000000000000000000000000000000ffffffffffffffff"}
    found: 0x000000000000000000000000000000000000000000000000ffffffffffffffff
- [ok] init-reverts-spare: calling initialize here reverts with the invalid-initialization error, so this address can never become a live token
    {"call": "0x3fda41fbca1cfeba98bc3c173d97fe67cb528825", "fn": "initialize(address)", "args": ["0x0000000000000000000000000000000000000000"], "reverts_with": "0xf92ee8a9"}
    found: reverted (eth_call: {'data': '0xf92ee8a9', 'code': 3, 'message': 'execution reverted'})
- [ok] nonce-spare: this address has never sent a transaction (its count is still the creation value 1)
    {"nonce": "0x3fda41fbca1cfeba98bc3c173d97fe67cb528825", "is": 1}
    found: 1
- [ok] eth-spare: the address holds no ether
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x3fda41fbca1cfeba98bc3c173d97fe67cb528825"], "is": 0}
    found: 0
- [ok] proxy-impl: the kpk token's proxy keeps implementation 0x5af2030…, not this address
    {"storage": "0xbf3f63d8ac133b16d7d50c015036b33219dd8d23", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x5af203018e9043f2aaa5622c3f5014b0aa82904c"}
    found: 0x0000000000000000000000005af203018e9043f2aaa5622c3f5014b0aa82904c
- [ok] proxy-name: the token at the proxy is named 'kpk Token'
    {"call": "0xbf3f63d8ac133b16d7d50c015036b33219dd8d23", "fn": "name()(string)", "is": "kpk Token"}
    found: kpk Token
- [ok] proxy-symbol: its symbol is KPK
    {"call": "0xbf3f63d8ac133b16d7d50c015036b33219dd8d23", "fn": "symbol()(string)", "is": "KPK"}
    found: KPK
- [ok] proxy-supply: 1,000,000,000 KPK are minted on the live copy
    {"call": "0xbf3f63d8ac133b16d7d50c015036b33219dd8d23", "fn": "totalSupply()(uint256)", "is": 1000000000000000000000000000}
    found: 1000000000000000000000000000
- [ok] proxy-paused: the live copy is paused at the block; its own row must state this
    {"call": "0xbf3f63d8ac133b16d7d50c015036b33219dd8d23", "fn": "paused()(bool)", "is": true}
    found: True
- [ok] impl-code: the live implementation runs 15,351 bytes, the same length as this address's code
    {"code": "0x5af203018e9043f2aaa5622c3f5014b0aa82904c", "is": "contract", "bytes": 15351}
    found: contract, 15,351 bytes
- [ok] impl-source: the live implementation's verified source is a KpkToken contract with the permit and votes extensions
    {"source": "0x5af203018e9043f2aaa5622c3f5014b0aa82904c", "file": "src/contracts/KpkToken.sol", "lines": [25, 32], "has": "ERC20PermitUpgradeable"}
    found: src/contracts/KpkToken.sol lines 25-32: contract KpkToken is Initializable, ERC20Upgradeable, ERC20BurnableUpgradeable, PausableUpgradeable, OwnableUpgradeable,
- [ok] impl-team: that source calls the contract kpk's governance token, by kpk developers
    {"source": "0x5af203018e9043f2aaa5622c3f5014b0aa82904c", "file": "src/contracts/KpkToken.sol", "lines": [21, 23], "has": "kpk's governance token"}
    found: src/contracts/KpkToken.sol lines 21-23: * @title kpk Token Contract * @author kpk developers * @notice kpk's governance token.
- [ok] shared-run-spare: this distinctive code run, holding the 'kpk Token' name string, appears in this address's runtime
    {"bytecode": "0x3fda41fbca1cfeba98bc3c173d97fe67cb528825", "has": "60400160405280600981526020017f6b706b20546f6b656e000000000000000000000000000000000000000000000081"}
    found: present in 15,351 bytes
- [ok] shared-run-impl: the same code run appears in the live implementation's runtime
    {"bytecode": "0x5af203018e9043f2aaa5622c3f5014b0aa82904c", "has": "60400160405280600981526020017f6b706b20546f6b656e000000000000000000000000000000000000000000000081"}
    found: present in 15,351 bytes
