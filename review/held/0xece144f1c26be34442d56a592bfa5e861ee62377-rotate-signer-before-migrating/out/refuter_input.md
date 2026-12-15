# The author proposes: not-affected

This address is uninitialized SecuritizeOnRamp implementation code. Its constructor disables initializers (line 55; the version slot reads type(uint64).max) and initialize is also onlyProxy (line 64), so dsToken, set only there (line 67), is zero at block 26438999. executePreApprovedTransaction asks dsToken for the trust service right after the recovery (line 170), and address zero has no code, so the signed path reverts here for every signer; the address holds no ETH. The code is not in use on its own. EIP-1967 slot reads of the SecuritizeOnRamp proxies with cards (0x368e7478ff8c88c9002c32e1f576fabe2e9ddf7b, 0xc793b33120e5b74b601b00af8fe2d30167ceb923) and of the ExternalAssetProviderOnRamp proxy 0x533ed3be7ce9d4b1304bb0525e021f9d881249e7 show other implementations; which proxy, if any, runs this code is an open question.

Questions:
- Which proxy, if any, has 0xece144f1c26be34442d56a592bfa5e861ee62377 as its implementation at block 26438999 (Upgraded(address) logs naming it as topic 1), and which other address runs the same code (the row counts 2 copies)? No proxy known to the registry points here; each one found is a row of its own.

# The author's checks, as run

- [ok] disabled-src: the constructor disables initializers at this address
    {"source": "0xece144f1c26be34442d56a592bfa5e861ee62377", "file": "contracts/on-ramp/SecuritizeOnRamp.sol", "line": 55, "has": "_disableInitializers();"}
    found: contracts/on-ramp/SecuritizeOnRamp.sol lines 55-55: _disableInitializers();
- [ok] init-slot: the initializer version is type(uint64).max: initialize can never run here
    {"storage": "0xece144f1c26be34442d56a592bfa5e861ee62377", "slot": "0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00", "is": "0x000000000000000000000000000000000000000000000000ffffffffffffffff"}
    found: 0x000000000000000000000000000000000000000000000000ffffffffffffffff
- [ok] init-only-proxy: initialize runs only once and only through a proxy
    {"source": "0xece144f1c26be34442d56a592bfa5e861ee62377", "file": "contracts/on-ramp/SecuritizeOnRamp.sol", "line": 64, "has": "initializer onlyProxy"}
    found: contracts/on-ramp/SecuritizeOnRamp.sol lines 64-64: ) public virtual override initializer onlyProxy {
- [ok] dstoken-set: dsToken is set in initialize
    {"source": "0xece144f1c26be34442d56a592bfa5e861ee62377", "file": "contracts/on-ramp/SecuritizeOnRamp.sol", "line": 67, "has": "dsToken = IDSServiceConsumer(_dsToken);"}
    found: contracts/on-ramp/SecuritizeOnRamp.sol lines 67-67: dsToken = IDSServiceConsumer(_dsToken);
- [ok] dstoken-zero: dsToken is unset at this address
    {"call": "0xece144f1c26be34442d56a592bfa5e861ee62377", "fn": "dsToken()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] zero-no-code: a call to dsToken at address zero reverts: it has no code
    {"code": "0x0000000000000000000000000000000000000000", "is": "empty"}
    found: empty, 0 bytes
- [ok] recover: the signed path recovers the signer with ECDSA
    {"source": "0xece144f1c26be34442d56a592bfa5e861ee62377", "file": "contracts/on-ramp/SecuritizeOnRamp.sol", "line": 167, "has": "address signer = ECDSA.recover(digest, signature);"}
    found: contracts/on-ramp/SecuritizeOnRamp.sol lines 167-167: address signer = ECDSA.recover(digest, signature);
- [ok] trust-call: the signer's role is looked up through dsToken right after the recovery
    {"source": "0xece144f1c26be34442d56a592bfa5e861ee62377", "file": "contracts/on-ramp/SecuritizeOnRamp.sol", "line": 170, "has": "dsToken.getDSService(dsToken.TRUST_SERVICE())"}
    found: contracts/on-ramp/SecuritizeOnRamp.sol lines 170-170: IDSTrustService trustService = IDSTrustService(dsToken.getDSService(dsToken.TRUST_SERVICE()));
- [ok] eth: the address holds no ETH
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0xece144f1c26be34442d56a592bfa5e861ee62377"], "is": "0"}
    found: 0
- [ok] p368-impl: this SecuritizeOnRamp proxy runs another implementation
    {"storage": "0x368e7478ff8c88c9002c32e1f576fabe2e9ddf7b", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x00000000000000000000000017f8735dcc157795ec2e2b3a0974ab5a0827cebe"}
    found: 0x00000000000000000000000017f8735dcc157795ec2e2b3a0974ab5a0827cebe
- [ok] pc793-impl: this SecuritizeOnRamp proxy runs another implementation
    {"storage": "0xc793b33120e5b74b601b00af8fe2d30167ceb923", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x000000000000000000000000e179bbe57979434e6fe2c62f948a980862f03171"}
    found: 0x000000000000000000000000e179bbe57979434e6fe2c62f948a980862f03171
- [ok] p533-impl: the ExternalAssetProviderOnRamp proxy runs another implementation
    {"storage": "0x533ed3be7ce9d4b1304bb0525e021f9d881249e7", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x000000000000000000000000fa2f80b6284efab99d14027a7b16a70e42b0433a"}
    found: 0x000000000000000000000000fa2f80b6284efab99d14027a7b16a70e42b0433a
