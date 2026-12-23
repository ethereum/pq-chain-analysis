---
id: tokenusd-46e36d8d-signed-shortcut-lost
format: 2
title: TokenUSD holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x46e36d8d9704638079514a02389f30608bb32b7b'
  name: TokenUSD
  code: verified
  code_url: https://etherscan.io/address/0x46e36d8d9704638079514a02389f30608bb32b7b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9827ec2bcb8d0bcdcec8ac2a5f3863b5afe407ac'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-recover
  source: '0x46e36d8d9704638079514a02389f30608bb32b7b'
  file: ERC20Permit.sol
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signature's signer with ECDSA
  for:
  - evidence-1
  - what
- id: permit-check
  source: '0x46e36d8d9704638079514a02389f30608bb32b7b'
  file: ERC20Permit.sol
  lines:
  - 60
  - 64
  has: if (signer != owner) {
  says: permit reverts unless the recovered address is the holder named in the call, then sets that holder's allowance
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover-call
  source: '0x46e36d8d9704638079514a02389f30608bb32b7b'
  file: ECDSA.sol
  lines:
  - 148
  - 151
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile and treats a failed recovery as no signer
  for:
  - what
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: under EIP-8151 ecrecover returns empty output for an account with real code and still recovers a 7702 delegation
  for:
  - what
- id: approve
  source: '0x46e36d8d9704638079514a02389f30608bb32b7b'
  file: ERC20.sol
  lines:
  - 120
  - 124
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: approve sets the message sender's own allowance directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x46e36d8d9704638079514a02389f30608bb32b7b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - evidence-1
- id: no-1271-legacy
  selector: '0x46e36d8d9704638079514a02389f30608bb32b7b'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - notes
- id: permit-fn
  selector: '0x46e36d8d9704638079514a02389f30608bb32b7b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the permit function
  for:
  - notes
- id: supply
  call: '0x46e36d8d9704638079514a02389f30608bb32b7b'
  fn: totalSupply()(uint256)
  is: '17000000000000000000000000'
  says: 17,000,000 tokens (18 decimals) exist at the block
  for:
  - evidence-3
  - whose
- id: owner
  call: '0x46e36d8d9704638079514a02389f30608bb32b7b'
  fn: owner()(address)
  is: '0x9827ec2bcb8d0bcdcec8ac2a5f3863b5afe407ac'
  says: the owner key that can mint and blacklist is this address
  for:
  - evidence-3
  - whose
- id: owner-balance
  call: '0x46e36d8d9704638079514a02389f30608bb32b7b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9827ec2bcb8d0bcdcec8ac2a5f3863b5afe407ac'
  is: '16820988000000000000000000'
  says: the owner address holds 16,820,988 USDT of the supply
  for:
  - evidence-3
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-46e36d8d, the row's refuter
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-152, the reader who settled the row (also its author)
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: a check cannot settle it.'
- who: "reader-152"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers a plain ECDSA signature matched to the holder with no ERC-1271 path, the direct approve succeeds from an account with code, and the supply and balance checks re-ran ok at the block"
  claims: "4dc2698c1ab448648163b027b472527db55643c62bc58728b1a88cc0b3a7684a"
related: []
---

## What happens

A holder sets a spending allowance by calling approve, or by a permit signature that recovers to the holder named in the call. Under EIP-8151 a holder whose account takes real code loses permit, which reverts; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x46e36d8d9704638079514a02389f30608bb32b7b#code) sets the allowance only when ECDSA recovers the holder named in the call.
- [approve](https://etherscan.io/address/0x46e36d8d9704638079514a02389f30608bb32b7b#code) sets the message sender's own allowance directly, with no signature.
- [The token](https://etherscan.io/address/0x46e36d8d9704638079514a02389f30608bb32b7b#readContract) has 17,000,000 USDT in supply; its owner address holds 16,820,988 USDT of it and other addresses hold the rest.

## Reviewer notes

### Mechanism

TokenUSD inherits OpenZeppelin v5 ERC20Permit and overrides no signed path. permit (ERC20Permit.sol, lines 42-65) checks the deadline, hashes the EIP-712 permit struct with the holder's next nonce, and recovers the signer with ECDSA.recover, which calls the ecrecover precompile with all remaining gas (ECDSA.sol, line 148) and treats a failed recovery as no address (lines 149-151). It reverts unless the recovered address equals the holder named in the call (lines 60-62), then sets that holder's allowance (line 64). Under EIP-8151 the precompile returns empty output when the recovered account holds real code and still recovers an EIP-7702 delegation indicator, so permit reverts for a holder whose account takes real code. approve (ERC20.sol, lines 120-124) sets the message sender's allowance with no signature, so the same act stays open by a direct call. The amended EIP-8151 covers this token: a holder calling permit from its own account can vouch for the signature, approve was never lost, and no funds leave either path by a 2,300-gas transfer. At block 26,438,999 the token has a 17,000,000 USDT supply; the owner address 0x9827ec2bcb8d0bcdcec8ac2a5f3863b5afe407ac, the only account that can mint and blacklist, holds 16,820,988 USDT and other addresses hold 179,012 USDT.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: permit has none (ERC20Permit.sol, lines 42-65) and the deployed code holds neither isValidSignature selector.
- Ruled out: a failure with nobody migrating: the recovery runs with all remaining gas and no fixed gas amount, so only a holder's own move to real code stops permit.
- Ruled out: a second signed path: the only recovery in the verified source is permit's; mint, blacklist and unblacklist take no signature.
- Ruled out: implementation code unused on its own: the address is not a proxy and the 17,000,000 USDT supply sits in holders' accounts at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
