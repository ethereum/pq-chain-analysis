# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
ShifterPool borrowers lose keeper loans if their account takes real code

Contract: ShifterPool 0x43c13d05c29d02193c73d76b482be64620c43bf0
Found by: ecrecover-caller-census · Joining or registering needs the account's own signature; an account with real code can no longer join.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: not established
Code: verified (https://etherscan.io/address/0x43c13d05c29d02193c73d76b482be64620c43bf0#code)

Why this severity: Only a keeper sends executeBorrow, so a borrower with real code loses the loan unless the keeper runs its wallet first.

Not fixed by the amended EIP-8151: no-vouch

What happens: A keeper opens a borrower's loan with executeBorrow, recovering the signer by ECDSA and comparing it to request.borrower. A borrower with real code loses the loan unless the keeper runs its wallet first. The owner has not configured the shifter registry (slot 4 is zero); the path reverts until set.

What the team can do: Tell borrowers to open their loans via a keeper before taking real code; the owner has not configured the shifter registry (slot 4 is zero).

Evidence:
- [executeBorrow](https://etherscan.io/address/0x43c13d05c29d02193c73d76b482be64620c43bf0#code) requires isKeeper[msg.sender] and validates the borrower's signature through validateSignature.
- [validateSignature](https://etherscan.io/address/0x43c13d05c29d02193c73d76b482be64620c43bf0#code) returns borrower == ECDSA.recover of the signed hash.
- [ECDSA.recover](https://etherscan.io/address/0x43c13d05c29d02193c73d76b482be64620c43bf0#code) calls ecrecover; the loan issues to a new proxy for the borrower.

# Sentences of What happens

- what-1: A keeper opens a borrower's loan with executeBorrow, recovering the signer by ECDSA and comparing it to request.borrower.  (checks: borrow, sig, lib, ecdsa)
- what-2: A borrower with real code loses the loan unless the keeper runs its wallet first.  (checks: keeper, lib, ecdsa)
- what-3: The owner has not configured the shifter registry (slot 4 is zero); the path reverts until set.  (checks: registry-not-configured, registry, getshifter-call, getshifter-reverts, owner, owner-eoa, owner-nonce, setup-owner, setup-registry)

# Other parts and their checks

- evidence-1: checks borrow, keeper, sig
- evidence-2: checks lib
- evidence-3: checks ecdsa, loan, proxy, loan-transfer
- justification: checks keeper, lib, ecdsa
- action: checks keeper, lib, registry-not-configured
- pattern PQ-21, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] keeper: only a keeper can call executeBorrow
    {"source": "0x43c13d05c29d02193c73d76b482be64620c43bf0", "file": "contracts/ShifterPool.sol", "line": 140, "has": "require(isolate.isKeeper[msg.sender], \"only can be called by keeper\");"}
    found: contracts/ShifterPool.sol lines 140-140 (the run's source cache): require(isolate.isKeeper[msg.sender], "only can be called by keeper");
- [ok] borrow: executeBorrow is the loan entry point
    {"source": "0x43c13d05c29d02193c73d76b482be64620c43bf0", "file": "contracts/ShifterPool.sol", "line": 133, "has": "function executeBorrow(ShifterBorrowProxyLib.LiquidityRequestParcel memory liquidityRequestParcel, uint256 bond, uint256 timeoutExpiry) public payable {"}
    found: contracts/ShifterPool.sol lines 133-133 (the run's source cache): function executeBorrow(ShifterBorrowProxyLib.LiquidityRequestParcel memory liquidityRequestParcel, uint256 bond, uint256
- [ok] sig: _executeBorrow validates the borrower's signature
    {"source": "0x43c13d05c29d02193c73d76b482be64620c43bf0", "file": "contracts/ShifterPool.sol", "line": 112, "has": "liquidityRequestParcel.validateSignature("}
    found: contracts/ShifterPool.sol lines 112-112 (the run's source cache): liquidityRequestParcel.validateSignature(
- [ok] lib: validateSignature requires the recovered signer to equal request.borrower
    {"source": "0x43c13d05c29d02193c73d76b482be64620c43bf0", "file": "contracts/ShifterBorrowProxyLib.sol", "line": 93, "has": "return parcel.request.borrower == ECDSA.recover(ECDSA.toEthSignedMessageHash(hash), parcel.signature);"}
    found: contracts/ShifterBorrowProxyLib.sol lines 93-93 (the run's source cache): return parcel.request.borrower == ECDSA.recover(ECDSA.toEthSignedMessageHash(hash), parcel.signature);
- [ok] ecdsa: ECDSA.recover calls ecrecover directly
    {"source": "0x43c13d05c29d02193c73d76b482be64620c43bf0", "file": "@openzeppelin/contracts/cryptography/ECDSA.sol", "line": 64, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: @openzeppelin/contracts/cryptography/ECDSA.sol lines 64-64 (the run's source cache): address signer = ecrecover(hash, v, r, s);
- [ok] proxy: the loan proxy is set up for the borrower
    {"source": "0x43c13d05c29d02193c73d76b482be64620c43bf0", "file": "contracts/ShifterPool.sol", "line": 144, "has": "proxyAddress.setupBorrowProxy(liquidityRequestParcel.request.borrower, liquidityRequestParcel.request.token, false);"}
    found: contracts/ShifterPool.sol lines 144-144 (the run's source cache): proxyAddress.setupBorrowProxy(liquidityRequestParcel.request.borrower, liquidityRequestParcel.request.token, false);
- [ok] loan: the loan is issued to the borrower's new proxy
    {"source": "0x43c13d05c29d02193c73d76b482be64620c43bf0", "file": "contracts/ShifterPool.sol", "line": 130, "has": "isolate.issueLoan(liquidityRequest.token, proxyAddress, proxyRecord.computePostFee(), state.refundAmount);"}
    found: contracts/ShifterPool.sol lines 130-130 (the run's source cache): isolate.issueLoan(liquidityRequest.token, proxyAddress, proxyRecord.computePostFee(), state.refundAmount);
- [ok] loan-transfer: the loan asset goes to the borrower's proxy
    {"source": "0x43c13d05c29d02193c73d76b482be64620c43bf0", "file": "contracts/LiquidityToken.sol", "line": 40, "has": "require(asset.sendToken(proxy, amount - amounts[0]), \"loan transfer failed\");"}
    found: contracts/LiquidityToken.sol lines 40-40 (the run's source cache): require(asset.sendToken(proxy, amount - amounts[0]), "loan transfer failed");
- [ok] shift-sender: executeShiftSansBorrow can be sent by the borrower itself
    {"source": "0x43c13d05c29d02193c73d76b482be64620c43bf0", "file": "contracts/ShifterPool.sol", "line": 193, "has": "} else if (parcel.liquidityRequestParcel.request.borrower == msg.sender) {"}
    found: contracts/ShifterPool.sol lines 193-193 (the run's source cache): } else if (parcel.liquidityRequestParcel.request.borrower == msg.sender) {
- [ok] shift-mint: the borrower's shift path mints a shift instead of issuing a loan
    {"source": "0x43c13d05c29d02193c73d76b482be64620c43bf0", "file": "contracts/ShifterPool.sol", "line": 194, "has": "ShifterPoolLib.sendMint(proxyAddress, address(isolate.getShifter(parcel.liquidityRequestParcel.request.token)), parcel, triggerParcel.computeNHash(), 0);"}
    found: contracts/ShifterPool.sol lines 194-194 (the run's source cache): ShifterPoolLib.sendMint(proxyAddress, address(isolate.getShifter(parcel.liquidityRequestParcel.request.token)), parcel, 
- [ok] registry: getShifter calls the configured shifter registry
    {"source": "0x43c13d05c29d02193c73d76b482be64620c43bf0", "file": "contracts/ShifterPoolLib.sol", "line": 122, "has": "return IShifterRegistry(isolate.shifterRegistry).getGatewayByToken(token);"}
    found: contracts/ShifterPoolLib.sol lines 122-122 (the run's source cache): return IShifterRegistry(isolate.shifterRegistry).getGatewayByToken(token);
- [ok] getshifter-call: the loan path looks up the shifter through the registry
    {"source": "0x43c13d05c29d02193c73d76b482be64620c43bf0", "file": "contracts/ShifterPool.sol", "line": 126, "has": "isolate.getShifter(liquidityRequest.token)"}
    found: contracts/ShifterPool.sol lines 126-126 (the run's source cache): expected: liquidityRequest.amount.computeExpectedAmount(address(isolate.getShifter(liquidityRequest.token)), liquidityRe
- [ok] registry-not-configured: the owner has not configured the shifter registry: slot 4 is zero at the block
    {"storage": "0x43c13d05c29d02193c73d76b482be64620c43bf0", "slot": "0x4", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] getshifter-reverts: the shifter lookup reverts while the owner has not configured the shifter registry
    {"call": "0x43c13d05c29d02193c73d76b482be64620c43bf0", "fn": "getShifterHandler(address)(address)", "args": ["0xeb4c2781e4eba804ce9a9803c67d0893436bb27d"], "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x'})
- [ok] setup-owner: setup can only be called by the owner
    {"source": "0x43c13d05c29d02193c73d76b482be64620c43bf0", "file": "contracts/ShifterPool.sol", "line": 43, "has": "public onlyOwner {"}
    found: contracts/ShifterPool.sol lines 43-43 (the run's source cache): function setup(ShifterPoolLib.SetupParams memory params, BorrowProxyLib.ModuleDetails[] memory moduleDetails, BorrowProx
- [ok] setup-registry: setup sets the shifter registry
    {"source": "0x43c13d05c29d02193c73d76b482be64620c43bf0", "file": "contracts/ShifterPool.sol", "line": 45, "has": "isolate.shifterRegistry = params.shifterRegistry;"}
    found: contracts/ShifterPool.sol lines 45-45 (the run's source cache): isolate.shifterRegistry = params.shifterRegistry;
- [ok] owner: the owner at the block
    {"call": "0x43c13d05c29d02193c73d76b482be64620c43bf0", "fn": "owner()(address)", "is": "0xeb4c1fe541e5361340f10b5c712d82aa6e441319"}
    found: 0xeb4c1fe541e5361340f10b5c712d82aa6e441319
- [ok] owner-eoa: the owner is an account without code
    {"code": "0xeb4c1fe541e5361340f10b5c712d82aa6e441319", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner-nonce: the owner has sent transactions
    {"nonce": "0xeb4c1fe541e5361340f10b5c712d82aa6e441319", "is": 410}
    found: 410
- [ok] no-1271: the runtime code has no ERC-1271 check
    {"selector": "0x43c13d05c29d02193c73d76b482be64620c43bf0", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no-1271-legacy: the runtime code has no legacy ERC-1271 check
    {"selector": "0x43c13d05c29d02193c73d76b482be64620c43bf0", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [ok] liq-token: a renBTC liquidity token is configured for the pool
    {"call": "0x43c13d05c29d02193c73d76b482be64620c43bf0", "fn": "getLiquidityTokenForTokenHandler(address)(address)", "args": ["0xeb4c2781e4eba804ce9a9803c67d0893436bb27d"], "is": "0xa29f7612152796a39b69887999554c7b326fbcf2"}
    found: 0xa29f7612152796a39b69887999554c7b326fbcf2
