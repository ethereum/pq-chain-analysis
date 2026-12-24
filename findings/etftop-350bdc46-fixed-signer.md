---
id: etftop-350bdc46-fixed-signer
format: 2
title: ETH claims stop if the fixed signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the payout and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x350bdc46d931712d83ef989725ba4904c487f360'
  name: ETFtop
  code: verified
  code_url: https://etherscan.io/address/0x350bdc46d931712d83ef989725ba4904c487f360#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc47b3410c1203b8f6701642bb84ae8cd1c78d82d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
evidence_level: source
checks:
- id: claim
  source: '0x350bdc46d931712d83ef989725ba4904c487f360'
  file: browser/top10.sol
  line: 190
  has: require(recover(hash, signature) == generateCheckTop(hash));
  says: a claim requires the recovered signer to equal generateCheckTop's address
  for:
  - evidence-1
  - justification
  - what
- id: signer
  source: '0x350bdc46d931712d83ef989725ba4904c487f360'
  file: browser/top10.sol
  lines:
  - 169
  - 176
  has: return address(a);
  says: generateCheckTop returns the constant a, fixed in the code
  for:
  - evidence-1
  - justification
  - what
- id: loop
  source: '0x350bdc46d931712d83ef989725ba4904c487f360'
  file: browser/top10.sol
  line: 169
  has: uint256 a = 0x48E69F8F687D919FF00D5C2EC5DA4EE03EEC5;
  says: the signer is the constant 0x00048e69f8f687d919ff00d5c2ec5da4ee03eec5
  for:
  - justification
  - what
- id: setfee
  source: '0x350bdc46d931712d83ef989725ba4904c487f360'
  file: browser/top10.sol
  lines:
  - 182
  - 184
  has: fee = to;
  says: the owner's setter changes only the fee address
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x350bdc46d931712d83ef989725ba4904c487f360'
  is: '2'
  says: the contract holds 2 wei
  for:
  - what
- id: snonce
  nonce: '0x00048e69f8f687d919ff00d5c2ec5da4ee03eec5'
  is: 0
  says: the signer has sent no transaction
  for:
  - what
- id: scode
  code: '0x00048e69f8f687d919ff00d5c2ec5da4ee03eec5'
  is: empty
  says: the signer has no code
  for:
  - what
- id: who-sends
  source: '0x350bdc46d931712d83ef989725ba4904c487f360'
  file: 'browser/top10.sol'
  line: 189
  has: 'require(keccak256(abi.encodePacked(prefix, msg.sender, claim2amount))==hash);'
  says: 'the signed data names the caller, so the claimant sends the claim'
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
- who: r-350bdc46, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-20, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ETFtop (verified): claim pays out ETH only for an ECDSA signature by one address fixed in the
    code (0x00048e69, plain, never sent), with no setter and no ERC-1271 path. Re-rated from MEDIUM to INFORMATIONAL
    PQ-17; holds 2 wei. Stays a candidate (who holds the key). The refuter agreed.'
- who: "reader-20"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim (top10.sol:190) requires ecrecover to equal generateCheckTop's constant a (line 169), which the loop never changes; setFee only sets fee; claim is the only ETH exit"
  claims: "184872ba73732cbd32dfe7639d0e10013ddbd0fea515ebd4d6c68e229b852f60"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimants need the key's signature and lose the payout; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "d7bf743d985010236635084ba3ae0cc97926271b819f8ca17f3e507e161701a6"
related: []
---

## What happens

This contract pays out its ETH to a caller who shows an ECDSA signature by one address written into its code. No function replaces that address. If its account takes real code, every claim fails. It holds 2 wei and its signer has never sent a transaction. Claimants can't make the key vouch.

## Evidence

- [claim](https://etherscan.io/address/0x350bdc46d931712d83ef989725ba4904c487f360#code) requires the recovered signer to equal an address computed from constants in the code.

## Reviewer notes

### Mechanism

claim (lines 187-199) checks the hash is the prefixed hash of the caller and amount, then requires recover(hash, signature) == generateCheckTop(hash). generateCheckTop (lines 166-177) returns address(a), a constant 0x00048e69f8f687d919ff00d5c2ec5da4ee03eec5; the loop never changes a and its condition is false at entry anyway. recover (lines 146-164) calls ecrecover with no ERC-1271 path. The only owner setter, setFee (lines 182-184), changes the fee address, not the signer. Not a proxy, not upgradeable. Under the amended EIP-8151 only the key's own code could vouch for its signature. Claimants lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path: recover has none (lines 146-164).
- Ruled out: a setter for the signer: only setFee and transferOwnership exist, neither touches it.
- Ruled out: a fixed gas amount: ecrecover is called through Solidity's builtin, which forwards all gas.

### Questions

- Who holds the key of 0x00048e69f8f687d919ff00d5c2ec5da4ee03eec5? It has nonce 0 and no code at the block, and the contract has no recorded calls in 90 days.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
