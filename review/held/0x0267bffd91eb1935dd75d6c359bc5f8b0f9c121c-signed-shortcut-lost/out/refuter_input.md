# The author proposes: not-affected

The row's signed-shortcut claim does not hold: the relayed meta-transaction path verifies the holder's signature with a bare ecrecover but always executes as the collection contract itself (nothing overrides _msgSender), which owns no tokens, so a holder's relayed transfer or approval reverts even with a valid signature; relayed mints also fail forever (no ETH forwarded, 111 of the constant 111 cap minted, maxFree 0).The signed path never worked; migrating to real code takes nothing from anyone and direct calls are the only working path.

# The author's checks, as run

- [ok] no-msgsender: ContentMixin defines msgSender() but Akairo never calls it: the relayed inner call acts as the contract itself
    {"source": "0x0267bffd91eb1935dd75d6c359bc5f8b0f9c121c", "file": "contracts/common/meta-transactions/ContentMixin.sol", "lines": [1, 30], "has": "msgSender"}
    found: /contracts/common/meta-transactions/ContentMixin.sol lines 1-30: // SPDX-License-Identifier: MIT pragma solidity ^0.8.0; abstract contract ContextMixin { function msgSender() internal v
- [ok] supply-zero: the token is sold out: totalSupply reads the full 111 of the constant cap
    {"call": "0x0267bffd91eb1935dd75d6c359bc5f8b0f9c121c", "fn": "totalSupply()(uint256)", "is": 111}
    found: 111
