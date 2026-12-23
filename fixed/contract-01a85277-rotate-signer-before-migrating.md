---
id: contract-01a85277-rotate-signer-before-migrating
format: 2
title: Token sale deposits stop if its signer key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Deposits stop only if the signer's account takes real code; the owner can then set a new signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x01a85277f0e150f379159a26b7e6e77126b64afc'
  code: bytecode
  code_url: https://etherscan.io/address/0x01a85277f0e150f379159a26b7e6e77126b64afc#code
  copies: 6
  family: d5071833f49b74e397356e3b8d50c365
  upgradeable: 'no'
  admin: '0x9287b8e84d972dd02f618bbed45b9a6d7ed16384'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSigner before the signer key's account moves to real code.
evidence_level: bytecode
checks:
- id: deposit-sel
  selector: '0x01a85277f0e150f379159a26b7e6e77126b64afc'
  fn: depositPool(uint256,uint8,uint256,bytes)
  says: the sale has a depositPool function taking a bytes signature
  for:
  - what
- id: ecdsa-v
  call: '0x01a85277f0e150f379159a26b7e6e77126b64afc'
  from: '0x1111111111111111111111111111111111111111'
  data: '0xc8aa65c100000000000000000000000000000000000000000000000000000000000f4240000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010100000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'ECDSA: invalid signature ''v'' value'
  says: depositPool parses its bytes argument as an ECDSA signature
  for:
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0x01a85277f0e150f379159a26b7e6e77126b64afc'
  has: 0060018787878760405160008152602001604052604051613a3b9493929190615384565b6020604051602081039080840390855afa15
  says: the code calls the recovery precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x01a85277f0e150f379159a26b7e6e77126b64afc'
  fn: signer()(address)
  is: '0x9bd57702529184f2f3251a34aa7c92839dda8c6f'
  says: one signer key is stored
  for:
  - what
- id: set-signer
  selector: '0x01a85277f0e150f379159a26b7e6e77126b64afc'
  fn: setSigner(address)
  says: a setSigner function replaces the stored signer (owner only, per the decompiled code)
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x01a85277f0e150f379159a26b7e6e77126b64afc'
  fn: owner()(address)
  is: '0x9287b8e84d972dd02f618bbed45b9a6d7ed16384'
  says: the owner is set, not zero
  for:
  - action
  - justification
  - what
- id: end-time
  call: '0x01a85277f0e150f379159a26b7e6e77126b64afc'
  data: '0x3197cbb6'
  is: '0x00000000000000000000000000000000000000000000000000000000654746f0'
  says: the end time is 1699170032 (2023-11-05)
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x01a85277f0e150f379159a26b7e6e77126b64afc'
  is: '0'
  says: the sale holds no USDT
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-01a85277, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-33, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified sale contract: purchases need the stored signer''s ECDSA signature; the owner (a Safe)
    can replace it with setSigner (reverts for others); the sale ended in November 2023 but the admin key (live)
    can extend it, so dormant, not closed. Holds nothing. Re-rated from LOW to INFORMATIONAL PQ-17. Stays a candidate.
    The refuter agreed.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold at the block: depositPool parses an ECDSA signature, recovers via precompile 1 with all gas and compares with signer() (slot 0x2b, revert 0x5f64718b on mismatch); the signer is a codeless EOA, the owner (a live 3-of-5 Safe) can call setSigner, and the end time can be extended by admin(). A trusted stored key that breaks only if its holder migrates is PQ-17, migration-notice, INFORMATIONAL, with a sound action."
  claims: "fe55ed0c14079be0795dd6747a57cc159570e596bc7ab95f1d2427bb81229194"
related: []
---

## What happens

This token sale takes deposits only with a signature that it checks with ECDSA against one stored signer key. If that key's account takes real code, deposits stop until the owner sets a new signer; an EIP-7702 delegation keeps working. Its end time passed in November 2023, and it holds no USDT.

## Evidence

- [Bytecode](https://etherscan.io/address/0x01a85277f0e150f379159a26b7e6e77126b64afc#code): depositPool parses an ECDSA signature and calls the recovery precompile.

## Reviewer notes

### Mechanism

depositPool(uint256,uint8,uint256,bytes) (selector 0xc8aa65c1) refuses callers with code (ContractNotAllowed), then decodes the bytes argument as a 65-byte ECDSA signature (OpenZeppelin ECDSA revert strings) and calls precompile 0x01 with all remaining gas (bytes at 0x3a18). A random but well-formed signature reverts with 0x5f64718b, read as the recovered address not matching signer() (slot 0x2b). setSigner(address) (0x6c19e783) is onlyOwner and writes that slot; owner() is a contract at the block. updateEndTime (0x6ab3846b) is callable by admin() and moves the end time forward, so the sale could be reopened.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 path for the signer: the reverts show an ECDSA parse before the recovery, and no isValidSignature selector is in the dispatcher.
- Ruled out: path closed for good: the end time passed, but admin() can call updateEndTime and the owner can call setSigner.
- Ruled out: the ContractNotAllowed and tx.origin gates on deposits and harvest are a separate caller restriction, not filed here.

### Questions

- Who holds the signer key 0x9bd57702529184f2f3251a34aa7c92839dda8c6f (it has sent no transaction), and does depositPool also check the end time after the signature?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
