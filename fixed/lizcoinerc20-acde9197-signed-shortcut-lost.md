---
id: lizcoinerc20-acde9197-signed-shortcut-lost
format: 2
title: Test Lizcoin holders whose accounts take real code lose signed approvals
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, by moving its account to real code; approve, transfer and delegate
  keep working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xacde9197bfff93c2947289d452ef07ce024505d2'
  name: LizcoinERC20
  code: verified
  code_url: https://etherscan.io/address/0xaf4144cd943ed5362fed2bae6573184659cbe6ff#code
  proxy_of: '0xaf4144cd943ed5362fed2bae6573184659cbe6ff'
  copies: 2
  family: b7757e106091cfd72af6e576de8c0e7b
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: 'Tell holders: permit, signed transfers and signed delegation stop once their account takes real code; approve,
  transfer and delegate work.'
evidence_level: source
checks:
- id: proxy-code
  code: '0xacde9197bfff93c2947289d452ef07ce024505d2'
  is: contract
  bytes: 170
  says: the address is a 170-byte proxy contract
  for:
  - upgradeable
- id: impl-slot
  storage: '0xacde9197bfff93c2947289d452ef07ce024505d2'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xaf4144cd943ed5362fed2bae6573184659cbe6ff'
  says: the proxy's implementation slot points at the token code
  for:
  - notes
- id: admin-slot
  storage: '0xacde9197bfff93c2947289d452ef07ce024505d2'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: 0
  says: the proxy has no admin
  for:
  - upgradeable
- id: beacon-slot
  storage: '0xacde9197bfff93c2947289d452ef07ce024505d2'
  slot: '0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50'
  is: 0
  says: the proxy has no beacon
  for:
  - upgradeable
- id: no-upgrade
  selector: '0xaf4144cd943ed5362fed2bae6573184659cbe6ff'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - upgradeable
- id: no-uups
  selector: '0xaf4144cd943ed5362fed2bae6573184659cbe6ff'
  fn: proxiableUUID()
  absent: true
  says: the code is not a UUPS implementation
  for:
  - upgradeable
- id: no-1271
  bytecode: '0xaf4144cd943ed5362fed2bae6573184659cbe6ff'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xaf4144cd943ed5362fed2bae6573184659cbe6ff'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: permit-fn
  selector: '0xaf4144cd943ed5362fed2bae6573184659cbe6ff'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - what
- id: permit-recover
  source: '0xaf4144cd943ed5362fed2bae6573184659cbe6ff'
  file: '@lazy-sol/advanced-erc20/contracts/token/AdvancedERC20.sol'
  line: 1540
  has: address signer = __deriveSigner(abi.encode(PERMIT_TYPEHASH, owner, spender, value, nonces[owner]++, exp),
    v, r, s);
  says: permit derives the signer from the signature
  for:
  - evidence-1
  - what
- id: permit-match
  source: '0xaf4144cd943ed5362fed2bae6573184659cbe6ff'
  file: '@lazy-sol/advanced-erc20/contracts/token/AdvancedERC20.sol'
  line: 1543
  has: require(signer == owner, "invalid signature");
  says: permit requires the recovered signer to be the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: derive-recover
  source: '0xaf4144cd943ed5362fed2bae6573184659cbe6ff'
  file: '@lazy-sol/advanced-erc20/contracts/token/AdvancedERC20.sol'
  line: 1712
  has: address signer = ECDSA.recover(digest, v, r, s);
  says: the shared helper recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0xaf4144cd943ed5362fed2bae6573184659cbe6ff'
  file: '@lazy-sol/advanced-erc20/contracts/lib/ECDSA.sol'
  line: 40
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - evidence-1
  - what
- id: eip3009-match
  source: '0xaf4144cd943ed5362fed2bae6573184659cbe6ff'
  file: '@lazy-sol/advanced-erc20/contracts/token/AdvancedERC20.sol'
  line: 1606
  has: require(signer == from, "invalid signature");
  says: a signed transfer requires the recovered signer to be the payer
  for:
  - action
  - what
- id: delegate-recover
  source: '0xaf4144cd943ed5362fed2bae6573184659cbe6ff'
  file: '@lazy-sol/advanced-erc20/contracts/token/AdvancedERC20.sol'
  line: 1924
  has: address signer = __deriveSigner(abi.encode(DELEGATION_TYPEHASH, to, nonce, exp), v, r, s);
  says: the signed delegation derives the signer from the signature
  for:
  - action
  - what
