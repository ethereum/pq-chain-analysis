---
id: metatransactionrelayer-66fbe05e-signed-shortcut-lost
format: 2
title: MetaTransactionRelayer signed approve stops for accounts with real code
status: confirmed
severity: INFORMATIONAL
justification: Signers whose accounts take real code lose the signed relay; calling approve directly still works,
  nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x66fbe05e631400340e76d5246823c112052d761c'
  name: MetaTransactionRelayer
  code: verified
  code_url: https://etherscan.io/address/0x66fbe05e631400340e76d5246823c112052d761c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell signers that executeMetaApprove fails once their account takes real code; approve directly on the token
  still works.
evidence_level: source
checks:
- id: code
  code: '0x66fbe05e631400340e76d5246823c112052d761c'
  is: contract
  bytes: 3341
  says: this address holds the 3,341-byte MetaTransactionRelayer code
  for:
  - evidence-3
- id: execute-selector
  selector: '0x66fbe05e631400340e76d5246823c112052d761c'
  fn: executeMetaApprove((address,address,address,uint256,uint256,uint256),bytes)
  says: the deployed code dispatches executeMetaApprove
  for:
  - evidence-1
  - what
- id: recover-source
  source: '0x66fbe05e631400340e76d5246823c112052d761c'
  file: MetaTransactionRelayer.sol
  line: 76
  has: return ecrecover(hash, v, r, s);
  says: recover calls the ecrecover precompile with the request hash, v, r and s
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover-bytecode
  bytecode: '0x66fbe05e631400340e76d5246823c112052d761c'
  has: 6040515f81526020016040526040516105b19493929190610c94565b6020604051602081039080840390855afa
  says: the ecrecover call zeroes its 32-byte answer word and forwards all remaining gas (GAS STATICCALL)
  for:
  - justification
  - what
- id: signer-check
  source: '0x66fbe05e631400340e76d5246823c112052d761c'
  file: MetaTransactionRelayer.sol
  line: 33
  has: require(signer == req.user, "Invalid signature");
  says: executeMetaApprove reverts unless the recovered address equals the user named in the request
  for:
  - action
  - evidence-1
  - justification
  - what
- id: hash-fields
  source: '0x66fbe05e631400340e76d5246823c112052d761c'
  file: MetaTransactionRelayer.sol
  lines:
  - 46
  - 59
  has: req.user, req.token, req.spender, req.amount, req.nonce, req.deadline
  says: the signed digest covers the user, token, spender, amount, nonce and deadline
  for:
  - evidence-1
  - what
- id: nonce-check
  source: '0x66fbe05e631400340e76d5246823c112052d761c'
  file: MetaTransactionRelayer.sol
  line: 28
  has: require(req.nonce == nonces[req.user], "Invalid nonce");
  says: the request nonce must match the user's stored nonce
  for:
  - what
- id: deadline-check
  source: '0x66fbe05e631400340e76d5246823c112052d761c'
  file: MetaTransactionRelayer.sol
  line: 27
  has: require(block.timestamp <= req.deadline, "MetaTx expired");
  says: an expired request is rejected
  for:
  - what
- id: approve-call
  source: '0x66fbe05e631400340e76d5246823c112052d761c'
  file: MetaTransactionRelayer.sol
  line: 39
  has: bool success = IERC20(req.token).approve(req.spender, req.amount);
  says: the contract calls approve on the named token for the requested spender and amount
  for:
  - evidence-2
  - what
- id: approve-interface
  source: '0x66fbe05e631400340e76d5246823c112052d761c'
  file: MetaTransactionRelayer.sol
  line: 5
  has: function approve(address spender, uint256 amount) external returns (bool);
  says: the token interface's approve takes only a spender and an amount, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-approve
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '1'
  from: '0x3333333333333333333333333333333333333333'
  is: true
  says: WETH's approve succeeds from an ordinary caller with no signature at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: wrong-sig-reverts
  call: '0x66fbe05e631400340e76d5246823c112052d761c'
  fn: executeMetaApprove((address,address,address,uint256,uint256,uint256),bytes)()
  args:
  - - '0x1111111111111111111111111111111111111111'
    - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
    - '0x2222222222222222222222222222222222222222'
    - '0'
    - '0'
    - '4294967295'
  - '0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: Invalid signature
  says: a request with an invalid ECDSA signature reverts Invalid signature at the block
  for:
  - evidence-1
  - what
- id: valid-sig-passes
  call: '0x66fbe05e631400340e76d5246823c112052d761c'
  fn: executeMetaApprove((address,address,address,uint256,uint256,uint256),bytes)()
  args:
  - - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
    - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
    - '0x2222222222222222222222222222222222222222'
    - '0'
    - '0'
    - '4294967295'
  - '0x04ed3be138a871938826f0ca4a7eec49d8d3e62e7e3fbd3235821187bcac4f8e775b8e99201c0ed2edf5ceb76a6bbcf8b2fac59583b7dbc0523318badf4124531b'
  from: '0x3333333333333333333333333333333333333333'
  is: 0x
  says: a valid ECDSA signature passes the signature check at the block
  for:
  - evidence-1
  - what
