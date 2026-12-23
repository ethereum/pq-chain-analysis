---
id: create2forwarderimpl-cba4f6a6-fixed-signer
format: 2
title: Deposit forwarder orders fail for others if its signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the fixed key''s account takes real code, depositors'' orders fail; they cannot make it vouch or replace it.'
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcba4f6a60bc345116af07a60edeb2eb761fecedd'
  name: Create2ForwarderImpl
  code: verified
  code_url: https://etherscan.io/address/0x2dc554eaf27f32040e67f807f23611af844bbc88#code
  proxy_of: '0x2dc554eaf27f32040e67f807f23611af844bbc88'
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: 'Deploy a new forwarder with another key before this key''s account takes real code; the guardian can withdraw what a clone still holds.'
evidence_level: source
checks:
- id: clone-code
  code: '0xcba4f6a60bc345116af07a60edeb2eb761fecedd'
  is: contract
  bytes: 45
  says: the row address is a 45-byte contract
  for:
  - evidence-2
  - what
- id: clone-target
  bytecode: '0xcba4f6a60bc345116af07a60edeb2eb761fecedd'
  has: 2dc554eaf27f32040e67f807f23611af844bbc88
  says: the clone's runtime code embeds the implementation 0x2dc554...bbc88
  for:
  - evidence-2
  - what
- id: impl-code
  code: '0x2dc554eaf27f32040e67f807f23611af844bbc88'
  is: contract
  bytes: 6052
  says: the implementation is a 6,052-byte contract
  for:
  - notes
- id: signer
  call: '0xcba4f6a60bc345116af07a60edeb2eb761fecedd'
  fn: SIGNER()(address)
  is: '0x9f7f2a697f613e87f31d7324c638d2c1a5cf761c'
  says: the signer key read through the clone is 0x9f7f...761c
  for:
  - what
- id: signer-imm
  source: '0x2dc554eaf27f32040e67f807f23611af844bbc88'
  file: src/forwarder/Create2ForwarderImpl.sol
  line: 30
  has: address public immutable SIGNER;
  says: SIGNER is an immutable declared in the implementation
  for:
  - action
  - evidence-1
  - evidence-3
  - justification
  - what
- id: signer-ctor
  source: '0x2dc554eaf27f32040e67f807f23611af844bbc88'
  file: src/forwarder/Create2ForwarderImpl.sol
  lines:
  - 47
  - 48
  has: SIGNER = signer;
  says: SIGNER is assigned in the constructor
  for:
  - action
  - evidence-3
- id: forward
  source: '0x2dc554eaf27f32040e67f807f23611af844bbc88'
  file: src/forwarder/Create2ForwarderImpl.sol
  lines:
  - 99
  - 102
  has: SIGNER == recoverAddressOfOrder(order, signature)
  says: forward requires the recovered signer to equal SIGNER
  for:
  - evidence-1
  - justification
  - what
