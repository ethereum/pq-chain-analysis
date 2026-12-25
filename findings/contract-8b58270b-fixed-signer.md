---
id: contract-8b58270b-fixed-signer
format: 2
title: Payment forwarder stops if its fixed signer moves its account to real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the purchase and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8b58270ba2faa11a6a1a16527b18af101af55ba4'
  code: bytecode
  code_url: https://etherscan.io/address/0x8b58270ba2faa11a6a1a16527b18af101af55ba4#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3ab9e9c755476e6b560330e732fd3457a295a04f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Move payments to a contract with a replaceable signer before the signing key's account takes real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x8b58270ba2faa11a6a1a16527b18af101af55ba4'
  has: 6000600182848787604051600081526020016040526040516104579493929190611700565b6020604051602081039080840390855afa15
  says: the purchase path calls the ecrecover precompile 0x01 with all remaining gas
  for:
  - evidence-1
  - what
- id: fixed-cmp
  bytecode: '0x8b58270ba2faa11a6a1a16527b18af101af55ba4'
  has: 733ab9e9c755476e6b560330e732fd3457a295a04f73ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614
  says: the recovered address is compared with the constant 0x3ab9e9c755476e6b560330e732fd3457a295a04f written into
    the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: dispatcher
  bytecode: '0x8b58270ba2faa11a6a1a16527b18af101af55ba4'
  has: 8063da12ea8c1461013f578063e1d6b16e1461015b578063f2fde38b146101985761007b565b8063152424631461008057806369fe0e2d146100ab5780636f0de07c146100d4578063715018a6146100fd575b600080fd
  says: the dispatcher lists owner, two purchase functions, usedID, transferOwnership, feep, setFee and renounceOwnership,
    and no signer setter
  for:
  - action
  - justification
  - what
- id: sel-eth
  selector: '0x8b58270ba2faa11a6a1a16527b18af101af55ba4'
  fn: purchase(uint256,address,uint256,bytes32,bytes32,uint8)
  says: the ETH purchase function exists
  for:
  - what
- id: sel-token
  selector: '0x8b58270ba2faa11a6a1a16527b18af101af55ba4'
  fn: purchase(uint256,address,uint256,address,uint256,bytes32,bytes32,uint8)
  says: the token purchase function exists
  for:
  - what
- id: fee
  call: '0x8b58270ba2faa11a6a1a16527b18af101af55ba4'
  fn: feep()(uint256)
  is: '10'
  says: the fee is set to 10 percent at the block
  for:
  - what
- id: no-proxy
  storage: '0x8b58270ba2faa11a6a1a16527b18af101af55ba4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - justification
  - what
- id: signer-code
  code: '0x3ab9e9c755476e6b560330e732fd3457a295a04f'
  is: empty
  says: the fixed signer has no code at the block
  for:
  - action
  - evidence-1
- id: signer-nonce
  nonce: '0x3ab9e9c755476e6b560330e732fd3457a295a04f'
  is: 49
  says: the fixed signer has sent 49 transactions, so its key is live
  for:
  - action
  - evidence-1
- id: owner
  call: '0x8b58270ba2faa11a6a1a16527b18af101af55ba4'
  fn: owner()(address)
  is: '0x3ab9e9c755476e6b560330e732fd3457a295a04f'
  says: the owner is the same account as the fixed signer
  for:
  - action
- id: "who-sends"
  tx: "0x0ee45157b4b6460db1c116f61afb836a67e75e29cf6640d34c5fc733f93e6e7a"
  to: "0x8b58270ba2faa11a6a1a16527b18af101af55ba4"
  ok: true
  says: "an account other than the key sent this signed call, and it succeeded"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-8b58270b, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-22, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified payment contract: both purchase paths recover the signer with all gas and revert unless
    it equals the constant 0x3ab9...a04f (also owner, no code, nonce 49); no setter or upgrade. Re-rated MEDIUM
    to INFORMATIONAL, PQ-17 (a migration notice). Refuter agreed; no correction by the reader. Candidate (bytecode
    evidence).'
- who: "reader-22"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Unverified payment contract: both purchase paths recover the signer with all gas and revert unless it equals the constant 0x3ab9...a04f (also owner, no code, nonce 49); no setter or upgrade. Re-rat..."
  claims: "36fd32007529413398a87bb3a67ce698745bcf29bea746f23f565e9e9f89d977"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyers hold the key's signature and lose the purchase; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "679293dc0ebf2b716420b4de400c6adf98ab5eab5f37fd72c5d68f4c00040f4e"
related: []
---

## What happens

This contract forwards a buyer's ETH or token payment to a recipient, minus a fee, only on an offer signed by one key written into its code. If that key's account takes real code, every purchase reverts and buyers cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- The [bytecode](https://etherscan.io/address/0x8b58270ba2faa11a6a1a16527b18af101af55ba4#code) of both purchase functions reverts unless the recovered signer equals one constant address, an account without code.

## Reviewer notes

### Mechanism

Both purchase functions (selectors 0xda12ea8c for ETH, 0x6f0de07c for a token) check a deadline and a one-time offer id, hash the offer, and call the ecrecover precompile (address 0x01) with all remaining gas (GAS before STATICCALL at 0x467 and 0x844). A zero result reverts; the result is then compared with the constant 0x3ab9e9c755476e6b560330e732fd3457a295a04f pushed in the code (0x4f6 and 0x8d2), and a mismatch reverts. On a match the id is marked used, and the payment minus feep percent (feep is 10 at the block) goes to the recipient, the fee to the same constant address. The dispatcher has nine functions: owner, feep, setFee, transferOwnership, renounceOwnership, usedID and the two purchases; none sets a signer, and the code has no proxy slot or delegatecall. The constant is also owner() at the block, an account without code with nonce 49. Amended text: buyers send the key's signature and lose the purchase when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: the recovery forwards all gas (GAS opcode right before STATICCALL), so EIP-8151 alone breaks nothing here.
- Ruled out: an ERC-1271 or second path for a signer with code: the dispatcher has no isValidSignature selector, and both purchase functions require the recovered signer.
- Ruled out: a setter or upgrade: the signer is a PUSH20 constant, the dispatcher has no signer setter, and the EIP-1967 slot is empty.
- Ruled out: holdings: the address holds no ETH and no priced tokens at the block; payments pass through.
- Ruled out: no copies or dependents are listed in the dossier.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
