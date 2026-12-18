# The author proposes: not-affected

This address already contains 7,619 bytes of real code. The runtime embeds this deployment address separately from the account running it. The recovery compares its nonzero result with the executing account (ADDRESS). Under delegation that signer is the delegating account, which EIP-8151 still permits. Installing the same logic as real code at that account would affect that account, not this deployment.

# The author's checks, as run

- [ok] runtime: Real contract runtime at the reviewed address.
    {"code": "0x77dcf658c39a3bb99be1d29217d3ea451b2a71bb", "is": "contract", "bytes": 7619}
    found: contract, 7,619 bytes
- [ok] deployment: The constant address getter returns this deployment.
    {"call": "0x77dcf658c39a3bb99be1d29217d3ea451b2a71bb", "data": "0x3a4741bd", "is": "0x00000000000000000000000077dcf658c39a3bb99be1d29217d3ea451b2a71bb"}
    found: 0x00000000000000000000000077dcf658c39a3bb99be1d29217d3ea451b2a71bb
- [ok] context: The runtime stores the embedded deployment address, chain ID and executing address separately in memory.
    {"bytecode": "0x77dcf658c39a3bb99be1d29217d3ea451b2a71bb", "has": "0x7f00000000000000000000000077dcf658c39a3bb99be1d29217d3ea451b2a71bb1691810191909152466060820152306080820152"}
    found: present in 7,619 bytes
- [ok] recovery: The static call to precompile one forwards available gas and tests the nonzero recovered address against ADDRESS.
    {"bytecode": "0x77dcf658c39a3bb99be1d29217d3ea451b2a71bb", "has": "0x60019060a0016020604051602081039080840390855afa158015610ce1573d5f5f3e3d5ffd5b5050604051601f1901519150506001600160a01b03811615801590610d0e57506001600160a01b03811630145b"}
    found: present in 7,619 bytes
