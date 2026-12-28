---
id: tonpaymaster-59b99d03-rotate-signer-before-migrating
format: 2
title: TON paymaster guarantors must be replaced before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a guarantor moves to real code; the owner can replace that guarantor at any time.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x59b99d037b56e1f75ba489ff552c3ac7a42219d8'
  name: TONPaymaster
  code: verified
  code_url: https://etherscan.io/address/0x59b99d037b56e1f75ba489ff552c3ac7a42219d8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7fd3d70fe3039f5d375b5b83ddf3bb919bee74d3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Trust a replacement guarantor with setTrustedGuarantor before the guarantor's account moves to real code.
evidence_level: source
checks:
- id: whitelist
  source: '0x59b99d037b56e1f75ba489ff552c3ac7a42219d8'
  file: src/TONPaymaster.sol
  line: 384
  has: 'require(trustedGuarantors[guarantor], "TONPaymaster: untrusted guarantor");'
  says: the named guarantor must be on the owner's whitelist
  for:
  - evidence-1
  - what
- id: recover
  source: '0x59b99d037b56e1f75ba489ff552c3ac7a42219d8'
  file: src/TONPaymaster.sol
  lines:
  - 399
  - 400
  has: address recovered = hash.recover(signature);
  says: the signature is recovered with ECDSA and compared with the guarantor; a mismatch fails validation
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x59b99d037b56e1f75ba489ff552c3ac7a42219d8'
  file: src/TONPaymaster.sol
  lines:
  - 505
  - 509
  has: function setTrustedGuarantor(address _guarantor, bool _trusted) external onlyOwner
  says: the owner adds or removes guarantors
  for:
  - action
  - justification
- id: deposit
  source: '0x59b99d037b56e1f75ba489ff552c3ac7a42219d8'
  file: src/TONPaymaster.sol
  lines:
  - 590
  - 593
  has: function depositToken(uint256 amount) external onlyOwner
  says: the owner funds the TON pool the guarantor mode spends
  for:
  - notes
- id: ownerlive
  code: '0x7fd3d70fe3039f5d375b5b83ddf3bb919bee74d3'
  is: empty
  says: the owner's account has no code
  for:
  - action
  - justification
- id: ownernonce
  nonce: '0x7fd3d70fe3039f5d375b5b83ddf3bb919bee74d3'
  is: 11
  says: the owner has sent 11 transactions
  for:
  - notes
- id: trusted
  call: '0x59b99d037b56e1f75ba489ff552c3ac7a42219d8'
  fn: trustedGuarantors(address)(bool)
  args:
  - '0xf85272c69795ef2b00a14b664e3e276071862cf8'
  is: true
  says: the guarantor of the last call is on the whitelist
  for:
  - what
- id: gcode
  code: '0xf85272c69795ef2b00a14b664e3e276071862cf8'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: that guarantor holds an EIP-7702 delegation, not real code
  for:
  - what
- id: pool
  call: '0x59b99d037b56e1f75ba489ff552c3ac7a42219d8'
  fn: getTokenPool()(uint256)
  is: '413013294521338990490'
  says: the paymaster holds about 413 TON
  for:
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: owner-call
  call: '0x59b99d037b56e1f75ba489ff552c3ac7a42219d8'
  fn: owner()(address)
  is: '0x7fd3d70fe3039f5d375b5b83ddf3bb919bee74d3'
  says: the owner at the block
  for:
  - notes
- id: signer-setter-owner
  call: '0x59b99d037b56e1f75ba489ff552c3ac7a42219d8'
  fn: setTrustedGuarantor(address,bool)()
  args: &id001
  - '0x000000000000000000000000000000000000dEaD'
  - true
  from: '0x7fd3d70fe3039f5d375b5b83ddf3bb919bee74d3'
  is: []
  says: the owner can change the trusted guarantors with a direct call
  for:
  - notes
- id: signer-setter-stranger
  call: '0x59b99d037b56e1f75ba489ff552c3ac7a42219d8'
  fn: setTrustedGuarantor(address,bool)()
  args: *id001
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x118cdaa70000000000000000000000001111111111111111111111111111111111111111'
  says: anyone else is refused
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-59b99d03, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: TON paymaster guarantors must be replaced before their accounts take real code. TON Paymaster sponsors
    gas when a trusted guarantor signs an approval with ECDSA. A guarantor whose account takes real code stops counting,
    so its approvals fail; an EIP-7702 delegation keeps working. The guarantor in the last call holds a delegation;
    the paymaster holds about 413 TON. Trust a replacement guarantor with setTrustedGuarantor before the guarantor''s
    account moves to real code. INFORMATIONAL PQ-17 (confirmed), kept from the old entry. Refuter agree. Reader
    (overnight rule): whose set to null (no check shows whose money it is).'
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery runs in validateUserOp or validatePaymasterUserOp before any code of the signer, so no vouch can be set there"
  claims: "150388584ecc319e14a582ec26553a0e25245926b544e83d32b17061b434c38f"
- who: "CPerezz:census-01a28342-StampG, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Covered: setTrustedGuarantor is onlyOwner and the owner (EOA, nonce 11) changes guarantors by a direct call; owner call returns empty, a stranger reverts with the Ownable error (new checks ok)."
  claims: "340c1e1759adb6598f0d9280cd60a9953d06da33f956cf36d977fe4642d9f3f7"
related: []
---

## What happens

TON Paymaster sponsors gas when a trusted guarantor signs an approval with ECDSA. A guarantor whose account takes real code stops counting, so its approvals fail: the recovery runs before any code of the signer. setTrustedGuarantor can add another.

## Evidence

- [validatePaymasterUserOp](https://etherscan.io/address/0x59b99d037b56e1f75ba489ff552c3ac7a42219d8#code) recovers the guarantor's signature and requires it to match a whitelisted guarantor.

## Reviewer notes

### Mechanism

In mode 0x01, validatePaymasterUserOp reads the guarantor from paymasterAndData, requires trustedGuarantors[guarantor] (lines 384), recovers the EIP-712 signature with ECDSA and sets sigFailed when the recovered address differs (lines 399-400). There is no ERC-1271 path. When the guarantor's account has real code, recovery returns nothing, sigFailed is set and the EntryPoint rejects the operation. setTrustedGuarantor (owner only, lines 505-509) adds or removes guarantors; the owner is an EOA with nonce 11.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for guarantors with real code: lines 360-410 have none.
- Ruled out: mode 0x00 (user pays in TON) uses no signature, so it keeps working whatever happens to the guarantor.
- Ruled out: owner unable to act: the owner is an account with no code and 11 sent transactions, so presumed live.
- Ruled out: replay of the real handleOps transaction not cited: it is a bundle through the EntryPoint and I did not separate its steps.
- Ruled out: an EIP-7702 delegation: the guarantor already holds one and EIP-8151 still recovers it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: #5704 ruling (AGENTS.md ruling 1 of 2026-12-23): the live owner replaces a guarantor by a direct call behind onlyOwner, so the card is covered; unfixed dropped.
