---
id: who404-3886a330-signed-shortcut-lost
format: 2
title: WHO404 permit fails for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A way of signing is lost for holders whose accounts take real code; approve by direct call remains,
  nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3886a3302b7992f38eb6e48a7ecdb51078ed8b34'
  name: WHO404
  code: verified
  code_url: https://etherscan.io/address/0x3886a3302b7992f38eb6e48a7ecdb51078ed8b34#code
  copies: 2
  family: 6e587c865b5625a34deba9b51108f3be
  upgradeable: 'no'
  admin: '0x1405e07832f8a3f8d010246188c382b0505815c8'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit fails once their account takes real code; approve by direct call still works.
evidence_level: source
checks:
- id: permit
  source: '0x3886a3302b7992f38eb6e48a7ecdb51078ed8b34'
  file: ERC404.sol
  line: 324
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer of the permit hash with the ecrecover precompile
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signercheck
  source: '0x3886a3302b7992f38eb6e48a7ecdb51078ed8b34'
  file: ERC404.sol
  line: 348
  has: if (recoveredAddress == address(0) || recoveredAddress != owner_) {
  says: permit reverts unless the recovered address equals the holder argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x3886a3302b7992f38eb6e48a7ecdb51078ed8b34'
  file: ERC404.sol
  line: 169
  has: allowance[msg.sender][spender_] = value;
  says: approve sets the ERC-20 allowance of the caller with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x3886a3302b7992f38eb6e48a7ecdb51078ed8b34'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000'
  says: the supply is 1,000,000 tokens at the block
  for:
  - evidence-3
  - what
- id: ownerbal
  call: '0x3886a3302b7992f38eb6e48a7ecdb51078ed8b34'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1405e07832f8a3f8d010246188c382b0505815c8'
  is: '999933772685913880519338'
  says: the owner's address holds about 999,934 tokens at the block
  for:
  - evidence-3
  - what
- id: owner
  call: '0x3886a3302b7992f38eb6e48a7ecdb51078ed8b34'
  fn: owner()(address)
  is: '0x1405e07832f8a3f8d010246188c382b0505815c8'
  says: the owner is set at the block
  for:
  - what
- id: ownereoa
  code: '0x1405e07832f8a3f8d010246188c382b0505815c8'
  is: empty
  says: the owner is a plain address with no code
  for:
  - notes
- id: slot
  storage: '0x3886a3302b7992f38eb6e48a7ecdb51078ed8b34'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is empty; the address is not a proxy
  for:
  - notes
- id: notinit
  call: '0x3886a3302b7992f38eb6e48a7ecdb51078ed8b34'
  fn: initialized()(bool)
  is: false
  says: the pool setup has not run at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-3886a3301, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-151, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: WHO404 (ERC404): permit recovers the signer with ecrecover and requires the holder, no ERC-1271;
    approve stays open: PQ-19 INFORMATIONAL notice. The owner (no code) holds about 999,934 of 1,000,000. Refuter
    agreed. No correction by the reader.'
- who: "reader-151"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover == owner_ with no ERC-1271 branch (ERC404.sol:324,348); approve writes msg.sender's allowance (ERC404.sol:169); supply and owner balance read at the block"
  claims: "78a58afcdfb844181dce0d61ac0cb22efe1dfd00d218f8e61497650db98d74d5"
related: []
---

## What happens

A holder sets a spender allowance by signed permit or by calling approve. Permit recovers the holder with ecrecover, which returns nothing once the holder's account takes real code (an EIP-7702 delegation still recovers); approve still works. The owner holds almost all the supply.

## Evidence

- [permit](https://etherscan.io/address/0x3886a3302b7992f38eb6e48a7ecdb51078ed8b34#code) recovers the holder with ecrecover and requires it to equal the holder argument.
- [approve](https://etherscan.io/address/0x3886a3302b7992f38eb6e48a7ecdb51078ed8b34#code) sets an allowance for the calling account with no signature.
- At the block [totalSupply](https://etherscan.io/address/0x3886a3302b7992f38eb6e48a7ecdb51078ed8b34#readContract) reads 1,000,000 tokens, of which the owner's address holds about 999,934.

## Reviewer notes

### Mechanism

WHO404 is an ERC-404 style token (ERC404 under ERC333) with no proxy. permit(owner, spender, value, deadline, v, r, s) checks the deadline, rejects values that look like NFT ids and a zero spender, recovers the signer of the EIP-712 Permit hash with the ecrecover precompile (all gas forwarded), and requires it to be non-zero and equal to the owner argument before writing the allowance (ERC404.sol 302-357). There is no ERC-1271 branch, so once a holder's account takes real code permit reverts with InvalidSigner; an EIP-7702 delegation still recovers. approve(spender, valueOrId) writes the ERC-20 allowance of msg.sender with no signature (ERC404.sol 140-174). The permit path has no pause, phase or cap guard. The constructor minted the whole supply to initialMintRecipient (ERC333.sol line 70), which at block 26,438,999 is also the owner, 0x1405e07832f8a3f8d010246188c382b0505815c8, a plain address with no code; it holds 999,933.77 of 1,000,000 tokens and its permit nonce is 0. initialized() is false, so the Uniswap pool setup has not run.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 path for holders whose accounts hold real code: the verified source has no isValidSignature; ecrecover at ERC404.sol line 324 is the only recovery.
- Ruled out: A failure without migration: permit works for accounts without real code, and the recovery forwards all gas rather than a fixed amount.
- Ruled out: A proxy or clone running this code: the EIP-1967 implementation slot of this address is empty and the review's runs table shows no proxy or delegate running it; the study's family lists one more direct copy, which is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
