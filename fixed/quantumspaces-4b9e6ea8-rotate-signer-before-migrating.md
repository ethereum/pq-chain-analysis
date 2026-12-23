---
id: quantumspaces-4b9e6ea8-rotate-signer-before-migrating
format: 2
title: QuantumSpaces voucher mints stop if the authorizer account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the authorizer account takes real code, and the admin can set a new key before
  that.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4b9e6ea8387b17573f7af897681286b4652230cd'
  name: QuantumSpaces
  project: quantum-art
  code: verified
  code_url: https://etherscan.io/address/0xa4041e53914cebc08ea58db6211154b7a04a6256#code
  proxy_of: '0xa4041e53914cebc08ea58db6211154b7a04a6256'
  copies: 2
  family: 5215087d240ccef96a12290161d2e1d9
  upgradeable: 'yes'
  admin: '0xc5c721caa3cad959818e891b533a34c37946e9bf'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 12
impact: liveness
action: Replace the authorizer key with setAuthorizer before that account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xa4041e53914cebc08ea58db6211154b7a04a6256'
  file: src/QuantumSpaces.sol
  line: 315
  has: (address signer) = ECDSA.recover(digest, mintAuth.v, mintAuth.r, mintAuth.s);
  says: each voucher's signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xa4041e53914cebc08ea58db6211154b7a04a6256'
  file: src/QuantumSpaces.sol
  line: 317
  has: if (signer == address(0) || signer != qs.authorizer) revert InvalidAuthorizationSignature();
  says: the mint reverts unless the recovered signer is the stored authorizer
  for:
  - evidence-1
  - justification
  - what
