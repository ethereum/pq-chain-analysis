---
id: contract-49caa54d-rotate-signer-before-migrating
format: 2
title: MonkeyLegends mint signer must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signer's account takes real code; the owner, a live account, can replace it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x49caa54da7c9d09af6fd31b4c76320e7d83813ba'
  code: bytecode
  code_url: https://etherscan.io/address/0x49caa54da7c9d09af6fd31b4c76320e7d83813ba#code
  copies: 2
  family: 071947915935adb80126c9d980404011
  upgradeable: 'no'
  admin: '0x914147a54e7bb4d4ad9e164547ccab68595c4cc0'
value:
  usd: 1624
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setAuthSigner before moving the signer key's account to real code.
evidence_level: bytecode
checks:
- id: mintsel
  selector: '0x49caa54da7c9d09af6fd31b4c76320e7d83813ba'
  fn: mint(uint256,bytes)
  says: the contract has the signed mint
  for:
  - notes
- id: breedsel
  selector: '0x49caa54da7c9d09af6fd31b4c76320e7d83813ba'
  fn: breed(string[],bytes)
  says: the contract has the signed breed
  for:
  - notes
- id: setsel
  selector: '0x49caa54da7c9d09af6fd31b4c76320e7d83813ba'
  fn: setAuthSigner(address)
  says: the contract has a setter for the signer
  for:
  - action
- id: slotload
  bytecode: '0x49caa54da7c9d09af6fd31b4c76320e7d83813ba'
  has: 600b5481516020
  says: the signature paths load the signer from slot 11
  for:
  - what
- id: mintcmp
  bytecode: '0x49caa54da7c9d09af6fd31b4c76320e7d83813ba'
  has: 5b6001600160a01b0316146121c457
  says: mint compares the recovered address with the stored signer and reverts otherwise
  for:
  - evidence-1
  - justification
  - what
- id: breedcmp
  bytecode: '0x49caa54da7c9d09af6fd31b4c76320e7d83813ba'
  has: 5b6001600160a01b03161461153957
  says: breed compares the recovered address with the stored signer and reverts otherwise
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  bytecode: '0x49caa54da7c9d09af6fd31b4c76320e7d83813ba'
  has: 90fd5b600b80547fffffffffffffffffffffffff0000000000000000000000000000000000000000166001600160a01b0383169081179091
  says: after the owner check reverts for others, setAuthSigner writes the new signer to slot 11
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecr
  bytecode: '0x49caa54da7c9d09af6fd31b4c76320e7d83813ba'
  has: 039080840390855afa
  says: the recovery is a STATICCALL with all remaining gas
  for:
  - evidence-1
- id: nouser1271
  selector: '0x49caa54da7c9d09af6fd31b4c76320e7d83813ba'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 path
  for:
  - notes
- id: signer
  call: '0x49caa54da7c9d09af6fd31b4c76320e7d83813ba'
  fn: authSigner()(address)
  is: '0x57ffb13ecca4dfac5e5d81b3512e04b8664f8de6'
  says: the stored signer at the block
  for:
  - what
- id: signercode
  code: '0x57ffb13ecca4dfac5e5d81b3512e04b8664f8de6'
  is: empty
  says: the signer has no code today
  for:
  - what
- id: owner
  call: '0x49caa54da7c9d09af6fd31b4c76320e7d83813ba'
  fn: owner()(address)
  is: '0x914147a54e7bb4d4ad9e164547ccab68595c4cc0'
  says: the owner at the block
  for:
  - action
  - justification
- id: ownercode
  code: '0x914147a54e7bb4d4ad9e164547ccab68595c4cc0'
  is: empty
  says: the owner is an account without code
  for:
  - justification
- id: ownernonce
  nonce: '0x914147a54e7bb4d4ad9e164547ccab68595c4cc0'
  is: 4
  says: the owner has sent transactions
  for:
  - justification
- id: minted
  call: '0x49caa54da7c9d09af6fd31b4c76320e7d83813ba'
  fn: numMinted()(uint256)
  is: '3'
  says: 3 tokens minted
  for:
  - what
