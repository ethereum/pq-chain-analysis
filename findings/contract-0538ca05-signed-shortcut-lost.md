---
id: contract-0538ca05-signed-shortcut-lost
format: 2
title: 'Unminted EDEN token copy: holders on real code would lose signed transfers'
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve and transfer stay open to
  it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0538ca05afab19d262684f1d81294eb52f9e4b7f'
  name: "EdenToken"
  code: verified
  code_url: https://etherscan.io/address/0x0538ca05afab19d262684f1d81294eb52f9e4b7f#code
  copies: 2
  family: b07132cfeabb8d48af98f03478bc8d0c
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve and transfer directly from a holder account that takes real code; its signed permits stop counting.
evidence_level: bytecode
checks:
- id: size
  code: '0x0538ca05afab19d262684f1d81294eb52f9e4b7f'
  is: contract
  bytes: 10469
  says: the address runs 10,469 bytes of code, the size of the verified EDEN token
  for:
  - evidence-1
  - what
- id: same-code
  bytecode: '0x0538ca05afab19d262684f1d81294eb52f9e4b7f'
  has: 8282528051602091820120600080855291840180845281905260ff88169284019290925260608301869052608083018590529092509060019060a0016020604051602081039080840390855afa158015611e0d573d6000803e3d6000fd5b50506040517f
  says: this address has the ecrecover call site (staticcall to address 1 with all gas) of the verified EDEN token
  for:
  - evidence-1
  - what
- id: same-code-eden
  bytecode: '0x1559fa1b8f28238fd5d76d9f434ad86fd20d1559'
  has: 8282528051602091820120600080855291840180845281905260ff88169284019290925260608301869052608083018590529092509060019060a0016020604051602081039080840390855afa158015611e0d573d6000803e3d6000fd5b50506040517f
  says: the verified EDEN token has the same byte sequence at its ecrecover call
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x1559fa1b8f28238fd5d76d9f434ad86fd20d1559'
  file: contracts/EdenToken.sol
  lines:
  - 349
  - 351
  has: recoveredAddress == signer
  says: the signature is recovered with ecrecover and must equal the holder, with no ERC-1271 path
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit
  source: '0x1559fa1b8f28238fd5d76d9f434ad86fd20d1559'
  file: contracts/EdenToken.sol
  lines:
  - 203
  - 206
  has: _validateSignedData(owner, encodeData, v, r, s);
  says: permit approves only after the holder's signature is checked
  for:
  - what
- id: twa
  source: '0x1559fa1b8f28238fd5d76d9f434ad86fd20d1559'
  file: contracts/EdenToken.sol
  lines:
  - 269
  - 275
  has: _validateSignedData(from, encodeData, v, r, s);
  says: transferWithAuthorization moves tokens only after the holder's signature is checked
  for:
  - what
- id: approve
  source: '0x1559fa1b8f28238fd5d76d9f434ad86fd20d1559'
  file: contracts/EdenToken.sol
  lines:
  - 141
  - 143
  has: _approve(msg.sender, spender, amount);
  says: approve acts for the caller without a signature
  for:
  - action
  - evidence-2
  - justification
- id: transfer
  source: '0x1559fa1b8f28238fd5d76d9f434ad86fd20d1559'
  file: contracts/EdenToken.sol
  lines:
  - 215
  - 217
  has: _transferTokens(msg.sender, dst, amount);
  says: transfer moves the caller's tokens without a signature
  for:
  - action
  - evidence-2
  - justification
- id: transfer-impl
  source: '0x1559fa1b8f28238fd5d76d9f434ad86fd20d1559'
  file: contracts/EdenToken.sol
  lines:
  - 376
  - 377
  has: balanceOf[from] = balanceOf[from] - value;
  says: the signed transfers move the holders' own balances
  for:
  - whose
