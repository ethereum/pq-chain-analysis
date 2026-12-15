---
id: nounstoken-30c0420d-signed-shortcut-lost
format: 2
title: sunouns holders whose accounts take real code lose signed vote delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; delegate still works
  directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x30c0420d0221cfec35c7e3a215caf5c4e61198f7'
  name: NounsToken
  code: verified
  code_url: https://etherscan.io/address/0x30c0420d0221cfec35c7e3a215caf5c4e61198f7#code
  copies: 2
  family: 9295d80f4d4dc574e839e3281556ccd3
  upgradeable: 'no'
  admin: '0x5258a8204765d5bd4632ebd2a333c58546b3dd25'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that delegateBySig stops once their account takes real code; a direct delegate call keeps working.
evidence_level: source
checks:
- id: sig
  source: '0x30c0420d0221cfec35c7e3a215caf5c4e61198f7'
  file: contracts/base/ERC721Checkpointable.sol
  lines:
  - 126
  - 144
  has: return _delegate(signatory, delegatee);
  says: delegateBySig delegates the votes of the recovered signatory, guarded only by its nonce and the expiry
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x30c0420d0221cfec35c7e3a215caf5c4e61198f7'
  file: contracts/base/ERC721Checkpointable.sol
  line: 139
  has: address signatory = ecrecover(digest, v, r, s);
  says: the signer is recovered with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x30c0420d0221cfec35c7e3a215caf5c4e61198f7'
  file: contracts/base/ERC721Checkpointable.sol
  lines:
  - 112
  - 115
  has: return _delegate(msg.sender, delegatee);
  says: delegate moves the caller's own votes with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x30c0420d0221cfec35c7e3a215caf5c4e61198f7'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x30c0420d0221cfec35c7e3a215caf5c4e61198f7'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: name
  call: '0x30c0420d0221cfec35c7e3a215caf5c4e61198f7'
  fn: name()(string)
  is: sunouns
  says: the token's on-chain name is sunouns
  for:
  - what
- id: supply
  call: '0x30c0420d0221cfec35c7e3a215caf5c4e61198f7'
  fn: totalSupply()(uint256)
  is: '12'
  says: 12 tokens exist at the block
  for:
  - what
- id: own0
  call: '0x30c0420d0221cfec35c7e3a215caf5c4e61198f7'
  fn: ownerOf(uint256)(address)
  args:
  - 0
  is: '0x0BC3807Ec262cB779b38D65b38158acC3bfedE10'
  says: token 0 is held by the noundersDAO address
  for:
  - notes
- id: own1
  call: '0x30c0420d0221cfec35c7e3a215caf5c4e61198f7'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  is: '0xfe19796B4133A0D442C9B7EAb82A4b7fDBF19A66'
  says: token 1 is held by another account
  for:
  - notes
- id: own11
  call: '0x30c0420d0221cfec35c7e3a215caf5c4e61198f7'
  fn: ownerOf(uint256)(address)
  args:
  - 11
  is: '0x8d4218f978B3BFe50a3dE949B5A477f09FE91855'
  says: token 11 is held by the minter
  for:
  - notes
- id: minter
  call: '0x30c0420d0221cfec35c7e3a215caf5c4e61198f7'
  fn: minter()(address)
  is: '0x8d4218f978B3BFe50a3dE949B5A477f09FE91855'
  says: the minter address
  for:
  - notes
- id: paused
  call: '0x8d4218f978b3bfe50a3de949b5a477f09fe91855'
  fn: paused()(bool)
  is: 'false'
  says: the minter is not paused
  for:
  - notes
- id: safe
  call: '0x5258a8204765d5bd4632ebd2a333c58546b3dd25'
  fn: VERSION()(string)
  is: 1.3.0
  says: the owner is a Safe 1.3.0
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x30c0420d0221cfec35c7e3a215caf5c4e61198f7'
  is: '0'
  says: the contract holds no ETH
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
- who: r-30c0420d, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-118, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 notice, INFORMATIONAL (was LOW); NounsToken copy in use (12 tokens), delegateBySig recovers
    with ecrecover only, delegate() stays; path live; refuter agrees'
- who: "reader-118"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: delegateBySig recovers via ecrecover (ERC721Checkpointable.sol:139) with no ERC-1271 branch; delegate (:112) does the same _delegate act directly, which fits PQ-19; token live (supply 12), no gate."
  claims: "1053d5d9eb3e1b771acfda26109ce9894ea37f2c4ddf0e66ce66f1aae0a2f6af"
related: []
---

## What happens

The sunouns NFT lets a holder delegate its votes with an ECDSA-signed message or with a direct delegate call; 12 tokens exist. A holder whose account takes real code can no longer delegate by signature; an EIP-7702 delegation keeps working.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x30c0420d0221cfec35c7e3a215caf5c4e61198f7#code) moves the votes of whoever the ECDSA signature recovers to; the code never asks the holder's account.
- [delegate](https://etherscan.io/address/0x30c0420d0221cfec35c7e3a215caf5c4e61198f7#code) moves the caller's own votes without a signature.

## Reviewer notes

### Mechanism

delegateBySig (contracts/base/ERC721Checkpointable.sol, lines 126-144) builds an EIP-712 digest, recovers the signatory with ecrecover (line 139), requires it non-zero, its nonce to match and the expiry not passed, then calls _delegate(signatory, delegatee). delegate (lines 112-115) calls _delegate(msg.sender, delegatee) with no signature. Neither isValidSignature selector is in the runtime code. Under EIP-8151 the recovery returns no address for an account with real code, so delegateBySig reverts for it; a 7702-delegated account still recovers. The only guards on the signed path are the per-signer nonce and the signed expiry: no pause or stored flag, so the path is live at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in the runtime code, and delegateBySig has no such branch (lines 126-144).
- Ruled out: a retired or unused address: totalSupply is 12 at the block and the tokens are held by different accounts (token 0 by the noundersDAO address, token 1 by another account, token 11 by the minter); the address is in use as a live token. The one other address that runs the same code (same deployer) is its own row if in use.
- Ruled out: a pause or stored guard on the signed path: delegateBySig checks only the signer's nonce and the signed expiry; no owner function touches it. Owner is a Safe 1.3.0 (1-of-1) and controls only minter, descriptor, seeder, renderer and contract URI.
- Ruled out: minting: the minter (an auction house, not paused) holds token 11 in an auction that ended in November 2022 and is not settled; this does not touch the signed path.
- Ruled out: another signed function: ecrecover appears only in delegateBySig in the verified source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
