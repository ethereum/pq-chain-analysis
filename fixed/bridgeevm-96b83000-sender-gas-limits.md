---
id: bridgeevm-96b83000-sender-gas-limits
format: 2
title: DNX bridge claims with tight gas limits fail once signature checks cost more
status: candidate
severity: LOW
justification: A claim's tight gas limit runs out when its signature check costs more; the code forwards all gas,
  so more gas fixes it.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x96b8300007b8e10816c6d80d27f55739615b7a67'
  name: BridgeEVM
  code: verified
  code_url: https://etherscan.io/address/0x255443d8cfe2c3f77832b71099155cec35b80386#code
  proxy_of: '0x255443d8cfe2c3f77832b71099155cec35b80386'
  copies: 1
  upgradeable: 'yes'
  admin: '0x793f464d5a9b3a7481560602cc451f0de1904e0d'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Re-estimate the gas limit of receiveTokens and receiveTokensBatch under EIP-8151 wherever it is set, before
  activation.
evidence_level: onchain
checks:
- id: tx
  tx: '0xa007c577733929ee0568c607d2a1b3cf3635ef41feb45c73a328d4da0bbed6b4'
  to: '0x96b8300007b8e10816c6d80d27f55739615b7a67'
  ok: true
  says: a real receiveTokens call sent to this bridge succeeded
  for:
  - action
  - evidence-1
  - justification
  - what
- id: user
  source: '0x255443d8cfe2c3f77832b71099155cec35b80386'
  file: contracts/BridgeEVM.sol
  lines:
  - 189
  - 190
  has: if (transaction.user != msg.sender) revert IncorrectUser();
  says: receiveTokens is called by the user the transfer names
  for:
  - what
  - whose
- id: recover
  source: '0x255443d8cfe2c3f77832b71099155cec35b80386'
  file: contracts/BridgeEVM.sol
  line: 205
  has: if (!hasRole(OPERATOR_ROLE, ECDSA.recover(digest, signature))) revert IncorrectSignedData();
  says: one signature is recovered per claim and its signer needs the operator role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint
  source: '0x255443d8cfe2c3f77832b71099155cec35b80386'
  file: contracts/BridgeEVM.sol
  line: 207
  has: dnx.mint(msg.sender, transaction.amount);
  says: the claim mints the token to the caller
  for:
  - evidence-2
  - what
  - whose
- id: batch
  source: '0x255443d8cfe2c3f77832b71099155cec35b80386'
  file: contracts/BridgeEVM.sol
  line: 183
  has: for (uint256 i = 0; i < length; ++i) receiveTokens(transactions[i], signatures[i]);
  says: receiveTokensBatch runs receiveTokens once per transfer
  for:
  - action
- id: ecrecover
  source: '0x255443d8cfe2c3f77832b71099155cec35b80386'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is Solidity's ecrecover, which sets no gas amount
  for:
  - justification
- id: delegate
  source: '0x96b8300007b8e10816c6d80d27f55739615b7a67'
  file: solc_0.8/openzeppelin/proxy/Proxy.sol
  line: 31
  has: let result := delegatecall(gas(), implementation, 0, calldatasize(), 0, 0)
  says: the proxy passes all gas to its implementation
  for:
  - justification
- id: paused
  call: '0x96b8300007b8e10816c6d80d27f55739615b7a67'
  fn: paused()(bool)
  is: false
  says: the bridge is not paused
  for:
  - what
- id: chain
  call: '0x96b8300007b8e10816c6d80d27f55739615b7a67'
  fn: getSupportedChain(uint256)(bool)
  args:
  - '18446744073709551615'
  is: true
  says: the source chain id of tx 0xa007c577 is supported
  for:
  - what
- id: operator
  call: '0x96b8300007b8e10816c6d80d27f55739615b7a67'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - '0xe1cfe11a29aea4db4ab22918b61cebd950971960'
  is: true
  says: the signer of tx 0xa007c577's signature holds the operator role
  for:
  - what
- id: dnx
  call: '0x96b8300007b8e10816c6d80d27f55739615b7a67'
  fn: getDNX()(address)
  is: '0x9928a8600d14ac22c0be1e8d58909834d7ceaf13'
  says: the bridge's token is 0x9928a860
  for:
  - what
- id: minter
  call: '0x9928a8600d14ac22c0be1e8d58909834d7ceaf13'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x96b8300007b8e10816c6d80d27f55739615b7a67'
  is: true
  says: the token gives the bridge its minter role
  for:
  - what
- id: dnxpaused
  call: '0x9928a8600d14ac22c0be1e8d58909834d7ceaf13'
  fn: paused()(bool)
  is: false
  says: the token is not paused
  for:
  - what
- id: softcap
  call: '0x9928a8600d14ac22c0be1e8d58909834d7ceaf13'
  fn: softCap()(uint256)
  is: '109500000000000000'
  says: the token's soft cap in raw units of nine decimals
  for:
  - what
- id: supply
  call: '0x9928a8600d14ac22c0be1e8d58909834d7ceaf13'
  fn: totalSupply()(uint256)
  is: '109499121576338491'
  says: the token's supply in raw units, 878423661509 below the soft cap
  for:
  - what
