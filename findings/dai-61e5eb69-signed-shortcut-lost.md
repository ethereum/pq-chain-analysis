---
id: dai-61e5eb69-signed-shortcut-lost
format: 2
title: HGBP token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x61e5eb69010aa4f44a2719b0bf7ec34988764b14'
  name: Dai
  code: verified
  code_url: https://etherscan.io/address/0x61e5eb69010aa4f44a2719b0bf7ec34988764b14#code
  copies: 3
  family: 0a726a40baace200e782106056c79506
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell HGBP holders whose accounts will take real code to set allowances with approve; permit stops working
  for them.
evidence_level: source
checks:
- id: token-name
  source: '0x61e5eb69010aa4f44a2719b0bf7ec34988764b14'
  file: Dai.sol
  line: 60
  has: string  public constant name     = "Hgbp Stablecoin";
  says: the token is named Hgbp Stablecoin in its code
  for:
  - what
- id: pragma
  source: '0x61e5eb69010aa4f44a2719b0bf7ec34988764b14'
  file: Dai.sol
  line: 18
  has: pragma solidity 0.5.15;
  says: the code is compiled with Solidity 0.5.15, whose ecrecover builtin forwards all gas
  for:
  - notes
- id: recover
  source: '0x61e5eb69010aa4f44a2719b0bf7ec34988764b14'
  file: Dai.sol
  line: 192
  has: require(holder == ecrecover(digest, v, r, s), "Hgbp/invalid-permit");
  says: permit reverts unless the address ecrecover returns is the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-guards
  source: '0x61e5eb69010aa4f44a2719b0bf7ec34988764b14'
  file: Dai.sol
  lines:
  - 191
  - 197
  has: require(nonce == nonces[holder]++, "Hgbp/invalid-nonce");
  says: 'permit''s only conditions are the holder, the recovery, the expiry and the holder''s nonce: no pause or
    switch'
  for:
  - what
- id: permit-sets
  source: '0x61e5eb69010aa4f44a2719b0bf7ec34988764b14'
  file: Dai.sol
  line: 196
  has: allowance[holder][spender] = wad;
  says: a valid permit sets the holder's allowance for the spender
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x61e5eb69010aa4f44a2719b0bf7ec34988764b14'
  file: Dai.sol
  lines:
  - 134
  - 139
  has: allowance[msg.sender][usr] = wad;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-sel
  selector: '0x61e5eb69010aa4f44a2719b0bf7ec34988764b14'
  fn: permit(address,address,uint256,uint256,bool,uint8,bytes32,bytes32)
  says: the deployed code has the permit function
  for:
  - what
- id: no-1271
  selector: '0x61e5eb69010aa4f44a2719b0bf7ec34988764b14'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - what
- id: no-1271-legacy
  selector: '0x61e5eb69010aa4f44a2719b0bf7ec34988764b14'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - what
- id: chain
  call: '0x61e5eb69010aa4f44a2719b0bf7ec34988764b14'
  fn: chainId()(uint256)
  is: '1'
  says: the stored chain id is mainnet's, so permit signs against the stored domain
  for:
  - what
- id: supply
  call: '0x61e5eb69010aa4f44a2719b0bf7ec34988764b14'
  fn: totalSupply()(uint256)
  is: '10009009365466550383'
  says: about 10.01 tokens (18 decimals) exist at the block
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
- who: r-61e5eb69, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-119, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): this Dai-style HGBP token''s permit accepts
    only an ECDSA signature from the holder; approve sets the same allowance. Live, with about 10 tokens in supply
    and no pause. The refuter agreed; the card check accepted.'
- who: "reader-119"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit needs holder == ecrecover (Dai.sol:192) and has no pause or ERC-1271 path; approve (134-139) sets the same allowance directly; supply and chainId reads in brief.md match"
  claims: "6c9953d8bfd524c67462cc7487811694e90168b5b51d5a0d5b48aa030699e61f"
related: []
---

## What happens

This HGBP token sets a holder's allowance by permit when the ECDSA signer is that holder, or by approve from the holder. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps permit working. Permit has no pause or switch; about 10 tokens exist.

## Evidence

- [permit](https://etherscan.io/address/0x61e5eb69010aa4f44a2719b0bf7ec34988764b14#code) requires the ecrecover result to equal the holder, then sets that holder's allowance.
- [approve](https://etherscan.io/address/0x61e5eb69010aa4f44a2719b0bf7ec34988764b14#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

permit (Dai.sol 161-198) rebuilds the EIP-712 domain if the chain id changed (168-177), hashes Permit(holder,spender,nonce,expiry,allowed), requires holder != 0 (191), holder == ecrecover(digest,v,r,s) (192), expiry 0 or not passed (193) and nonce == nonces[holder]++ (194), then sets allowance[holder][spender] to max or 0 (195-196). approve (134-139) sets allowance[msg.sender][usr] to any amount with no signature; increaseApproval and decreaseApproval call it. No ERC-1271 call: a holder with real code recovers to nothing under EIP-8151 and permit reverts.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the source has no isValidSignature call, and neither selector is in the runtime code.
- Ruled out: a guard that closes permit: its only conditions are per signature (holder, recovery, expiry, nonce); no pause, flag or ward check is on it (161-198). The wards (rely, deny, mint) do not touch permit.
- Ruled out: PQ-17 or PQ-16: the recovered address is compared with the holder named in the call, and the same act stays open by approve, so it is a signed shortcut.
- Ruled out: a gas amount fixed in the code: ecrecover is the Solidity builtin, which forwards all gas (pragma 0.5.15).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