- id: forward-ext
  source: '0x2dc554eaf27f32040e67f807f23611af844bbc88'
  file: src/forwarder/Create2ForwarderImpl.sol
  line: 86
  has: function forward(RouterStateWithNonce memory order, bytes memory signature) external override {
  says: forward is external with no caller restriction
  for:
  - justification
  - notes
  - what
- id: recover
  source: '0x2dc554eaf27f32040e67f807f23611af844bbc88'
  file: src/forwarder/Create2ForwarderImpl.sol
  line: 63
  has: return hashAuthenticatedOrder(order, address(this)).recover(signature);
  says: the order signature is recovered with ECDSA over a hash bound to this clone
  for:
  - evidence-1
  - what
- id: hash
  source: '0x2dc554eaf27f32040e67f807f23611af844bbc88'
  file: src/forwarder/Create2ForwarderImpl.sol
  line: 67
  has: return keccak256(abi.encode(order.hash(), verifyingContract)).toEthSignedMessageHash();
  says: the signed hash is the order hash with the clone address, eth-signed
  for:
  - evidence-1
- id: nonce
  source: '0x2dc554eaf27f32040e67f807f23611af844bbc88'
  file: src/forwarder/Create2ForwarderImpl.sol
  lines:
  - 103
  - 104
  has: require(order.nonce == nextNonce, NonceMismatch(order.nonce, nextNonce)); nextNonce++;
  says: the order nonce must equal nextNonce, which then increments
  for:
  - notes
- id: deposit
  source: '0x2dc554eaf27f32040e67f807f23611af844bbc88'
  file: src/forwarder/Create2ForwarderImpl.sol
  lines:
  - 132
  - 135
  has: try LIQUIDITY_ROUTER.deposit(state) {} catch (bytes memory errorData) { revert ForwardError(errorData); }
  says: a passing order deposits the held funds into the LiquidityRouter
  for:
  - what
- id: recipient
  source: '0x2dc554eaf27f32040e67f807f23611af844bbc88'
  file: src/interfaces/LiquidityRouterInterface.sol
  lines:
  - 7
  - 29
  has: bytes32 recipient;
  says: RouterParams names recipient as a signed field apart from the caller
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa-zero
  source: '0x2dc554eaf27f32040e67f807f23611af844bbc88'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 139
  - 141
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
  says: a zero recovery is treated as an invalid signature
  for:
  - evidence-3
  - what
- id: ecdsa-revert
  source: '0x2dc554eaf27f32040e67f807f23611af844bbc88'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 26
  - 27
  has: 'revert("ECDSA: invalid signature");'
  says: ECDSA.recover reverts when recovery returns no address
  for:
  - evidence-3
  - what
- id: caller
  call: '0xcba4f6a60bc345116af07a60edeb2eb761fecedd'
  fn: forward((((bytes32,bytes32,uint96,uint128,uint128,bytes,(address,address)[],bytes32,uint32),address,uint256),uint256),bytes)
  args:
  - - - - '0x0000000000000000000000000000000000000000000000000000000000000000'
        - '0x0000000000000000000000000000000000000000000000000000000000000001'
        - 1
        - 1000
        - 9999999999
        - 0x
        - []
        - '0x0000000000000000000000000000000000000000000000000000000000000001'
        - 0
      - '0x0000000000000000000000000000000000000001'
      - 1000
    - 1
  - '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'ECDSA: invalid signature'
  says: a plain sender passes the order guards and reaches the ECDSA check, which reverts
  for:
  - action
  - evidence-3
  - justification
  - what
- id: nextnonce
  call: '0xcba4f6a60bc345116af07a60edeb2eb761fecedd'
  fn: nextNonce()(uint256)
  is: 1
  says: 'nextNonce is 1 at the block: one order has been forwarded'
  for:
  - evidence-2
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcba4f6a60bc345116af07a60edeb2eb761fecedd'
  is: '0'
  says: the clone holds 0 ETH at the block
  for:
  - evidence-2
- id: signer-code
  code: '0x9f7f2a697f613e87f31d7324c638d2c1a5cf761c'
  is: empty
  says: the signer account has no code at the block
  for:
  - evidence-2
  - what
- id: signer-nonce
  nonce: '0x9f7f2a697f613e87f31d7324c638d2c1a5cf761c'
  is: 0
  says: the signer account has sent no transaction
  for:
  - evidence-2
  - what
- id: guardian
  call: '0xcba4f6a60bc345116af07a60edeb2eb761fecedd'
  fn: GUARDIAN()(address)
  is: '0x56df5a4c4b4ef717cc6d8cd063b18fedc7de0f89'
  says: the guardian key is 0x56df...0f89
  for:
  - notes
- id: guardian-code
  code: '0x56df5a4c4b4ef717cc6d8cd063b18fedc7de0f89'
  is: empty
  says: the guardian account has no code at the block
  for:
  - notes
- id: guardian-nonce
  nonce: '0x56df5a4c4b4ef717cc6d8cd063b18fedc7de0f89'
  is: 58
  says: the guardian account has sent 58 transactions
  for:
  - notes
- id: guardian-withdraw
  source: '0x2dc554eaf27f32040e67f807f23611af844bbc88'
  file: src/utils/GuardianRescuable.sol
  lines:
  - 15
  - 39
  has: function withdrawAllErc20(IERC20 token, address recipient) external onlyGuardian {
  says: the guardian can withdraw the clone's ETH or tokens to a recipient it names
  for:
  - notes
- id: no-upgrade
  selector: '0x2dc554eaf27f32040e67f807f23611af844bbc88'
  fn: upgradeTo(address)
  absent: true
  says: the implementation has no upgradeTo selector
  for:
  - action
  - evidence-3
- id: no-upgrade2
  selector: '0x2dc554eaf27f32040e67f807f23611af844bbc88'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the implementation has no upgradeToAndCall selector
  for:
  - evidence-3
- id: no-proxy
  storage: '0x2dc554eaf27f32040e67f807f23611af844bbc88'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the implementation's EIP-1967 implementation slot is empty
  for:
  - evidence-3
- id: no-1271
  selector: '0x2dc554eaf27f32040e67f807f23611af844bbc88'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 selector
  for:
  - notes
- id: router
  call: '0xcba4f6a60bc345116af07a60edeb2eb761fecedd'
  fn: LIQUIDITY_ROUTER()(address)
  is: '0x548ee7443d66a29a65a95b096059cdd43ef4e1b9'
  says: the LiquidityRouter this clone deposits into is 0x548e...e1b9
  for:
  - notes
- id: weth
  call: '0xcba4f6a60bc345116af07a60edeb2eb761fecedd'
  fn: WRAPPED_NATIVE_TOKEN()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the wrapped native token is WETH
  for:
  - notes
- id: wrap
  source: '0x2dc554eaf27f32040e67f807f23611af844bbc88'
  file: src/forwarder/Create2ForwarderImpl.sol
  lines:
  - 107
  - 114
  has: 'WRAPPED_NATIVE_TOKEN.deposit{value: value}();'
  says: native ETH held by the clone is wrapped into WETH before the deposit
  for:
  - notes
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 makes recovery empty for real code and lets the account vouch
  for:
  - action
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cba4f6a6, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-200, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Create2ForwarderImpl clone 0xcba4f6a6: forward recovers the order signer with ECDSA and requires
    the immutable SIGNER set only in the constructor (no setter or upgrade); the clone is in use (nextNonce 1) and
    the path is live. The order digest does not name msg.sender and the recipient is a separate signed field, so
    the signer''s own account can send forward and vouch; the amended EIP-8151 covers it, no unfixed (lead''s 15:00
    interim on #209; lane #4298). The clone holds 0 ETH and the guardian can withdraw its funds. Author and refuter
    agree; no correction.'
- who: "reader-200"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checks pass: forward recovers ECDSA to the immutable SIGNER, order does not bind msg.sender and names the recipient, so the signer can send it and vouch; covered"
  claims: "d9cd7098b28e621ac8e8e65b55e54d3e626cb4150c12ab7a465148915780d097"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SIGNER is immutable; forward takes any caller; the depositor loses the forwarding and cannot make the key vouch; the guardian can withdraw"
  claims: "bf1fffd24a2db1ebb42425b63cd8c607a2444144c69cff39b2b52f316b9c68f6"
related: []
---

## What happens

This clone forwards deposits to a LiquidityRouter on an order signed by a key fixed in the code. Real code at the key's account makes orders revert: depositors lose the forwarding, the key does not, and they cannot make it vouch. An EIP-7702 delegation still works. The path is live.

## Evidence

- [forward](https://etherscan.io/address/0x2dc554eaf27f32040e67f807f23611af844bbc88#code) recovers the order signer with ECDSA and requires the fixed SIGNER; the order names the recipient apart from the sender.
- [This clone](https://etherscan.io/address/0xcba4f6a60bc345116af07a60edeb2eb761fecedd) delegates to that code, has forwarded one order (nextNonce 1), holds 0 ETH, and its signer account has no code and has sent no transaction.
- [ECDSA.recover](https://etherscan.io/address/0x2dc554eaf27f32040e67f807f23611af844bbc88#code) reverts on a zero recovery; no function replaces the key or upgrades the code.

## Reviewer notes

### Mechanism

45-byte EIP-1167 clone (target 0x2dc554eaf27f32040e67f807f23611af844bbc88) of Create2ForwarderImpl. forward (Create2ForwarderImpl.sol 86-136) is external with no caller restriction: checks the order fields (93-98), requires SIGNER == recoverAddressOfOrder(order, signature) (99-102), order.nonce == nextNonce then nextNonce++ (103-104), and calls LIQUIDITY_ROUTER.deposit(state) (132-135). recoverAddressOfOrder (57-64) calls hashAuthenticatedOrder(order, address(this)).recover(signature); hashAuthenticatedOrder (66-68) hashes abi.encode(order.hash(), address(this)) with the eth-signed prefix; msg.sender is not in it, and RouterParams (LiquidityRouterInterface.sol 7-29) holds recipient apart. ECDSA.recover (ECDSA.sol 88-91) calls ecrecover (139) and reverts "ECDSA: invalid signature" on a zero result (26-27). Real code at SIGNER makes ecrecover return nothing and forward revert; an EIP-7702 delegation still recovers. SIGNER is immutable (30), set only in the constructor (48); the clone target is fixed; no upgrade. Amended text: forward takes any caller, so the key's account could send orders itself and vouch, but the depositor whose funds wait here loses and cannot make it do so: unfixed third-party. At the block nextNonce is 1, the clone holds 0 ETH, SIGNER and GUARDIAN have no code (nonces 0 and 58); the guardian can withdraw its funds (GuardianRescuable.sol 15-39); the path is live.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: no isValidSignature selector; the only check is ECDSA.recover (63; ECDSA.sol 88-91).
- Ruled out: Setter or upgrade: SIGNER immutable (30), set only in the constructor (48); both files read in full; no upgradeTo or upgradeToAndCall selector; implementation EIP-1967 slot empty.
- Ruled out: Unused implementation: this row is the clone 0xcba4f6a60bc345116af07a60edeb2eb761fecedd (45 bytes, target 0x2dc554eaf27f32040e67f807f23611af844bbc88), in use: nextNonce 1.
- Ruled out: Closed or dormant: no pause; the guards are signed order fields; the signer has no code and nonce 0 (presumed live), so the path is live.
- Ruled out: Fixed gas: ecrecover builtin gets all remaining gas; no fixed amount, no replay.
- Ruled out: Rechecked signature: checked in the same call that releases the funds.
- Ruled out: Locked funds: the guardian can withdraw the clone's ETH or tokens to a recipient it names (GuardianRescuable.sol 15-39), a rescue path.
- Ruled out: Other root issues: not PQ-16 (a service key, not the depositor's own), not PQ-19 (no signature-free deposit path), not PQ-12.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4883, #4903).
