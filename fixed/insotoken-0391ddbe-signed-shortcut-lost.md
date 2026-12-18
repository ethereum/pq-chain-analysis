---
id: insotoken-0391ddbe-signed-shortcut-lost
format: 2
title: INSO token holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0391ddbeaa28e720b80a46b5770c77ba787abf54'
  name: InSoToken
  code: verified
  code_url: https://etherscan.io/address/0x0391ddbeaa28e720b80a46b5770c77ba787abf54#code
  copies: 3
  family: e41ddb8ce9b09575a847a74587d710bb
  upgradeable: 'no'
  admin: '0x509e0580f9d6fe6e4a6e33fc843a908bf4137be7'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set INSO allowances with approve, not permit, once the owner's account takes real code; an EIP-7702 delegation
  keeps permit.
evidence_level: source
checks:
- id: recover
  source: '0x0391ddbeaa28e720b80a46b5770c77ba787abf54'
  file: InSoToken.sol
  line: 2253
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - evidence-1
  - what
- id: permit
  source: '0x0391ddbeaa28e720b80a46b5770c77ba787abf54'
  file: InSoToken.sol
  lines:
  - 2253
  - 2258
  has: if (signer != owner) {
  says: permit reverts unless the recovered address is the holder named in the call, then sets that holder's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x0391ddbeaa28e720b80a46b5770c77ba787abf54'
  file: InSoToken.sol
  lines:
  - 440
  - 444
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x0391ddbeaa28e720b80a46b5770c77ba787abf54'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0x0391ddbeaa28e720b80a46b5770c77ba787abf54'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - what
- id: owner
  call: '0x0391ddbeaa28e720b80a46b5770c77ba787abf54'
  fn: owner()(address)
  is: '0x509e0580f9d6fe6e4a6e33fc843a908bf4137be7'
  says: the token's owner at the block
  for:
  - action
  - evidence-3
  - what
- id: owner-code
  code: '0x509e0580f9d6fe6e4a6e33fc843a908bf4137be7'
  is: empty
  says: the owner's account has no code
  for:
  - what
- id: supply
  call: '0x0391ddbeaa28e720b80a46b5770c77ba787abf54'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: 1,000,000,000 tokens (18 decimals) exist at the block
  for:
  - evidence-3
  - what
- id: owner-balance
  call: '0x0391ddbeaa28e720b80a46b5770c77ba787abf54'
  fn: balanceOf(address)(uint256)
  args:
  - '0x509e0580f9d6fe6e4a6e33fc843a908bf4137be7'
  is: '1000000000000000000000000000'
  says: the owner holds the whole supply
  for:
  - action
  - evidence-3
  - what
- id: owner-permit-nonce
  call: '0x0391ddbeaa28e720b80a46b5770c77ba787abf54'
  fn: nonces(address)(uint256)
  args:
  - '0x509e0580f9d6fe6e4a6e33fc843a908bf4137be7'
  is: 0
  says: the owner has never used permit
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
- who: r-0391ddbe, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-149, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: InSoToken (INSO): OpenZeppelin 5 permit accepts only the holder''s ECDSA signature, beside a direct
    approve: PQ-19, INFORMATIONAL. The owner, an account without code, holds all 1,000,000,000 tokens at the block.
    Two other addresses run this code, unnamed (copy hunt). whose left empty at $0 (reader correction). Refuter
    agreed.'
- who: "reader-149"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit accepts only ECDSA.recover == owner (InSoToken.sol:2253-2258), approve sets the caller's allowance directly (440-444), no 1271 selector; owner/supply/balance reads match"
  claims: "7d0853d5390b28d1fb6b61f17c4ca73f56c7590ef95e25089f8c7365313aa71d"
related: []
---

## What happens

The INSO token sets an allowance by approve, or by permit when ECDSA recovers the holder. A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation keeps working. Its owner, an account without code, holds all 1,000,000,000 tokens.

## Evidence

- [permit](https://etherscan.io/address/0x0391ddbeaa28e720b80a46b5770c77ba787abf54#code) sets the allowance only when ECDSA recovers the holder named in the call.
- [approve](https://etherscan.io/address/0x0391ddbeaa28e720b80a46b5770c77ba787abf54#code) sets the caller's own allowance directly, with no signature.
- [The token](https://etherscan.io/address/0x0391ddbeaa28e720b80a46b5770c77ba787abf54#readContract) has 1,000,000,000 tokens in supply, all held by its owner.

## Reviewer notes

### Mechanism

InSoToken inherits OpenZeppelin v5 ERC20, ERC20Burnable, Ownable and ERC20Permit and overrides none of them; its constructor mints 1,000,000,000 tokens to the deployer, who becomes owner. permit (lines 2236-2259) checks the deadline, hashes the EIP-712 permit with the holder's next nonce, recovers the signer with ECDSA.recover, which calls ecrecover with all remaining gas (line 1005), reverts unless the signer equals the owner argument, and sets that owner's allowance. There is no ERC-1271 branch. approve (lines 440-444) sets the caller's own allowance with no signature, so a holder whose account takes real code sets the same allowance by a direct call. The contract owner has no token powers beyond Ownable's own transfer and renounce; there is no mint after construction. At block 26,438,999 owner() is 0x509e...7be7, an account without code, and it holds the whole supply; its permit nonce is 0.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: permit has none (lines 2236-2259) and the runtime code holds neither isValidSignature selector.
- Ruled out: a failure with nobody migrating: ecrecover is called with all remaining gas (line 1005), no fixed gas amount.
- Ruled out: implementation code unused on its own: the address is not a proxy and its constructor minted the supply here, which its owner holds at the block.
- Ruled out: a second signed path: permit is the only function that recovers a signature.

### Questions

- The study's scan counts two other addresses running this code, one of them by the same deployer, and the dossier names neither. Is this address a retired copy of a token whose live copy is elsewhere? Its whole supply sits with its owner and the dossier records no call to it in the 90 days to the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