- id: wlmax
  call: '0x49caa54da7c9d09af6fd31b4c76320e7d83813ba'
  fn: MAX_WHITELIST_MINT()(uint256)
  is: '4000'
  says: the whitelist cap is 4,000
  for:
  - what
- id: claimprice
  call: '0x49caa54da7c9d09af6fd31b4c76320e7d83813ba'
  fn: claimPrice()(uint256)
  is: '0'
  says: the unsigned PEACH claim sale is not open
  for:
  - notes
- id: withdrawowner
  call: '0x49caa54da7c9d09af6fd31b4c76320e7d83813ba'
  fn: withdrawAll()
  from: '0x0000000000000000000000000000000000001234'
  reverts_with: 'Ownable: caller is not the owner'
  says: only the owner can take the held ETH
  for:
  - whose
- id: mintprice
  call: '0x49caa54da7c9d09af6fd31b4c76320e7d83813ba'
  fn: mintPrice()(uint256)
  is: '300000000000000000'
  says: a whitelist mint costs 0.3 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-49caa54d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose/value: the $1,624 (0.9 ETH) is 3 × 0.3 ETH mint proceeds that owner-only withdrawAll sends
    to the owner. The card should call it the team''s mint proceeds, not users'' funds, and say that no held value
    depends on the signer (the card was edited after this answer)'
- who: reader-31, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MonkeyLegends NFT (unverified; Sourcify has no match). mint and breed accept only a signature
    recovering the stored authSigner, with no ERC-1271 path, and the signer has no direct call. The owner can replace
    it with setAuthSigner. Both are live accounts without code. claim(uint256) mints without a signature, but it
    is a separate PEACH sale, closed at the block (claimPrice 0). Re-rated LOW -> INFORMATIONAL PQ-17. 3 of 4,000
    whitelist mints done, last recoveries April 2022. Candidate on bytecode evidence. Reader correction from the
    refuter: whose is operator, since the 0.9 ETH held is 3 mints at 0.3 ETH that only the owner takes with withdrawAll.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint/breed compare recovery with stored authSigner (mintcmp, breedcmp) and owner-only setAuthSigner rewrites slot 11 (rotate); owner is a live EOA"
  claims: "823098c158146aa3adb147af2850a49723ac3e5aa715851e0c6e10b656360f85"
related: []
---

## What happens

MonkeyLegends lets users mint and breed only with a signature from one stored signer key, which the owner can replace. If that key's account takes real code, these signatures stop being accepted; an EIP-7702 delegation keeps working. 3 of 4,000 whitelist mints are done.

## Evidence

- [Bytecode](https://etherscan.io/address/0x49caa54da7c9d09af6fd31b4c76320e7d83813ba#code): mint and breed require the recovered address to equal authSigner; setAuthSigner, owner-only, replaces it.

## Reviewer notes

### Mechanism

Unverified bytecode. mint(uint256,bytes) (0xdb7fd408) and breed(string[],bytes) (0x62f6c221) each load slot 11 (authSigner, 0x57ffb13e..., an account with no code), recover the signature with the ecrecover precompile at 0x2af7 (all gas forwarded), and revert 'Invalid sig' unless the recovered address equals it (jumps to 0x1539 and 0x21c4). setAuthSigner(address) (0x0532bca1) checks Ownable's owner, then writes slot 11. The owner 0x914147a5... is an account without code that has sent 4 transactions. The contract holds 0.9 ETH, which the owner withdraws with withdrawAll without a signature. Reader correction from the refuter: whose is operator: the 0.9 ETH held is 3 whitelist mints at 0.3 ETH, which only the owner can take with withdrawAll. claim(uint256) mints without a signature but is a separate PEACH sale, closed at the block (claimPrice 0).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271 for a signer with code: selector 0x1626ba7e is absent.
- Ruled out: A fixed gas budget for the recovery: the call at 0x2af7 forwards GAS.
- Ruled out: Address constants: the runtime code holds no PUSH20 and no PUSH32 that is an address.
- Ruled out: Verification: Sourcify has no match and Etherscan shows only a similar match (checked 2026-12-10).
- Ruled out: Not in use: the owner is a live account and the signer is set; the last known recoveries were in April 2022 (block 14,587,891), so the sale is dormant, not closed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
