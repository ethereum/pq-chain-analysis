# The author proposes: not-affected

This reward pool is implementation code that is not used on its own. It accepts a recovered signer only if it is in a set stored at slot 0x70, which is empty at the block, and no code writes it: the code never pushes 0x71 and pushes 0x70 only in the membership check. No owner is set. Its proxy 0xa894659b312ad43ba3e48f36d928fa73da8c83be runs it at the block and is its own row.

# The author's checks, as run

- [ok] recover: the code calls the ecrecover precompile (address 1) with all gas
    {"bytecode": "0x1bb7b8b572e9ec8f3fa0bc2021861c1159be8d71", "has": "60019060a0016020604051602081039080840390855afa"}
    found: present in 7,847 bytes
- [ok] member: the recovered address is accepted only if the set's index mapping (set slot + 1) holds a non-zero entry for it
    {"bytecode": "0x1bb7b8b572e9ec8f3fa0bc2021861c1159be8d71", "has": "5b6001600160a01b03811660009081526001830160205260408120541515"}
    found: present in 7,847 bytes
- [ok] setslot: the signature check passes the signer set at slot 0x70
    {"bytecode": "0x1bb7b8b572e9ec8f3fa0bc2021861c1159be8d71", "has": "610f61607082858561115f56"}
    found: present in 7,847 bytes
- [ok] no71: slot 0x71 (the set's index mapping) is never pushed as a constant, so no code path writes it directly
    {"bytecode": "0x1bb7b8b572e9ec8f3fa0bc2021861c1159be8d71", "has": "6071", "absent": true}
    found: absent in 7,847 bytes
- [ok] empty: the signer set has no members at the block
    {"storage": "0x1bb7b8b572e9ec8f3fa0bc2021861c1159be8d71", "slot": "0x70", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] owner: no owner is set
    {"call": "0x1bb7b8b572e9ec8f3fa0bc2021861c1159be8d71", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] proxy-now: the proxy's implementation slot at the block
    {"storage": "0xa894659b312ad43ba3e48f36d928fa73da8c83be", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0000000000000000000000001bb7b8b572e9ec8f3fa0bc2021861c1159be8d71"}
    found: 0x0000000000000000000000001bb7b8b572e9ec8f3fa0bc2021861c1159be8d71
