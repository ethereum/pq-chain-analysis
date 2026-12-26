---
id: contract-6bc9b0b0-rotate-signer-before-migrating
format: 2
title: Two-owner wallet stops if an owner's account takes real code unrotated
status: confirmed
severity: HIGH
justification: "One owner's real code locks the other owner's funds; an upgrade or guardian added first prevents it."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6bc9b0b0eb4490e0e1c3aa7b6bbf5aaf7303453c'
  code: bytecode
  code_url: https://etherscan.io/address/0x6bc9b0b0eb4490e0e1c3aa7b6bbf5aaf7303453c#code
  proxy_of: '0xe713bdbf7f2f316cd9258b03035bfc624d94cf85'
  copies: 4
  family: 305bb568b2d0905bdaac2eb1cf48a25b
  upgradeable: 'yes'
value:
  usd: 186
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: no-vouch
action: Before an owner's account takes real code, add a guardian and recover to new owners, or upgrade, while both
  owners can sign.
evidence_level: bytecode
checks:
- id: loop
  bytecode: '0xe713bdbf7f2f316cd9258b03035bfc624d94cf85'
  has: 5b6001600160a01b031660018281548110611c5957611c59612ca4565b6000918252602090912001546001600160a01b031614611c7f576001935050505061069e56
  says: the signature check compares each recovered address with owners[i] from slot 1 and returns validation failure
    on any mismatch
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sigprefix
  bytecode: '0xe713bdbf7f2f316cd9258b03035bfc624d94cf85'
  has: 5b7f19457468657265756d205369676e6564204d6573736167653a0a333200000000
  says: the operation hash is signed as an eth_sign message
  for:
  - notes
- id: no1271
  bytecode: '0xe713bdbf7f2f316cd9258b03035bfc624d94cf85'
  has: 1626ba7e
  absent: true
  says: the code never asks an owner through ERC-1271 isValidSignature(bytes32,bytes)
  for:
  - notes
- id: no1271legacy
  bytecode: '0xe713bdbf7f2f316cd9258b03035bfc624d94cf85'
  has: 20c13b0b
  absent: true
  says: nor through the legacy isValidSignature(bytes,bytes)
  for:
  - notes
- id: install
  bytecode: '0xe713bdbf7f2f316cd9258b03035bfc624d94cf85'
  has: 5b50610c0260018585612343565b506003805460ff19169055
  says: the recovery function copies the new owner list into slot 1 and clears recovery mode
  for:
  - action
  - evidence-2
  - justification
  - what
- id: early
  bytecode: '0xe713bdbf7f2f316cd9258b03035bfc624d94cf85'
  has: 5b600754421015610884
  says: recovery executes only once the time stored in slot 7 has passed
  for:
  - evidence-2
  - what
- id: delay
  bytecode: '0xe713bdbf7f2f316cd9258b03035bfc624d94cf85'
  has: 61128e426213c680612ee3565b600755
  says: starting a recovery stores now plus 1,296,000 seconds (15 days) in slot 7
  for:
  - action
  - evidence-2
  - what
- id: addguardian
  bytecode: '0xe713bdbf7f2f316cd9258b03035bfc624d94cf85'
  has: 5b60008181526004602052604090819020805460ff19166001179055517fc645353d
  says: the guardian-adding function marks a guardian hash in slot 4
  for:
  - action
  - evidence-2
  - justification
- id: guard
  bytecode: '0xe713bdbf7f2f316cd9258b03035bfc624d94cf85'
  has: 5b336001600160a01b037f0000000000000000000000005ff137d4b0fdcd49dca30c7cf57e578a026d27891614806118c757
  says: the guardian-adding function accepts the EntryPoint as caller, that is an operation the owners sign
  for:
  - action
  - evidence-2
  - justification
- id: entrypoint
  call: '0x6bc9b0b0eb4490e0e1c3aa7b6bbf5aaf7303453c'
  fn: entryPoint()(address)
  is: '0x5FF137D4b0FDCD49DcA30c7CF57E578a026d2789'
  says: the wallet takes operations from EntryPoint v0.6
  for:
  - what
