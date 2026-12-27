---
id: universe-ee70131a-rotate-signer-before-migrating
format: 2
title: NFT mints stop if the minter key's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a minter key moves to real code; the role admin can grant the role to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xee70131a58354a7449a46d65c025a8767109b94d'
  name: Universe
  code: verified
  code_url: https://etherscan.io/address/0xee70131a58354a7449a46d65c025a8767109b94d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant MINTER_ROLE to a new key and revoke the old one before moving the minter's account to real code.
evidence_level: source
checks:
- id: name
  call: '0xee70131a58354a7449a46d65c025a8767109b94d'
  fn: name()(string)
  is: Ethereum Baseball League
  says: the collection's name
  for:
  - what
- id: ecdsa
  source: '0xee70131a58354a7449a46d65c025a8767109b94d'
  file: contracts/Universe.sol
  line: 61
  has: address recovered = ECDSA.recover(messageHash, v, r, s );
  says: mint recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0xee70131a58354a7449a46d65c025a8767109b94d'
  file: contracts/Universe.sol
  line: 63
  has: require(hasRole(MINTER_ROLE, recovered), "Must be signed by minter");
  says: mint requires the recovered signer to hold MINTER_ROLE
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa2
  source: '0xee70131a58354a7449a46d65c025a8767109b94d'
  file: contracts/Universe.sol
  lines:
  - 78
  - 80
  has: require(hasRole(MINTER_ROLE, recovered), "Must be signed by minter");
  says: mintForeclosure does the same
  for:
  - evidence-1
  - what
- id: ecdsa3
  source: '0xee70131a58354a7449a46d65c025a8767109b94d'
  file: contracts/Universe.sol
  lines:
  - 99
  - 101
  has: require(hasRole(MINTER_ROLE, recovered), "Must be signed by minter");
  says: mintWithDiamonds does the same
  for:
  - evidence-1
  - what
- id: grant
  source: '0xee70131a58354a7449a46d65c025a8767109b94d'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 122
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role))
  says: the role's admin can grant a role to a new account
  for:
  - action
  - evidence-2
  - justification
- id: roleadmin
  call: '0xee70131a58354a7449a46d65c025a8767109b94d'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: MINTER_ROLE is administered by DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
- id: minter
  call: '0xee70131a58354a7449a46d65c025a8767109b94d'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x5d53ae0722e490ea696a69117c58d450c4b21529'
  is: true
  says: 0x5d53...1529 holds MINTER_ROLE
  for:
  - action
  - evidence-2
  - what
- id: minternocode
  code: '0x5d53ae0722e490ea696a69117c58d450c4b21529'
  is: empty
  says: the minter account has no code at the block
  for:
  - evidence-2
  - what
- id: withdraw
  source: '0xee70131a58354a7449a46d65c025a8767109b94d'
  file: contracts/Universe.sol
  lines:
  - 137
  - 139
  has: '(bool success, ) = payable(msg.sender).call{value: address(this).balance}("");'
  says: the mint payments go to the DEFAULT_ADMIN_ROLE holder that withdraws
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xee70131a58354a7449a46d65c025a8767109b94d'
  is: 0
  says: the contract holds no ETH
  for:
  - whose
- id: used
  call: '0xee70131a58354a7449a46d65c025a8767109b94d'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  is: '0xd7632c34b0b869493dcf7a009b5ff561bcaff586'
  says: 'token 1 exists: the contract has minted'
  for:
  - notes
- id: admin
  call: '0xee70131a58354a7449a46d65c025a8767109b94d'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x82afddcefb300feef5280be7daee17745a4a3edd'
  is: true
  says: 0x82af…3edd holds DEFAULT_ADMIN_ROLE
  for:
  - action
  - justification
- id: admin-code
  code: '0x82afddcefb300feef5280be7daee17745a4a3edd'
  is: empty
  says: that admin has no code at the block
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-ee70131a, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row (also its author)
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Universe, a baseball league NFT: mints need an ECDSA signature by a minter; the live admin can give
    the role to a new key. The reader named the admin from the logs. PQ-17, INFORMATIONAL. The refuter agrees.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all three mints recover a MINTER_ROLE holder; the default admin can grant the role to a new key by a direct call: PQ-17, INFORMATIONAL."
  claims: "433188154be186442b048bc19a357fbfdf6e3b2f53e185c9e8ce30c7f95cd5da"
related: []
---

## What happens

This Ethereum Baseball League NFT contract mints only on a signature it recovers with ECDSA from a holder of its minter role. If the minter key's account takes real code, every mint fails; an EIP-7702 delegation keeps working.

## Evidence

- [mint](https://etherscan.io/address/0xee70131a58354a7449a46d65c025a8767109b94d#code) recovers the signer with ECDSA and requires it to hold MINTER_ROLE; the two other mint functions do the same.
- The [minter role](https://etherscan.io/address/0x5d53ae0722e490ea696a69117c58d450c4b21529) is held by an account with no code; the role's admin is DEFAULT_ADMIN_ROLE, which can grant it anew.

## Reviewer notes

### Mechanism

mint, mintForeclosure and mintWithDiamonds (Universe.sol lines 54-113) hash the order, recover the signer with OpenZeppelin ECDSA.recover (ecrecover underneath) and require hasRole(MINTER_ROLE, recovered). There is no ERC-1271 path and no mint without a minter signature. MINTER_ROLE's admin role is DEFAULT_ADMIN_ROLE (getRoleAdmin returns 0x00), so a DEFAULT_ADMIN_ROLE holder can grantRole a new minter and revokeRole the old one; the minter can also renounceRole. At the block 0x5d53...1529 holds MINTER_ROLE and has no code (nonce 15). Tokens 1, 2 and 10 exist, so the contract was used. The contract holds no ETH; withdraw sends the mint payments to the DEFAULT_ADMIN_ROLE caller. The only role logs are the constructor's: DEFAULT_ADMIN_ROLE to 0x82afddcefb300feef5280be7daee17745a4a3edd, an account without code that has sent no transaction, and MINTER_ROLE to 0x5d53...1529 (XATU, blocks 14,000,000 to 26,440,000).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch: the three mint functions call only ECDSA.recover (lines 61, 78, 99).
- Ruled out: a rated issue: no fixed gas is given to the precompile (ECDSA.recover uses the ecrecover builtin), and a mint voucher is not something another party already paid for: the buyer pays in the same mint call, and vouchers expire.
- Ruled out: Diamonds (0xed28b5225f912b327c95f8e3b12a82999d098cfa), deployed by this contract, has its own signed mint and withdraw with the same minter key; it is a separate address and not covered by this card.
- Ruled out: the minter is not a contract: no code at 0x5d53...1529 at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
