---
id: chronavault-486697c1-rotate-signer-before-migrating
format: 2
title: Token claim signer must be replaced before its key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code; the owner can install a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x486697c139e6d3c2d317ee7b007785cec6770eda'
  name: ChronaVault
  code: verified
  code_url: https://etherscan.io/address/0x486697c139e6d3c2d317ee7b007785cec6770eda#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4e85ba0ce9994a790fc145ca52f905aafe46a6c6'
value:
  usd: 45
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Install a new signer with the owner's signer setter before the current signer account moves to real code.
evidence_level: bytecode
checks:
- id: signer
  call: '0x486697c139e6d3c2d317ee7b007785cec6770eda'
  fn: signerAddress()(address)
  is: '0xa35a902e1775ab1f9b8a76ebc6c0510fcb802ef3'
  says: the stored signer is set at the block
  for:
  - justification
  - what
- id: signercode
  code: '0xa35a902e1775ab1f9b8a76ebc6c0510fcb802ef3'
  is: empty
  says: the signer account has no code
  for:
  - notes
- id: owner
  call: '0x486697c139e6d3c2d317ee7b007785cec6770eda'
  fn: owner()(address)
  is: '0x4e85ba0ce9994a790fc145ca52f905aafe46a6c6'
  says: the owner is a set account
  for:
  - action
  - justification
- id: ownernonce
  nonce: '0x4e85ba0ce9994a790fc145ca52f905aafe46a6c6'
  min: 7
  says: the owner account has sent transactions
  for:
  - notes
- id: setter
  selector: '0x486697c139e6d3c2d317ee7b007785cec6770eda'
  fn: setSigner(address)
  says: the code has an owner-only function that replaces the signer
  for:
  - action
  - evidence-1
  - justification
- id: ownable
  bytecode: '0x486697c139e6d3c2d317ee7b007785cec6770eda'
  has: 4f776e61626c653a2063616c6c6572206973206e6f7420746865206f776e6572
  says: the owner functions revert for any other caller
  for:
  - action
- id: claimsel
  selector: '0x486697c139e6d3c2d317ee7b007785cec6770eda'
  fn: claim(bytes,uint256,address,uint256,uint256)
  says: the code has the signed claim function
  for:
  - what
- id: ecrec
  bytecode: '0x486697c139e6d3c2d317ee7b007785cec6770eda'
  has: 60015afa
  says: the code calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x486697c139e6d3c2d317ee7b007785cec6770eda'
  has: 6001546001600160a01b0316
  says: the claim path loads the signer from slot 1 to compare with the recovered address
  for:
  - evidence-1
  - justification
  - what
- id: transfer
  bytecode: '0x486697c139e6d3c2d317ee7b007785cec6770eda'
  has: 63a9059cbb
  says: a matching claim calls transfer on the token
  for:
  - what
- id: no1271
  selector: '0x486697c139e6d3c2d317ee7b007785cec6770eda'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code does not ask ERC-1271
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-486697c1-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: header says Code verified but dossier says unverified: should be bytecode; card does not state
    dormancy (0 txs in 90 days, no activity) (the card was edited after this answer)'
- who: reader-43, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified-looking proxy-free token contract (ChronaVault, verified on re-read): a token is paid
    out only on a signature from one stored signer, which the owner can replace with the owner-only setSigner. Re-rated
    from LOW to INFORMATIONAL PQ-17 (migration notice), a candidate on bytecode evidence. The refuter''s header
    objection was a stale dossier (it read the code as unverified); the dossier is refreshed and the card now carries
    the verified name. Its request to call the contract dormant was declined: no check at the card''s block backs
    dormancy without a wide log read.'
- who: "reader-43"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signed claims compared with a replaceable stored signer EOA fit PQ-17 INFORMATIONAL; every claim is backed by checks that passed, the 7702 note matches the rules, and limits are met."
  claims: "df7a74ffe4d58e179b6edd4ce0943f614f165ddc1a7d79dcf42a47654e94ed44"
related: []
---

## What happens

This contract pays a token amount to the caller of its claim function when the stored signer has signed that claim with ECDSA. If the signer's account moves to real code, its signatures stop recovering and claims fail; an EIP-7702 delegation keeps working.

## Evidence

- [Code](https://etherscan.io/address/0x486697c139e6d3c2d317ee7b007785cec6770eda#code) recovers the claim signature and compares it with the stored signer, which the owner can replace.

## Reviewer notes

### Mechanism

claim (selector 0x7581b832) checks the expiry and two used-claim maps, hashes caller, nonce, token, amount and expiry, recovers the signature with the ecrecover precompile (STATICCALL to 0x01 forwarding all gas) and compares it with the address in storage slot 1 (signerAddress, 0xa35a902e1775ab1f9b8a76ebc6c0510fcb802ef3, an account with no code). On a match it marks the claim used and calls transfer(caller, amount) on the token. setSigner (0x6c19e783) is owner-only (Ownable revert string) and refuses zero; the owner is 0x4e85ba0ce9994a790fc145ca52f905aafe46a6c6, an account with no code that has sent transactions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the runtime code has no isValidSignature selector 0x1626ba7e.
- Ruled out: a fixed gas amount: the precompile call forwards GAS (60015afa).
- Ruled out: a key that is unset: signerAddress returns a nonzero account at the block.

### Questions

- Who holds the signer key (the team's server or another party) is not shown on chain.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
