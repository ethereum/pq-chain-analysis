---
id: opendao-f7568c57-fixed-signer
format: 2
title: SOS airdrop claims stop if the fixed claim signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the airdrop and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf7568c57bc6392f5c7685d1060b86770c9caa6d6'
  name: OpenDAO
  code: verified
  code_url: https://etherscan.io/address/0xf7568c57bc6392f5c7685d1060b86770c9caa6d6#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the claim signer's account free of real code while claims remain; an EIP-7702 delegation keeps working.
evidence_level: source
checks:
- id: ecdsa
  source: '0xf7568c57bc6392f5c7685d1060b86770c9caa6d6'
  file: contracts/OpenDao.sol
  line: 832
  has: 'require(ecrecover(digest, v, r, s) == cSigner, "OpenDAO: Invalid signer");'
  says: claim requires the recovered address to equal cSigner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: immutable
  source: '0xf7568c57bc6392f5c7685d1060b86770c9caa6d6'
  file: contracts/OpenDao.sol
  line: 820
  has: address public immutable cSigner;
  says: the signer is an immutable fixed at deployment, with no setter
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mint
  source: '0xf7568c57bc6392f5c7685d1060b86770c9caa6d6'
  file: contracts/OpenDao.sol
  line: 834
  has: _mint(msg.sender, amount);
  says: a valid claim mints new tokens to the caller
  for:
  - evidence-1
  - what
  - whose
- id: signer
  call: '0xf7568c57bc6392f5c7685d1060b86770c9caa6d6'
  fn: cSigner()(address)
  is: '0x137facc72f7ca07e031e44279d3996f94fe358d2'
  says: the claim signer at the block
  for:
  - notes
- id: signer-code
  code: '0x137facc72f7ca07e031e44279d3996f94fe358d2'
  is: empty
  says: the claim signer's account has no code at the block, so claims can still pass
  for:
  - justification
  - what
- id: supply
  call: '0xf7568c57bc6392f5c7685d1060b86770c9caa6d6'
  fn: totalSupply()(uint256)
  is: '50000000000000000000000000000000'
  says: total supply equals the DAO, staking and LP mints of the constructor, so no airdrop claim has minted anything
  for:
  - what
- id: ctor
  source: '0xf7568c57bc6392f5c7685d1060b86770c9caa6d6'
  file: contracts/OpenDao.sol
  line: 814
  has: _totalSupply = AMOUNT_DAO + AMOUNT_STAKING + AMOUNT_LP;
  says: the constructor sets the supply to the DAO, staking and LP mints, 20%, 20% and 10% of the 1e32 cap
  for:
  - what
- id: "who-sends"
  source: "0xf7568c57bc6392f5c7685d1060b86770c9caa6d6"
  file: "contracts/OpenDao.sol"
  line: 834
  has: "_mint(msg.sender, amount);"
  says: "claim acts for its sender: claimants send it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-f7568c57, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-21, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: OpenDAO SOS deployment (verified, separate from the main SOS token): claim accepts only signatures
    matching the immutable cSigner (line 832), no ERC-1271. Migration notice (PQ-17), re-rated from MEDIUM to INFORMATIONAL,
    impact liveness; no claim ever made (supply still the constructor''s 5e31 of a 1e32 cap), claims open; holds
    nothing priced. Refuter agreed; no corrections.'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: claim requires ecrecover==cSigner (OpenDao.sol:832), cSigner immutable with no setter/proxy, supply 5e31 equals ctor mints: all claims settled; PQ-17 fits an immutable signer"
  claims: "a4500e7404a60a7a3c2971705436bc6361fe6f57522f41c39c53b486e393ce63"
- who: "CPerezz:census-01a28342-StampE, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signed airdrop claim mints SOS tokens, nothing deposited behind it; cSigner is an immutable with no setter, owner or proxy; 8 checks ok."
  claims: "1ff10a984040fb50a5b6e0160e02f8dc6e810b69c0ccfbffbd672994652de188"
related: []
---

## What happens

This SOS token mints airdrop tokens to a caller who shows an ECDSA signature from one signer fixed at deployment. No airdrop has been claimed here yet. If the signer's account takes real code, claims fail. Claimants cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [claim](https://etherscan.io/address/0xf7568c57bc6392f5c7685d1060b86770c9caa6d6#code) mints only when ecrecover returns cSigner, an immutable set in the constructor.

## Reviewer notes

### Mechanism

claim (OpenDao.sol, lines 822-835) decodes v from the top byte of amountV, requires the new total to stay within MAX_SUPPLY and that the caller has not minted, builds an EIP-712 digest of (caller, amount) wrapped in the eth_sign prefix, and requires ecrecover(digest, v, r, s) == cSigner (line 832) before minting to msg.sender (line 834). cSigner is an immutable set from a constructor argument (lines 815, 820); there is no setter, owner or proxy. At the block cSigner is 0x137facc72f7ca07e031e44279d3996f94fe358d2, an account with no code and nonce 0, and totalSupply equals the three constructor mints (5e31 of a 1e32 cap), so the airdrop half is entirely unminted and claim remains open. Amended text: claimants need the key's signature and lose the airdrop when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or second path for the signer: claim compares the raw ecrecover result only (line 832), and no other function mints.
- Ruled out: a closed path: totalSupply is 5e31, below MAX_SUPPLY 1e32, and the signer has no code, so claims can still succeed.
- Ruled out: a proxy or upgrade: the scaffold found no proxy slots, no DELEGATECALL and no owner; cSigner is immutable.
- Ruled out: a rated issue: a claim is checked once, when the claimant calls; nobody holds a signature the contract re-checks after acting on it, and nothing already held is locked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