- id: mints
  source: '0xa4041e53914cebc08ea58db6211154b7a04a6256'
  file: src/QuantumSpaces.sol
  lines:
  - 331
  - 338
  has: _mint(
  says: a voucher that passes the check mints its tokens and forwards the fee to the stored treasury
  for:
  - evidence-1
  - what
- id: rotate
  source: '0xa4041e53914cebc08ea58db6211154b7a04a6256'
  file: src/QuantumSpaces.sol
  lines:
  - 171
  - 175
  has: setAuthorizer(address authorizer) public onlyRole(DEFAULT_ADMIN_ROLE)
  says: the default admin role can replace the stored authorizer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admincount
  call: '0x4b9e6ea8387b17573f7af897681286b4652230cd'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 1
  says: the default admin role has one member
  for:
  - evidence-2
- id: adminrole
  call: '0x4b9e6ea8387b17573f7af897681286b4652230cd'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0xc5c721caa3cad959818e891b533a34c37946e9bf'
  says: the default admin role's member
  for:
  - action
  - evidence-2
  - what
- id: admincode
  code: '0xc5c721caa3cad959818e891b533a34c37946e9bf'
  is: empty
  says: the admin key is an externally owned account
  for:
  - action
  - evidence-2
  - what
- id: adminnonce
  nonce: '0xc5c721caa3cad959818e891b533a34c37946e9bf'
  is: 504
  says: the admin key has sent transactions
  for:
  - notes
- id: signerkey
  storage: '0x4b9e6ea8387b17573f7af897681286b4652230cd'
  slot: '0x716a53ef85be7d8e3b63fee0b93820a206443b9061a52ce7e38af658b0a3a5c0'
  is: '0x0000000000000000000000008c22f3da0d10e88a33a70dc483a97304cfd154bb'
  says: the stored authorizer the code compares the recovered signer with
  for:
  - what
- id: signercode
  code: '0x8c22f3da0d10e88a33a70dc483a97304cfd154bb'
  is: empty
  says: the stored authorizer is an externally owned account
  for:
  - what
- id: team
  source: '0xa4041e53914cebc08ea58db6211154b7a04a6256'
  file: src/QuantumSpaces.sol
  line: 2
  has: 'Creator: JCBDEV (Quantum Art)'
  says: the verified source names its creator, Quantum Art
  for:
  - project
- id: gascall
  bytecode: '0xa4041e53914cebc08ea58db6211154b7a04a6256'
  has: '0x830381865afa'
  says: the compiled recovery is a staticcall that forwards all remaining gas, not a fixed 3,000
  for:
  - justification
- id: inuse
  tx: '0xbb4d8eb7a818fadbafb53d632bbf08342927bf78f978335b225c880bc082b8c7'
  to: '0x4b9e6ea8387b17573f7af897681286b4652230cd'
  ok: true
  says: a recent call to the collection succeeded
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4b9e6ea8, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: QuantumSpaces voucher mints (verified source; 680-byte EIP-1967 proxy at this address, implementation
    0xa4041e53914cebc08ea58db6211154b7a04a6256): voucher mints recover one stored authorizer key (an EOA at the
    block, the same key the study saw signing 167 vouchers, the last at block 17,722,036) and stop if that account
    takes real code, until the admin sets a new key with setAuthorizer (DEFAULT_ADMIN_ROLE, one live member with
    504 transactions); an EIP-7702 delegation keeps working. The signed path is dormant but open (12 calls in the
    90 days, none a recovery). PQ-17, INFORMATIONAL (the row was LOW): the migration-notice shape. The row''s old
    claim (grantRole/setManager replaces the key) was wrong: only setAuthorizer writes it. The code family''s second
    address is the implementation itself, which holds no ETH and none of the collection''s tokens and runs behind
    this proxy only; nothing else on chain is visible trusting these tokens. Refuter agreed with no objections (13
    attempts, its own re-reads of the authorizer slot, admin role, EIP-1967 slot, pause state and selector absence);
    reader settled from the sheet.'
- who: "reader-80"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Settled: source 315/317 recovers and reverts unless signer equals stored authorizer, 171-175 lets the admin replace it, node checks confirm both keys are EOAs, slot 716a...5c0 derives as the authorizer, no duplicate."
  claims: "6f8f26d92248510ec523f30410208c382eee8827d34e2e4644ecd169736865ed"
related: []
---

## What happens

This NFT collection mints tokens against a signed voucher from one stored authorizer key, an externally owned account. If that account takes real code, recovery returns nothing and voucher mints stop until the admin sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0xa4041e53914cebc08ea58db6211154b7a04a6256#code) recovers each voucher's signature and reverts unless it matches the stored authorizer.
- The [admin role's one member](https://etherscan.io/address/0xc5c721caa3cad959818e891b533a34c37946e9bf) can replace the key with setAuthorizer and is an externally owned account.
- The collection is still used: a [recent call to it](https://etherscan.io/tx/0xbb4d8eb7a818fadbafb53d632bbf08342927bf78f978335b225c880bc082b8c7) succeeded.

## Reviewer notes

### Mechanism

authorizedMint (src/QuantumSpaces.sol lines 294-339) is public and payable: it hashes the voucher fields with EIP-191, recovers the signature through OpenZeppelin's ECDSA (line 315, all gas forwarded) and reverts unless the recovered signer equals the stored authorizer (line 317). It then mints the voucher's tokens and forwards the fee to the stored treasury (lines 331-338). The authorizer lives in the QuantumSpaces diamond-storage layout, written by initialize and by setAuthorizer (lines 171-176), which only DEFAULT_ADMIN_ROLE can call; that role has one member, 0xC5C721caA3cAd959818e891b533a34c37946e9Bf, an externally owned account with 504 sent transactions. The stored authorizer is 0x8c22f3da0d10e88a33a70dc483a97304cfd154bb, also an externally owned account, and the address the study's recovery table saw signing vouchers (167 mints, the last at block 17,722,036). If that account takes real code the precompile returns nothing, ECDSA.recover reverts, and voucher mints stop until the admin sets another key; an EIP-7702 delegation still recovers. The proxy is UUPS, so its owner could also change the check by an upgrade (_authorizeUpgrade is owner-only).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: erc1271: the verified source of the implementation has no isValidSignature, SignatureChecker or ERC-1271 selector anywhere, so a signer with code is not asked another way; the authorizer is an externally owned account today.
- Ruled out: fixed gas: the recovery is Solidity's builtin ecrecover, which forwards all remaining gas (the compiled GAS STATICCALL shape is in the runtime code, and the study's scan lists no fixed gas constant), so nothing fails while nobody migrates.
- Ruled out: rechecked-later: the signature is checked in the same call that uses it to mint, and a voucher has no life after that mint, so this is a rotation notice, not a signature-rechecked finding.
- Ruled out: path-closed: the authorizer slot is set, its account has no code, and the admin role's member is a live key, so the voucher path is open; the study's tables show its last accepted voucher at block 17,722,036 and, in the last 90 days, 12 calls with no recoveries (the traced ones are approvals from users' wallets).
- Ruled out: wrong-code: the card reads state through the proxy, and the verified source is the implementation the proxy slot points to, whose hash matches the scan's family.
- Ruled out: direct-path: the only other minting function is mint(), restricted to the minter role, so neither a user nor the authorizer key can mint without the voucher path.
- Ruled out: the study's family table lists one more address running this code; its state can differ, and this card covers only this proxy.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
