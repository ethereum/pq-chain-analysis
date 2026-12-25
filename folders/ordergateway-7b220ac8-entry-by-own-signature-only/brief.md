# ordergateway-7b220ac8-entry-by-own-signature-only
Status confirmed · pattern PQ-21 · category migration-notice · severity INFORMATIONAL (not judged) · study ecrecover-caller-census
Contract 0x7b220ac85b7ae8af1ceccc44e183a862da2ed517 (OrderGateway) · code verified · proxy of none · upgradeable no · admin none · block 26438999

## Claims (← the checks behind each)
- **title**: Makers whose accounts take real code can no longer offer signed orders ← no check
- **what**: This 0xcert gateway swaps assets when the taker sends an order the maker signed with ECDSA. The maker can still cancel directly. The taker sends the call and loses the trade if that signature fails, so it can call the maker's wallet first, which vouches. ← taker, maker-sig, rec-ethsign, rec-trezor, rec-712, other-kind, cancel, cancel-set, from, transfer, team, eip
- **evidence-1**: [perform](https://etherscan.io/address/0x7b220ac85b7ae8af1ceccc44e183a862da2ed517#code) requires the taker as sender and a valid signature of the order's maker. ← taker, maker-sig
- **evidence-2**: [isValidSignature](https://etherscan.io/address/0x7b220ac85b7ae8af1ceccc44e183a862da2ed517#code) compares ecrecover's answer with the maker for each signature kind; it never asks the maker's account. ← rec-ethsign, rec-trezor, rec-712, other-kind, no-1271, no-1271-legacy
- **evidence-3**: [0xcert's documentation](https://github.com/0xcert/docs/blob/9a6f16460f4b452837b92747f7bb5aada3455f5e/framework/v1/api/ethereum.md#L2441) lists this gateway as archived; its four proxies still accept it. ← team, count, proxy0, able0, proxy1, able1, proxy2, able2, proxy3, able3
- **justification**: Breaks only for a maker with real code; the taker sends and loses the trade, so it calls that wallet first. ← taker, maker-sig, rec-ethsign, rec-trezor, rec-712, other-kind, eip
- **action**: Tell makers to settle or cancel open orders before their accounts take real code; an EIP-7702 delegation keeps working. ← maker-sig, rec-ethsign, rec-trezor, rec-712, other-kind, cancel, cancel-set, eip
- **notes**: perform (lines 1878-1909) requires taker == msg.sender (1884) and an unexpired order (1885), hashes the order (1941-1975) and requires isValidSignature(maker, claim, signature) (1888-1895). isValidSignature (1983-2029) runs ecrecover under three message formats (1994, 2007, 2020) and compares the result with the maker. The order must be neither cancelled nor performed (1897-1898). _doActions (2035-2078) then runs each action through proxies[i]: a transfer takes assets from the maker or the taker (2064-2068) through Proxy.execute (2070); a create needs the maker to hold ability 32 on the asset contract (2050). cancel (1918-1934) needs only the maker as sender. At the block four proxies are set and each grants this gateway its execute ability, so the signed path is open. An account with ability 2 can add or remove proxies (1847-1870); the deployer still holds it. Under EIP-8151 a maker with real code recovers to nothing and the fill reverts. The maker's own code would have to run earlier in the taker's transaction, and perform never calls it before the check. The taker sends the call and loses the trade when the maker's signature fails, so it can call the maker's wallet first, whose code vouches. ← create, no-proxy, manager
- **project**: project 0xcert ← team, project-line

## Checks, re-run on the node at the block
- `taker` says 'perform must be sent by the taker named in the order' (source 0x7b220ac85b7ae8af1ceccc44e183a862da2ed517, file OrderGateway.sol, line 1884, has require(_data.taker == msg.sender, TAKER_NOT_EQUAL_TO_SENDER);) → ok: OrderGateway.sol lines 1884-1884 (Sourcify): require(_data.taker == msg.sender, TAKER_NOT_EQUAL_TO_SENDER);
- `maker-sig` says "perform requires a valid signature of the order's maker" (source 0x7b220ac85b7ae8af1ceccc44e183a862da2ed517, file OrderGateway.sol, lines [1888, 1895], has _data.maker,) → ok: OrderGateway.sol lines 1888-1895 (Sourcify): require( isValidSignature( _data.maker, claim, _signature ), INVALID_SIGNATURE );
- `rec-ethsign` says 'an eth_sign signature counts only when ecrecover returns the maker' (source 0x7b220ac85b7ae8af1ceccc44e183a862da2ed517, file OrderGateway.sol, line 1994, has return _signer == ecrecover() → ok: OrderGateway.sol lines 1994-1994 (Sourcify): return _signer == ecrecover(
- `rec-trezor` says 'a Trezor signature counts only when ecrecover returns the maker' (source 0x7b220ac85b7ae8af1ceccc44e183a862da2ed517, file OrderGateway.sol, line 2007, has return _signer == ecrecover() → ok: OrderGateway.sol lines 2007-2007 (Sourcify): return _signer == ecrecover(
- `rec-712` says 'an EIP-712 signature counts only when ecrecover returns the maker' (source 0x7b220ac85b7ae8af1ceccc44e183a862da2ed517, file OrderGateway.sol, line 2020, has return _signer == ecrecover() → ok: OrderGateway.sol lines 2020-2020 (Sourcify): return _signer == ecrecover(
- `other-kind` says 'any other signature kind reverts' (source 0x7b220ac85b7ae8af1ceccc44e183a862da2ed517, file OrderGateway.sol, line 2028, has revert(INVALID_SIGNATURE_KIND);) → ok: OrderGateway.sol lines 2028-2028 (Sourcify): revert(INVALID_SIGNATURE_KIND);
- `cancel` says 'cancel needs the maker as sender and takes no signature' (source 0x7b220ac85b7ae8af1ceccc44e183a862da2ed517, file OrderGateway.sol, line 1923, has require(_data.maker == msg.sender, MAKER_NOT_EQUAL_TO_SENDER);) → ok: OrderGateway.sol lines 1923-1923 (Sourcify): require(_data.maker == msg.sender, MAKER_NOT_EQUAL_TO_SENDER);
- `cancel-set` says 'cancel marks the order cancelled' (source 0x7b220ac85b7ae8af1ceccc44e183a862da2ed517, file OrderGateway.sol, line 1928, has orderCancelled[claim] = true;) → ok: OrderGateway.sol lines 1928-1928 (Sourcify): orderCancelled[claim] = true;
- `from` says 'a transfer takes assets from the maker or the taker' (source 0x7b220ac85b7ae8af1ceccc44e183a862da2ed517, file OrderGateway.sol, lines [2064, 2068], has from == _order.maker) → ok: OrderGateway.sol lines 2064-2068 (Sourcify): require( from == _order.maker || from == _order.taker, SENDER_NOT_TAKER_OR_MAKER );
- `transfer` says "a transfer goes through a stored proxy, straight from that party's account" (source 0x7b220ac85b7ae8af1ceccc44e183a862da2ed517, file OrderGateway.sol, lines [2070, 2075], has Proxy(proxies[_order.actions[i].proxy]).execute() → ok: OrderGateway.sol lines 2070-2075 (Sourcify): Proxy(proxies[_order.actions[i].proxy]).execute( _order.actions[i].token, from, _order.actions[i].to, _order.actions[i].
- `create` says 'a create action needs the maker to hold the create ability on the asset contract' (source 0x7b220ac85b7ae8af1ceccc44e183a862da2ed517, file OrderGateway.sol, lines [2049, 2052], has isAble(_order.maker, ABILITY_ALLOW_CREATE_ASSET)) → ok: OrderGateway.sol lines 2049-2052 (Sourcify): require( Abilitable(_order.actions[i].token).isAble(_order.maker, ABILITY_ALLOW_CREATE_ASSET), SIGNER_NOT_AUTHORIZED );
- `team` says "0xcert's own documentation names this address its mainnet OrderGateway of versions 1.0.0 to 1.4.0, under Archive" (ref https://github.com/0xcert/docs/blob/9a6f16460f4b452837b92747f7bb5aada3455f5e/framework/v1/api/ethereum.md#L2441) → skip: a written record, not re-run
- `project-line` says 'the verified source names the 0xcert Protocol convention' (source 0x7b220ac85b7ae8af1ceccc44e183a862da2ed517, file OrderGateway.sol, line 54, has representing 0xcert Protocol convention) → ok: OrderGateway.sol lines 54-54 (Sourcify): * @dev Returns a bytes4 of keccak256 of json schema representing 0xcert Protocol convention.
- `eip` says 'real code recovers nothing unless that account vouches in the same transaction; an EIP-7702 delegation recovers' (ref https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md) → skip: a written record, not re-run
- `no-1271` says 'the final ERC-1271 selector is absent from the runtime code' (bytecode 0x7b220ac85b7ae8af1ceccc44e183a862da2ed517, has 1626ba7e, absent true) → ok: absent in 6,752 bytes
- `no-1271-legacy` says 'the legacy ERC-1271 selector is absent from the runtime code' (bytecode 0x7b220ac85b7ae8af1ceccc44e183a862da2ed517, has 20c13b0b, absent true) → ok: absent in 6,752 bytes
- `no-proxy` says 'the EIP-1967 implementation slot is empty' (storage 0x7b220ac85b7ae8af1ceccc44e183a862da2ed517, slot 0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc, is 0) → ok: 0x0000000000000000000000000000000000000000000000000000000000000000
- `count` says 'the proxies array has four entries' (storage 0x7b220ac85b7ae8af1ceccc44e183a862da2ed517, slot 0x1, is 4) → ok: 0x0000000000000000000000000000000000000000000000000000000000000004
- `manager` says 'the deployer still holds the abilities to manage abilities and to set proxies' (call 0x7b220ac85b7ae8af1ceccc44e183a862da2ed517, fn addressToAbility(address)(uint256), args ['0xc126C125a93c14FD4F667D430fab386d347513df'], is 3) → ok: 3
- `proxy0` says 'proxy 0 is set (the create proxy)' (call 0x7b220ac85b7ae8af1ceccc44e183a862da2ed517, fn proxies(uint256)(address), args [0], is 0x730dc765471340f68774A415E15f1cBc06d37BCE) → ok: 0x730dc765471340f68774a415e15f1cbc06d37bce
- `able0` says 'proxy 0 lets this gateway execute' (call 0x730dc765471340f68774a415e15f1cbc06d37bce, fn isAble(address,uint256)(bool), args ['0x7b220ac85b7ae8af1ceccc44e183a862da2ed517', 2], is true) → ok: True
- `proxy1` says 'proxy 1 is set (the token transfer proxy)' (call 0x7b220ac85b7ae8af1ceccc44e183a862da2ed517, fn proxies(uint256)(address), args [1], is 0xcadd178eb978B07B19C8c7F04A54fa337D9c4d8c) → ok: 0xcadd178eb978b07b19c8c7f04a54fa337d9c4d8c
- `able1` says 'proxy 1 lets this gateway execute' (call 0xcadd178eb978b07b19c8c7f04a54fa337d9c4d8c, fn isAble(address,uint256)(bool), args ['0x7b220ac85b7ae8af1ceccc44e183a862da2ed517', 2], is true) → ok: True
- `proxy2` says 'proxy 2 is set (the NFT transfer proxy)' (call 0x7b220ac85b7ae8af1ceccc44e183a862da2ed517, fn proxies(uint256)(address), args [2], is 0x28386bCdC913A0f5639C6ae70FF46E7BaCbB207D) → ok: 0x28386bcdc913a0f5639c6ae70ff46e7bacbb207d
- `able2` says 'proxy 2 lets this gateway execute' (call 0x28386bcdc913a0f5639c6ae70ff46e7bacbb207d, fn isAble(address,uint256)(bool), args ['0x7b220ac85b7ae8af1ceccc44e183a862da2ed517', 2], is true) → ok: True
- `proxy3` says 'proxy 3 is set (the NFT safe transfer proxy)' (call 0x7b220ac85b7ae8af1ceccc44e183a862da2ed517, fn proxies(uint256)(address), args [3], is 0x4FE96F8b4C6Cfa819A4162AC4630787c191471e4) → ok: 0x4fe96f8b4c6cfa819a4162ac4630787c191471e4
- `able3` says 'proxy 3 lets this gateway execute' (call 0x4fe96f8b4c6cfa819a4162ac4630787c191471e4, fn isAble(address,uint256)(bool), args ['0x7b220ac85b7ae8af1ceccc44e183a862da2ed517', 2], is true) → ok: True

## Header facts re-read on the node (a value the tool read differently is the author's claim)
- code at the block: ok: 6,752 bytes
- contract.proxy_of: ok: empty
- contract.upgradeable: ok: no
- contract.admin: ok: empty
- contract.name: ok: ordergateway
- contract.code: ok: file verified, verified on Sourcify

## Other findings filed for this contract
- none

## Cited transactions
- none
