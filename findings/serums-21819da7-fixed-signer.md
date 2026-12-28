---
id: serums-21819da7-fixed-signer
format: 2
title: Serums mint signer key cannot be replaced if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the signed mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x21819da7afa4089217c62f1d971fb1397b1f50e4'
  name: Serums
  code: verified
  code_url: https://etherscan.io/address/0x21819da7afa4089217c62f1d971fb1397b1f50e4#code
  copies: 1
  upgradeable: 'no'
  admin: '0xad9cb67d6c95a4b594438da20aa94da26059e041'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
unfixed: third-party
action: Keep the signer key's account on a plain key or an EIP-7702 delegation; Serums cannot replace the key, a
  new deployment would.
evidence_level: source
checks:
- id: decl
  source: '0x21819da7afa4089217c62f1d971fb1397b1f50e4'
  file: contracts/Serums.sol
  line: 46
  has: address private signer = 0x136E0565d7EffD84F652De7D6F93a5B7c7A54426;
  says: the signer is an address given where the contract declares it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: claim
  source: '0x21819da7afa4089217c62f1d971fb1397b1f50e4'
  file: contracts/Serums.sol
  lines:
  - 83
  - 84
  has: if(signer != _signer) revert NotAuthorized();
  says: batchClaim recovers the signer with ECDSA and rejects any address other than the stored one
  for:
  - evidence-1
  - what
- id: wl
  source: '0x21819da7afa4089217c62f1d971fb1397b1f50e4'
  file: contracts/Serums.sol
  line: 106
  has: if(hash.toEthSignedMessageHash().recover(signature) != signer) revert NotAuthorized();
  says: whitelistMint recovers the signer with ECDSA and compares it with the stored address
  for:
  - evidence-2
  - what
- id: setters
  source: '0x21819da7afa4089217c62f1d971fb1397b1f50e4'
  file: contracts/Serums.sol
  lines:
  - 143
  - 161
  has: function setWlStatus(bool status) external onlyOwner{
  says: the owner's setters (lines 143-161) set the mutant contract, base URI, sale flags and prices; none sets
    the signer
  for:
  - action
  - justification
  - what
- id: nosetter
  selector: '0x21819da7afa4089217c62f1d971fb1397b1f50e4'
  fn: setSigner(address)
  absent: true
  says: the runtime code has no setSigner(address)
  for:
  - action
  - justification
- id: noproxy
  storage: '0x21819da7afa4089217c62f1d971fb1397b1f50e4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - action
  - justification
- id: signer-slot
  storage: '0x21819da7afa4089217c62f1d971fb1397b1f50e4'
  slot: 21
  is: '0x136e0565d7effd84f652de7d6f93a5b7c7a54426'
  says: storage slot 21 holds the signer address
  for:
  - evidence-3
- id: signer-eoa
  code: '0x136e0565d7effd84f652de7d6f93a5b7c7a54426'
  is: empty
  says: the signer's account has no code at the block
  for:
  - evidence-3
  - what
- id: flags
  storage: '0x21819da7afa4089217c62f1d971fb1397b1f50e4'
  slot: 22
  is: '0xcd1b13d61574458ad4c3f4233a950146e03ab61c'
  says: 'slot 22 holds the mutant contract and zero above it: both sale flags sharing it are false'
  for:
  - what
- id: owner
  call: '0x21819da7afa4089217c62f1d971fb1397b1f50e4'
  fn: owner()(address)
  is: '0xad9cb67d6c95a4b594438da20aa94da26059e041'
  says: the owner of the setters
  for:
  - what
- id: owner-eoa
  nonce: '0xad9cb67d6c95a4b594438da20aa94da26059e041'
  min: 1075
  says: the owner is an account that has sent 1,075 transactions, so it is live
  for:
  - what
- id: signer-nonce
  nonce: '0x136e0565d7effd84f652de7d6f93a5b7c7a54426'
  min: 1134
  says: the signer's account has sent 1,134 transactions
  for:
  - evidence-3
- id: "who-sends"
  source: "0x21819da7afa4089217c62f1d971fb1397b1f50e4"
  file: "contracts/Serums.sol"
  line: 91
  has: "_mintBatch(msg.sender,serumIds,claimAmounts,\"\");"
  says: "batchClaim acts for its sender: minters send it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-21819da7, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Serums mint signer key cannot be replaced if its account takes real code. Serums mints on a signature
    from one signer address, fixed where the contract declares it. If that account takes real code, signed claims
    and whitelist mints stop; an EIP-7702 delegation keeps working. The sales are closed at the block; the owner
    can reopen them. Keep the signer key''s account on a plain key or an EIP-7702 delegation; Serums cannot replace
    the key, a INFORMATIONAL PQ-17 (confirmed), moved from the old entry. Refuter agree. Reader (overnight rule):
    whose set to null (no check shows whose money it is).'
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: INFORMATIONAL holds: signed claims and whitelist mints stop, both sales closed, nothing is held; the owner's airdrop mints without a signature; signer fixed, so third-party."
  claims: "130b947eca09a18da303c86c51aa3a7d02b3d1f0fc5557bef5b143ecb2738f9b"
related: []
---

## What happens

Serums mints on a signature from one signer address, fixed where the contract declares it. If that account takes real code, signed claims and whitelist mints stop. Minters cannot make it vouch; an EIP-7702 delegation keeps working. The sales are closed at the block; the owner can reopen them.

## Evidence

- [batchClaim](https://etherscan.io/address/0x21819da7afa4089217c62f1d971fb1397b1f50e4#code) recovers the signer with ECDSA and rejects any other address.
- [whitelistMint](https://etherscan.io/address/0x21819da7afa4089217c62f1d971fb1397b1f50e4#code) compares its recovered signer with the same stored address.
- The [signer](https://etherscan.io/address/0x136e0565d7effd84f652de7d6f93a5b7c7a54426) has no code at the block and has sent 1,134 transactions.

## Reviewer notes

### Mechanism

Serums.sol line 46 declares `address private signer = 0x136E...4426;` and storage slot 21 holds it. batchClaim (lines 80-92) and whitelistMint (lines 103-114) recover the signer of a hash with ECDSA (lines 83, 106) and revert with NotAuthorized unless it equals `signer`. I read the whole file: no function other than the declaration writes `signer`; the owner's setters (lines 143-161) set the mutant contract, base URI, sale flags and prices; no ERC-1271 branch exists. The contract is not a proxy (EIP-1967 slot empty, no delegatecall) and has no upgrade function, so the key is fixed for good. If the signer's account took real code under EIP-8151, ecrecover would return nothing for it and both signed paths would revert for everyone. Amended text: minters need the key's signature and lose the signed mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a setter for the signer: none in lines 71-174; the selector setSigner(address) is absent from the runtime code.
- Ruled out: an ERC-1271 path: both recoveries (lines 83, 106) compare the address directly.
- Ruled out: a direct path for the same act: publicMint and ogBuy buy at other prices (ogBuy needs a prior batchClaim); the owner's airdrop (line 71) mints without a signature, within the caps. Whitelist sale and public sale are both closed at the block (slot 22 holds no flag).
- Ruled out: signer state: no code at the block, so the key still counts today; the contract holds 0 ETH and no priced token.
- Ruled out: signature-rechecked (PQ-15): holders of unused whitelist or claim signatures lose them if the signer migrates, but nothing is paid before the mint, so I judged them not to have acted on it. The reader may weigh this.
- Ruled out: fixed gas, sender gas limits: no precompile call with a fixed gas amount; the signer has no code, so nothing fails under the change today.
- Ruled out: who holds the signer key and how many signatures are unused: not shown by anything I can read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
