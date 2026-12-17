# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
ExchangeV2 ECDSA order signatures stop for makers whose accounts take real code

Contract: ExchangeV2 0xfc7031135a4e22fca8218dfe649c211155290a51
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xfc7031135a4e22fca8218dfe649c211155290a51#code)

Why this severity: A maker loses the ECDSA path only by moving its account to real code; direct calls and EIP-7702 delegations still work.

What happens: The exchange accepts each order from its maker by direct call, ECDSA signature, or the maker's code answering ERC-1271. A maker whose account takes real code loses the ECDSA path: a 65-byte signature no longer recovers and reverts the match; a direct call keeps working.

What the team can do: Tell makers that ECDSA order signatures stop once their account takes real code; a direct call or ERC-1271 code keeps orders working.

Evidence:
- [validate](https://etherscan.io/address/0xfc7031135a4e22fca8218dfe649c211155290a51#code) recovers a 65-byte signature with ECDSA and asks a contract maker's code (ERC-1271) when it does not match.
- [matchOrders](https://etherscan.io/address/0xfc7031135a4e22fca8218dfe649c211155290a51#code) checks both orders this way; a maker calling itself needs no signature.

# Sentences of What happens

- what-1: The exchange accepts each order from its maker by direct call, ECDSA signature, or the maker's code answering ERC-1271.  (checks: matchorders, maker-salt0, maker-skip, recover, erc1271)
- what-2: A maker whose account takes real code loses the ECDSA path: a 65-byte signature no longer recovers and reverts the match; a direct call keeps working.  (checks: recover, ecrecover, zero-check, maker-skip)

# Other parts and their checks

- evidence-1: checks recover, erc1271
- evidence-2: checks matchorders, maker-skip
- justification: checks recover, zero-check, maker-skip
- action: checks maker-skip, erc1271, length
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] matchorders: matchOrders checks both orders' signatures this way
    {"source": "0xfc7031135a4e22fca8218dfe649c211155290a51", "file": "src/contracts/exchange-v2/ExchangeV2Core.sol", "lines": [41, 42], "has": "validateFull(orderLeft, signatureLeft);"}
    found: src/contracts/exchange-v2/ExchangeV2Core.sol lines 41-42: validateFull(orderLeft, signatureLeft); validateFull(orderRight, signatureRight);
- [ok] maker-salt0: an order without a salt is accepted only from the maker itself, with no signature
    {"source": "0xfc7031135a4e22fca8218dfe649c211155290a51", "file": "src/contracts/exchange-v2/OrderValidator.sol", "line": 25, "has": "require(_msgSender() == order.maker, \"maker is not tx sender\");"}
    found: src/contracts/exchange-v2/OrderValidator.sol lines 25-25: require(_msgSender() == order.maker, "maker is not tx sender");
- [ok] maker-skip: the signature check runs only when the caller is not the maker: a maker calling itself needs none
    {"source": "0xfc7031135a4e22fca8218dfe649c211155290a51", "file": "src/contracts/exchange-v2/OrderValidator.sol", "lines": [29, 31], "has": "if (_msgSender() != order.maker)"}
    found: src/contracts/exchange-v2/OrderValidator.sol lines 29-31: } else { if (_msgSender() != order.maker) { bytes32 hash = LibOrder.hash(order);
- [ok] recover: a 65-byte signature is recovered with ECDSA over the order's EIP-712 hash
    {"source": "0xfc7031135a4e22fca8218dfe649c211155290a51", "file": "src/contracts/exchange-v2/OrderValidator.sol", "line": 34, "has": "signer = _hashTypedDataV4(hash).recover(signature);"}
    found: src/contracts/exchange-v2/OrderValidator.sol lines 34-34: signer = _hashTypedDataV4(hash).recover(signature);
- [ok] ecrecover: the recovery is Solidity's ecrecover builtin, which forwards all gas
    {"source": "0xfc7031135a4e22fca8218dfe649c211155290a51", "file": "src/contracts/exchange-v2/lib/LibSignature.sol", "line": 84, "has": "signer = ecrecover(hash, v, r, s);"}
    found: src/contracts/exchange-v2/lib/LibSignature.sol lines 84-84: signer = ecrecover(hash, v, r, s);
- [ok] zero-check: an empty recovery reverts the whole match; under EIP-8151 an account with real code recovers to nothing
    {"source": "0xfc7031135a4e22fca8218dfe649c211155290a51", "file": "src/contracts/exchange-v2/lib/LibSignature.sol", "line": 87, "has": "require(signer != address(0), \"ECDSA: invalid signature\");"}
    found: src/contracts/exchange-v2/lib/LibSignature.sol lines 87-87: require(signer != address(0), "ECDSA: invalid signature");
- [ok] erc1271: when the recovery does not match, a contract maker is asked through ERC-1271 and any other maker reverts
    {"source": "0xfc7031135a4e22fca8218dfe649c211155290a51", "file": "src/contracts/exchange-v2/OrderValidator.sol", "lines": [36, 44], "has": "if (order.maker.isContract())"}
    found: src/contracts/exchange-v2/OrderValidator.sol lines 36-44: if (signer != order.maker) { if (order.maker.isContract()) { require( IERC1271(order.maker).isValidSignature(_hashTypedD
- [ok] length: only a 65-byte signature is ECDSA-recovered; any other length goes to the ERC-1271 branch
    {"source": "0xfc7031135a4e22fca8218dfe649c211155290a51", "file": "src/contracts/exchange-v2/OrderValidator.sol", "lines": [32, 35], "has": "if (signature.length == 65)"}
    found: src/contracts/exchange-v2/OrderValidator.sol lines 32-35: address signer; if (signature.length == 65) { signer = _hashTypedDataV4(hash).recover(signature); }
- [ok] domain: signatures are over the contract's 'Exchange' version '2' EIP-712 domain
    {"source": "0xfc7031135a4e22fca8218dfe649c211155290a51", "file": "src/contracts/exchange-v2/OrderValidator.sol", "line": 19, "has": "__EIP712_init_unchained(\"Exchange\", \"2\");"}
    found: src/contracts/exchange-v2/OrderValidator.sol lines 19-19: __EIP712_init_unchained("Exchange", "2");
- [ok] no-match: no order was matched through this address in the 2,000 blocks to the pinned block
    {"logs": "0xfc7031135a4e22fca8218dfe649c211155290a51", "topic": "0x933748cbff9c932c2e48c8bce5a9389b236d6298fcafe332e19500556aca7ef7", "from": 26437000, "to": 26438999, "count": 0}
    found: 0 logs in blocks 26,437,000 to 26,438,999
- [ok] no-cancel: no order was cancelled through this address in the 2,000 blocks to the pinned block
    {"logs": "0xfc7031135a4e22fca8218dfe649c211155290a51", "topic": "0xf4b038cf57dae62681767ce73aa3e3576128a0bc310dd34540f9526ca813b23f", "from": 26437000, "to": 26438999, "count": 0}
    found: 0 logs in blocks 26,437,000 to 26,438,999
