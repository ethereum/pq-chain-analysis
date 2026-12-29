# Which LayerZero settings name these four verifiers

All `UlnConfigSet`, `DefaultUlnConfigsSet`, `ReadLibConfigSet` and `DefaultReadLibConfigsSet` events of the five LayerZero libraries on Ethereum, from their deployment to block 26,700,000 (Etherscan's log index, read page by page on 2026-12-29 by parithosh:01a25a43-beea), searched for each verifier's address.

| Library | Event | Events read | Naming one of the four |
|---|---|---|---|
| ReceiveUln302 `0xc02ab410f0734efa3f14628780e6e695156024c2` | UlnConfigSet | 18,824 | 7 |
| ReceiveUln302 `0xc02ab410f0734efa3f14628780e6e695156024c2` | DefaultUlnConfigsSet | 282 | 0 |
| ReceiveUln301 `0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc` | UlnConfigSet | 106 | 0 |
| ReceiveUln301 `0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc` | DefaultUlnConfigsSet | 169 | 0 |
| SendUln302 `0xbb2ea70c9e858123480642cf96acbcce1372dce1` | UlnConfigSet | 19,050 | 8 |
| SendUln302 `0xbb2ea70c9e858123480642cf96acbcce1372dce1` | DefaultUlnConfigsSet | 268 | 0 |
| SendUln301 `0xd231084bfb234c107d3ee2b22f97f3346fdaf705` | UlnConfigSet | 49 | 0 |
| SendUln301 `0xd231084bfb234c107d3ee2b22f97f3346fdaf705` | DefaultUlnConfigsSet | 166 | 0 |
| ReadLib1002 `0x74f55bc2a79a27a0bf1d1a35db5d0fc36b9fdb9d` | ReadLibConfigSet | 54 | 1 |
| ReadLib1002 `0x74f55bc2a79a27a0bf1d1a35db5d0fc36b9fdb9d` | DefaultReadLibConfigsSet | 2 | 0 |

## Verifiers

### dvn-3d68029e, `0x3d68029e411b181fefa1a8ba60aaf27dbe68636c`

| Library | Application | Endpoint | Blocks that named it | Last event for that application and endpoint | Names it still |
|---|---|---|---|---|---|
| ReceiveUln302 | `0xce452d29d96ca58ef0cf3fae25742c65446a0ec4` | 30378 | 25,643,270, 25,643,279, 25,643,326 | 25,643,521 | no |
| SendUln302 | `0xce452d29d96ca58ef0cf3fae25742c65446a0ec4` | 30378 | 25,643,269, 25,643,278, 25,643,325 | 25,643,520 | no |

### dvn-7cae7e3e, `0x7cae7e3e6b29325907f438ac19aa5d50ca0e6f0f`

No event names it. No application has ever set it, and no default ever did.

### dvn-a1c89b61, `0xa1c89b61921fa62dcbd27d3e03931851969f4df6`

No event names it. No application has ever set it, and no default ever did.

### dvn-1e129c36, `0x1e129c36bc3afc3f0d46a42c9d9cab7586bda94c`

| Library | Application | Endpoint | Blocks that named it | Last event for that application and endpoint | Names it still |
|---|---|---|---|---|---|
| ReceiveUln302 | `0x17201883bc0f1fd4e1b1469b79e878075edc5739` | 30101 | 21,189,497 | 21,196,984 | no |
| ReceiveUln302 | `0xafc34e2ed3037d5d52209ed27a93d6df46c07c35` | 30102 | 24,922,717, 24,924,425, 24,925,148 | 25,290,102 | no |
| SendUln302 | `0x17201883bc0f1fd4e1b1469b79e878075edc5739` | 30101 | 21,189,497 | 21,196,984 | no |
| SendUln302 | `0xafc34e2ed3037d5d52209ed27a93d6df46c07c35` | 30102 | 24,914,427, 24,922,716, 24,924,423, 24,925,147 | 25,290,101 | no |
| ReadLib1002 | `0x04e051ffa0289654f442f52d8414fc081fe67592` | 4294967295 | 21,181,120 | 21,181,120 | yes |
