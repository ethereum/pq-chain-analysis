# The author proposes: not-affected

0xe8a9…17db is FeeCampaign implementation code that is never used on its own: its constructor disabled initializers (slot 0 is 0xff, initialize reverts), so adminVerifier (slot 301) is zero and no admin role was ever granted; the code is in use only behind the EIP-1967 proxy 0xec7f768eff185fa04043d6f29dd098a05dd8a332, whose implementation slot names this address and whose own adminVerifier is 0x3c9c16022f210d28a72e9fdf4ee8e2a4281b148a. That proxy is the address to file, as its own row.

# The author's checks, as run

- [ok] disabled: the implementation's initializers are disabled for good (_initialized is 255)
    {"storage": "0xe8a9d2704dac0c11fcc96372d4f6a3f79e6917db", "slot": "0x0", "is": "0x00000000000000000000000000000000000000000000000000000000000000ff"}
    found: 0x00000000000000000000000000000000000000000000000000000000000000ff
- [ok] ctor: the constructor disables initialization of the implementation itself
    {"source": "0xe8a9d2704dac0c11fcc96372d4f6a3f79e6917db", "file": "contracts/FeeCampaign.sol", "line": 38, "has": "_disableInitializers();"}
    found: contracts/FeeCampaign.sol lines 38-38: _disableInitializers();
- [ok] init-reverts: nobody can initialize the implementation, so nobody can set its signer or take its admin role
    {"call": "0xe8a9d2704dac0c11fcc96372d4f6a3f79e6917db", "fn": "initialize(address)", "args": ["0x0000000000000000000000000000000000000001"], "reverts_with": "Initializable: contract is already initialized"}
    found: reverted (eth_call: {'data': '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002e49)
- [ok] verifier-unset: adminVerifier (slot 301) is unset at the implementation
    {"storage": "0xe8a9d2704dac0c11fcc96372d4f6a3f79e6917db", "slot": "0x12d", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] cmp: the signed deposit compares the recovered address with the stored adminVerifier
    {"source": "0xe8a9d2704dac0c11fcc96372d4f6a3f79e6917db", "file": "contracts/FeeCampaign.sol", "line": 114, "has": "return recoverAdmin == adminVerifier;"}
    found: contracts/FeeCampaign.sol lines 114-114: return recoverAdmin == adminVerifier;
- [ok] proxy-impl: the proxy 0xec7f…a332 runs this code through its EIP-1967 implementation slot
    {"storage": "0xec7f768eff185fa04043d6f29dd098a05dd8a332", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x000000000000000000000000e8a9d2704dac0c11fcc96372d4f6a3f79e6917db"}
    found: 0x000000000000000000000000e8a9d2704dac0c11fcc96372d4f6a3f79e6917db
- [ok] proxy-init: the proxy is initialized
    {"storage": "0xec7f768eff185fa04043d6f29dd098a05dd8a332", "slot": "0x0", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] proxy-verifier: the proxy has its own adminVerifier set, so the code is in use there
    {"storage": "0xec7f768eff185fa04043d6f29dd098a05dd8a332", "slot": "0x12d", "is": "0x0000000000000000000000003c9c16022f210d28a72e9fdf4ee8e2a4281b148a"}
    found: 0x0000000000000000000000003c9c16022f210d28a72e9fdf4ee8e2a4281b148a