- id: owners-len
  storage: '0x6bc9b0b0eb4490e0e1c3aa7b6bbf5aaf7303453c'
  slot: 1
  is: 2
  says: the wallet has two owners
  for:
  - evidence-1
  - what
  - whose
- id: owner0
  call: '0x6bc9b0b0eb4490e0e1c3aa7b6bbf5aaf7303453c'
  fn: owners(uint256)(address)
  args:
  - 0
  is: '0x184CcF3886273f4974579eaAE877D5CFcf16a2bB'
  says: the first owner
  for:
  - evidence-1
  - what
- id: owner1
  call: '0x6bc9b0b0eb4490e0e1c3aa7b6bbf5aaf7303453c'
  fn: owners(uint256)(address)
  args:
  - 1
  is: '0x2c70Bb61fdd629D3Aa9817D0b1D567B75E514A92'
  says: the second owner
  for:
  - evidence-1
  - what
- id: code0
  code: '0x184ccf3886273f4974579eaae877d5cfcf16a2bb'
  is: empty
  says: the first owner has no code
  for:
  - evidence-1
- id: code1
  code: '0x2c70bb61fdd629d3aa9817d0b1d567b75e514a92'
  is: empty
  says: the second owner has no code
  for:
  - evidence-1
- id: recovery-off
  storage: '0x6bc9b0b0eb4490e0e1c3aa7b6bbf5aaf7303453c'
  slot: 3
  is: 0
  says: the wallet is not in recovery mode
  for:
  - notes
- id: threshold
  call: '0x6bc9b0b0eb4490e0e1c3aa7b6bbf5aaf7303453c'
  fn: threshold()(uint256)
  is: 1
  says: one guardian vote is enough for a recovery
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6bc9b0b0eb4490e0e1c3aa7b6bbf5aaf7303453c'
  is: 100270982939824319
  says: the wallet holds about 0.1 ETH of its owners
  for:
  - whose
- id: fac-create
  selector: '0x111579880091a079aaa7ed4adb17077c59378634'
  fn: createAccount(address[],uint256)
  says: the factory creates wallets
  for:
  - notes
- id: fac-init
  selector: '0x111579880091a079aaa7ed4adb17077c59378634'
  fn: initialize(address[])
  says: the factory's only other entry points are initialize, getAddress and walletImplementation
  for:
  - notes
- id: validate-sel
  bytecode: '0xe713bdbf7f2f316cd9258b03035bfc624d94cf85'
  has: '3a871cdd'
  says: the runtime code has the validateUserOp selector
  for:
  - what
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6bc9b0b0, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-38, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified two-owner ERC-4337 wallet (proxy, read from bytecode): every operation needs an ECDSA
    signature from each of its two stored owners, with no ERC-1271 path; both owners have no code. Owners are replaced
    only by guardian recovery after 15 days or an upgrade, and adding a guardian or upgrading needs both owners''
    signatures. An owner whose account takes real code stops every operation; with no guardian set, the wallet''s
    funds lock: PQ-17, INFORMATIONAL (was LOW), funds-locked; fix: add a guardian or upgrade while both owners can
    sign. The old note''s changeThreshold sets only the guardian threshold and is not used. My correction before
    the refuter: the author left two questions open. I read an explorer''s log index: three events since creation,
    no GuardianAdded, so no guardian is set; and the factory 0x1115...8634 accepted as a caller has no CALL in its
    runtime (only CREATE2 and DELEGATECALL; functions createAccount, getAddress, initialize, walletImplementation),
    so it cannot make an existing wallet act. Removed both questions, added them to ruled_out with selector checks
    (author''s draft kept as draft-author.json). Refuter agreed with the corrected card, no objection. Candidate
    on bytecode evidence.'
- who: "reader-38"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: loop compares each recovered signature with owners[i] (two, both without code) and no-1271 holds; install, early and delay back the 15-day guardian recovery"
  claims: "23ee8915e0b3ee96334ca9913c9a1baacb1848b88e34c9e2ccd60af32d3568ef"
- who: "skylenet:T-01a27c65-fe75-7002-b991-21a8a5b6612c, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovery runs with the EntryPoint as caller and the signer is not the sender; the signer's code cannot run first, so unfixed no-vouch holds."
  claims: "a523ec9b1c6a0a0b7b02077785734e5eca557c9897eb37f6c7f3aec7d06ec985"
