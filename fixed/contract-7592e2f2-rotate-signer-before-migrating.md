---
id: contract-7592e2f2-rotate-signer-before-migrating
format: 2
title: NFT pre-order signing key must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Signatures stop counting once the stored key's account takes real code; an admin can then set a new
  key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7592e2f251a7f7da27211625d652092769f43a60'
  code: bytecode
  code_url: https://etherscan.io/address/0x7592e2f251a7f7da27211625d652092769f43a60#code
  proxy_of: '0xf4ead8d1178c87bd5c99ae8471841b79ed356828'
  copies: 2
  family: 6c820b46b5af361cfe74e74f9bfc0c8f
  upgradeable: 'yes'
  admin: '0x95d169753d13f453b495553a315fc612e11b0707'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
evidence_level: bytecode
checks:
- id: signer-slot
  storage: '0x7592e2f251a7f7da27211625d652092769f43a60'
  slot: '0x2cf7'
  is: '0xc36e825784852b292c63ff31731fc5edbe3f0bbe'
  says: the stored signing key sits in slot 0x2cf7 of the proxy
  for:
  - evidence-2
  - what
- id: signer-eoa
  code: '0xc36e825784852b292c63ff31731fc5edbe3f0bbe'
  is: empty
  says: the stored key's account has no code and no delegation
  for:
  - evidence-2
  - what
- id: recover-pre
  bytecode: '0xf4ead8d1178c87bd5c99ae8471841b79ed356828'
  has: 5b60408051601f1981840301815282825280516020918201207f19457468657265756d205369676e6564204d6573736167653a0a33320000000084830152603c8085019190915282518085039091018152605c909301909152815191012090565b612cf7549091506001600160a01b03166119da828661302a565b6001600160a01b03161461
  says: the pre-order path hashes with the signed-message prefix, recovers, and compares the result with the key
    in slot 0x2cf7
  for:
  - evidence-1
  - justification
  - what
- id: tok-owner
  bytecode: '0xf4ead8d1178c87bd5c99ae8471841b79ed356828'
  has: 5b3361242885611692565b6001600160a01b03161461246a57
  says: the token update first requires the caller to be the token's owner
  for:
  - notes
- id: recover-tok
  bytecode: '0xf4ead8d1178c87bd5c99ae8471841b79ed356828'
  has: 5b612cf7549091506001600160a01b03166124a5828561302a565b6001600160a01b03161461
  says: the token update recovers and compares the result with the key in slot 0x2cf7
  for:
  - justification
  - what
- id: no1271-final
  selector: '0xf4ead8d1178c87bd5c99ae8471841b79ed356828'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector is not in the code
  for:
  - evidence-1
  - what
- id: no1271-legacy
  selector: '0xf4ead8d1178c87bd5c99ae8471841b79ed356828'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy ERC-1271 selector is not in the code
  for:
  - evidence-1
  - what
- id: setter
  bytecode: '0xf4ead8d1178c87bd5c99ae8471841b79ed356828'
  has: 5b611be460003361088b565b611c005760405162461bcd60e51b8152600401610c37906148f1565b612cf780546001600160a01b0319166001600160a01b039290921691909117905556
  says: setSigner requires the default admin role (role 0) of the caller and then writes the key slot 0x2cf7
  for:
  - evidence-2
  - justification
  - what
- id: admin-role
  call: '0x7592e2f251a7f7da27211625d652092769f43a60'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x95d169753d13f453b495553a315fc612e11b0707'
  is: true
  says: the account 0x95d1... holds the default admin role at the block
  for:
  - evidence-2
  - evidence-3
  - justification
  - what
- id: admin-eoa
  code: '0x95d169753d13f453b495553a315fc612e11b0707'
  is: empty
  says: the admin role holder is a plain account
  for:
  - what
- id: paused
  call: '0x7592e2f251a7f7da27211625d652092769f43a60'
  fn: paused()(bool)
  is: true
  says: the contract reports paused at the block
  for:
  - evidence-3
  - what
- id: pre-pause
  bytecode: '0xf4ead8d1178c87bd5c99ae8471841b79ed356828'
  has: 60fb5460ff16156117c45760405162461bcd60e51b8152600401610c3790614a1256
  says: the pre-order path reverts while the pause flag is set
  for:
  - what