- id: decimals
  call: '0x9928a8600d14ac22c0be1e8d58909834d7ceaf13'
  fn: decimals()(uint8)
  is: 9
  says: the token has nine decimals
  for:
  - what
- id: capline
  source: '0x255443d8cfe2c3f77832b71099155cec35b80386'
  file: contracts/DNX.sol
  line: 76
  has: if (totalSupply() > softCap) revert SoftCapExceeded();
  says: in the token source verified with the bridge, a mint above the soft cap reverts
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-96b83000-sgl, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Wrapped DNX bridge proxy: receiveTokens mints once an operator-role signature is recovered, all gas
    forwarded; live at the block (not paused, operator role held, about 878 DNX of soft-cap room). A real claim
    (0xa007c577, a receiveTokens call with one signature, not the batch the old note named) used 105,454 of its
    107,458 gas, less room than the 3,100 a cold recovery adds under EIP-8151. PQ-18 LOW, a candidate: the row''s
    dossier lists no replay, and the card asks for the runs and for who can raise the token''s soft cap. Fix: senders
    re-estimate their gas limit. No correction by the reader. Refuter agreed.'
- who: "reader-58"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: tx 0xa007c577 used 105,454 of 107,458 gas, 2,004 spare against 3,100 more for a cold recovery; receiveTokens forwards all gas; stated live with about 878 DNX of soft-cap room; candidate"
  claims: "29ab65a63112f375d65d87d909b61367bcf028b2660cc6aa654d38a2020767dd"
related: [bridgeevm-96b83000-rotate-signer-before-migrating]
---

## What happens

Users claim bridged DNX with receiveTokens, which mints once an operator's signature is recovered. The path is live at the block, with soft-cap room for about 878 more DNX. A real claim used 105,454 of its 107,458 gas; EIP-8151 adds up to 3,100 for its one signature check.

## Evidence

- [A real claim](https://etherscan.io/tx/0xa007c577733929ee0568c607d2a1b3cf3635ef41feb45c73a328d4da0bbed6b4) used 105,454 of its 107,458 gas limit, less room than EIP-8151 can add for its one signature.
- [receiveTokens](https://etherscan.io/address/0x255443d8cfe2c3f77832b71099155cec35b80386#code) recovers the signer with ECDSA, requires the operator role, then mints to the caller.

## Reviewer notes

### Mechanism

The proxy delegates every call with all gas (Proxy.sol line 31) to BridgeEVM 0x255443d8. receiveTokens (0x48d55941, BridgeEVM.sol lines 189-209; receiveTokensBatch loops over it, line 183) requires not paused, transaction.user == msg.sender (190), a supported source chain (191) and an unused hash (193), recovers the EIP-712 signer with ECDSA.recover (205; Solidity's ecrecover with no gas amount, ECDSA.sol line 142), requires OPERATOR_ROLE, marks the hash and calls dnx.mint(msg.sender, amount) (207). Tx 0xa007c577 (block 26,401,075) is a direct receiveTokens call from the user 0xc3214e38 with one signature: gas limit 107,458, used 105,454, 2,004 left. Its signature recovers to 0xe1cfe11a, touched nowhere else in the call, so the recovery is cold and costs 3,100 more under EIP-8151, above the margin. The sender's limit decides. At the block the token 0x9928a860 has 878.423661509 tokens of room under softCap (109,500,000); by the DNX source verified with the bridge (DNX.sol line 76) a larger mint reverts until tokens are burned (sendTokens) or the token's admin raises the cap (setSoftCap, lines 52-56).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a closed or dormant path: at the block the bridge is not paused, the source chain of tx 0xa007c577 is supported, its signer holds the operator role, and the token lets the bridge mint, is not paused and has room under its soft cap.
- Ruled out: a gas amount fixed in the code: Solidity's ecrecover (ECDSA.sol line 142) sets none, and the proxy delegates with all gas.
- Ruled out: a warm recovery, which would cost only 200 more: the signature in tx 0xa007c577's calldata recovers (computed offline from the EIP-712 digest) to 0xe1cfe11a, not the sender 0xc3214e38.
- Ruled out: another signed step in tx 0xa007c577: it is a direct receiveTokens call to this proxy; its only inner call is the token mint.
- Ruled out: the implementation 0x255443d8 used on its own: the transaction went to this proxy, and every state read is the proxy's.
- Ruled out: the operator key's own migration notice: a separate issue on this contract, not folded in here.

### Questions

- No replay of tx 0xa007c577733929ee0568c607d2a1b3cf3635ef41feb45c73a328d4da0bbed6b4 is in this row's dossier. Please add its today, eip8151 and eip8151_more_gas runs so the card can show it fails as sent and succeeds with more gas, and give the extra gas it used.
- Who holds DEFAULT_ADMIN_ROLE on the token 0x9928a8600d14ac22c0be1e8d58909834d7ceaf13 (setSoftCap)? Only its RoleGranted logs show it; the cap rule is cited from the DNX.sol verified with the bridge, not the token's own verified code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
