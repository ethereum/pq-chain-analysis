---
id: banny-6f531287-signed-shortcut-lost
format: 2
title: Banny permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval is lost; a holder can still approve by a direct call, so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6f5312873df062413e75d8e59d0f213bd5e4a76c'
  name: Banny
  code: verified
  code_url: https://etherscan.io/address/0x6f5312873df062413e75d8e59d0f213bd5e4a76c#code
  copies: 1
  upgradeable: 'no'
  admin: '0xaf28bcb48c40dbc86f52d459a6562f658fc94b1e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct approve call after moving an account to real code; permit signatures stop
  counting.
evidence_level: source
checks:
- id: permit-recover
  source: '0x6f5312873df062413e75d8e59d0f213bd5e4a76c'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  lines:
  - 55
  - 56
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to be the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x6f5312873df062413e75d8e59d0f213bd5e4a76c'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 107
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - what
- id: approve
  source: '0x6f5312873df062413e75d8e59d0f213bd5e4a76c'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 130
  - 131
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x6f5312873df062413e75d8e59d0f213bd5e4a76c'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: supply
  call: '0x6f5312873df062413e75d8e59d0f213bd5e4a76c'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no Banny tokens exist at the block
  for:
  - what
- id: mint
  source: '0x6f5312873df062413e75d8e59d0f213bd5e4a76c'
  file: contracts/Banny.sol
  lines:
  - 16
  - 17
  has: function mint(address _account, uint256 _amount) external onlyOwner {
  says: the owner can mint tokens
  for:
  - what
- id: owner
  call: '0x6f5312873df062413e75d8e59d0f213bd5e4a76c'
  fn: owner()(address)
  args: []
  is: '0xaf28bcb48c40dbc86f52d459a6562f658fc94b1e'
  says: the owner is this Safe
  for:
  - what
- id: safe-threshold
  call: '0xaf28bcb48c40dbc86f52d459a6562f658fc94b1e'
  fn: getThreshold()(uint256)
  args: []
  is: '6'
  says: the owner Safe needs 6 signatures
  for:
  - what
- id: safe-nonce
  call: '0xaf28bcb48c40dbc86f52d459a6562f658fc94b1e'
  fn: nonce()(uint256)
  args: []
  is: '346'
  says: the owner Safe has executed 346 transactions, so it is live
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-6f531287, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-136, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 notice: Banny permit ECDSA-only, approve open; supply 0, live 6-of-9 Safe owner can mint.
    LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-136"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: banny-6f531287-signed-shortcut-lost: every check holds at the block; the signed path recovers with ECDSA only, the direct call stays open, no ERC-1271 path, so a PQ-19 notice"
  claims: "5bdd4e5e7e5db6e52c076dc4721cd9d504dbe5a852b9e7284e3b43918ae50088"
related: []
---

## What happens

The Banny token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code loses the permit; an EIP-7702 delegation keeps working. No Banny tokens exist at this block; the owner, a Safe that needs six signatures, can mint them.

## Evidence

- [permit](https://etherscan.io/address/0x6f5312873df062413e75d8e59d0f213bd5e4a76c#code) recovers the signer with ECDSA and requires it to equal the holder; approve takes no signature.

## Reviewer notes

### Mechanism

Banny (contracts/Banny.sol) is an OpenZeppelin ERC20 with ERC20Permit and Ownable, 0 decimals. permit (draft-ERC20Permit.sol lines 40-59) checks the deadline, builds the EIP-712 hash with the holder's nonce, recovers the signer with ECDSA.recover (ecrecover, ECDSA.sol line 107) and requires signer == owner before _approve. No ERC-1271 path. The guards on the path are the deadline, the nonce and the signer check; there is no pause. approve (ERC20.sol lines 130-133) sets the caller's allowance with no signature, so the act stays open. mint and burn are onlyOwner; the owner is a Safe 1.3.0 proxy with threshold 6 and nonce 346 at the block. totalSupply is 0 at the block, so no holder is affected today; the owner can mint at any time.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the runtime code has no 0x1626ba7e or 0x20c13b0b selector bytes.
- Ruled out: a closed path: totalSupply is 0, but the owner Safe (threshold 6, nonce 346) is live and mint is onlyOwner, so holders can appear.
- Ruled out: a proxy or upgrade: the tool read no proxy slots and no upgrade function; the contract is not upgradeable.
- Ruled out: a break with nobody migrating: permit forwards all gas through ECDSA.recover; no fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