- who: "parithosh:01a25f3a-cd7a, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim's check re-ran ok at the block. Both owners' keys are recovered only inside validateUserOp (no ERC-1271 selector in the code) and every direct path (execute, guardian functions, upgrade) takes only the EntryPoint or the factory as caller, so the keys are never recovered where their code could have run first: with the bundler as sender nobody can set a vouch, so unfixed no-vouch holds. Recovery replaces owners without new signatures but needs a guardian, none set at the block; it is a fix to take before a migration, not an owner exit."
  claims: "0b247f356de1a8b7d7ec98f4a5451bc95bd3b67c687211ca03cced071efd53ee"
- who: "skylenet:T-01a2acf2-dc05-7404-b5dc-b5f2dac32128, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at the block; the card's claims hold."
  claims: "2b6c080b7aeac4f21898cc86bf2154567c00bd30e91a9f6a372c2a5917f5d162"
related: []
---

## What happens

This wallet runs an operation only when both owners sign it with ECDSA; guardians can replace owners after 15 days. If either owner's account takes real code, no operation passes and the other owner's funds lock; validateUserOp runs where the owner's code cannot run first, so no vouch can be set.

## Evidence

- [The wallet's code](https://etherscan.io/address/0xe713bdbf7f2f316cd9258b03035bfc624d94cf85#code) recovers one ECDSA signature per stored owner and fails the operation if any differs.
- [The wallet's code](https://etherscan.io/address/0xe713bdbf7f2f316cd9258b03035bfc624d94cf85#code) lets guardians replace the owner list after 15 days; owners add guardians by a signed operation.

## Reviewer notes

### Mechanism

ERC-1967 proxy to unverified UUPS code for EntryPoint v0.6. validateUserOp signs the operation hash as an eth_sign message, decodes the signature as bytes[] and, for i below owners.length (slot 1, two at the block), compares ECDSA.recover(hash, sigs[i]) with owners[i]; any mismatch fails validation, so all owners sign every operation. The recovery forwards all gas and reverts on a zero result. Owners are written only by initialize and by recovery 0x147d3ad9: a guardian (slot 4 holds hashes of guardian addresses) calls it in recovery mode (slot 3), after the time in slot 7 (start + 1,296,000 s, set by 0x57bb2670), with at least threshold() votes (slot 2, 1); it copies the new owner list into slot 1. Guardians are added (0xf2737ab7) or removed (0xacab039d), the threshold changed and the code upgraded only by the EntryPoint or the wallet factory, outside recovery mode. Recovery mode is off at the block; both owners have no code.

Rated HIGH (R3/R4, the owner, 2026-12-25): the other owner loses its funds, and an upgrade or a guardian added before the migration prevents it.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: ERC-1271 for owners with code: 0x1626ba7e and 0x20c13b0b are absent from the implementation.
- Ruled out: an unused implementation: this is the proxy, initialized with two owners, holding about 0.1 ETH.
- Ruled out: a direct owner path: execute, executeBatch, the guardian functions and upgradeTo require the EntryPoint or the factory as caller.
- Ruled out: a fixed gas amount: the ECDSA staticcall forwards GAS.
- Ruled out: the family's replay 0x27a74f53...: not in the published replay record, and its signer 0xf3c85b88... is not an owner here; not cited.
- Ruled out: the old note's rotation by changeThreshold: it writes only slot 2, the guardian vote threshold.
- Ruled out: guardians: an explorer's log index lists only three events for this wallet from its creation (block 20,581,781) to the block, an upgrade, an initialization and one more, and no GuardianAdded event, so no guardian is set; adding one needs both owners' signatures.
- Ruled out: the wallet factory 0x1115...8634 as a caller of execute: its runtime code has no CALL, only CREATE2 and DELEGATECALL, and its functions are createAccount, getAddress, initialize and walletImplementation, so it cannot make an existing wallet act.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-25: re-rated INFORMATIONAL to HIGH (R3/R4, the owner, 2026-12-25): one owner's real code locks the other owner's funds; only an upgrade or guardian added first prevents it.

