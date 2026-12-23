---
id: dai-b9894658-signed-shortcut-lost
format: 2
title: Mock DAI permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Dormant, no tokens exist; a holder loses only the signed approval by moving to real code, and approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb9894658a4e90842f56d9fd36ca40913268bdafd'
  name: DAI
  code: verified
  code_url: https://etherscan.io/address/0xb9894658a4e90842f56d9fd36ca40913268bdafd#code
  copies: 2
  family: b50c1bdf5596bee2586dffe71e0a03b6
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve spenders directly, not by permit, once their accounts take real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0xb9894658a4e90842f56d9fd36ca40913268bdafd'
  file: contracts/mocks/DAI.sol
  line: 283
  has: require(holder == ecrecover(digest, v, r, s), "Dai/invalid-permit");
  says: permit requires the holder to equal the ECDSA-recovered address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: holder-nonzero
  source: '0xb9894658a4e90842f56d9fd36ca40913268bdafd'
  file: contracts/mocks/DAI.sol
  line: 282
  has: require(holder != address(0), "Dai/invalid-address-0");
  says: the holder cannot be zero, so a zero recovery never matches
  for:
  - what
- id: permit-sets
  source: '0xb9894658a4e90842f56d9fd36ca40913268bdafd'
  file: contracts/mocks/DAI.sol
  lines:
  - 286
  - 287
  has: allowances[holder][spender] = wad;
  says: a valid permit sets the holder's allowance for the spender to the maximum or zero
  for:
  - what
- id: approve
  source: '0xb9894658a4e90842f56d9fd36ca40913268bdafd'
  file: contracts/mocks/DAI.sol
  lines:
  - 235
  - 244
  has: allowances[msg.sender][usr] = wad;
  says: approve sets the caller's allowance for a spender directly
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mint-open
  source: '0xb9894658a4e90842f56d9fd36ca40913268bdafd'
  file: contracts/mocks/DAI.sol
  lines:
  - 202
  - 217
  has: if (wards[msg.sender] == 0) {
  says: mint has no auth modifier; callers that are not wards are held to a daily limit
  for:
  - evidence-2
  - justification
- id: supply
  call: '0xb9894658a4e90842f56d9fd36ca40913268bdafd'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens exist at the block
  for:
  - evidence-2
  - justification
  - what
- id: daily-limit
  call: '0xb9894658a4e90842f56d9fd36ca40913268bdafd'
  fn: dailyDAILimit()(uint256)
  is: '10000000000000000000000'
  says: the daily mint limit is 10,000 tokens
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb9894658a4e90842f56d9fd36ca40913268bdafd'
  is: '0'
  says: the address holds no ETH
  for:
  - notes
- id: no-1271
  bytecode: '0xb9894658a4e90842f56d9fd36ca40913268bdafd'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xb9894658a4e90842f56d9fd36ca40913268bdafd'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: permit-fn
  selector: '0xb9894658a4e90842f56d9fd36ca40913268bdafd'
  fn: permit(address,address,uint256,uint256,bool,uint8,bytes32,bytes32)
  says: the code has the DAI-style permit function
  for:
  - evidence-1
- id: approve-fn
  selector: '0xb9894658a4e90842f56d9fd36ca40913268bdafd'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-b9894658, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DAI mock (contracts/mocks/DAI.sol) at 0xb9894658, verified, not upgradeable, not a proxy. permit
    requires holder != 0 and holder == ecrecover(digest) (line 283), then sets allowances[holder][spender] to the
    maximum or zero. Under EIP-8151 a holder with real code recovers to zero, so permit reverts. approve (lines
    235-244) sets the same allowance from the holder''s own call. There is no ERC-1271 selector, final or legacy.
    Dormant at block 26438999: totalSupply 0 and no ETH held. mint has no auth: callers that are not wards can mint
    up to dailyDAILimit, 1e22 per 6,500 blocks, so the token can start. Rated INFORMATIONAL as PQ-19 signed-shortcut-lost,
    impact liveness, whose null. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: DAI.sol confirms ECDSA-only permit and direct approve; pinned checks confirm zero supply and mint limit, supporting dormant PQ-19; no duplicate exists."
  claims: "2a1d355726ba28c60c539dea89f3112a2848f0d192096fd10120943be7d95974"
related: []
---

## What happens

This mock DAI token lets a holder approve a spender by an ECDSA-signed permit or by calling approve. No tokens exist at the block. A holder whose account takes real code loses permit; approve keeps working, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0xb9894658a4e90842f56d9fd36ca40913268bdafd#code) requires the holder to equal the ECDSA-recovered address; approve sets an allowance from the holder's own call.
- [totalSupply](https://etherscan.io/address/0xb9894658a4e90842f56d9fd36ca40913268bdafd#readContract) is 0 at block 26,438,999, and mint is open to callers that are not wards up to a daily limit.

## Reviewer notes

### Mechanism

permit (lines 264-289) builds the EIP-712 digest from the stored DOMAIN_SEPARATOR, requires a nonzero holder (line 282) and requires holder == ecrecover(digest, v, r, s) (line 283), then checks expiry and nonce and sets allowances[holder][spender] to the maximum or zero (lines 286-287). Under EIP-8151 ecrecover returns zero for a holder whose account has real code, so the comparison with the nonzero holder fails and permit reverts with Dai/invalid-permit. approve (lines 242-244, via _approve at 235-240) sets allowances[msg.sender][usr] to any amount from the holder's own call, so the same allowance stays reachable. totalSupply is 0 at block 26,438,999. mint (lines 202-222) is callable by anyone: callers that are not wards are held to dailyDAILimit, 10,000 tokens per 6,500 blocks.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the bytecode holds neither the final nor the legacy isValidSignature selector.
- Ruled out: a proxy or other code behind this address: the scaffold found no proxy slot and no DELEGATECALL; the verified source is the code that runs here.
- Ruled out: a failure with nobody migrating: ecrecover is the Solidity builtin with no fixed gas amount, so nothing breaks under EIP-8151 unless a holder moves to real code.
- Ruled out: value at stake: the address holds no ETH, and totalSupply is 0, so no account holds this token.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
