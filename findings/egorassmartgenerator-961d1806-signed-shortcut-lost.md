---
id: egorassmartgenerator-961d1806-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose this token's permit
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its own account to real code loses permit; approve still works for it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x961d18060ea56e61b785be02779af451ec1c8619'
  name: EgorasSmartGenerator
  code: verified
  code_url: https://etherscan.io/address/0x961d18060ea56e61b785be02779af451ec1c8619#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6f24c8ade0fa9e348cf75d0ffe82a958d8ea859a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to use approve, not permit, once their account takes real code; an EIP-7702 delegation keeps
  permit.
evidence_level: source
checks:
- id: erc404
  source: '0x961d18060ea56e61b785be02779af451ec1c8619'
  file: contracts/Egostation.sol
  line: 1928
  has: contract EgorasSmartGenerator is Ownable, ERC404 {
  says: the contract is an ERC-404 token (ERC-20 and ERC-721 in one)
  for:
  - what
- id: permit-fn
  source: '0x961d18060ea56e61b785be02779af451ec1c8619'
  file: contracts/Egostation.sol
  line: 742
  has: function permit(
  says: the token has an EIP-2612 permit function
  for:
  - what
- id: ecdsa
  source: '0x961d18060ea56e61b785be02779af451ec1c8619'
  file: contracts/Egostation.sol
  line: 766
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer of the Permit message with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x961d18060ea56e61b785be02779af451ec1c8619'
  file: contracts/Egostation.sol
  line: 790
  has: if (recoveredAddress == address(0) || recoveredAddress != owner_) {
  says: the recovered address must be the owner named in the call, else permit reverts
  for:
  - evidence-1
  - justification
  - what
- id: set-allowance
  source: '0x961d18060ea56e61b785be02779af451ec1c8619'
  file: contracts/Egostation.sol
  line: 794
  has: allowance[recoveredAddress][spender_] = value_;
  says: a valid permit sets the owner's allowance for the spender
  for:
  - what
- id: approve-set
  source: '0x961d18060ea56e61b785be02779af451ec1c8619'
  file: contracts/Egostation.sol
  line: 582
  has: allowance[msg.sender][spender_] = value_;
  says: erc20Approve sets the caller's allowance directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-route
  source: '0x961d18060ea56e61b785be02779af451ec1c8619'
  file: contracts/Egostation.sol
  line: 550
  has: return erc20Approve(spender_, valueOrId_);
  says: approve with an amount (not a token id) goes to erc20Approve
  for:
  - evidence-2
- id: code
  code: '0x961d18060ea56e61b785be02779af451ec1c8619'
  is: contract
  says: the address holds contract code itself (not a delegation)
  for:
  - what
- id: sel-permit
  selector: '0x961d18060ea56e61b785be02779af451ec1c8619'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has permit
  for:
  - notes
- id: sel-approve
  selector: '0x961d18060ea56e61b785be02779af451ec1c8619'
  fn: erc20Approve(address,uint256)
  says: the deployed code has erc20Approve
  for:
  - notes
- id: no-1271
  bytecode: '0x961d18060ea56e61b785be02779af451ec1c8619'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: supply
  call: '0x961d18060ea56e61b785be02779af451ec1c8619'
  fn: erc20TotalSupply()(uint256)
  is: '15000000000000000000000'
  says: 15,000 tokens exist at the block, so there are holders who can sign permits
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
- who: r-961d1806, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-137, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): this ERC-404 token''s permit checks ECDSA
    only against the owner; erc20Approve does the same directly. Live: no guard in contract state, with 15,000 tokens.
    The refuter agreed; the card check accepted.'
- who: "reader-137"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover and requires owner_ (Egostation.sol:766,790), no 1626ba7e in code; erc20Approve sets the same allowance directly (line 582), reached from approve (line 550)"
  claims: "7d4dac808a633fcfee2328ef3ec68ae85201722186c7c06798926d6cd11747c8"
related: []
---

## What happens

This ERC-404 token lets a holder grant an allowance by an ECDSA-signed permit, which anyone can submit. A holder whose account takes real code no longer passes the check; an EIP-7702 delegation keeps working. The holder can still approve by a direct call.

## Evidence

- [permit](https://etherscan.io/address/0x961d18060ea56e61b785be02779af451ec1c8619#code) recovers the signer with ecrecover and requires it to be the named owner; nothing asks a contract signer.
- [erc20Approve](https://etherscan.io/address/0x961d18060ea56e61b785be02779af451ec1c8619#code) sets the same allowance for the caller with no signature.

## Reviewer notes

### Mechanism

permit (lines 742-798) checks the deadline, that the value is not an ERC-721 id and that the spender is nonzero (all arguments), recovers the EIP-712 Permit digest with ecrecover (line 766), consuming nonces[owner] (line 779), reverts unless the result is nonzero and equals owner_ (line 790), and sets allowance[owner][spender] (line 794). No pause, phase, cap or owner flag sits on the path, so it runs whenever the token has holders. The direct twin is erc20Approve (lines 573-587), reached from approve for a non-id value (line 550). The onlyOwner functions are setERC721TransferExempt, transferOwnership and renounceOwnership; none touches permit, nonces or allowance.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: isValidSignature and its selector 0x1626ba7e are absent from the runtime code.
- Ruled out: a proxy or an implementation used elsewhere: all state is set in the constructor (lines 1929-1943) and the address holds the code itself.
- Ruled out: PQ-16: the act (granting an allowance) stays open by a direct call, erc20Approve.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
