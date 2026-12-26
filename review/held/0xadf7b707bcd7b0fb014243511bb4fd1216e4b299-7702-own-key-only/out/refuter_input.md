# The author proposes: not-affected

This address holds EIP-7702 account logic and is not itself an account in use: its controller is unset and it holds no ETH. Its setup accepts only a signature that recovers this address itself. The one account that delegates to it, 0xddf28c84c10ac27a3d12d1e611242584b0edf25d, has a controller set, which runs its calls directly and without a signature; whether anything breaks there is that account's own row.

It rests on: not-in-use. Live addresses that run this code: 0xddf28c84c10ac27a3d12d1e611242584b0edf25d.

# The author's checks, as run

- [ok] code-here: this address holds 6,253 bytes of real code, the account logic itself
    {"code": "0xadf7b707bcd7b0fb014243511bb4fd1216e4b299", "is": "contract", "bytes": 6253}
    found: contract, 6,253 bytes
- [ok] unset-here: the logic was never set up at this address: its controller is unset
    {"call": "0xadf7b707bcd7b0fb014243511bb4fd1216e4b299", "fn": "controller()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] eth-here: this address holds no ETH
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0xadf7b707bcd7b0fb014243511bb4fd1216e4b299"], "is": "0"}
    found: 0
- [ok] self-sig: the recovered signer is compared with the address the code runs at (ADDRESS EQ)
    {"bytecode": "0xadf7b707bcd7b0fb014243511bb4fd1216e4b299", "has": "6001600160a01b0381163014610e11"}
    found: present in 6,253 bytes
- [ok] delegated: the account 0xddf28c84 delegates to this logic by EIP-7702
    {"code": "0xddf28c84c10ac27a3d12d1e611242584b0edf25d", "is": "delegation", "target": "0xadf7b707bcd7b0fb014243511bb4fd1216e4b299"}
    found: delegation, 23 bytes, delegated to 0xadf7b707bcd7b0fb014243511bb4fd1216e4b299
- [ok] controller-there: the delegating account has set up the logic: its controller is set
    {"call": "0xddf28c84c10ac27a3d12d1e611242584b0edf25d", "fn": "controller()(address)", "is": "0xd8bf03040b532bC3383e1773A0f9F62Ba1F88F83"}
    found: 0xd8bf03040b532bc3383e1773a0f9f62ba1f88f83
- [ok] no-1271: the logic offers no ERC-1271 path
    {"selector": "0xadf7b707bcd7b0fb014243511bb4fd1216e4b299", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] controller-executes: the stored controller runs execute(address,uint256,bytes) on the delegating account by direct call, with no signature
    {"call": "0xddf28c84c10ac27a3d12d1e611242584b0edf25d", "from": "0xd8bf03040b532bc3383e1773a0f9f62ba1f88f83", "data": "0xb61d27f60000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000", "is": "0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000
- [ok] stranger-refused: anyone else is refused (NotController), so the direct path is the controller's
    {"call": "0xddf28c84c10ac27a3d12d1e611242584b0edf25d", "from": "0x0000000000000000000000000000000000000001", "data": "0xb61d27f60000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000", "reverts_with": "0x66719b7a0000000000000000000000000000000000000000000000000000000000000001"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x66719b7a0000000000000000000000000000000000000000000000000000000000000001'})
