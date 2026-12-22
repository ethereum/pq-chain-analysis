# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Order payments fail if the order server's account takes real code

Contract: EatreaPaymentSplitter 0xea35cb8754dd25b1dfaa7b0707f6ee78ced2293a
Found by: ecrecover-caller-census · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0xea35cb8754dd25b1dfaa7b0707f6ee78ced2293a#code)

Why this severity: Breaks if the signer's account takes real code, which its holder would do itself; the contract cannot take a new signer.

Not fixed by the amended EIP-8151: third-party

What happens: Payments need an order from one key, fixed in the code. If that account takes real code, its orders are refused; an EIP-7702 delegation keeps working. The payer cannot make it vouch: pay() calls nothing on the signer. At 2026-11-18 the account has no code and sent nothing, so its orders pass.

What the team can do: Keep the order server's account free of real code (a 7702 delegation still works); a new deployment can change the signer.

Evidence:
- [The contract's code page](https://etherscan.io/address/0xea35cb8754dd25b1dfaa7b0707f6ee78ced2293a#code): the key is set in line 58 and checked in line 72 of the verified source.
- [The signer's account](https://etherscan.io/address/0xF2e4259a12B3D30596f3C00D3c730c099Bd2f29C): no code and no transaction at the 2026-11-18 block, so its orders pass.

# Sentences of What happens

- what-1: Payments need an order from one key, fixed in the code.  (checks: src-sig, src-set, bytecode-key, no-set-1, no-set-2, no-upgrade-1, no-upgrade-2, no-pause)
- what-2: If that account takes real code, its orders are refused; an EIP-7702 delegation keeps working.  (checks: src-compare, src-zero, eip)
- what-3: The payer cannot make it vouch: pay() calls nothing on the signer.  (checks: src-compare, src-pay, src-call, eip)
- what-4: At 2026-11-18 the account has no code and sent nothing, so its orders pass.  (checks: signer-code, signer-nonce, eth-bal)

# Other parts and their checks

- evidence-1: checks src-set, src-compare
- evidence-2: checks signer-code, signer-nonce
- justification: checks src-set, src-compare, eip, no-set-1, no-set-2, no-upgrade-1
- action: checks src-server, src-set, no-set-1, no-upgrade-1, eip
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] src-sig: the signer key is an immutable address
    {"source": "0xea35cb8754dd25b1dfaa7b0707f6ee78ced2293a", "file": "EatreaPaymentSplitter.sol", "line": 34, "has": "address public immutable orderSigner;"}
    found: project/contracts/EatreaPaymentSplitter.sol lines 34-34 (the run's source cache): address public immutable orderSigner;
- [ok] src-set: the key is set in the constructor, the only line that writes it
    {"source": "0xea35cb8754dd25b1dfaa7b0707f6ee78ced2293a", "file": "EatreaPaymentSplitter.sol", "line": 58, "has": "orderSigner = orderSigner_;"}
    found: project/contracts/EatreaPaymentSplitter.sol lines 58-58 (the run's source cache): orderSigner = orderSigner_;
- [ok] src-compare: pay reverts unless the recovered address equals the key
    {"source": "0xea35cb8754dd25b1dfaa7b0707f6ee78ced2293a", "file": "EatreaPaymentSplitter.sol", "line": 72, "has": "if (err != ECDSA.RecoverError.NoError || signer != orderSigner) revert InvalidSignature();"}
    found: project/contracts/EatreaPaymentSplitter.sol lines 72-72 (the run's source cache): if (err != ECDSA.RecoverError.NoError || signer != orderSigner) revert InvalidSignature();
- [ok] src-pay: pay has no check on who calls it
    {"source": "0xea35cb8754dd25b1dfaa7b0707f6ee78ced2293a", "file": "EatreaPaymentSplitter.sol", "line": 62, "has": "function pay(Order calldata order, bytes calldata signature) external payable nonReentrant {"}
    found: project/contracts/EatreaPaymentSplitter.sol lines 62-62 (the run's source cache): function pay(Order calldata order, bytes calldata signature) external payable nonReentrant {
- [ok] src-send: after the check, pay sends the payee's share and the fee to treasury
    {"source": "0xea35cb8754dd25b1dfaa7b0707f6ee78ced2293a", "file": "EatreaPaymentSplitter.sol", "lines": [76, 77], "has": "if (order.payeeAmount > 0) _send(order.payee, order.payeeAmount); if (order.feeAmount > 0) _send(treasury, order.feeAmount);"}
    found: project/contracts/EatreaPaymentSplitter.sol lines 76-77 (the run's source cache): if (order.payeeAmount > 0) _send(order.payee, order.payeeAmount); if (order.feeAmount > 0) _send(treasury, order.feeAmou
- [ok] src-call: the only external call is a value transfer to the given address
    {"source": "0xea35cb8754dd25b1dfaa7b0707f6ee78ced2293a", "file": "EatreaPaymentSplitter.sol", "line": 89, "has": "(bool ok, ) = to.call{value: amount}(\"\");"}
    found: project/contracts/EatreaPaymentSplitter.sol lines 89-89 (the run's source cache): (bool ok, ) = to.call{value: amount}("");
- [ok] src-server: the source names the key as the address of the server that signs orders
    {"source": "0xea35cb8754dd25b1dfaa7b0707f6ee78ced2293a", "file": "EatreaPaymentSplitter.sol", "line": 33, "has": "\uc8fc\ubb38\uc5d0 \uc11c\uba85\ud558\ub294 \uc11c\ubc84 \uc8fc\uc18c"}
    found: project/contracts/EatreaPaymentSplitter.sol lines 33-33 (the run's source cache): /// @notice 주문에 서명하는 서버 주소. 이 키로는 돈을 움직일 수 없다
- [ok] src-zero: a recovery that returns no address is an InvalidSignature error
    {"source": "0xea35cb8754dd25b1dfaa7b0707f6ee78ced2293a", "file": "ECDSA.sol", "line": 191, "has": "if (signer == address(0)) {"}
    found: npm/@openzeppelin/contracts@5.6.1/utils/cryptography/ECDSA.sol lines 191-191 (the run's source cache): if (signer == address(0)) {
- [skip] eip: EIP-8151 (amended): real code recovers nothing unless its own code vouches; a 7702 delegation still recovers
    {"ref": "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"}
    found: a written record, not re-run
- [ok] bytecode-key: the deployed code holds the signer address as a constant
    {"bytecode": "0xea35cb8754dd25b1dfaa7b0707f6ee78ced2293a", "has": "000000000000000000000000f2e4259a12b3d30596f3c00d3c730c099bd2f29c"}
    found: present in 3,146 bytes
- [ok] no-set-1: the code has no setSigner(address)
    {"selector": "0xea35cb8754dd25b1dfaa7b0707f6ee78ced2293a", "fn": "setSigner(address)", "absent": true}
    found: 0x6c19e783 absent
- [ok] no-set-2: the code has no setOrderSigner(address)
    {"selector": "0xea35cb8754dd25b1dfaa7b0707f6ee78ced2293a", "fn": "setOrderSigner(address)", "absent": true}
    found: 0x937832f9 absent
- [ok] no-upgrade-1: the code has no upgradeTo(address)
    {"selector": "0xea35cb8754dd25b1dfaa7b0707f6ee78ced2293a", "fn": "upgradeTo(address)", "absent": true}
    found: 0x3659cfe6 absent
- [ok] no-upgrade-2: the code has no upgradeToAndCall(address,bytes)
    {"selector": "0xea35cb8754dd25b1dfaa7b0707f6ee78ced2293a", "fn": "upgradeToAndCall(address,bytes)", "absent": true}
    found: 0x4f1ef286 absent
- [ok] no-pause: the code has no pause()
    {"selector": "0xea35cb8754dd25b1dfaa7b0707f6ee78ced2293a", "fn": "pause()", "absent": true}
    found: 0x8456cb59 absent
- [ok] signer-code: the signer's account has no code at the block, so its signatures recover today
    {"code": "0xf2e4259a12b3d30596f3c00d3c730c099bd2f29c", "is": "empty"}
    found: empty, 0 bytes
- [ok] signer-nonce: the signer's account has sent no transaction at the block
    {"nonce": "0xf2e4259a12b3d30596f3c00d3c730c099bd2f29c", "is": 0}
    found: 0
- [ok] eth-bal: the contract holds no ETH at the block
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xea35cb8754dd25b1dfaa7b0707f6ee78ced2293a"], "is": 0}
    found: 0
