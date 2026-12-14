# The author proposes: not-affected

This address is the template of Buttonwood's UnbuttonTokenFactory (template() returns it) and is used only through EIP-1167 clones such as 0xf03387d8d0ff326ab586a58e0ab4121d106147df (Unbuttoned AAVE AMPL), which delegate to it with their own state. The template itself was never initialized at block 26,438,999: its initialized flag (slot 0) is zero, underlying() is the zero address, and totalSupply() is 0, so no balance exists here that a permit could approve. Calling initialize on it would only create a new, empty wrapper funded by whoever calls it. The clone 0xf03387d8d0ff326ab586a58e0ab4121d106147df is in use (totalSupply 150,023,279,212,471,720,697 units over underlying 0x1e6bb68acec8fefbd87d192be09bb274170a0548) and should be reviewed as its own row.

# The author's checks, as run

- [ok] template: the UnbuttonTokenFactory's template is this address
    {"call": "0x75ff649d6119fab43dea5e5e9e02586f27fc8b8f", "fn": "template()(address)", "is": "0x37a528b28062096d994a0569db6be5a0550165de"}
    found: 0x37a528b28062096d994a0569db6be5a0550165de
- [ok] init-flag: the Initializable flag in slot 0 is zero: initialize was never run on this address
    {"storage": "0x37a528b28062096d994a0569db6be5a0550165de", "slot": "0x0", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] no-underlying: no underlying token is set at this address
    {"call": "0x37a528b28062096d994a0569db6be5a0550165de", "fn": "underlying()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] no-supply: the total supply at this address is 0
    {"call": "0x37a528b28062096d994a0569db6be5a0550165de", "fn": "totalSupply()(uint256)", "is": "0"}
    found: 0
- [ok] clone-code: the clone's code is an EIP-1167 minimal proxy that delegates to this address
    {"bytecode": "0xf03387d8d0ff326ab586a58e0ab4121d106147df", "has": "363d3d373d3d3d363d7337a528b28062096d994a0569db6be5a0550165de5af43d82803e903d91602b57fd5bf3"}
    found: present in 45 bytes
- [ok] clone-supply: the clone's total supply is 150023279212471720697 units
    {"call": "0xf03387d8d0ff326ab586a58e0ab4121d106147df", "fn": "totalSupply()(uint256)", "is": "150023279212471720697"}
    found: 150023279212471720697
- [ok] clone-underlying: the clone's underlying token is 0x1e6bb68acec8fefbd87d192be09bb274170a0548
    {"call": "0xf03387d8d0ff326ab586a58e0ab4121d106147df", "fn": "underlying()(address)", "is": "0x1e6bb68acec8fefbd87d192be09bb274170a0548"}
    found: 0x1e6bb68acec8fefbd87d192be09bb274170a0548
- [ok] code-hash: this address holds the 8,376-byte UnbuttonToken code of the dossier
    {"code": "0x37a528b28062096d994a0569db6be5a0550165de", "is": "contract", "bytes": 8376}
    found: contract, 8,376 bytes
