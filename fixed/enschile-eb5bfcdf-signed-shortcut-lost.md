---
id: enschile-eb5bfcdf-signed-shortcut-lost
format: 2
title: ENSCHILE holders whose accounts take real code lose the token's signed paths
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until a holder's account takes real code, and approve and delegate still do the same
  acts without one.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeb5bfcdf6fdfd298c6bf8cad26d84f5e2cc8bcb1'
  name: ENSCHILE
  project: enschile
  code: verified
  code_url: https://etherscan.io/address/0xeb5bfcdf6fdfd298c6bf8cad26d84f5e2cc8bcb1#code
  copies: 2
  family: 4dcd2ed6090593fc09d557ec86459bc4
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit and delegateBySig stop once their account takes real code; approve, delegate and
  an EIP-7702 delegation work.
evidence_level: source
checks:
- id: token-code
  code: '0xeb5bfcdf6fdfd298c6bf8cad26d84f5e2cc8bcb1'
  is: contract
  bytes: 9324
  says: the token's runtime code at the block, the code the verified source compiles to
  for:
  - evidence-1
- id: permit-recover
  source: '0xeb5bfcdf6fdfd298c6bf8cad26d84f5e2cc8bcb1'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signature of the EIP-712 permit with ECDSA
  for:
  - evidence-1
  - what
