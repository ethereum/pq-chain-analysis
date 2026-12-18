---
id: lifecoin-03d36e88-signed-shortcut-lost
format: 2
title: LifeCoin holders whose accounts take real code lose permit and claim
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses the signed path; approve and transfer stay
  open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x03d36e88640ef26f269d2042750abae34d7cde28'
  name: LifeCoin
  code: verified
  code_url: https://etherscan.io/address/0x03d36e88640ef26f269d2042750abae34d7cde28#code
  copies: 1
  upgradeable: 'no'
  admin: '0x564afd625b09e4d846e9c377cda72510ff2e7e13'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders who move their accounts to real code to use approve or transfer directly; permit and claim
  stop accepting them.
evidence_level: source
checks:
- id: ecdsa
  source: '0x03d36e88640ef26f269d2042750abae34d7cde28'
  file: LifeCoin.sol
  line: 257
  has: address signer = ecrecover(hash, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: permit
  source: '0x03d36e88640ef26f269d2042750abae34d7cde28'
  file: LifeCoin.sol
  lines:
  - 1268
  - 1269
  has: 'require(signer == owner, "LIFC: invalid signature");'
  says: permit accepts the signature only if the recovered address is the named owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x03d36e88640ef26f269d2042750abae34d7cde28'
  file: LifeCoin.sol
  line: 1271
  has: _approve(owner, spender, value);
  says: permit sets the spender's allowance
  for:
  - what
- id: claim
  source: '0x03d36e88640ef26f269d2042750abae34d7cde28'
  file: LifeCoin.sol
  lines:
  - 1297
  - 1298
  has: 'require(signer == owner, "LIFC: invalid signature");'
  says: claim accepts the signature only if the recovered address is the named owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: claim-transfer
  source: '0x03d36e88640ef26f269d2042750abae34d7cde28'
  file: LifeCoin.sol
  line: 1300
  has: _transfer(owner, spender, value);
  says: claim moves the owner's tokens to the spender
  for:
  - what
- id: approve
  source: '0x03d36e88640ef26f269d2042750abae34d7cde28'
  file: LifeCoin.sol
  lines:
  - 895
  - 897
  has: _approve(owner, spender, amount);
  says: approve sets an allowance for the caller with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0x03d36e88640ef26f269d2042750abae34d7cde28'
  file: LifeCoin.sol
  lines:
  - 872
  - 874
  has: _transfer(owner, to, amount);
  says: transfer moves the caller's tokens with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-on
  call: '0x03d36e88640ef26f269d2042750abae34d7cde28'
  fn: allowPermit()(bool)
  args: []
  is: true
  says: permit is switched on at the block
  for:
  - what
- id: claim-on
  call: '0x03d36e88640ef26f269d2042750abae34d7cde28'
  fn: allowClaim()(bool)
  args: []
  is: true
  says: claim is switched on at the block
  for:
  - what
- id: supply
  call: '0x03d36e88640ef26f269d2042750abae34d7cde28'
  fn: totalSupply()(uint256)
  args: []
  is: '16944224000000000000000000'
  says: 16,944,224 LIFC are in circulation at the block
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
- who: r-03d36e88, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-149, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: LifeCoin (LIFC): permit and claim accept only an ECDSA signature recovering to the holder, with no
    ERC-1271 path, beside direct approve and transfer: PQ-19, INFORMATIONAL. Both signed paths are on at the block,
    with 16,944,224 LIFC with holders; the owner, an account without code, can switch them off. Refuter agreed.'
- who: "reader-149"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit/claim need ECDSA recovery == owner, no ERC-1271 (LifeCoin.sol 1256-1301, 257); approve/transfer act for msg.sender (872-899); allowPermit/allowClaim true at block"
  claims: "85e4ef00544545009399306385068d54914e5a50795ecb8f61a75689524c04f6"
related: []
---

## What happens

LifeCoin (LIFC) lets a holder approve a spender with a permit signature, or send tokens to it with a claim signature. Both are on and 16.9 million LIFC are in circulation. A holder whose account takes real code loses both; an EIP-7702 delegation keeps working, and approve and transfer still work.

## Evidence

- [permit and claim](https://etherscan.io/address/0x03d36e88640ef26f269d2042750abae34d7cde28#code) accept a signature only if ECDSA recovers the holder's address.
- [approve and transfer](https://etherscan.io/address/0x03d36e88640ef26f269d2042750abae34d7cde28#code) act for the caller with no signature.

## Reviewer notes

### Mechanism

permit (lines 1256-1272) and claim (lines 1285-1301) check that their flag is on and the deadline has not passed, then _recoverSigner hashes an EIP-712 Permit struct with the holder's next nonce and recovers it with OpenZeppelin ECDSA.recover, which calls ecrecover with all gas (line 257). The recovered address must equal the named owner (lines 1269, 1298). permit then sets the allowance; claim moves the tokens from the owner to the spender. There is no ERC-1271 path. The standard ERC-20 approve (895-899) and transfer (872-876) act for msg.sender with no signature, so a holder whose account has real code keeps both acts. The owner, an account without code at the block, can switch permit and claim off with setAllowPermission and setAllowClaiming (1336-1346), but cannot move holders' tokens.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for holders with code: the source has no isValidSignature and no code-size check.
- Ruled out: a fixed gas amount: the recovery is a plain Solidity ecrecover that forwards all gas (line 257).
- Ruled out: a closed path: allowPermit and allowClaim are both true at the block, and the token has 16.9 million LIFC in supply.
- Ruled out: a proxy or upgrade: the tool read no proxy slot and no upgrade selector; the code is not upgradeable.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
