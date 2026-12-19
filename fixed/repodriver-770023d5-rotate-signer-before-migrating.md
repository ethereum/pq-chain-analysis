---
id: repodriver-770023d5-rotate-signer-before-migrating
format: 2
title: RepoDriver's Lit oracle key must rotate before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the stored oracle account moves to real code; the admin can then install a new oracle
  address.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x770023d55d09a9c110694827f1a6b32d5c2b373e'
  name: RepoDriver
  code: verified
  code_url: https://etherscan.io/address/0x56f2a96d9f4aa82d76c48ec4c2483f260a965f06#code
  proxy_of: '0x56f2a96d9f4aa82d76c48ec4c2483f260a965f06'
  copies: 2
  family: 2575876190a5ea86563ac39fe0948d53
  upgradeable: 'yes'
  admin: '0x8da8f82d2bbdd896822de723f55d6edf416130ba'
value:
  usd: 1855
  whose: operator
  basis: held
activity:
  txs_90d: 71
impact: liveness
action: Install a new oracle address with updateLitOracle before the current oracle account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x56f2a96d9f4aa82d76c48ec4c2483f260a965f06'
  file: src/RepoDriver.sol
  lines:
  - 219
  - 220
  has: require(signer == _litOracleStorage().litOracle, "Invalid Lit oracle signature");
  says: the recovered signer must equal the stored Lit oracle
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: setter
  source: '0x56f2a96d9f4aa82d76c48ec4c2483f260a965f06'
  file: src/RepoDriver.sol
  lines:
  - 171
  - 175
  has: function updateLitOracle(address litOracle_) public onlyAdminOrConstructor {
  says: updateLitOracle replaces the stored oracle address
  for:
  - action
  - evidence-2
  - justification
  - whose
- id: admin-mod
  source: '0x56f2a96d9f4aa82d76c48ec4c2483f260a965f06'
  file: src/Managed.sol
  lines:
  - 61
  - 64
  has: require(admin() == msg.sender, "Caller not the admin");
  says: only the admin may call it on the deployed proxy
  for:
  - action
  - evidence-2
  - justification
- id: oracle
  call: '0x770023d55d09a9c110694827f1a6b32d5c2b373e'
  fn: litOracle()(address)
  is: '0xEbaeEfa413B80eCC62723aDF59dE17e06f2DF8CE'
  says: the stored oracle key at the block
  for:
  - what
  - whose
- id: oracle-code
  code: '0xebaeefa413b80ecc62723adf59de17e06f2df8ce'
  is: empty
  says: the oracle account has no code today, so it recovers
  for:
  - what
- id: admin
  call: '0x770023d55d09a9c110694827f1a6b32d5c2b373e'
  fn: admin()(address)
  is: '0x8dA8f82d2BbDd896822de723F55D6EdF416130ba'
  says: the proxy's admin at the block
  for:
  - action
  - justification
- id: admin-code
  code: '0x8da8f82d2bbdd896822de723f55d6edf416130ba'
  is: contract
  says: the admin is a deployed contract, not the zero address
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-770023d5, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-31, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RepoDriver (verified, Drips): an account''s owner changes only through updateOwnerByLit, which
    requires the recovered signer to be the stored Lit oracle key (no code, nonce 0); the admin (a contract) can
    replace it with updateLitOracle; not paused; no ERC-1271 and no direct path for the same act. Re-rated LOW ->
    INFORMATIONAL PQ-17 (migration notice). whose is operator. Refuter agreed; no correction by the reader.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: updateOwnerByLit requires ECDSA signer == stored litOracle (RepoDriver.sol:219-220); admin contract can replace it via updateLitOracle (171-175); oracle EOA has no code at block"
  claims: "4e7b2707cc811ebc44f0398ed1675e9a059a175cec8905bd36d5df35c71fb2c4"
related: []
---

## What happens

RepoDriver sets a repository account's owner only from a payload signed by its stored Lit oracle key, checked with ECDSA. If that oracle account moves to real code, ownership updates stop; an EIP-7702 delegation keeps working.

## Evidence

- [updateOwnerByLit](https://etherscan.io/address/0x56f2a96d9f4aa82d76c48ec4c2483f260a965f06#code) recovers the signer and requires it to equal the stored Lit oracle.
- [updateLitOracle](https://etherscan.io/address/0x56f2a96d9f4aa82d76c48ec4c2483f260a965f06#code) lets the admin replace the oracle address.

## Reviewer notes

### Mechanism

updateOwnerByLit (RepoDriver.sol 196-225) builds an EIP-712 DripsOwnership hash, recovers the signer with ECDSA.recover (line 219) and requires it to equal the stored litOracle (line 220); then it writes the account's new owner. onlyOwner functions (collect, give, setStreams, setSplits) check msg.sender against that owner. updateLitOracle (lines 171-175) is onlyAdminOrConstructor (Managed.sol 61-64): the admin, a contract at the block, can set a new oracle. At block 26,438,999 the oracle is 0xEbaeEfa413B80eCC62723aDF59dE17e06f2DF8CE with no code and the proxy is not paused.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for an oracle with code: updateOwnerByLit has none (lines 219-220).
- Ruled out: another way to set a repository account's owner: _accountOwner(...).owner is written only in updateOwnerByLit.
- Ruled out: pause: isPaused() is false at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
