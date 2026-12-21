---
id: contract-418bef74-signed-shortcut-lost
format: 2
title: BWA holders whose accounts take real code lose permit and signed delegation
status: candidate
severity: INFORMATIONAL
justification: Only the signed shortcuts stop for a holder with real code; approve and delegate still work by direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x418bef744253e9f0024bfc80abba63833ac7e716'
  code: bytecode
  code_url: https://etherscan.io/address/0x418bef744253e9f0024bfc80abba63833ac7e716#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders to call approve and delegate from their own address instead of signing, before moving an account
  to real code.
evidence_level: bytecode
checks:
- id: code
  code: '0x418bef744253e9f0024bfc80abba63833ac7e716'
  is: contract
  bytes: 7659
  says: the address runs 7,659 bytes of code
  for:
  - evidence-1
- id: sel-permit
  selector: '0x418bef744253e9f0024bfc80abba63833ac7e716'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - what
- id: sel-dbs
  selector: '0x418bef744253e9f0024bfc80abba63833ac7e716'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - what
- id: sel-approve
  selector: '0x418bef744253e9f0024bfc80abba63833ac7e716'
  fn: approve(address,uint256)
  says: the code has approve
  for:
  - action
- id: sel-delegate
  selector: '0x418bef744253e9f0024bfc80abba63833ac7e716'
  fn: delegate(address)
  says: the code has delegate(address)
  for:
  - action
- id: permit-typehash
  bytecode: '0x418bef744253e9f0024bfc80abba63833ac7e716'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: permit hashes the EIP-2612 Permit type hash
  for:
  - what
- id: dbs-typehash
  bytecode: '0x418bef744253e9f0024bfc80abba63833ac7e716'
  has: 7fe48329057bfd03d55e49b547132e39cffd9c1820ad7b9d4c5307691425d15adf
  says: delegateBySig hashes the Delegation(delegatee,nonce,expiry) type hash
  for:
  - what
- id: recover
  bytecode: '0x418bef744253e9f0024bfc80abba63833ac7e716'
  has: 60019060a0016020604051602081039080840390855afa15801561147e57
  says: the recovery staticcalls address 1 (ecrecover) forwarding all gas
  for:
  - evidence-1
  - justification
  - what
- id: permit-check
  bytecode: '0x418bef744253e9f0024bfc80abba63833ac7e716'
  has: 610e22565b9050896001600160a01b0316816001600160a01b031614610915576040516325c0072360e11b81
  says: permit recovers the signer, compares it with owner and reverts with ERC2612InvalidSigner when they differ
  for:
  - evidence-1
  - justification
  - what
- id: dbs-path
  bytecode: '0x418bef744253e9f0024bfc80abba63833ac7e716'
  has: 610e22565b90506107e38187610e4e565b6107ed8188610cb656
  says: delegateBySig recovers the signer, checks its nonce and calls _delegate with it
  for:
  - evidence-1
  - justification
  - what
- id: approve-direct
  bytecode: '0x418bef744253e9f0024bfc80abba63833ac7e716'
  has: '3361055681858561096656'
  says: approve calls the same _approve as permit, with CALLER
  for:
  - action
  - justification
  - what
- id: delegate-direct
  bytecode: '0x418bef744253e9f0024bfc80abba63833ac7e716'
  has: 5b3361065d8183610cb656
  says: delegate(address) calls the same _delegate as delegateBySig, with CALLER
  for:
  - action
  - justification
  - what
- id: no1271
  bytecode: '0x418bef744253e9f0024bfc80abba63833ac7e716'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: no-owner
  selector: '0x418bef744253e9f0024bfc80abba63833ac7e716'
  fn: owner()
  absent: true
  says: the code has no owner() function
  for:
  - what
- id: no-pause
  selector: '0x418bef744253e9f0024bfc80abba63833ac7e716'
  fn: paused()
  absent: true
  says: the code has no paused() function
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x418bef744253e9f0024bfc80abba63833ac7e716'
  is: '0'
  says: the address holds 0 ETH
  for:
  - notes
- id: self-bal
  call: '0x418bef744253e9f0024bfc80abba63833ac7e716'
  fn: balanceOf(address)(uint256)
  args:
  - '0x418bef744253e9f0024bfc80abba63833ac7e716'
  is: '0'
  says: the address holds 0 BWA
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-418bef74, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: BWA token permit and delegateBySig are ECDSA-only, direct approve
    and delegate stay open; the refuter agrees.'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "95606b87e829a5aabf74cee159f50d43f08937f63eac822fe46d465c0cdcb36d"
related: []
---

## What happens

This token's permit and delegateBySig recover the signer with ECDSA; they have no pause or owner gate, so both are live. A holder whose account takes real code loses both; an EIP-7702 delegation keeps working, and approve and delegate by direct call still work.

## Evidence

- The [contract code](https://etherscan.io/address/0x418bef744253e9f0024bfc80abba63833ac7e716#code) is not verified; permit and delegateBySig call the ECDSA precompile and it has no ERC-1271 call.

## Reviewer notes

### Mechanism

Unverified bytecode (7,659 bytes, hash 0x9e2e8c24...2fa6, as in the dossier), an OpenZeppelin 5-style ERC20 with Permit, Votes and Burnable; name() is Bana World Asset, symbol BWA. permit (0xd505accf, body at 0x07f6) checks the deadline, hashes PERMIT_TYPEHASH with owner, spender, value, the incremented nonce and deadline, builds the EIP-712 digest (0x0df6), recovers at 0x0e22 (tryRecover at 0x13f4: staticcall to address 1 forwarding GAS at 0x146f), compares the result with owner and reverts with ERC2612InvalidSigner (0x25c00723<<1) if they differ, else calls _approve (0x0966). approve (0x095ea7b3) calls the same _approve with CALLER (0x054b). delegateBySig (0xc3cda520, body at 0x0735) checks expiry, hashes the Delegation type hash, recovers via 0x0e22, checks the nonce (0x0e4e) and calls _delegate (0x0cb6) with the recovered signer. delegate(address) calls the same _delegate with CALLER (0x0653). The code holds a single STATICCALL, and no ERC-1271 selector. The gas is forwarded, so nothing breaks by itself under EIP-8151. There is no owner, pause or upgrade function among the selectors.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the bytes 1626ba7e are absent from the runtime code.
- Ruled out: a fixed gas amount: the only STATICCALL forwards GAS (0x146e), so no rated gas finding.
- Ruled out: a lost right: approve and delegate act for msg.sender with no signature (0x054b, 0x0653).
- Ruled out: a pause or owner gate on the signed paths: neither owner() nor paused() is in the code.
- Ruled out: funds at this address: it holds 0 ETH and 0 of its own token at the block.

### Questions

- When were permit and delegateBySig last used? Approval and DelegateChanged logs of this address over its life are needed; the dossier shows one call in the 90 days before the block (block 26,104,627, an internal call with no log from this token).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