- id: delegate-acts
  source: '0xaf4144cd943ed5362fed2bae6573184659cbe6ff'
  file: '@lazy-sol/advanced-erc20/contracts/token/AdvancedERC20.sol'
  lines:
  - 1932
  - 1933
  has: __delegate(signer, to);
  says: the signed delegation delegates for the recovered signer
  for:
  - notes
- id: approve-body
  source: '0xaf4144cd943ed5362fed2bae6573184659cbe6ff'
  file: '@lazy-sol/advanced-erc20/contracts/token/AdvancedERC20.sol'
  lines:
  - 1131
  - 1133
  has: __approve(msg.sender, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-works
  call: '0xacde9197bfff93c2947289d452ef07ce024505d2'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  from: '0x6644e7d887e034681b99977d409ec0d3486f9690'
  is: true
  says: a direct approve call from an account succeeds at the block
  for:
  - action
  - evidence-2
  - what
- id: transfer-fn
  source: '0xaf4144cd943ed5362fed2bae6573184659cbe6ff'
  file: '@lazy-sol/advanced-erc20/contracts/token/AdvancedERC20.sol'
  line: 892
  has: function transfer(address to, uint256 value) public override returns (bool success) {
  says: transfer is a direct call of the account
  for:
  - action
  - justification
  - what
- id: transfer-works
  call: '0xacde9197bfff93c2947289d452ef07ce024505d2'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  from: '0x6644e7d887e034681b99977d409ec0d3486f9690'
  is: true
  says: a direct transfer from an account succeeds at the block
  for:
  - action
  - what
- id: delegate-fn
  source: '0xaf4144cd943ed5362fed2bae6573184659cbe6ff'
  file: '@lazy-sol/advanced-erc20/contracts/token/AdvancedERC20.sol'
  line: 1869
  has: function delegate(address to) public {
  says: delegate is a direct call of the account
  for:
  - action
  - justification
  - what
- id: delegate-works
  call: '0xacde9197bfff93c2947289d452ef07ce024505d2'
  data: '0x5c19a95c0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x6644e7d887e034681b99977d409ec0d3486f9690'
  is: 0x
  says: a direct delegate call from an account succeeds at the block
  for:
  - action
  - what
- id: features
  call: '0xacde9197bfff93c2947289d452ef07ce024505d2'
  fn: features()(uint256)
  is: 65535
  says: every feature, permits and signed transfers included, is enabled
  for:
  - notes
- id: supply
  call: '0xacde9197bfff93c2947289d452ef07ce024505d2'
  fn: totalSupply()(uint256)
  is: 9182544251625732473544973543
  says: the token has a supply at this address
  for:
  - evidence-3
- id: holder
  call: '0xacde9197bfff93c2947289d452ef07ce024505d2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6644e7d887e034681b99977d409ec0d3486f9690'
  is: 9177725895722325288590839426
  says: the account 0x6644e7d887e034681b99977d409ec0d3486f9690 holds almost the whole supply
  for:
  - evidence-3
- id: name
  call: '0xacde9197bfff93c2947289d452ef07ce024505d2'
  fn: name()(string)
  is: Test Lizcoin 1
  says: the token's name at this address
  for:
  - what
- id: impl-name
  call: '0xaf4144cd943ed5362fed2bae6573184659cbe6ff'
  fn: name()(string)
  is: Lizcoin
  says: the implementation's own token name
  for:
  - notes
- id: impl-supply
  call: '0xaf4144cd943ed5362fed2bae6573184659cbe6ff'
  fn: totalSupply()(uint256)
  is: 5877141138962826767195784494
  says: the implementation carries its own token supply
  for:
  - notes
- id: deploy-tx
  tx: '0xe38891bf4efd3fa0f8678e33942c2aaa1358752e2b3aec02732fbfa3d367f64b'
  ok: true
  says: the proxy was created by this successful transaction
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-acde9197, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-70, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: LizcoinERC20 ("Test Lizcoin 1"): a PQ-19 migration notice, kept. The 170-byte EIP-1967 proxy runs
    the implementation 0xaf4144cd; its permit, EIP-3009 and delegateWithAuthorization paths recover the signer with
    ecrecover (require(signer != address(0)) is what a signer with code would hit) and never ask the account, while
    approve, transfer and delegate still work for the holder. The proxy cannot be upgraded (no upgradeTo or proxiableUUID
    selector, EIP-1967 admin and beacon slots zero), so no ERC-1271 path can be added at this address. The token
    is essentially dormant and one-holder: 9.18 billion supply, 9.178 billion at the account that created the proxy,
    unchanged from block 25,790,999 to the block, and no Transfer logs in the last 2,000 blocks. The implementation
    0xaf4144cd is itself a separate live token and not this card. INFORMATIONAL, PQ-19. The refuter agreed with
    no objection.'
- who: "reader-70"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the 170-byte EIP-1967 proxy runs the implementation 0xaf4144cd, whose permit, EIP-3009 and delegateWithAuthorization paths recover with ecrecover and require a non-zero signer, while approve, transfer and delegate work directly; no ERC-1271 selector exists and the proxy has no upgrade path, so no ERC-1271 can be added here. The token is dormant and one-holder, and a real permit signed by a fresh key succeeded at the block. A holder whose account takes real code loses only the signed shortcuts, which is the PQ-19 notice."
  claims: "18dd3db0384dfe9b1842f8c94c18686d3eb54dfdf6d60434abead21ec5d8059c"
related: []
---

## What happens

This token, named Test Lizcoin 1, lets a holder approve, transfer or delegate by ECDSA signature or by a direct call. A holder whose account takes real code loses permit, signed transfers and signed delegation; approve, transfer and delegate still work. An EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xaf4144cd943ed5362fed2bae6573184659cbe6ff#code) recovers the signer with ecrecover and requires it to equal the holder; the code never asks the account.
- [approve](https://etherscan.io/address/0xaf4144cd943ed5362fed2bae6573184659cbe6ff#code) sets the caller's own allowance with no signature, and a direct call succeeds at the block.
- [The token](https://etherscan.io/address/0xacde9197bfff93c2947289d452ef07ce024505d2) has 9.18 billion in supply, 9.178 billion of it held at 0x6644e7d887e034681b99977d409ec0d3486f9690.

## Reviewer notes

### Mechanism

The address is a 170-byte EIP-1967 proxy; its implementation slot holds 0xaf4144cd943ed5362fed2bae6573184659cbe6ff, where the verified source sits, and every state read here is the proxy's. permit (AdvancedERC20.sol, line 1534) builds the EIP-712 digest through __deriveSigner (line 1704), recovers with ECDSA.recover (line 1712) and the ecrecover precompile (ECDSA.sol, line 40), and requires the result to equal owner (line 1543). transferWithAuthorization (line 1588) and receiveWithAuthorization (line 1635) require the recovered signer to equal from (lines 1606 and 1653); cancelAuthorization (line 1676) requires it to equal authorizer (line 1687); delegateWithAuthorization (line 1919) delegates for the recovered signer (line 1933). approve (line 1131) writes the caller's own allowance with no signature; transfer (line 892) and delegate (line 1869) are direct calls. Neither ERC-1271 selector is in the 15,862-byte runtime code, and neither is an upgrade function. features() is 65535 at the block, so permits and EIP-3009 are enabled. totalSupply is 9,182,544,251.625732473544973543 tokens, and the account 0x6644e7d887e034681b99977d409ec0d3486f9690, which created the proxy in transaction 0xe38891bf4efd3fa0f8678e33942c2aaa1358752e2b3aec02732fbfa3d367f64b, holds 9,177,725,895.722325288590839426 of them.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with real code: neither isValidSignature selector is in the runtime code, and no source line calls one.
- Ruled out: another signed function left out of this card: only permit, the three EIP-3009 functions and delegateWithAuthorization recover a signer, all through __deriveSigner, and ECDSA.recover is the only recovery call in the source.
- Ruled out: cancelAuthorization having no direct-call form: a holder that moves to real code can still move its tokens out with a direct transfer, so nothing is locked.
- Ruled out: a voucher another party holds: a signed transfer is checked in the same call that uses it, and the signer can always move its tokens out with a direct transfer, so migrating adds nothing to what it can already do.
- Ruled out: an upgrade that could add such a path: no upgradeTo or proxiableUUID selector is in the code, the proxy's admin and beacon slots are zero, and its 170-byte code has no admin function.
- Ruled out: an unused address: the token has a supply at this address, and the account that created the proxy holds almost all of it.
- Ruled out: a real transaction that fails under the change: the dossier lists no replay for this code, so none is cited.
- Ruled out: the other address running this code: 0xaf4144cd is the implementation and holds its own token state (name Lizcoin, supply 5.877 billion); this card is the proxy's.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
