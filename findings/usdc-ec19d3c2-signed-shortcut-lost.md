---
id: usdc-ec19d3c2-signed-shortcut-lost
format: 2
title: Usdc token holders lose signed permits once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Holders whose accounts take real code lose only the signed shortcut; approve and transfer still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xec19d3c2a5152d2f69a1c0dec1da3fea96c27a96'
  name: Usdc
  code: verified
  code_url: https://etherscan.io/address/0xec19d3c2a5152d2f69a1c0dec1da3fea96c27a96#code
  copies: 4
  family: 392ad4980a5106b0c65fe2d686d87995
  upgradeable: 'no'
  admin: '0x23e4c58a92a18e066394e02dc43bcface2c14cbc'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call approve or transfer directly before moving a holding account to real code; its signed permits stop
  working.
evidence_level: source
checks:
- id: permit
  source: '0xec19d3c2a5152d2f69a1c0dec1da3fea96c27a96'
  file: Usdc.sol
  line: 383
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: permit requires an ECDSA signature by the named holder, in EIP-712 or personal-sign form
  for:
  - evidence-1
  - what
- id: twp
  source: '0xec19d3c2a5152d2f69a1c0dec1da3fea96c27a96'
  file: Usdc.sol
  line: 402
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: transferWithPermit requires the same ECDSA signature by the named holder
  for:
  - evidence-1
  - what
- id: ecdsa-712
  source: '0xec19d3c2a5152d2f69a1c0dec1da3fea96c27a96'
  file: Usdc.sol
  lines:
  - 422
  - 423
  has: return (signer != address(0) && signer == target);
  says: verifyEIP712 recovers with ecrecover and requires the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa-personal
  source: '0xec19d3c2a5152d2f69a1c0dec1da3fea96c27a96'
  file: Usdc.sol
  lines:
  - 428
  - 429
  has: address signer = ecrecover(hash, v, r, s);
  says: verifyPersonalSign also recovers with ecrecover and compares with the holder
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0xec19d3c2a5152d2f69a1c0dec1da3fea96c27a96'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - what
- id: approve
  source: '0xec19d3c2a5152d2f69a1c0dec1da3fea96c27a96'
  file: Usdc.sol
  lines:
  - 341
  - 343
  has: allowance[msg.sender][spender] = value;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - justification
  - what
- id: transfer
  source: '0xec19d3c2a5152d2f69a1c0dec1da3fea96c27a96'
  file: Usdc.sol
  lines:
  - 443
  - 449
  has: balanceOf[msg.sender] = balance - value;
  says: transfer moves the caller's own tokens with no signature
  for:
  - action
  - justification
  - what
- id: supply
  call: '0xec19d3c2a5152d2f69a1c0dec1da3fea96c27a96'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens exist at the block
  for:
  - evidence-2
  - what
- id: swapin
  source: '0xec19d3c2a5152d2f69a1c0dec1da3fea96c27a96'
  file: Usdc.sol
  lines:
  - 254
  - 255
  has: function Swapin(bytes32 txhash, address account, uint256 amount) public onlyOwner returns (bool) {
  says: Swapin mints tokens and only the owner can call it
  for:
  - evidence-2
  - what
- id: only-owner
  source: '0xec19d3c2a5152d2f69a1c0dec1da3fea96c27a96'
  file: Usdc.sol
  line: 233
  has: require(msg.sender == owner(), "only owner");
  says: onlyOwner admits only owner()
  for:
  - evidence-2
  - what
- id: owner
  call: '0xec19d3c2a5152d2f69a1c0dec1da3fea96c27a96'
  fn: owner()(address)
  is: '0x23e4c58a92a18e066394e02dc43bcface2c14cbc'
  says: the owner at the block is 0x23e4…4cbc
  for:
  - what
- id: owner-live
  nonce: '0x23e4c58a92a18e066394e02dc43bcface2c14cbc'
  min: 1
  says: the owner is an account that has sent transactions
  for:
  - what
- id: owner-eoa
  code: '0x23e4c58a92a18e066394e02dc43bcface2c14cbc'
  is: empty
  says: 'the owner has no code: it is a key'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ec19d3c2, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-94, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: USDC-named WERC10-style token: permit and transferWithPermit accept only an ECDSA signature from
    the holder, no ERC-1271; a holder whose account takes real code keeps approve and transfer. INFORMATIONAL PQ-19;
    live but idle (supply 0, only the owner key mints through Swapin). Refuter agreed; no corrections.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit/transferWithPermit require ecrecover == target (Usdc.sol:383,402,422-429), no 1271; approve/transfer stay direct; no pause, supply 0, live owner key mints"
  claims: "73a55716b4db56576b3fa5d6ec85d000001af00c2486fb85564a45f0db46968a"
related: []
---

## What happens

This token lets a holder approve a spender or send tokens with an ECDSA signature, or by calling approve or transfer. A holder whose account takes real code loses the signed path; an EIP-7702 delegation keeps it. The path is live but idle: no tokens exist, and only the owner key can mint them.

## Evidence

- [permit and transferWithPermit](https://etherscan.io/address/0xec19d3c2a5152d2f69a1c0dec1da3fea96c27a96#code) accept a signature only if ecrecover returns the holder named in the call.
- [totalSupply](https://etherscan.io/address/0xec19d3c2a5152d2f69a1c0dec1da3fea96c27a96#readContract) is 0; Swapin, callable by the owner only, mints new tokens.

## Reviewer notes

### Mechanism

permit (lines 371-388) and transferWithPermit (lines 390-414) check only the deadline, consume the holder's nonce and require verifyEIP712 or verifyPersonalSign; both recover with ecrecover and require the result to equal the target named in the call (lines 422-423, 428-429). No ERC-1271 call. approve (341-347) sets the caller's allowance and transfer (443-453) moves the caller's tokens with no signature, so the same acts stay open by a direct call. There is no pause. Swapin (254-258) mints and is onlyOwner; owner() returns the pending owner once its effective time passes; changeDCRMOwner (245-252), owner only, replaces the owner after two days.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: An ERC-1271 path: the code has no isValidSignature selector and the source calls none.
- Ruled out: A fixed gas amount for the recovery: the source calls ecrecover directly, which forwards the gas it needs.
- Ruled out: Anything held: totalSupply is 0 and the address holds no ETH; Etherscan lists only the deployment transaction (block 24,529,717) and no token transfers to it or of this token up to block 26,438,999 (a lead, not a check).
- Ruled out: A rated issue: nothing here fails under the change unless a holder moves its account to real code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
