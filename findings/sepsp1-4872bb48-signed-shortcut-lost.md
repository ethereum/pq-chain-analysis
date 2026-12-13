---
id: sepsp1-4872bb48-signed-shortcut-lost
format: 2
title: sePSP1 holders whose accounts take real code lose permit and delegateBySig
status: confirmed
severity: INFORMATIONAL
justification: Only signed approvals and delegations stop for a holder with real code; direct calls still do the
  same.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4872bb4803b8d50c0b4892dc593956904e5e9b12'
  name: sePSP1
  code: verified
  code_url: https://etherscan.io/address/0x4872bb4803b8d50c0b4892dc593956904e5e9b12#code
  copies: 2
  family: 2617be76e20a351dd4e73d839f22e6fc
  upgradeable: 'no'
  admin: '0x0cffb73d2d81a6fdad1ec77d52f09166658efd9a'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to use approve and delegate instead of permit and delegateBySig once their accounts take real
  code.
evidence_level: source
checks:
- id: permit-recover
  source: '0x4872bb4803b8d50c0b4892dc593956904e5e9b12'
  file: openzeppelin-solidity/contracts/token/ERC20/extensions/draft-ERC20Permit.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-eq
  source: '0x4872bb4803b8d50c0b4892dc593956904e5e9b12'
  file: openzeppelin-solidity/contracts/token/ERC20/extensions/draft-ERC20Permit.sol
  line: 65
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the holder named in the call
  for:
  - evidence-1
  - what
- id: delegatesig-recover
  source: '0x4872bb4803b8d50c0b4892dc593956904e5e9b12'
  file: openzeppelin-solidity/contracts/token/ERC20/extensions/ERC20Votes.sol
  line: 142
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - evidence-2
  - justification
  - what
- id: delegatesig-act
  source: '0x4872bb4803b8d50c0b4892dc593956904e5e9b12'
  file: openzeppelin-solidity/contracts/token/ERC20/extensions/ERC20Votes.sol
  line: 149
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates the recovered signer's votes
  for:
  - evidence-2
- id: approve
  source: '0x4872bb4803b8d50c0b4892dc593956904e5e9b12'
  file: openzeppelin-solidity/contracts/token/ERC20/ERC20.sol
  lines:
  - 136
  - 138
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: delegate
  source: '0x4872bb4803b8d50c0b4892dc593956904e5e9b12'
  file: openzeppelin-solidity/contracts/token/ERC20/extensions/ERC20Votes.sol
  lines:
  - 126
  - 127
  has: _delegate(_msgSender(), delegatee);
  says: delegate delegates the caller's own votes without a signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: no-1271
  bytecode: '0x4872bb4803b8d50c0b4892dc593956904e5e9b12'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0x4872bb4803b8d50c0b4892dc593956904e5e9b12'
  has: 0b135d3f
  absent: true
  says: the code holds no shifted form of the ERC-1271 selector
  for:
  - evidence-1
  - what
- id: deposit-mint
  source: '0x4872bb4803b8d50c0b4892dc593956904e5e9b12'
  file: contracts/2.0/utils/TimeLockedERC20.sol
  line: 128
  has: _mint(msg.sender, _assetAmount);
  says: tokens are minted to the depositor for the PSP it deposits
  for:
  - whose
- id: supply
  call: '0x4872bb4803b8d50c0b4892dc593956904e5e9b12'
  fn: totalSupply()(uint256)
  is: '0'
  says: no sePSP1 exists at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4872bb48, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-73, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: sePSP1 (Social Escrowed PSP): a standalone contract with its own state. permit and delegateBySig
    compare the ECDSA-recovered signer with the holder, with no ERC-1271 path; a holder whose account takes real
    code loses them but can still approve and delegate directly. PQ-19, INFORMATIONAL. The refuter agreed; after
    the pre-filing check, the claim that nothing was ever minted (read from a wrong storage slot) was replaced by
    what totalSupply shows: no sePSP1 exists at the block. The card was corrected after its refuter answered.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and delegateBySig recover with ECDSA (draft-ERC20Permit.sol:64-65, ERC20Votes.sol:142-149); approve and delegate act for the caller; no 1271 selector; supply 0"
  claims: "0777f0e6dbf037b75c05dbb7f466c5ce7b29f96f5b68fc95e7aa153dc10349d6"
related: []
---

## What happens

The sePSP1 token lets a holder approve a spender and delegate votes with an ECDSA signature, or by direct approve and delegate calls. A holder whose account takes real code loses the signed paths; an EIP-7702 delegation keeps working. No sePSP1 exists at this address at the block.

## Evidence

- [permit](https://etherscan.io/address/0x4872bb4803b8d50c0b4892dc593956904e5e9b12#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [delegateBySig](https://etherscan.io/address/0x4872bb4803b8d50c0b4892dc593956904e5e9b12#code) recovers the signer with ECDSA and delegates that signer's votes.
- [approve and delegate](https://etherscan.io/address/0x4872bb4803b8d50c0b4892dc593956904e5e9b12#code) act for the caller and take no signature.

## Reviewer notes

### Mechanism

permit (draft-ERC20Permit.sol, line 49) builds the EIP-712 digest, recovers the signer on line 64 and requires it to equal the named holder on line 65 before setting the allowance. approve (ERC20.sol, line 136) sets the caller's own allowance. delegateBySig (ERC20Votes.sol, line 133) recovers the signer on line 142 and delegates that signer's votes on line 149; delegate (line 126) delegates the caller's votes. Neither ERC-1271 selector appears in the runtime code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. The token is minted 1:1 for PSP deposited by the caller (TimeLockedERC20.sol, lines 121-131). At the block, totalSupply is 0, the contract holds no PSP and no ETH, and it is not paused.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: neither 1626ba7e nor 0b135d3f is in the runtime code.
- Ruled out: a gas fault: the recovery goes through OpenZeppelin ECDSA.recover, which forwards all gas; no replay of this code fails under EIP-8151 alone (the dossier lists none).
- Ruled out: depositWithPermit calls permit on the PSP token, another contract; that path is PSP's own issue, not this token's.
- Ruled out: unused implementation: the address is not a proxy implementation; it is a standalone token whose deposit is open (not paused), though no deposit has happened yet.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
