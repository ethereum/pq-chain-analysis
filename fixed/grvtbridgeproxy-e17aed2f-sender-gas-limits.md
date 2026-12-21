---
id: grvtbridgeproxy-e17aed2f-sender-gas-limits
format: 2
title: GRVT bridge deposits sent with a tight gas limit fail after EIP-8151
status: candidate
severity: LOW
justification: A deposit's limit leaves 721 gas, less than the 3,100 a cold recovery adds under EIP-8151; its sender
  can raise it.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe17aed2fc55f4a876315376ffa49fe6358113a65'
  name: GRVTBridgeProxy
  code: verified
  code_url: https://etherscan.io/address/0x8bc3249fec4f61440af91ea2f3506f156039297c#code
  proxy_of: '0x8bc3249fec4f61440af91ea2f3506f156039297c'
  copies: 1
  upgradeable: 'yes'
  admin: '0x3a23919d4aa39e096e9d6420fd6a2861a20b19e5'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have the deposit senders re-estimate the gas limit under EIP-8151 before the approval deadline; after it
  a new approval is needed.
evidence_level: onchain
checks:
- id: dep
  source: '0x8bc3249fec4f61440af91ea2f3506f156039297c'
  file: contracts/proxy-bridging/GRVTBridgeProxy.sol
  line: 357
  has: function deposit(
  says: the deposit entry point takes the approver's signature and the deposit's parameters
  for:
  - what
- id: recover
  source: '0x8bc3249fec4f61440af91ea2f3506f156039297c'
  file: contracts/proxy-bridging/GRVTBridgeProxy.sol
  line: 790
  has: (address addr, ECDSA.RecoverError err) = ECDSA.tryRecover(msgHash, _v, _r, _s);
  says: the deposit's approval signature is recovered inside the call
  for:
  - evidence-1
  - what
- id: compare
  source: '0x8bc3249fec4f61440af91ea2f3506f156039297c'
  file: contracts/proxy-bridging/GRVTBridgeProxy.sol
  line: 791
  has: require(err == ECDSA.RecoverError.NoError && addr == depositApprover, "invalid signature");
  says: the recovered address must equal the stored depositApprover
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x8bc3249fec4f61440af91ea2f3506f156039297c'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover builtin, with no gas amount set
  for:
  - what
- id: gas
  bytecode: '0x8bc3249fec4f61440af91ea2f3506f156039297c'
  has: 60019060a0016020604051602081039080840390855afa
  says: 'the only call to 0x01 is a STATICCALL given GAS: no gas amount is fixed in the code'
  for:
  - action
  - justification
  - what
- id: proxy-gas
  source: '0xe17aed2fc55f4a876315376ffa49fe6358113a65'
  file: '@openzeppelin/contracts/proxy/Proxy.sol'
  line: 31
  has: let result := delegatecall(gas(), implementation, 0, calldatasize(), 0, 0)
  says: the proxy forwards all but 1/64 of the gas to the implementation, fixing no amount either
  for:
  - what
- id: approver
  call: '0xe17aed2fc55f4a876315376ffa49fe6358113a65'
  fn: depositApprover()(address)
  args: []
  is: '0x5c8de5821dd9263f124e8ddbff11c3368ff86a37'
  says: the deposit approver at the block is 0x5c8de5821dd9263f124e8ddbff11c3368ff86a37
  for:
  - evidence-3
  - what
- id: approver-code
  code: '0x5c8de5821dd9263f124e8ddbff11c3368ff86a37'
  is: empty
  says: the approver has no code, so the change still recovers it and only the price moves
  for:
  - evidence-3
  - justification
  - what
- id: tx
  tx: '0x391f9955c2e4898c7769f6db3c3c46d693f60bd0f7046e6e3d4d7fa4e0cd2836'
  to: '0xe17aed2fc55f4a876315376ffa49fe6358113a65'
  ok: true
  says: 'the deposit calls this address: limit 700,089, least that passes 699,368 (eth_call bisect at block 26,359,994)'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sender-code
  code: '0xec555d207fb074b5d249b35be0155134e4194797'
  is: empty
  says: the sender is a plain account that sets its own gas limit
  for:
  - action
  - justification
- id: allowed
  call: '0xe17aed2fc55f4a876315376ffa49fe6358113a65'
  fn: isTokenAllowed(address)(bool)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: true
  says: USDT is still allowed at the block, so the deposit path is open
  for:
  - notes
- id: params
  call: '0xe17aed2fc55f4a876315376ffa49fe6358113a65'
  fn: l2DepositProxyAddressDerivationParams()(address,bytes32,address)
  args: []
  is:
  - '0x85deE82d32d78eaa59588B6574Df420ef2A74098'
  - '0x0100010965f47574acde5c31b36ada1f247fa8a94744d0fbf7e107c014d2b90a'
  - '0x8E2A969f6685e27439D9F25630E62c8A2203B5Db'
  says: the derivation params are set, so a deposit passes _deposit's guard at the block
  for:
  - notes
- id: owner
  call: '0xe17aed2fc55f4a876315376ffa49fe6358113a65'
  fn: owner()(address)
  args: []
  is: '0x5CC33778d3aFa0979e6C59efEE27b73496c1B65c'
  says: the owner at the block is 0x5CC33778d3aFa0979e6C59efEE27b73496c1B65c
  for:
  - notes
- id: set-approver
  source: '0x8bc3249fec4f61440af91ea2f3506f156039297c'
  file: contracts/proxy-bridging/GRVTBridgeProxy.sol
  line: 233
  has: function setDepositApprover(address _depositApprover) external onlyOwner {
  says: the owner can replace the deposit approver with setDepositApprover
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-e17aed2f, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: 'agree: evidence-2: the tx check re-runs only `to` and the outcome, not the 700,089 limit or the 699,368
    bisect; both are right (I re-ran the bisect at block 26,359,994: 699,367 reverts, 699,368 passes, and read gasLimit
    700,089), but the card should say the margin is a hand bisect and stay a candidate until the study''s replay
    of this tx under EIP-8151 exists.; what-3/evidence-2: the receipt''s gasUsed is 626,251 because the tx got a
    refund of about 73,000 gas for cleared slots; the real execution needed (the card was edited after this answer)'
- who: reader-63, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: author a-e17aed2f + refuter r-e17aed2f agree: 721 gas of limit headroom against the 3,100 cold recovery;
    evidence and action corrected to say headroom and the approval deadline'
- who: "reader-63"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at block 26,438,999: the deposit went to this proxy, a hand bisect gives 699,368 as the least gas limit against the 700,089 sent, and the only precompile call forwards all gas, so EIP-8151s 3,100 cold price runs it out and a resend with more gas fixes it before the deadline."
  claims: "113ea9abdf94656413992e44e2ee3115f9ea8e2473dc0d16a0d0c9d88283352a"
related: []
---

## What happens

A user's deposit needs the deposit approver's signature, recovered in the call with ecrecover. The recovery takes all gas left, so the sender's limit decides. A real deposit left 721 gas over the least its call needs; a cold recovery costs 3,100 more under EIP-8151.

## Evidence

- [deposit](https://etherscan.io/address/0x8bc3249fec4f61440af91ea2f3506f156039297c#code) recovers the approver with ecrecover (line 790) and accepts it only when it equals depositApprover (line 791).
- [This deposit](https://etherscan.io/tx/0x391f9955c2e4898c7769f6db3c3c46d693f60bd0f7046e6e3d4d7fa4e0cd2836) succeeded; a hand bisect of the same call at the block before gives 699,368 as the least gas limit and 699,367 reverting, so 721 is limit headroom, not gas used.
- [The approver](https://etherscan.io/address/0x5c8de5821dd9263f124e8ddbff11c3368ff86a37) has no code at the block, so the change still recovers it and only raises the price.

## Reviewer notes

### Mechanism

deposit (GRVTBridgeProxy.sol 357-369) calls _deposit, which requires the token allowed and the derivation params set, then _verifyDepositApprovalSignature (769-794): it hashes the EIP-712 DepositApproval, refuses a used hash, recovers with ECDSA.tryRecover (790) and requires NoError and addr == depositApprover (791), marking the hash used only after that (793). ECDSA.tryRecover (ECDSA.sol 124-145) calls the ecrecover builtin (139), compiled as a STATICCALL to 0x01 given GAS; the proxy's fallback delegatecalls with gas() (Proxy.sol 31), keeping 1/64. At block 26,438,999 depositApprover is 0x5c8de582 (no code), USDT is allowed and the derivation params are set, so the user deposit path is open. Tx 0x391f9955 (block 26,359,995) is a deposit from 0xEc555D20 (no code): limit 700,089, receipt gas 626,251. Bisected with eth_call at block 26,359,994, same sender, calldata and gas price: the least limit that succeeds is 699,368 (699,367 reverts out of gas), 721 under the limit sent; the 73,838 between receipt gas and the limit is the 63/64 rule's retention at nested calls, not headroom. A cold recovery costs 3,100 more under EIP-8151, so 721 does not cover it: the implementation's frame runs out and the call reverts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the only call to 0x01 is given GAS (runtime 0x2c49-0x2c5f) and the proxy forwards all but 1/64 (Proxy.sol 31).
- Ruled out: code at the approver: 0x5c8de5821dd9263f124e8ddbff11c3368ff86a37 has no code at the block, so the change still recovers it and only the price moves.
- Ruled out: another contract's transaction: 0x391f9955 is sent to this address with selector 0x7d7dd076 = deposit, so its sender sets the limit.
- Ruled out: a closed path at the block: USDT is allowed, the derivation params and the approver are set, so deposits still run.
- Ruled out: the approver's own migration notice: if its account took real code every deposit reverts until the owner replaces it with setDepositApprover (owner 0x5CC33778d3aFa0979e6C59efEE27b73496c1B65c at the block); a separate issue, not folded in.
- Ruled out: the study's replay of 0x391f9955 (today ok, EIP-8151 reverts at 689,671 gas, 10,418 under the limit, the 1/64 the proxy keeps) is in the implementation row's dossier, not this row's or the published record: no replay check is cited.
- Ruled out: other addresses running this code: the implementation 0x8bc3249fec4f61440af91ea2f3506f156039297c is what this proxy delegatecalls.

### Questions

- No replay of 0x391f9955c2e4898c7769f6db3c3c46d693f60bd0f7046e6e3d4d7fa4e0cd2836 is in this row's dossier or the published record: does it fail under EIP-8151 as sent, and pass with 300,000 more gas? That the change breaks it rests on the 721-gas bisect, not a replay.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