- id: mint
  source: '0x1559fa1b8f28238fd5d76d9f434ad86fd20d1559'
  file: contracts/EdenToken.sol
  line: 95
  has: require(hasRole(MINTER_ROLE, msg.sender)
  says: an account with the minter role can mint
  for:
  - what
- id: grant
  source: '0x1559fa1b8f28238fd5d76d9f434ad86fd20d1559'
  file: contracts/lib/AccessControl.sol
  line: 155
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: a role's admin can grant it
  for:
  - what
- id: supply
  call: '0x0538ca05afab19d262684f1d81294eb52f9e4b7f'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens exist at the block
  for:
  - evidence-3
  - what
- id: minter-admin
  call: '0x0538ca05afab19d262684f1d81294eb52f9e4b7f'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the default admin role administers MINTER_ROLE
  for:
  - evidence-3
  - what
- id: admin
  call: '0x0538ca05afab19d262684f1d81294eb52f9e4b7f'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xfdf8be775bb5e2ba1983dc7b26a655321502e104'
  is: 'true'
  says: this account holds the default admin role
  for:
  - evidence-3
  - what
- id: admin-live
  nonce: '0xfdf8be775bb5e2ba1983dc7b26a655321502e104'
  is: 69
  says: the admin account has sent 69 transactions
  for:
  - what
- id: admin-eoa
  code: '0xfdf8be775bb5e2ba1983dc7b26a655321502e104'
  is: empty
  says: the admin is an account without code
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0538ca05, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-64, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified copy of the EDEN token (same bytes as the verified EDEN token 0x1559fa1b…1559 apart
    from metadata): permit and transfer-by-authorization accept only the holder''s ECDSA signature, no ERC-1271;
    direct approve and transfer stay open. Supply is 0, but the live admin 0xfdf8…e104 can grant MINTER_ROLE, so
    dormant, not closed. PQ-19, INFORMATIONAL (re-rated from LOW), candidate (bytecode). Refuter agrees.'
- who: "reader-64"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Code matches verified EDEN token except trailing metadata (node, block 26438999); _validateSignedData (EdenToken.sol 341-352) ecrecover-only; approve/transfer direct; supply 0, live EOA admin can mint"
  claims: "d506889c3fe6d439e51f4fc9eba8202077d5905a918ebbbb2ded8c08a3bc109a"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the copy's ecrecover call site matches the verified EDEN token byte for byte, approve and transfer are signature-free there, and the zero supply is checked"
  claims: "133481f7f31d8eb01cb47ae91566071506951e7da9af61926169af677b61592a"
related: []
---

## What happens

This copy of the EDEN token has no tokens at the block; its admin account can grant the minter role and open it. Permit and transfers by authorization accept only the holder's ECDSA signature. A holder whose account takes real code loses them; an EIP-7702 delegation keeps working.

## Evidence

- [This address's code](https://etherscan.io/address/0x0538ca05afab19d262684f1d81294eb52f9e4b7f#code) has the same size and signature check as the verified [EDEN token](https://etherscan.io/address/0x1559fa1b8f28238fd5d76d9f434ad86fd20d1559#code).
- [The signature check](https://etherscan.io/address/0x1559fa1b8f28238fd5d76d9f434ad86fd20d1559#code) requires the ecrecover result to equal the holder; approve and transfer act for the caller.
- [totalSupply](https://etherscan.io/address/0x0538ca05afab19d262684f1d81294eb52f9e4b7f#readContract) is zero, and an account without code holds the admin role that grants minting.

## Reviewer notes

### Mechanism

The runtime at this address is 10,469 bytes, as at the verified EDEN token 0x1559fa1b8f28238fd5d76d9f434ad86fd20d1559; the two differ only in the trailing compiler metadata (compared byte by byte at the block; a check pins the ecrecover call site in both). permit (EdenToken.sol 192-207), transferWithAuthorization (254-276) and receiveWithAuthorization (292-315) call _validateSignedData (341-352), which recovers with ecrecover, forwarding all gas, and requires the result to equal the named holder. approve (141-144) and transfer (215-218) act for msg.sender. At block 26,438,999 totalSupply is 0 and the account 0xfdf8be775bb5e2ba1983dc7b26a655321502e104 (no code, 69 transactions) holds DEFAULT_ADMIN_ROLE, which is the admin of MINTER_ROLE; grantRole (AccessControl.sol 155) lets it name a minter, and mint (EdenToken.sol 94-103) creates tokens up to the 250 million cap. The signed paths are dormant while no tokens exist, not closed.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: _validateSignedData has none (lines 341-352).
- Ruled out: a fixed gas amount: the ecrecover staticcall forwards GAS (opcodes 5a fa at the call site).
- Ruled out: implementation code only proxies use: the code has no delegatecall, its constructor set the admin and metadata manager at this address, and the admin is a live account.
- Ruled out: the path closed for good: no tokens exist, but the admin can grant MINTER_ROLE and minting reopens permit and the authorizations.
- Ruled out: the other address with this code, 0x1559fa1b8f28238fd5d76d9f434ad86fd20d1559, is the live EDEN token, a separate deployment: this admin account does not hold its admin role; it has its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