- id: permit-owner
  source: '0xeb5bfcdf6fdfd298c6bf8cad26d84f5e2cc8bcb1'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 60
  - 64
  has: if (signer != owner) {
  says: permit reverts unless the recovered address is the holder named in the call, then sets that holder's allowance
  for:
  - evidence-1
  - justification
  - what
- id: delegsig-recover
  source: '0xeb5bfcdf6fdfd298c6bf8cad26d84f5e2cc8bcb1'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  lines:
  - 154
  - 161
  has: _delegate(signer, delegatee);
  says: delegateBySig recovers the signature with ECDSA and delegates the recovered signer's votes
  for:
  - evidence-1
  - what
- id: ecdsa-precompile
  source: '0xeb5bfcdf6fdfd298c6bf8cad26d84f5e2cc8bcb1'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the precompile call EIP-8151 empties when the recovered account has real code
  for:
  - justification
  - what
- id: ecdsa-revert
  source: '0xeb5bfcdf6fdfd298c6bf8cad26d84f5e2cc8bcb1'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 160
  - 163
  has: _throwError(error, errorArg);
  says: a signature that recovers nothing makes permit and delegateBySig revert
  for:
  - what
- id: approve-direct
  source: '0xeb5bfcdf6fdfd298c6bf8cad26d84f5e2cc8bcb1'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 120
  - 122
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: delegate-direct
  source: '0xeb5bfcdf6fdfd298c6bf8cad26d84f5e2cc8bcb1'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  lines:
  - 135
  - 137
  has: _delegate(account, delegatee);
  says: delegate gives the caller's own votes to a delegatee without a signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: no-1271
  selector: '0xeb5bfcdf6fdfd298c6bf8cad26d84f5e2cc8bcb1'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0xeb5bfcdf6fdfd298c6bf8cad26d84f5e2cc8bcb1'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xeb5bfcdf6fdfd298c6bf8cad26d84f5e2cc8bcb1'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the permit function
  for:
  - action
  - what
- id: delegsig-fn
  selector: '0xeb5bfcdf6fdfd298c6bf8cad26d84f5e2cc8bcb1'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the delegateBySig function
  for:
  - action
  - what
- id: approve-fn
  selector: '0xeb5bfcdf6fdfd298c6bf8cad26d84f5e2cc8bcb1'
  fn: approve(address,uint256)
  says: the deployed code has the direct approve
  for:
  - evidence-3
- id: delegate-fn
  selector: '0xeb5bfcdf6fdfd298c6bf8cad26d84f5e2cc8bcb1'
  fn: delegate(address)
  says: the deployed code has the direct delegate
  for:
  - evidence-3
- id: supply
  call: '0xeb5bfcdf6fdfd298c6bf8cad26d84f5e2cc8bcb1'
  fn: totalSupply()(uint256)
  is: 10000000000000000000000000
  says: the token's outstanding supply, 10,000,000 ENSCL
  for:
  - evidence-2
  - what
- id: mint
  logs: '0xeb5bfcdf6fdfd298c6bf8cad26d84f5e2cc8bcb1'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 23778534
  to: 23778534
  count: 1
  has: 9a75ed8e1e592c2e2b0d3eddee8404dcf326a8c5
  says: the token's mint at creation sent the whole supply to the address whose balance the card reads
  for:
  - evidence-2
  - what
- id: holder-balance
  call: '0xeb5bfcdf6fdfd298c6bf8cad26d84f5e2cc8bcb1'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9a75ed8e1e592c2e2b0d3eddee8404dcf326a8c5'
  is: 6500000000000000000000000
  says: the address that received the mint holds 6,500,000 ENSCL at the block
  for:
  - evidence-2
  - what
- id: holder-code
  code: '0x9a75ed8e1e592c2e2b0d3eddee8404dcf326a8c5'
  is: delegation
  bytes: 23
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: that holder's account holds an EIP-7702 delegation, which EIP-8151 still recovers
  for:
  - evidence-2
- id: holder-nonce
  call: '0xeb5bfcdf6fdfd298c6bf8cad26d84f5e2cc8bcb1'
  fn: nonces(address)(uint256)
  args:
  - '0x9a75ed8e1e592c2e2b0d3eddee8404dcf326a8c5'
  is: 0
  says: that holder has never used permit or a signed delegation (one nonce counter serves both)
  for:
  - notes
- id: team
  source: '0xeb5bfcdf6fdfd298c6bf8cad26d84f5e2cc8bcb1'
  file: contracts/enschile.sol
  line: 12
  has: https://enschile.com
  says: the token's verified source carries the project's enschile.com site and socials
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0xeb5bfcdf, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-123, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ENSCHILE, a live OpenZeppelin ERC20 with permit and signed delegation: both recover with ECDSA
    and no ERC-1271 path exists in the code, so a holder whose account takes real code loses permit and delegateBySig
    while approve, delegate and an EIP-7702 delegation keep working. PQ-19 (signed-shortcut-lost) re-rated LOW to
    INFORMATIONAL as a migration notice. Live: 10,000,000 ENSCL outstanding, with the address that received the
    whole mint still holding 6,500,000 and already carrying an EIP-7702 delegation, which EIP-8151 still recovers
    - its signed paths survive until it takes real code. The card makes no activity claim (the old row''s 90-day
    figure has no data behind it); the enschile project slug rests on the source''s own site and social lines. The
    row''s second same-code copy is named in no table, so the card covers this address alone. Author and refuter
    agree; no correction was needed.'
- who: "reader-123"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims match verified source: permit and delegateBySig recover via the ecrecover precompile, no ERC-1271 path exists, approve and delegate remain, no pause, owner or duplicate; checks re-ran ok."
  claims: "f7385e7439f4f349974d2d2a6e9a18198cf25f16e5eb470d1091e20ee522b786"
related: []
---

## What happens

The ENSCHILE token lets a holder set an allowance or delegate votes by signature or by direct call. A holder whose account takes real code loses the signed paths; approve, delegate and an EIP-7702 delegation keep working. 10 million ENSCL are outstanding, about 6.5 million at the mint recipient.

## Evidence

- [permit](https://etherscan.io/address/0xeb5bfcdf6fdfd298c6bf8cad26d84f5e2cc8bcb1#code) recovers each signature with ECDSA and requires the holder named in the call; neither ERC-1271 selector is in the runtime code.
- [The token](https://etherscan.io/address/0xeb5bfcdf6fdfd298c6bf8cad26d84f5e2cc8bcb1#readContract) has 10,000,000 ENSCL outstanding, about 6,500,000 at the address that received the mint, whose account holds an EIP-7702 delegation.
- [approve and delegate](https://etherscan.io/address/0xeb5bfcdf6fdfd298c6bf8cad26d84f5e2cc8bcb1#code) do the same acts from the caller with no signature.

## Reviewer notes

### Mechanism

ENSCHILE is a plain OpenZeppelin v5 ERC20 with ERC20Permit, ERC20Votes, ERC20Burnable and ERC1363; this address is the token itself, not a proxy, with no owner, admin or pause. permit (ERC20Permit.sol, lines 59-64) hashes the EIP-712 permit with the holder's next nonce, recovers the signer with ECDSA.recover and reverts unless it equals the owner named in the call, then sets that holder's allowance. delegateBySig (Votes.sol, lines 154-161) recovers the same way and delegates the recovered signer's votes under that signer's nonce. Both call the ecrecover precompile (ECDSA.sol, line 148) and revert when it fails (line 162). Under EIP-8151 the precompile returns nothing when the recovered account has real code, so both revert for such a holder; an EIP-7702 delegation still recovers, and neither function ever asks the holder's account (neither ERC-1271 selector is in the runtime code). approve (ERC20.sol, lines 120-123) sets the caller's own allowance and delegate (Votes.sol, lines 135-138) gives the caller's own votes, both without a signature. One nonce counter serves permit and delegateBySig, so a zero nonce means the holder used neither. State at block 26,438,999: 10,000,000 ENSCL outstanding, all minted at creation to 0x9a75ed8e1e592c2e2b0d3eddee8404dcf326a8c5, which holds 6,500,000; its account holds a 23-byte EIP-7702 delegation indicator pointing at 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b, and its permit nonce is 0: the signed paths never ran for it.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the runtime code, and permit and delegateBySig never call the holder's account.
- Ruled out: a fixed gas amount before the recovery: both recoveries call the precompile from Solidity with no gas constant, so nothing fails here with nobody migrating, and the dossier records no replay of this address.
- Ruled out: a signature another party holds and checks later: each signature is consumed in the same call that sets the allowance or moves the votes, so this stays a notice.
- Ruled out: a closed path: permit and delegateBySig have no pause, gate or owner switch, and the token has no owner or admin function to change them.
- Ruled out: an unused contract: 10,000,000 ENSCL are outstanding at the block, about 6,500,000 at the address that received the mint.
- Ruled out: the row counts 2 addresses running this code; this card reads this address's own state at the block, and the other copy's state is its own to read.
- Ruled out: a wrong-code read: the runtime code holds the permit, delegateBySig, approve and delegate selectors and neither ERC-1271 selector, matching the verified source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