- id: tok-pause
  bytecode: '0xf4ead8d1178c87bd5c99ae8471841b79ed356828'
  has: 60fb5460ff161561241e5760405162461bcd60e51b8152600401610c3790614a1256
  says: the token update reverts while the pause flag is set
  for:
  - what
- id: unpause
  bytecode: '0xf4ead8d1178c87bd5c99ae8471841b79ed356828'
  has: 5b61140260003361088b565b61141e5760405162461bcd60e51b8152600401610c37906148f1565b611426612f
  says: unpause requires the default admin role
  for:
  - evidence-3
- id: pre-tx
  tx: '0xbade3fb9de5ff1384a9de8c7294c88be132ce86b12e8626c57ce999883e95a66'
  to: '0x7592e2f251a7f7da27211625d652092769f43a60'
  ok: true
  says: a pre-order call (0x673ce670) to this contract succeeded in September 2021
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-7592e2f2, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: left empty, but the admin EOA holding role 0 can call setSigner with a new key before
    the signer account takes code; the card should say that'
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NFT pre-order signing key must be replaced before its account takes real code. Pre-order mints and
    signed updates of a token need a signature from one stored key. If that key''s account takes real code, they
    stop until an admin sets a new key; an EIP-7702 delegation keeps working. The contract is paused at the block,
    so both revert now. INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter disagree, objections kept
    as the reader''s notes, none a failing part: action: left empty, but the admin EOA holding role 0 can call setSigner
    with a new key before the signer account takes code; the card should say that.'
related: []
---

## What happens

Pre-order mints and signed updates of a token need a signature from one stored key. If that key's account takes real code, they stop until an admin sets a new key; an EIP-7702 delegation keeps working. The contract is paused at the block, so both revert now.

## Evidence

- The [pre-order code](https://etherscan.io/address/0x7592e2f251a7f7da27211625d652092769f43a60#code) recovers the signer with ECDSA and compares it with the stored key; it has no ERC-1271 branch.
- The [stored key](https://etherscan.io/address/0xc36e825784852b292c63ff31731fc5edbe3f0bbe) is an account with no code. The admin role holder can replace it with setSigner.
- The [contract](https://etherscan.io/address/0x7592e2f251a7f7da27211625d652092769f43a60#code) reports paused at the block; the admin role holder can unpause it.

## Reviewer notes

### Mechanism

Bytecode of the implementation (unverified), read by hand. The pre-order mint (selector 0x673ce670) checks pause, a flag, quota and payment, hashes the message with the Ethereum signed-message prefix, recovers with the precompile (all gas forwarded) and requires the result to equal the address in slot 0x2cf7. The token update (0xd9ccdf32) checks pause and that the caller owns the token, then the same compare. These are the only two callers of the recovery routine. setSigner (0x6c19e783) requires the DEFAULT_ADMIN_ROLE (role 0, OpenZeppelin hasRole over the roles map at slot 0xc9) and writes slot 0x2cf7.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: the recovered address is compared directly with the stored key; neither isValidSignature selector is in the code.
- Ruled out: Public buy (0xd96a094a) has no signature check: the recovery routine has only the two callers above. Once unpaused and with the flag at 0x2cf1 set, buyers can still mint through it.
- Ruled out: Fixed gas: the precompile call forwards all remaining gas (GAS then STATICCALL), so there is no gas fault of its own.
- Ruled out: Key state: the stored key is set and is an account with no code (no delegation either).
- Ruled out: The one transaction in the last 90 days (0xd12e67d0…) is a batch from a 7702 account; its log from this contract is an ApprovalForAll event, no recovery, so it is not cited.
- Ruled out: Path closed: the contract is paused and the 0x2cf1 flag is set, but the admin role holder can unpause and flip the flag, so the path is dormant, not closed.

### Questions

- Who holds the signing key 0xc36e825784852b292c63ff31731fc5edbe3f0bbe? The chain does not show it; until known, the action stays empty.
- Which other accounts hold the admin role besides 0x95d169753d13f453b495553a315fc612e11b0707? Needs RoleGranted logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