- id: no-1271
  selector: '0x66fbe05e631400340e76d5246823c112052d761c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 single-hash signature check
  for:
  - justification
  - what
- id: no-1271-legacy
  selector: '0x66fbe05e631400340e76d5246823c112052d761c'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy ERC-1271 signature check
  for:
  - justification
  - what
- id: no-proxy
  storage: '0x66fbe05e631400340e76d5246823c112052d761c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - evidence-3
- id: no-upgrade
  selector: '0x66fbe05e631400340e76d5246823c112052d761c'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - evidence-3
- id: nonce
  nonce: '0x66fbe05e631400340e76d5246823c112052d761c'
  is: 1
  says: its transaction count is 1, its deployment
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-66fbe05e, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-153, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: MetaTransactionRelayer at 0x66fbe05e runs executeMetaApprove: it recovers the signer with ecrecover,
    requires signer == req.user, and calls approve on the named token as itself; there is no ERC-1271 path and the
    recovery forwards all gas. A signer whose account takes real code loses the signed relay only; direct approve
    on the token remains and an EIP-7702 delegation keeps it. Not a proxy, no upgrade function, nonce 1, holds no
    ETH or tokens. Migration notice PQ-19 INFORMATIONAL, liveness; refuter agreed.'
- who: "reader-153"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaApprove recovers with ecrecover and requires signer == req.user, no ERC-1271, then calls token approve as itself; direct approve remains, not a proxy."
  claims: "cb82b8778ec7d04519b21c92a24d620874022d7a316b24bbf118b051ba1382e0"
related: []
---

## What happens

It runs a signed approve request: it recovers the signer with ECDSA, requires the result to equal the named user, and calls approve on the named token as itself. A signer whose account takes real code loses the signed path; direct approve on the token remains, and an EIP-7702 delegation keeps it.

## Evidence

- [executeMetaApprove](https://etherscan.io/address/0x66fbe05e631400340e76d5246823c112052d761c#code) recovers the signer with ECDSA and requires the result to equal the user named in the request.
- The [token approve](https://etherscan.io/address/0x66fbe05e631400340e76d5246823c112052d761c#code) is called by the relayer on the named token; the token's own approve takes no signature.
- The [contract](https://etherscan.io/address/0x66fbe05e631400340e76d5246823c112052d761c) is not a proxy and has no upgrade function; its transaction count is 1, its deployment.

## Reviewer notes

### Mechanism

MetaTransactionRelayer.sol has three functions: nonces(address), getTypedDataHash(ApproveRequest) and executeMetaApprove(ApproveRequest, bytes). executeMetaApprove checks block.timestamp <= req.deadline (line 27) and req.nonce == nonces[req.user] (line 28), builds the digest with getTypedDataHash (line 31; lines 46-59: keccak256 of the eth_sign prefix over keccak256(abi.encode(typehash, user, token, spender, amount, nonce, deadline))), recovers the signer with recover (line 32; lines 62-77) and requires signer == req.user (line 33). recover reads r, s and v from the 65-byte signature (lines 69-74) and calls Solidity's builtin ecrecover (line 76). The runtime code allocates and zeroes a 32-byte answer word, then calls address 1 with GAS STATICCALL (0x0596-0x05c2); under EIP-8151 an account with real code yields empty output, recover returns address(0), and executeMetaApprove reverts 'Invalid signature' for a nonzero user, while an EIP-7702 delegation still recovers. On success it increments nonces[req.user] (line 36), calls IERC20(req.token).approve(req.spender, req.amount) from its own address (line 39), requires success (line 40) and emits MetaTxExecuted (line 42). The token's own approve(spender, amount) needs no signature (interface line 5).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for signers whose accounts have real code: neither isValidSignature selector is in the runtime code, and executeMetaApprove compares the recovered address directly with req.user (line 33).
- Ruled out: A second signed path: executeMetaApprove is the only function that recovers a signature; nonces(address) and getTypedDataHash(ApproveRequest) do not call ecrecover.
- Ruled out: A failure with nobody migrating: the ecrecover call forwards all remaining gas (GAS STATICCALL), so no fixed gas amount; the dossier lists no replay of a real transaction against this code.
- Ruled out: A sender-gas-limits card: the dossier has no replay for this row and no transaction of this contract is known to fail on its sender's gas limit.
- Ruled out: This address alone: the EIP-1967 implementation slot is empty and the code has no upgrade function; the dossier lists no copies.
- Ruled out: A direct path for the same act: the token's own approve(spender, amount) takes no signature (interface line 5; WETH's approve succeeds from an ordinary caller at the block).
- Ruled out: The signed path is open at the block: executeMetaApprove has no access check and no pause in the source, so any signer can submit a request.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
